#include "home.h"
namespace {
const QString kSensorPath = QStringLiteral("/tmp/smarthome_temp.txt");
}

Home::Home(QObject *parent)
    : QObject{parent}
    , m_climate{new ClimateController(kSensorPath, this)}
    , m_simulator{new TemperatureSimulator(kSensorPath, this)}
    , m_security{new SecurityController(this)}
    , m_energy{new EnergyController(this)}
    , m_devices{new DeviceModel(this)}
{
    m_simulator->setTarget(m_climate->targetTemp());

    connect(m_climate, &ClimateController::targetTempChanged, this, [this]() {
        m_simulator->setTarget(m_climate->targetTemp());
    });
}