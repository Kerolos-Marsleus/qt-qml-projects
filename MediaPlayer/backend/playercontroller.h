#ifndef PLAYERCONTROLLER_H
#define PLAYERCONTROLLER_H

#include <QObject>
#include <QQmlEngine>
#include <QAudioOutput>
#include <QMediaPlayer>

class PlayerController : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(bool playing READ isPlaying NOTIFY playingChanged FINAL)
    Q_PROPERTY(qint64 position READ position WRITE setPosition NOTIFY positionChanged FINAL)
    Q_PROPERTY(qint64 duration READ duration NOTIFY durationChanged FINAL)
public:
    explicit PlayerController(QObject *parent = nullptr);

    bool isPlaying() const;
    qint64 position() const;
    qint64 duration() const;
    void setPosition(qint64 position);
    Q_INVOKABLE void togglePlay();

signals:
    void playingChanged();
    void positionChanged();
    void durationChanged();

private:
    QAudioOutput m_output;
    QMediaPlayer m_player;
};

#endif // PLAYERCONTROLLER_H
