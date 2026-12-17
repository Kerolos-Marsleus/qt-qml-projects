#ifndef HOME_H
#define HOME_H

#include <QObject>
#include <QQmlEngine>
#include "climatecontroller.h"
#include "temperaturesimulator.h"

class Home : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(ClimateController *climate READ climate CONSTANT)
public:
    explicit Home(QObject *parent = nullptr);

    ClimateController* climate() const {return m_climate;}
private:
    ClimateController *m_climate;
    TemperatureSimulator *m_simulator;

};

#endif // HOME_H
