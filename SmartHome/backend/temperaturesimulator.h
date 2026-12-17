#ifndef TEMPERATURESIMULATOR_H
#define TEMPERATURESIMULATOR_H

#include <QObject>
#include <QTimer>

class TemperatureSimulator : public QObject
{
    Q_OBJECT
public:
    explicit TemperatureSimulator(const QString &path,QObject *parent = nullptr);
    void setTarget(double t) { m_target = t; }
private:
    void tick();

    QTimer m_timer;
    QString m_path;
    double m_target = 24.0;
    static constexpr double kApproachRate = 0.1;
    static constexpr double kNoise = 0.05;
    double m_temp = 25.5;

    static constexpr int kIntervalMs = 2000;
    static constexpr double kMinTemp = 18.0;
    static constexpr double kMaxTemp = 32.0;
signals:
};

#endif // TEMPERATURESIMULATOR_H
