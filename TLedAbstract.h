#pragma once

#include <QQuickItem>
#include <QColor>

class TLedAbstract : public QQuickItem {
    Q_OBJECT
    Q_PROPERTY(QColor color READ getColor WRITE setColor NOTIFY colorChanged)
    Q_PROPERTY(float brightness READ getBrightness WRITE setBrightness NOTIFY brightnessChanged)
    Q_PROPERTY(size_t radius READ getRadius WRITE setRadius NOTIFY radiusChanged)
    QML_ELEMENT

signals:
    void colorChanged();
    void brightnessChanged();
    void radiusChanged();

public:
    TLedAbstract(QQuickItem *parent = nullptr);

    QColor getColor() const;
    void setColor(const QColor &color);

    float getBrightness() const;
    void setBrightness(const float brightness);

    size_t getRadius() const;
    void setRadius(const size_t radius);

    Q_INVOKABLE QColor adjustColorBrightness(float brightness);

private:
    QColor m_color;
    float m_brightness;
    size_t m_radius;
};

