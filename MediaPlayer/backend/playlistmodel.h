#ifndef PLAYLISTMODEL_H
#define PLAYLISTMODEL_H

#include <QAbstractListModel>
#include <QColor>
#include <QList>
#include <QUrl>
#include <QObject>
#include <QQmlEngine>

struct Song{
    QString title;
    QString artist;
    int seconds = 0;
    QColor spineColor;
    QColor titleColor;
    QUrl cover;
    QUrl file;
};

class PlaylistModel : public QAbstractListModel
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(int totalSeconds READ totalSeconds NOTIFY totalSecondsChanged FINAL)
public:
    enum Role {
        TitleRole = Qt::UserRole + 1,
        ArtistRole,
        SecondsRole,
        SpineColorRole,
        TitleColorRole,
        CoverRole,
        FileRole
    };

    explicit PlaylistModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

    int totalSeconds() const;
    Q_INVOKABLE QVariantMap get(int row) const;

signals:
    void totalSecondsChanged();

private:
    void loadFolder(const QString &path);

    QList<Song> m_songs;
};

#endif // PLAYLISTMODEL_H
