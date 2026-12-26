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
    connect(&m_player, &QMediaPlayer::durationChanged,
            this, &PlayerController::durationChanged);
    connect(&m_output, &QAudioOutput::volumeChanged,
            this, &PlayerController::volumeChanged);
    connect(&m_output, &QAudioOutput::mutedChanged,
            this, &PlayerController::mutedChanged);
    connect(&m_player, &QMediaPlayer::sourceChanged,
            this, &PlayerController::sourceChanged);
    connect(&m_player, &QMediaPlayer::mediaStatusChanged, this,
            [this](QMediaPlayer::MediaStatus status) {
                if (status == QMediaPlayer::EndOfMedia)
                    emit finished();
            }, Qt::QueuedConnection);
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

float PlayerController::volume() const {
    return m_output.volume();
}
void PlayerController::setVolume(float volume) {
    m_output.setVolume(volume);
}
bool PlayerController::isMuted() const {
    return m_output.isMuted();
}
void PlayerController::setMuted(bool muted) {
    m_output.setMuted(muted);
}

QUrl PlayerController::source() const
{
    return m_player.source();
}

void PlayerController::setSource(const QUrl &source)
{
    if(m_player.source() == source)
        return;

    const bool wasPlaying = m_player.isPlaying();
    m_player.setSource(source);
    if(wasPlaying)
        m_player.play();
}


void PlayerController::play()
{
    m_player.play();
}