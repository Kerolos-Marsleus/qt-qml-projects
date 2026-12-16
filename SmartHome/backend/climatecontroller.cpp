#include "climatecontroller.h"
#include <algorithm>

ClimateController::ClimateController(QObject *parent)
    : QObject{parent}
{}

void ClimateController::setTarget(double t)
{
    const double clamped = std::clamp(t, kMinTemp, kMaxTemp);
    if (clamped == m_targetTemp)
        return;
    m_targetTemp = clamped;
    emit targetTempChanged();
}