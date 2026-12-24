#ifndef HOME_H
#define HOME_H

#include <QObject>
#include <QQmlEngine>
#include "climatecontroller.h"
#include "temperaturesimulator.h"
#include "securitycontroller.h"
#include "energycontroller.h"
#include "devicemodel.h"
class Home : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(ClimateController *climate READ climate CONSTANT)
    Q_PROPERTY(SecurityController *security READ security CONSTANT)
    Q_PROPERTY(EnergyController *energy READ energy CONSTANT)
    Q_PROPERTY(DeviceModel *devices READ devices CONSTANT)
public:
    explicit Home(QObject *parent = nullptr);

    ClimateController* climate() const {return m_climate;}
    SecurityController* security() const {return m_security;}
    EnergyController* energy() const {return m_energy;}
    DeviceModel *devices() const {return m_devices;}
private:
    ClimateController *m_climate;
    TemperatureSimulator *m_simulator;
    SecurityController *m_security;
    EnergyController *m_energy;
    DeviceModel *m_devices;

};

#endif // HOME_H
