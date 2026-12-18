#ifndef SECURITYCONTROLLER_H
#define SECURITYCONTROLLER_H

#include <QObject>
#include <QQmlEngine>

class SecurityController : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Created by Home")
    
    Q_PROPERTY(bool doorLocked READ doorLocked NOTIFY doorLockedChanged FINAL)
    Q_PROPERTY(bool armed READ armed NOTIFY doorLockedChanged FINAL)
public:
    explicit SecurityController(QObject *parent = nullptr);

    bool doorLocked() const { return m_doorLocked; }
    bool armed() const { return m_doorLocked; }
    
    Q_INVOKABLE void setDoorLocked(bool locked);
signals:
    void doorLockedChanged();
private:
    bool m_doorLocked = true;
};

#endif // SECURITYCONTROLLER_H
