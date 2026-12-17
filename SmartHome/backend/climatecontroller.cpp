#include "climatecontroller.h"
#include <algorithm>
#include <QFile>
#include <QTextStream>

ClimateController::ClimateController(const QString &sensorPath,QObject *parent)
    : QObject{parent}
    , m_sensorPath{sensorPath}
{
    connect(&m_readTimer, &QTimer::timeout, this, &ClimateController::readSensor);
    m_readTimer.start(kReadIntervalMs);
    readSensor();
}

void ClimateController::setTarget(double t)
{
    const double clamped = std::clamp(t, kMinTemp, kMaxTemp);
    if (clamped == m_targetTemp)
        return;
    m_targetTemp = clamped;
    emit targetTempChanged();
}

void ClimateController::readSensor()
{
    QFile file(m_sensorPath);
    if (!file.open(QIODevice::ReadOnly | QIODevice::Text))
        return;

    const QString line = QTextStream(&file).readLine().trimmed();
    bool ok = false;
    const double t = line.toDouble(&ok);
    if (!ok || t == m_currentTemp)
        return;

    m_currentTemp = t;
    emit currentTempChanged();
}