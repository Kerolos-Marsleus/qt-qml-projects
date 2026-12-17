#include "temperaturesimulator.h"
#include <QFile>
#include <QTextStream>
#include <QRandomGenerator>
#include <algorithm>

TemperatureSimulator::TemperatureSimulator(const QString &path,QObject *parent)
    : QObject{parent}
    , m_path{path}
{
    connect(&m_timer, &QTimer::timeout, this, &TemperatureSimulator::tick);
    m_timer.start(kIntervalMs);
    tick();
}

void TemperatureSimulator::tick()
{
    const double gap = m_target - m_temp;
    const double noise = (QRandomGenerator::global()->generateDouble() * 2.0 - 1.0) * kNoise;
    m_temp = std::clamp(m_temp + gap * kApproachRate + noise, kMinTemp, kMaxTemp);

    QFile file(m_path);
    if (!file.open(QIODevice::WriteOnly | QIODevice::Text))
        return;
    QTextStream(&file) << QString::number(m_temp, 'f', 1) << "\n";
}