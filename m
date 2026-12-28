Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456283;
	b=hcyQAm1yIaLUfOyx54wZ5d6jeMbn7qQjWB796XfwS7CK/Rd85BFP8PTZ705kZ5HfQBkr
	 /cFRiIaooNy3b3KsgGRACHkkX4lpm0TbamcQWu7B97nBp2E8iD3HPbrAGccM8xYsrtcSR
	 MuPk3ZG4KMzaqYLRJrX64Zi6mx+j5DTKOOBPLkOqLKfC3TvWqH098HORH3lvG0JUPf7wt
	 hzMnEMh+BS9VridGxGAwnBarXZCeetUcfWU8jqYraw/AhOFBJyU7gGWrQBKFNg/6mY+JC
	 wUz1O/h5n95/zoCgSgGBRDDrasXXxz48Yl1jvbQ1yISqTASo6LzkDVKzQODA3eorQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456283;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NERoXMchpKeoyfmJ5mScbKaltYz87jKcGKI31g7dgj4=;
	b=1ixl7y3Q0ZEVPMzqA/5WCacU4zNEyZF2VEyJmGjxQnkPu28iTkLtwyuveRxzAmopsXUC
	 HZAGX12V038T8LDzZnJfghRDwqaYnvw84a+DAp4t7NHKMOUAZ5RNHMZLmetoOdyM3kJdN
	 syD1jLbs+kTkqBtFOXXtfTHYif0r/LwvbXPtNO8O5VinfHMnXD2eWnLvNm1X/M94JXXn0
	 J735v+lkf9WgZE2Vpn9FW4hbfwzYnPFjM1EpdFI4tWpNJ0YypuWOn2UYPVvdTY5cVsSY9
	 iLQ32yseAcQTyvnJNh793i1euzZYrSpR+aexAywP9FcIxK227vLGmj4Bxqq4qRf6JdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=fR6e7388;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25558606A698;
	Mon, 28 Dec 2026 11:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25558606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=fR6e7388
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=NERoXMchpKeoyfmJ5mScbKaltYz87jKcGKI31g7dgj4=; t=1798456281; x=1799665881; 
	b=fR6e7388BJOK8G4QToYwh+4iyUdFu+fKB/QxXNDNTrRxbDiCtVJnjIs1klkPNROEStrRGewO7+m
	X0bQ0wk9JRl8wRDz/RKqILDX5zDwVMF2zJGammSX0eYyOQIxF9REI5J5Wg1aJnvqKseq1vfr+m2wh
	oiiyurVqbyWzg7luDjHA2TdonM3p2LpWwwm13sicGWqjtM+5gyhul+sUjogOGfOk4BZEhmskgRrnd
	psf0I79MlY97zqcc6M2UVQVWN+ZPlTuYlklYHthBGpKLMSisLIBG4PXyTuzpTaEdAoXAT6V74h2lb
	oAbovbCiONike/TQad0Aaw1pULnkP2Aqquaw==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:09:54 +0100
Subject: [PATCH v2 01/11] dt-bindings: display: panel: Add panel for Epson
 Moverio BT-200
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
Message-Id: <20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1789; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=s4GmiYw1CIBjYPKbhAiBryIM3tRNuADZgfsCtB2wvyw=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkORvlAx2Ql4rAPPHfB7Py0/t9lkScNMLAql6
 Si+nZ/t9a6JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDkQAKCRCEYUX6QCjc
 8SwMD/0Ro1dz/OlUOWP4684CjEry0yjI5sa8B0PPKIu9W+rC9KUAcIachMk6kbkVqFUam/UDo3J
 5d8qWVf9YzUoO780V4PasM3tFi9Hn6A4B2qiqXvFoiQ6FP8jzALYAGIzkuyoqpBUQlKt5GPJ8oa
 rg1K/UMq+uAp/AmErdeNAkouRmSS+akCQhVLkjbLzlE6Coe+LHmUeqRgeYFK0qL3TYHxeWbLFhH
 O1O4K5ZBbPXvouDrRq8bGkM9M03uue04WoPXlXPDvrRSWBCBgRS1AKQkzntHnys71/qob5CaHuQ
 1fdmGrpCqT7RBpClBr++HPLnVN/lkpUKF9Lr9oxlGdXkCMZx9OCJxAjzU5HwtKN4Ozkx257XBw0
 rBJpixcdSP6wFC+7h/I30Bl+SkgPdZb22VPRTyYnUE4KIY4cKZgPaj+raqNK/WmatPt4WDsfhni
 gYWTLn+Y7GRvJRisdgq+AFLNJJUF2yC0Bu3n2T7gdU4atqeTri3xzO2JswthicXU3onuMoE1i33
 D2Yo0YPXU55oxIShepuNlMUlKzfGA512a2NMW1K4VUUHDwqGwepXcEl2WzjqevaTR0uWoa6C5w4
 t1xWyJRYn/QPThZ5QxvkHFF6aLsEfaiGxpUN+cs+BTH4Y5WVvENFMmI1U5ATF6bJBnrhgl2IG5S
 0igJBxQJtrIyg6A==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

The Epson Moverio BT200 has two DPI panels with SPI control
input in its glasses. The chip is unknown and not feasible to
non-destructively find out more, so just add a more generic
compatible.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../bindings/display/panel/epson,panel-bt200.yaml  | 52 ++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/epson,panel-bt200.yaml b/Documentation/devicetree/bindings/display/panel/epson,panel-bt200.yaml
new file mode 100644
index 0000000000000..18d85001f8d55
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/epson,panel-bt200.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/epson,panel-bt200.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Panels of the Epson Moverio BT-200 head unit
+
+maintainers:
+  - Andreas Kemnade <andreas@kemnade.info>
+
+allOf:
+  - $ref: panel-common.yaml#
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+properties:
+  compatible:
+    const: epson,panel-bt200
+
+  reg:
+    const: 0
+
+  nvmem-cells:
+    items:
+      - description: calibrated display init data
+
+required:
+  - compatible
+  - port
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel: panel@0 {
+            compatible = "epson,panel-bt200";
+            reg = <0>;
+
+            port {
+                lcd_in: endpoint {
+                    remote-endpoint = <&dpi_out>;
+                };
+            };
+        };
+    };
+
+...

-- 
2.47.3

