#include "playercontroller.h"

#include <QDebug>
#include <QDir>
#include <QUrl>

PlayerController::PlayerController(QObject *parent)
    : QObject{parent}
{
    m_player.setAudioOutput(&m_output);

    connect(&m_player, &QMediaPlayer::playingChanged,
            this, &PlayerController::playingChanged);
    connect(&m_player, &QMediaPlayer::errorOccurred,
            this, [](QMediaPlayer::Error, const QString &text) {qWarning() << text;});
    connect(&m_player, &QMediaPlayer::positionChanged,
            this, &PlayerController::positionChanged);
    connect(&m_player, &QMediaPlayer::durationChanged, this, &PlayerController::durationChanged);

    /* one fixed song untill i create a playlist */
    m_player.setSource(QUrl::fromLocalFile(QDir::homePath() + "/Music/test.mp3"));
}

bool PlayerController::isPlaying() const
{
    return m_player.isPlaying();
}

qint64 PlayerController::position() const
{
    return m_player.position();
}

qint64 PlayerController::duration() const
{
    return m_player.duration();
}

void PlayerController::setPosition(qint64 position)
{
    m_player.setPosition(position);
}

void PlayerController::togglePlay()
{
    if(m_player.isPlaying())
        m_player.pause();
    else
        m_player.play();
}
