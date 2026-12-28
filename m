Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457041;
	b=zGstkhdCaccDemhoVKVzmn2srj7sXRLA68vNwazs2jJfuU8/1V+G70wwCAWB2lL+H/GL
	 aDvLDmPaiqsGbRFnJ8+XvvwCdqkI0KxPyZOEC2PV0VUyJ52nKkuFWlI88ko161bvDs0pP
	 QIlyjdr0BAqmqAvOzhgMSyjKn04RLg1QUDPje/SWnwkBQ+1uDdIgW+aegMx26JAV9/5EN
	 sl8jUXPBjRFRybs/ERz5okx36UeWjikRGV6twMuywZ8T5b10s7OSXrO5lk5p5EYqLw7ye
	 Lps4Lt3yFCM25ZcR0exlPrWZ/gnSd8VyNu2lyCUTNXSE9aYZHXLk/dzS9l3BBmdWjZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457041;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3DMCNGi85GfC6m8hSkK/F3Qt+DNiJocemIhN+XRWY/k=;
	b=F+rvi6DQw3FJ2czY7jNa3ixcQVh23PPEy554faNGVQvgyu4Yv+SNf4we9R6VWvJfmc7i
	 xA+UEwQU1f/ilMWXmph7r5kpRwPbfeBOMzK0t9/aev7yUpoV0/aFzZ0qcxzfvvb52DBR1
	 qHJE2oGVwtetG1uXbvenai2hkhDm54QYP52mhbgqtxpj3Z8B+Wx3xQWiIDY+qmGhHkwU1
	 Kke1VqGgveNJCd0kSC+MXJqg21g5UtrNCvVVQeZt/l+NrElAP0unfSu0vm7VP2R3GZn+X
	 y2cjp0mse9sTQXdxPnmk0naomyddYzzfnINe1DaJZpT1W38ueAUfLDGT3wvd1jLk91g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b="ZSXDH7b/";
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF58D606A68B;
	Mon, 28 Dec 2026 11:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF58D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=ZSXDH7b/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=3DMCNGi85GfC6m8hSkK/F3Qt+DNiJocemIhN+XRWY/k=; t=1798457040; x=1799666640; 
	b=ZSXDH7b/U+IxXzRDnZBFN4DGwVJp4YuelO+GwcVId2MsBgT2DnbQMwe4oX7uDC82yr9NLQnQE/r
	+K01hGBb1Rw7xSCY8eXJZ4fFzlakY3hI4ZkatIlN9PjsdBE1R8OkLQ/MPKReTqabK4Lamv3SkRNC4
	KzVINrulJJKLL4jZJuKZPAzpgmT5rK5OCqBclUbEg5VBk6gPERT3pVpcOY3s/rNi5F0Zyx0HL+4KL
	9yW2JQ7hu8oORaniXkSu9wQfwAdoYlJ7vaUZ4Aa9wNU4kwOUj9IlMLawLaDkWM4UvHl0ORMlz0dbW
	ai1zJwcHoSv0b9Guq8UYDoRl9wdQQk7JB1rg==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:10:03 +0100
Subject: [PATCH v2 10/11] ARM: dts: ti/omap: embt2: add eeprom
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b2-panel-via-bridge-v2-10-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
In-Reply-To: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1587; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=OFlXUWqyl8HmlJey5TRT9+HLZu48PAZ4eVLwJrX3Hi8=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOwFSftUxGjlRlESJ/WnZwwLP9jz+vcuf7tW
 b3QwA9/MWeJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDsAAKCRCEYUX6QCjc
 8V+zD/9ENL7x/rj7PsMbaDAUuaVf29nKgj3NpUh0a0DP6nGm93vWa0vE/W1MhxRVwA1xxqd8VDj
 7tZgnGXrbFPN/NKp+zzt17cbqzQFLQkZXAIdtTLGvqjHcqV774GafUuZ9M3Wik1YcZTr/3PDL51
 EBOQK0KWK9NxvYeRKG2458mike6AHgD5AjH+/FxhGeLM8f5ZwxizlrDHnqdRneN4nxUPBDDcQts
 OyHlXv0AQ1wontxuha12WG/q5iHb+FUJThnQYOz+t2/CXGECg6DEmvwY9WMDoz4EuxKvAkgZ2+Q
 VRuR26LzlRPumUjyhbzKKCBbvKnIbAx6P9X67jQnM4u1VLN5r6Nh+uuvO54NEzZmgEHikXGmY/B
 LSr6D92Ud9GUGfz0U716OXYsjDx0ygxA0zbd9M2wjT2s9OHPZMxEv5JCHqHZFF6BMyuOxxfYDUC
 LABu7vRiExbGX6tTqz+jvyZmy3KF+f0Y0CLdES1xtdTDzC+1V9FYIe/tUVBD2s8RUK/8R3Fjj7M
 WEICa7JCDKZYqhJXur+YqglOZhl7hNBAqaGcz+mjgJl6tSiuQBpsIv9WCsHE5yKWArTyAFLS52P
 OikEhO+xAvMlZVlEvVSnZZ7dizasptshGB1GZYPEW8YG02AuZAWCLH5c+TBW8g3IcSKB4qHvugZ
 QzKsvZe3eo/8rFg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

The head unit has an EEPROM with serial and display init values. So add it.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts | 34 ++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
index d51913620f06b..8137792dfdf41 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
+++ b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
@@ -330,7 +330,6 @@ &twl_usb_comparator {
 	usb-supply = <&ldousb>;
 };
 
-
 &i2c2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&i2c2_pins>;
@@ -350,6 +349,39 @@ gpio_head: gpio@20 {
 	 * and <&gpio_head 5> low
 	 */
 
+	eeprom@50 {
+		/*
+		 * According to vendor sources, it seems to be a br24t08,
+		 * but according to address usage there is something more
+		 * or bigger, so there is some incertainity here, just
+		 * stick to the nearest defined compatible.
+		 */
+		compatible = "atmel,24c08";
+		reg = <0x50>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		read-only;
+
+		nvmem-layout {
+			compatible = "fixed-layout";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			panel_left_config: config@0 {
+				reg = <0x0 0x100>;
+			};
+
+			panel_right_config: config@100 {
+				reg = <0x100 0x100>;
+			};
+
+			serial-number@204 {
+				reg = <0x203 0xb>;
+			};
+		};
+
+	};
+
 	/* at head/glasses */
 	mpu9150h: imu@68 {
 		compatible = "invensense,mpu9150";

-- 
2.47.3

