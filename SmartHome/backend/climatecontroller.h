#ifndef CLIMATECONTROLLER_H
#define CLIMATECONTROLLER_H

#include <QObject>
#include <QQmlEngine>

class ClimateController : public QObject
{
    Q_OBJECT
    QML_ELEMENT
public:
    explicit ClimateController(QObject *parent = nullptr);

signals:
};

#endif // CLIMATECONTROLLER_H
