#ifndef DEVICEMODEL_H
#define DEVICEMODEL_H
#include <QAbstractListModel>
#include <QQmlEngine>

class DeviceModel : public QAbstractListModel
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Created by Home")
public:
    enum Role{
        NameRole = Qt::UserRole +1,
        IconRole,
        ActiveRole,
        LevelRole,
        UnitRole
    };

    explicit DeviceModel(QObject *parent = nullptr);
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role) const override;
    QHash<int, QByteArray> roleNames() const override;

private:
    struct Device{
        QString name;
        QString icon;
        bool active;
        int level;
        QString unit;
    };
    QList<Device> m_devices;
};

#endif // DEVICEMODEL_H
