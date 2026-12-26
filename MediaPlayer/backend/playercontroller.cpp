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

    /* one fixed song untill i create a playlist */
    m_player.setSource(QUrl::fromLocalFile(QDir::homePath() + "/Music/test.mp3"));
}

bool PlayerController::isPlaying() const
{
    return m_player.isPlaying();
}

void PlayerController::togglePlay()
{
    if(m_player.isPlaying())
        m_player.pause();
    else
        m_player.play();
}
