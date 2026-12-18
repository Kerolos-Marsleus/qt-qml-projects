#include "securitycontroller.h"

SecurityController::SecurityController(QObject *parent)
    : QObject{parent}
{}

void SecurityController::setDoorLocked(bool locked){
    if(locked == m_doorLocked) return;
    m_doorLocked = locked;
    emit doorLockedChanged();
}