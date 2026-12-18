---
title: IVPN para Android - Aplicación VPN de código abierto para Android
description: La aplicación IVPN para Android te ofrece una protección integral contra filtraciones de privacidad con el firewall IVPN, conexión automática en redes de Wi-Fi inseguras y Multi-hop.
h1: IVPN para Android
subtitle: Compatible con Android 9+
noticeLabel: "Nota:"
notice: IVPN para Android no está disponible temporalmente en Google Play. Las instalaciones existentes siguen funcionando. Descarga el .APK o usa Accrescent en su lugar.
url: /es/apps-android/
platform: android
layout: apps
image: apps/android-app
releases: [{
    cta: Download,
    downloads: [
        {
            cta: .APK file,
            url: https://www.ivpn.net/releases/android/IVPNv2.13.3site.apk
        },
        # {
        #     cta: Google Play,
        #     url: "https://play.google.com/store/apps/details?id=net.ivpn.client"
        # },
        {
            cta: Accrescent,
            url: https://accrescent.app/app/net.ivpn.client
        },
        {
            cta: F-Droid,
            url: https://f-droid.org/en/packages/net.ivpn.client/
        },
    ],
    github: https://github.com/ivpn/android-app,
    changelog: https://github.com/ivpn/android-app/blob/main/CHANGELOG.md,
    checksum: [
        {
            title: .apk SHA256,
            value: 8fb382f2254e0912b44a814643064c1834ed61fc244525bde528e97e91b3acb2
        },
        {
            title: .apk sign cert SHA256,
            value: becd2e0ef458f4ad23cd9160e463cb9bf5940814d5eb30e1cb5924deb909d69f
        },
        {
            title: .apk sign cert SHA256 (v2.13.1 and older),
            value: 88a6b40fc97fdc842f231f50eb12de116f5b759e3c5b38aaccaf6a7b393c85bb
        }
    ],
    note: 'Nota: Una vulnerabilidad en Android podría provocar una fuga de DNS en todas las conexiones VPN, sin importar qué servicio VPN utilices. Revisa [nuestra publicación de blog](https://www.ivpn.net/blog/dns-traffic-leak-outside-vpn-tunnel-on-android/) para obtener más información.'
}]
---
## Funciones

- Protocolos WireGuard y OpenVPN.
- Controles de privacidad de WireGuard - Define un programa de rotación automática de claves y direcciones IP.
- AntiTracker que bloquea anuncios, adware, páginas web maliciosos y rastreadores de recopilación de datos.
- Capacidad para definir redes Wi-Fi de confianza y crear reglas para la conexión/desconexión automática de VPN.
- Tunelización dividida para permitir que algunas aplicaciones omitan la VPN.
- Rutas VPN de Multi-hop. Conéctate a través de múltiples servidores en jurisdicciones diferentes para mejorar la privacidad.
- Servidores DNS personalizados, DoT a través de DNS privado nativo de Android.
- Ubicación simulada para GPS.
- Protección contra Tapjacking.

## Configuración manual

Si prefiere no utilizar la aplicación IVPN, sigue la guía de configuración correspondiente a continuación.

- [WireGuard](/setup/android-wireguard/)
- [OpenVPN for Android](/setup/android-openvpn-for-android/)  
- [IPSec con IKEv2](/setup/android-ipsec-with-ikev2/)
