#ifndef CLIMATECONTROLLER_H
#define CLIMATECONTROLLER_H

#include <QObject>
#include <QQmlEngine>
#include <QTimer>

class ClimateController : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(double targetTemp READ targetTemp NOTIFY targetTempChanged)
    Q_PROPERTY(double currentTemp READ currentTemp NOTIFY currentTempChanged)
    Q_PROPERTY(double minTemp READ minTemp CONSTANT)
    Q_PROPERTY(double maxTemp READ maxTemp CONSTANT)

public:
    explicit ClimateController(const QString &sensorPath,QObject *parent = nullptr);

    double targetTemp() const { return m_targetTemp; }
    double currentTemp() const { return m_currentTemp; }

    double minTemp() const { return kMinTemp; }
    double maxTemp() const { return kMaxTemp; }

    Q_INVOKABLE void setTarget(double t);


signals:
    void targetTempChanged();
    void currentTempChanged();
private:
    void readSensor();

    static constexpr double kMinTemp = 16.0;
    static constexpr double kMaxTemp = 30.0;
    double m_targetTemp = 24.0;
    double m_currentTemp = 0.0;
    QString m_sensorPath;
    QTimer m_readTimer;
    static constexpr int kReadIntervalMs = 1000;
};

#endif // CLIMATECONTROLLER_H
