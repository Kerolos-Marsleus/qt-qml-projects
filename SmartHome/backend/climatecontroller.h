#ifndef CLIMATECONTROLLER_H
#define CLIMATECONTROLLER_H

#include <QObject>
#include <QQmlEngine>

class ClimateController : public QObject
{
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(double targetTemp READ targetTemp NOTIFY targetTempChanged)
    Q_PROPERTY(double minTemp READ minTemp CONSTANT)
    Q_PROPERTY(double maxTemp READ maxTemp CONSTANT)
public:
    explicit ClimateController(QObject *parent = nullptr);

    double targetTemp() const { return m_targetTemp; }
    double minTemp() const { return kMinTemp; }
    double maxTemp() const { return kMaxTemp; }

    Q_INVOKABLE void setTarget(double t);


signals:
    void targetTempChanged();
private:
    static constexpr double kMinTemp = 16.0;
    static constexpr double kMaxTemp = 30.0;
    double m_targetTemp = 24.0;
};

#endif // CLIMATECONTROLLER_H
