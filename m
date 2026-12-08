Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719452;
	b=Ahpt3zsUQ0UGACAzD1pHUafK1DtaWrKizC0oHV6R39Qh1+s3lTiVoRmAU+A3IGBNJYjq
	 gojvDkFdTVWFvy5Nsf+cqfQOJlbZGQwmfUJ6QVh1FWUi4G43MuuRL0YfBjVTVhyCqSFKs
	 9wlmf0bosG5zTo8XIVz0TQHpHecjp8nkAmN9XjszHv2Mj6E5lx0qdHGLGfQd/Af5qeSRW
	 QqDrisGTl4RYrY9ZeMuk8Gsjk4apKwXXND6R4UJMnvbkKJTBvBrj9DkOiyvDNraLdf5EH
	 tHy/2hwMJbBaIK3xjFqWi76Wv8VWj0G2FSe0n8fDVEldY9IW2cWEi+9MBE6eHpY8OTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719452;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=0HY8n/svHJ8uAP1QnxFCJccZ7BXc+FHZaJKMOK7hzHM=;
	b=kXm6vlfeT9mr4IDjaSayz5TS1rDO+Io0yajiQRA/zDor/Bvbash/omeBZocH792uy1ra
	 4XCPjBxFvidZOxRV0B1sSYuYuk6wxCe3GjvUfQJ3Yw49gl0Qav6XFnF7sdRt5gOmpq7yk
	 phVpmbGgFpik9TTvFusfJ1IyYsNpSWsv6XvGIjgIcqvBLfYzu6GJZoUmXxHeeq3XTy11w
	 qopTY5e+j4mIdBCW/nxF75LT+rPv2IlgfnsFXZsiVJB5Nwdinx+C21WKkzPvLl3EDGgDC
	 xZYnFOTOHCmz2kAdEsodVQQwtTlJr7lgSh5TMWl1LWObDiSC1ZRN/zq9mn+drfnGnGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=GSmVEajz;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380D6606A698;
	Tue,  8 Dec 2026 08:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380D6606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=GSmVEajz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=0HY8n/svHJ8uAP1QnxFCJccZ7BXc+FHZaJKMOK7hzHM=; b=GSmVEajz9mtj8qz4M5AKabPadI
	EQloh1DDSNZECEItoJVtwmhnlMKCFu5dFNgpb9WBNB3mHjCn73gLGAq84hJVNvgOQgLbuLqCXyLSp
	nc+b09hVf0v5jwe8fRRpaHYEEYaTUx+xsTEjAtKOk9U+c9Ja0n+JnRFQvdeafaxgaHJd48VyGNa52
	VQwypqJ7YY/i/XlhnVmOLsR4kZCBm5IJUdM0bZvcwic8qwUmsl6hJY72V0guJvh1j3lUvQuQqCdfX
	dEMwAX9/IW3PxAUwIel0wY0VeHrAQkCu8D7qCamF4BkFOtI92KPyWuCUluLyIBocf/zrBK1aSFxsr
	jUqlcrXw==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaqnt-0007Q6-0B;
	Tue, 08 Dec 2026 09:44:05 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaqns-0005V3-1n;
	Tue, 08 Dec 2026 09:44:04 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Stein <alexander.stein@ew.tq-group.com>,
	linux-omap@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux@ew.tq-group.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] ARM: dts: omap: am335x-mba335x: Add LVDS display overlay
Date: Tue,  8 Dec 2026 09:43:49 +0100
Message-ID: <20261208084351.1402365-5-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208084351.1402365-1-alexander.stein@ew.tq-group.com>
References: <20261208084351.1402365-1-alexander.stein@ew.tq-group.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

This adds support for Tianma TM070JVHG33 LVDS display on interface X17/X18
on MBa335x.

Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
 arch/arm/boot/dts/ti/omap/Makefile            |  4 +
 .../omap/am335x-mba335x-lvds-tm070jvhg33.dtso | 89 +++++++++++++++++++
 arch/arm/boot/dts/ti/omap/am335x-mba335x.dts  |  8 ++
 3 files changed, 101 insertions(+)
 create mode 100644 arch/arm/boot/dts/ti/omap/am335x-mba335x-lvds-tm070jvhg33.dtso

diff --git a/arch/arm/boot/dts/ti/omap/Makefile b/arch/arm/boot/dts/ti/omap/Makefile
index 1157eb282b202..60d47b45be8d1 100644
--- a/arch/arm/boot/dts/ti/omap/Makefile
+++ b/arch/arm/boot/dts/ti/omap/Makefile
@@ -85,6 +85,9 @@ am335x-bonegreen-hdmi-00a0-dtbs := am335x-bonegreen-eco.dtb \
 am335x-icev2-prueth-dtbs := am335x-icev2.dtb \
 	am335x-icev2-prueth-overlay.dtbo
 
+am335x-mba335x-lvds-tm070jvhg33-dtbs := am335x-mba335x.dtb \
+	am335x-mba335x-lvds-tm070jvhg33.dtbo
+
 dtb-$(CONFIG_SOC_AM33XX) += \
 	am335x-baltos-ir2110.dtb \
 	am335x-baltos-ir3220.dtb \
@@ -107,6 +110,7 @@ dtb-$(CONFIG_SOC_AM33XX) += \
 	am335x-icev2-prueth.dtb \
 	am335x-lxm.dtb \
 	am335x-mba335x.dtb \
+	am335x-mba335x-lvds-tm070jvhg33.dtb \
 	am335x-moxa-uc-2101.dtb \
 	am335x-moxa-uc-8100-me-t.dtb \
 	am335x-myirtech-myd.dtb \
diff --git a/arch/arm/boot/dts/ti/omap/am335x-mba335x-lvds-tm070jvhg33.dtso b/arch/arm/boot/dts/ti/omap/am335x-mba335x-lvds-tm070jvhg33.dtso
new file mode 100644
index 0000000000000..0ec4e303ec80c
--- /dev/null
+++ b/arch/arm/boot/dts/ti/omap/am335x-mba335x-lvds-tm070jvhg33.dtso
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: GPL-2.0-or-later OR MIT
+/*
+ * Copyright (c) 2026 TQ-Systems GmbH <linux@ew.tq-group.com>, D-82229 Seefeld, Germany.
+ * Author: Alexander Stein
+ *
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+
+&{/} {
+	lvds_encoder: lvds-encoder {
+		compatible = "ti,sn75lvds83", "lvds-encoder";
+		powerdown-gpios = <&expander1 3 GPIO_ACTIVE_LOW>;
+		power-supply = <&vcc3v3>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				lvds_encoder_in: endpoint {
+					remote-endpoint = <&lcdc_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				lvds_encoder_out: endpoint {
+					remote-endpoint = <&panel_in>;
+				};
+			};
+		};
+	};
+
+	panel {
+		compatible = "tianma,tm070jvhg33";
+		backlight = <&backlight>;
+		enable-gpios = <&expander1 1 GPIO_ACTIVE_HIGH>;
+		power-supply = <&vcc5v5>;
+
+		port {
+			panel_in: endpoint {
+				remote-endpoint = <&lvds_encoder_out>;
+			};
+		};
+	};
+};
+
+&backlight {
+	pwms = <&ecap2 0 50000 0>;
+	brightness-levels = <0 4 8 16 32 64 128 255>;
+	default-brightness-level = <7>;
+
+	status = "okay";
+};
+
+/*
+ * See also:
+ * https://git.u-boot-project.org//u-boot/u-boot/-/commit/8c17cbdf8a8023abdd0009af4dc9dbc0541b4a0f
+ */
+&emif {
+	ti,pr-count-cos1 = <0x3d>;
+	ti,pr-count-cos2 = <0x3d>;
+	ti,pr-count-old = <0x3d>;
+};
+
+&epwmss2 {
+	status = "okay";
+};
+
+&ecap2 {
+	status = "okay";
+};
+
+&lcdc {
+	status = "okay";
+
+	port {
+		lcdc_out: endpoint {
+			remote-endpoint = <&lvds_encoder_in>;
+		};
+	};
+};
diff --git a/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts b/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
index c2bf44e4c4a79..768ae9214d491 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
@@ -79,6 +79,14 @@ vcc3v3: regulator-vcc3v3 {
 		regulator-always-on;
 	};
 
+	vcc5v5: regulator-vcc5v0 {
+		compatible = "regulator-fixed";
+		regulator-name = "VCC5V0";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-always-on;
+	};
+
 	sound {
 		compatible = "simple-audio-card";
 		simple-audio-card,name = "tqm-tlv320aic32";
-- 
2.55.0

