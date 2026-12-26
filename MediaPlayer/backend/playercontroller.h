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
public:
    explicit PlayerController(QObject *parent = nullptr);

    bool isPlaying() const;
    Q_INVOKABLE void togglePlay();

signals:
    void playingChanged();
private:
    QAudioOutput m_output;
    QMediaPlayer m_player;
};

#endif // PLAYERCONTROLLER_H
