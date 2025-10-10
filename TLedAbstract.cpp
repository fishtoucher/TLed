#include "TLedAbstract.h"

#include <algorithm>

TLedAbstract::TLedAbstract(QQuickItem *parent)
    : QQuickItem(parent), m_base_color(Qt::red), m_color(Qt::red), m_brightness(0.0), m_radius(12) {

    connect(this, &TLedAbstract::brightnessChanged, [&](){
        setColor(adjustColorBrightness(m_brightness));
    });

    connect(this, &TLedAbstract::baseColorChanged, [&](){
        setColor(adjustColorBrightness(m_brightness));
    });
}

QColor TLedAbstract::getColor() const {
    return m_color;
}

void TLedAbstract::setColor(const QColor &color) {
    if (m_color != color) {
        m_color = color;
        emit colorChanged();
    }
}

QColor TLedAbstract::getBaseColor() const {
    return m_base_color;
}

void TLedAbstract::setBaseColor(const QColor &color) {
    if (m_base_color != color) {
        m_base_color = color;
        emit baseColorChanged();
    }
}

QColor TLedAbstract::getGlowColor() const {
    return m_glow_color;
}

void TLedAbstract::setGlowColor(const QColor &color) {
    if (m_glow_color != color) {
        m_glow_color = color;
        emit glowColorChanged();
    }
}

float TLedAbstract::getBrightness() const {
    return m_brightness;
}

void TLedAbstract::setBrightness(const float brightness) {
    float clamped = std::max(0.0f, std::min(brightness, 1.0f));
    if (m_brightness != clamped) {
        m_brightness = clamped;
        emit brightnessChanged();
    }
}

size_t TLedAbstract::getRadius() const {
    return m_radius;
}

void TLedAbstract::setRadius(const size_t radius) {
    if (m_radius != radius) {
        m_radius = radius;
        emit radiusChanged();
    }
}

QColor TLedAbstract::adjustColorBrightness(float brightness) {
    brightness = std::max(0.0f, std::min(brightness, 1.0f));

    return m_base_color.lighter(100.0f + brightness * 100.0f);
}
