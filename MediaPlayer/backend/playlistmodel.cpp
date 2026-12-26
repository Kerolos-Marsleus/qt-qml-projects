#include "playlistmodel.h"
#include <QDir>
#include <QStandardPaths>
#include <array>
#include <QCryptographicHash>
#include <QImage>
#include <QMediaMetaData>
#include <QRegularExpression>


namespace {

struct Look
{
    const char *spine;
    const char *title;
    const char *cover;
};

constexpr std::array<Look, 8> looks{{
    {"#1D4740", "#FFB27A", "slow-harbour"},
    {"#8CC8FF", "#16304C", "paper-lanterns"},
    {"#4C1D38", "#FF9EC4", "kite-season"},
    {"#F0A868", "#2E2018", "copper-rain"},
    {"#1C2150", "#B4BBFF", "night-ferry"},
    {"#A9DD9A", "#21402B", "north-window"},
    {"#123B3F", "#7FD6CF", "glass-elevator"},
    {"#FF9A80", "#5A1F1A", "last-bus-home"},
    }};

constexpr int defaultSeconds = 240;

QString titleFromFileName(QString name)
{
    static const QRegularExpression idAtEnd("[-_]\\d{5,}$");
    static const QRegularExpression separators("[-_]+");
    name.remove(idAtEnd).replace(separators, " ");
    name = name.trimmed();
    if (!name.isEmpty())
        name[0] = name[0].toUpper();
    return name;
}

// where to save the cover and what to name it
QUrl saveCover(const QImage &image, const QUrl &song)
{
    const QString folder = QStandardPaths::writableLocation(QStandardPaths::CacheLocation) + "/covers";
    const QByteArray name = QCryptographicHash::hash(song.toEncoded(), QCryptographicHash::Sha1).toHex();
    const QString path = folder + "/" + name + ".png";

    if (!QDir().mkpath(folder) || !image.save(path))
        return {};
    return QUrl::fromLocalFile(path);
}

} // namespace


PlaylistModel::PlaylistModel(QObject *parent)
    :QAbstractListModel{parent}
{
    connect(&m_reader, &QMediaPlayer::mediaStatusChanged,
            this, &PlaylistModel::onReaderStatusChanged);
    loadFolder(QStandardPaths::writableLocation(QStandardPaths::MusicLocation));
}

int PlaylistModel::rowCount(const QModelIndex &parent) const
{
    return parent.isValid() ? 0 : m_songs.size();
}

QVariant PlaylistModel::data(const QModelIndex &index, int role) const
{
    if (!checkIndex(index, CheckIndexOption::IndexIsValid))
        return {};

    const Song &song = m_songs.at(index.row());
    switch (role) {
    case TitleRole:      return song.title;
    case ArtistRole:     return song.artist;
    case SecondsRole:    return song.seconds;
    case SpineColorRole: return song.spineColor;
    case TitleColorRole: return song.titleColor;
    case CoverRole:      return song.cover;
    case FileRole:       return song.file;
    default:             return {};
    }
}
// The names QML uses
QHash<int, QByteArray> PlaylistModel::roleNames() const
{
    return {
        {TitleRole, "title"},
        {ArtistRole, "artist"},
        {SecondsRole, "seconds"},
        {SpineColorRole, "spineColor"},
        {TitleColorRole, "titleColor"},
        {CoverRole, "cover"},
        {FileRole, "file"},
        };
}

int PlaylistModel::totalSeconds() const
{
    int total = 0;
    for(const Song &song : m_songs)
        total += song.seconds;
    return total;
}

void PlaylistModel::openFolder(const QUrl &folder)
{
    loadFolder(folder.toLocalFile());
}

void PlaylistModel::loadFolder(const QString &path)
{
    const QStringList types{"*.mp3", "*.flac", "*.ogg", "*.m4a", "*.wav"};
    const QFileInfoList files = QDir(path).entryInfoList(types, QDir::Files, QDir::Name);

    beginResetModel();
    m_songs.clear();
    for (const QFileInfo &file : files) {
        const Look &look = looks[m_songs.size() % looks.size()];

        Song song;
        song.title = titleFromFileName(file.completeBaseName());
        song.artist = tr("Unknown artist");
        song.seconds = defaultSeconds;
        song.spineColor = QColor(look.spine);
        song.titleColor = QColor(look.title);
        song.cover = QUrl(QStringLiteral("qrc:/qt/qml/MediaPlayer/covers/%1.png").arg(look.cover));
        song.file = QUrl::fromLocalFile(file.absoluteFilePath());
        m_songs.append(song);
    }
    endResetModel();
    emit totalSecondsChanged();
    m_readerRow = -1;
    readNextFile();
}

void PlaylistModel::readNextFile()
{
    /* open the next song or stop */
    ++m_readerRow;
    if(m_readerRow < m_songs.size()){
        m_reader.setSource(m_songs.at(m_readerRow).file);
    }else{
        m_reader.setSource(QUrl());
    }
}

void PlaylistModel::onReaderStatusChanged(QMediaPlayer::MediaStatus status)
{
    /* wait until the file is loaded */
    if (m_readerRow < 0 || m_readerRow >= m_songs.size())
        return;

    if(status == QMediaPlayer::LoadedMedia)
        storeMetaData();
    else if(status != QMediaPlayer::InvalidMedia)
        return;

    // call readNextFile a moment later
    QMetaObject::invokeMethod(this, &PlaylistModel::readNextFile, Qt::QueuedConnection);
}

// Replaces the temporary values with the real ones, if the file has them
void PlaylistModel::storeMetaData()
{
    Song &song = m_songs[m_readerRow];
    const QMediaMetaData tags = m_reader.metaData();

    const QString title = tags.stringValue(QMediaMetaData::Title);
    if (!title.isEmpty())
        song.title = title;

    QString artist = tags.stringValue(QMediaMetaData::ContributingArtist);
    if (artist.isEmpty())
        artist = tags.stringValue(QMediaMetaData::AlbumArtist);
    if (!artist.isEmpty())
        song.artist = artist;

    if (m_reader.duration() > 0)
        song.seconds = qRound(m_reader.duration() / 1000.0);

    QImage picture = tags.value(QMediaMetaData::CoverArtImage).value<QImage>();
    if (picture.isNull())
        picture = tags.value(QMediaMetaData::ThumbnailImage).value<QImage>();
    if (!picture.isNull()) {
        const QUrl cover = saveCover(picture, song.file);
        if (!cover.isEmpty())
            song.cover = cover;
    }

    const QModelIndex changed = index(m_readerRow);
    emit dataChanged(changed, changed);
    emit totalSecondsChanged();
}







