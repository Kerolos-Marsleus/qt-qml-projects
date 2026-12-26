#include "playlistmodel.h"
#include <QDir>
#include <QStandardPaths>
#include <array>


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

constexpr int unknownLength = 240;

} // namespace


PlaylistModel::PlaylistModel(QObject *parent)
    :QAbstractListModel{parent}
{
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

QVariantMap PlaylistModel::get(int row) const
{
    const Song song = m_songs.value(row);
    return {
        {"title", song.title},
        {"artist", song.artist},
        {"file", song.file},
        };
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
        song.title = file.completeBaseName();
        song.artist = tr("Unknown artist");
        song.seconds = unknownLength;
        song.spineColor = QColor(look.spine);
        song.titleColor = QColor(look.title);
        song.cover = QUrl(QStringLiteral("qrc:/qt/qml/MediaPlayer/covers/%1.png").arg(look.cover));
        song.file = QUrl::fromLocalFile(file.absoluteFilePath());
        m_songs.append(song);
    }
    endResetModel();
    emit totalSecondsChanged();
}


























