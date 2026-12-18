#ifndef ENERGYCONTROLLER_H
#define ENERGYCONTROLLER_H

#include <QObject>
#include <QQmlEngine>
#include <QList>
#include <QStringList>
#include <QDate>

class EnergyController : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Created by home")

    Q_PROPERTY(QList<double> week READ week NOTIFY changed)
    Q_PROPERTY(QStringList days READ days CONSTANT)
    Q_PROPERTY(int todayIndex READ todayIndex NOTIFY changed)
    Q_PROPERTY(double today READ today NOTIFY changed)
    Q_PROPERTY(double changePercent READ changePercent NOTIFY changed)

public:
    explicit EnergyController(QObject *parent = nullptr);

    QList<double> week() const;
    QStringList days() const;
    int todayIndex() const;
    double today() const;
    double changePercent() const;
signals:
    void changed();

private:
    QList<double> m_week{6.8, 5.1, 8.4, 11.6, 10.2, 13.0, 14.2};
};

#endif // ENERGYCONTROLLER_H
