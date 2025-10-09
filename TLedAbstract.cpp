#include "TLedAbstract.h"

#include <algorithm>

TLedAbstract::TLedAbstract(QQuickItem *parent)
    : QQuickItem(parent), m_color(Qt::red), m_brightness(0.5), m_radius(12) {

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

    return m_color.lighter(100.0f * brightness + 50.0f);
}
