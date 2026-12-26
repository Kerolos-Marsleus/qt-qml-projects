#ifndef PLAYERCONTROLLER_H
#define PLAYERCONTROLLER_H

#include <QObject>
#include <QQmlEngine>
#include <QAudioOutput>
#include <QMediaPlayer>
#include <QUrl>

class PlayerController : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(bool playing READ isPlaying NOTIFY playingChanged FINAL)
    Q_PROPERTY(qint64 position READ position WRITE setPosition NOTIFY positionChanged FINAL)
    Q_PROPERTY(qint64 duration READ duration NOTIFY durationChanged FINAL)
    Q_PROPERTY(float volume READ volume WRITE setVolume NOTIFY volumeChanged FINAL)
    Q_PROPERTY(bool muted READ isMuted WRITE setMuted NOTIFY mutedChanged FINAL)
    Q_PROPERTY(QUrl source READ source WRITE setSource NOTIFY sourceChanged FINAL)
public:
    explicit PlayerController(QObject *parent = nullptr);

    bool isPlaying() const;
    qint64 position() const;
    qint64 duration() const;
    void setPosition(qint64 position);
    float volume() const;
    void setVolume(float volume);
    bool isMuted() const;
    void setMuted(bool muted);
    QUrl source() const;
    void setSource(const QUrl &source);
    Q_INVOKABLE void togglePlay();
    Q_INVOKABLE void play();

signals:
    void playingChanged();
    void positionChanged();
    void durationChanged();
    void volumeChanged();
    void mutedChanged();
    void sourceChanged();
    void finished();

private:
    QAudioOutput m_output;
    QMediaPlayer m_player;
};

#endif // PLAYERCONTROLLER_H
