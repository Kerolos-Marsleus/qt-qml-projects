#include "energycontroller.h"

EnergyController::EnergyController(QObject *parent)
    : QObject{parent}
{}

QList<double> EnergyController::week() const
{
    return m_week;
}

QStringList EnergyController::days() const
{
    return {"Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"};
}

int EnergyController::todayIndex() const
{
    return QDate::currentDate().dayOfWeek()-1;
}

double EnergyController::today() const
{
    return m_week.at(todayIndex());
}

double EnergyController::changePercent() const
{
    const int yesterdayIndex = (todayIndex() + 6) % 7;
    const double yesterday = m_week.at(yesterdayIndex);
    if(yesterday == 0.0){
        return 0.0;
    }
    return ((today() - yesterday) / yesterday) * 100.0;
}
