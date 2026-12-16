#include "home.h"

Home::Home(QObject *parent)
    : QObject{parent}
    , m_climate{new ClimateController(this)}
{}
