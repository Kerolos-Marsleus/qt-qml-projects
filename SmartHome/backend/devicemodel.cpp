#include "devicemodel.h"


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