#include "devicemodel.h"
#include <algorithm>

DeviceModel::DeviceModel(QObject *parent)
    : QAbstractListModel{parent}
    ,m_devices{
          {"Main Light", "lightbulb", true,  70, "%"},
          {"Smart TV",   "tv",        true,  -1, ""},
          {"Fan",        "fan",       false, 40, "%"},
          {"Speaker",    "speaker",   true,  35, ""},
          }
{

}

int DeviceModel::rowCount(const QModelIndex &parent) const
{
    if(parent.isValid())
        return 0;
    return m_devices.size();
}

QVariant DeviceModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= m_devices.size())
        return {};                     // invalid row: return "nothing"

    const Device &d = m_devices.at(index.row());
    switch (role) {
    case NameRole:   return d.name;
    case IconRole:   return d.icon;
    case ActiveRole: return d.active;
    case LevelRole:  return d.level;
    case UnitRole:   return d.unit;
    default:         return {};
    }
}


QHash<int, QByteArray> DeviceModel::roleNames() const
{
    return {
        {NameRole,   "name"},
        {IconRole,   "icon"},
        {ActiveRole, "active"},
        {LevelRole,  "level"},
        {UnitRole,   "unit"},
        };
}

int DeviceModel::activeCount() const
{
    return std::count_if(m_devices.cbegin(), m_devices.cend(), [](const Device &d){ return d.active;});
}

void DeviceModel::setActive(int row, bool active)
{
    if(row < 0 || row >= m_devices.size()){
        return;
    }
    if(m_devices[row].active == active)
        return;

    m_devices[row].active = active;

    const QModelIndex idx = index(row);
    emit dataChanged(idx, idx,{ActiveRole});
    emit activeCountChanged();
}

void DeviceModel::setLevel(int row, int level)
{
    if(row < 0 || row >= m_devices.size()){
        return;
    }

    if(m_devices[row].level < 0)
        return;

    level = std::clamp(level, 0, 100);
    if(m_devices[row].level == level)
        return;

    m_devices[row].level = level;
    const QModelIndex idx = index(row);
    emit dataChanged(idx, idx,{LevelRole});
}


















