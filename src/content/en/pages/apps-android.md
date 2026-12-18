---
title: IVPN for Android - Open-source VPN app for your Android
description: The IVPN app for Android, with AntiTracker, split tunnelling, automatic connection on insecure Wi-Fi, and Multi-hop.
h1: IVPN for Android
subtitle: Supports Android 9+
noticeLabel: "Note:"
notice: IVPN for Android is temporarily unavailable on Google Play. Existing installs keep working. Download the .APK or use Accrescent instead.
url: /en/apps-android/
aliases: ['/apps-android/']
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
    note: 'Note: A vulnerability in Android might cause a DNS leak on all VPN connections, no matter which VPN service you use. Review [issue 1](https://www.ivpn.net/blog/dns-traffic-leak-outside-vpn-tunnel-on-android/) and [issue 2](https://www.ivpn.net/knowledgebase/android/android-vpn-leak-via-quic/) for more information.'
}]
---
## Features

- WireGuard and OpenVPN protocols.
- Quantum-resistant WireGuard connections.
- WireGuard privacy controls - Define automatic key and IP address rotation schedule.
- AntiTracker that blocks ads, adware, malicious websites and data harvesting trackers.
- Ability to define trusted Wi-Fi networks and create rules for automatic VPN connection/disconnection.
- Split tunnel to allow some apps to bypass the VPN.
- Multi-hop VPN routes. Connect through multiple servers in separate jurisdictions for enhanced privacy.
- Custom DNS servers, DoT via Android native Private DNS.
- V2Ray obfuscation to circumvent censorship.
- Mock location for GPS.
- Tapjacking protection.

## Manual configuration

If you prefer not to use the IVPN app please follow the relevant setup guide below.

- [WireGuard](/setup/android-wireguard/)
- [OpenVPN for Android](/setup/android-openvpn-for-android/)  
- [IPSec with IKEv2](/setup/android-ipsec-with-ikev2/)  

## Disclaimer

IVPN for Android is published on Google Play by Privatus GmbH, a company registered in Switzerland. This separation was required as Gibraltar companies cannot publish paid apps in Google's app store.  
Privatus GmbH is 100% owned by Nicholas Pestell, the founder of IVPN. Our [legal guidelines](/en/legal-process-guidelines/) and [privacy guarantees](/en/privacy/) fully apply to any information related to usage of Android app released via Google Play. If you are concerned about this we suggest installing IVPN for Android via Accrescent or direct .apk download.  

