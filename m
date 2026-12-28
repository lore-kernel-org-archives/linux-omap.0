Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456286;
	b=JGfLoF3NldVJF3GLwC9ZrGP3dxl5gC+alN9K2EqNsNyghk3OPIA3Mhl7nwp2dcr+SBOP
	 q+6sM98FIRDwNQg1vZrz303UfOARXN4sEipetdS01BYCYnn69IlQP7edUW5QjvCrV6Cnx
	 nDeQBvLPFGG+Hj49Z9dVw7HC+gye4sp/9vdzLioYBX/i+CIP5TfjtvF9yfygZT0xpHAq5
	 dyHqcX990xGWsGxl2iT44d4wPLgJp2dvGuXmqVneWntZQ9857kxVKz3o9KAs3Tpd6JBde
	 ERqcZtvwZwCDCM6FaiNdEpuWW/CDLJPl5XIvHELbGr04BTnuk/RmDdzhc7w0sSBJtVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456286;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Dwxy1y1pdufBsQmQihJpOxrE2Ae4QrMdnaR3wIconbg=;
	b=A5ENV5Fwa5Xkkfg/W7XDkH8YQb7XO28gbBd8Ibb+ievthlOT94s03uK4fMa/usOGq48y
	 WCCYSjQpLR5FffaSUQcvkEhUvmloDdNQjzNWlGPrEl28Qj0eQgteh+68m9vxszilYw58f
	 Io/ACjVMKL8zL9txcDNQuv9jajLUYsBkfD44ZW2QcW9thg2bm1dnW6f1Omg8bPRuCFnBC
	 1VMg9YYiY6QWEjdItbUKgUFbk2N1IL1WMtI19pxVt4VJt7dtknOmXi1BtmAQ8ISmPxidk
	 /ltVrlO+hqWo5AjvqaI3iOpks2O+7UZq+uW07mcES5+l7EAnJ/9K4hR8JcX3rDhrW3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=NcQa3BJG;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB4E606A6AC;
	Mon, 28 Dec 2026 11:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DB4E606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=NcQa3BJG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=Dwxy1y1pdufBsQmQihJpOxrE2Ae4QrMdnaR3wIconbg=; t=1798456284; x=1799665884; 
	b=NcQa3BJGiwhFeNlosABYanhJu8Fzbc7h7cZMaTM0+KhWe0LGMYBxU0nd4GfJMNtTO6QkKk9hFF3
	iIaQWqGTmu2pA/18hBBsJ4YMet+DEtVjKqXktmmwy9Sz6CUG49EbZCg2fczxU1zq2p9qDYW1ud5ET
	lL9s2BQZbtosP3RWnAlWjMiTrEXpkIr2dcjMPGXi60qKUEI+bL8J7JZvsJnB4ub5amynNzQ6Bm+r6
	B3UPEqJ6rsxInqmXnBoUW60sUyFKXLeUR+x82Ik02IsvDRfwy8axd57aLJHRQWuKvjManEIIoeOaG
	DjlscaXWc5W47qCw3QSfIUqrMcRctlaz26Nw==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:09:56 +0100
Subject: [PATCH v2 03/11] dt-bindings: display: bridge: tc358762: Add some
 missing properties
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
Message-Id: <20261228-b2-panel-via-bridge-v2-3-d33db8c0c0b5@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1421; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=mm6WGzBpPoCq7wnyizhPhjOayg3LIjayUUIewPLW5nc=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOYU9vzakc0ATxodmoKqYyspSSXzRmviPdot
 LuPgYWzz8eJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDmAAKCRCEYUX6QCjc
 8WlSD/900IzWyuP+d1A55CxxhJRFE9WhGrmp1bnBEHpd7EZ6VUf6d8W3MYdcfYMmj5V03Ch6010
 Fl2+ScA4WhC/Cjf/FpwTqny8ZeJ0FKnELim/xzfKFX25S+uTchJbBLRbN1/3ahvk/iiVCxMm3qs
 nadK/8xEzWpqqsMX1xhRm4QTzinaOGrGGmSkYfmU/WzI9f2hPkSZeNC6nWHUFrBBayjyQwnfk5d
 3CUNJk01eVOOvPBde7TJx2AqWdqaTQjTne/VU5stkwUkvLPTol/6Z0fSc8BdyVvYt1rLafD2YDM
 LEOHe2O5mLnoun6aUyNziNBDFwR/VK+lz8O94TcjTyPamSR7FD4mvN+aOvurGU6iG44Vk32cyHr
 dZc6V8JTYPhAK6lGJKz6N2UzwCxr1x5S6cZQHG0ByCVfAA5eWRZPe9Jop9VL27KVt1/YIK51b1m
 ZQR5CByROw+3WTlUqbJP38M8QSyOgnZ8znQigRZeT+IG0N3cMsNEglI5FBXFO5ribq9AcuG9jAK
 HckKW5Ro1BfYjMrUqy6X3vkJgUShJM2NHU1Ge1vT61zhT4qWNG+qxMujYXsc0PufXcQm/YhGJ2v
 P1ccQW4dKc9fc4eMEjrIQWZevSNAUlIssRXgqb7pxhaqh/eFnDeeaqy+UnrRh+XHB/a/vl+1UUi
 X729yjNBwLqx85g==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

The TC358762 can act as an SPI master with two CS for controlling DPI
slave devices. Add a spi subnode for that.
Add a property to describe number of DSI data lanes. If two lanes
are used, an external clock is required.

There is the LPTXTIMECNT register which needs to be set to a non-standard
value on Epson Moverio BT-200, add a property for it. I know nothing about
it besides the required value.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 .../bindings/display/bridge/toshiba,tc358762.yaml        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.yaml b/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.yaml
index 6c1de0b217228..56a54aca00f42 100644
--- a/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.yaml
+++ b/Documentation/devicetree/bindings/display/bridge/toshiba,tc358762.yaml
@@ -44,6 +44,22 @@ properties:
     required:
       - port@1
 
+  spi:
+    $ref: /schemas/spi/spi-controller.yaml#
+    unevaluatedProperties: false
+
+  dsi-lanes:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [1, 2]
+
+  toshiba,lptxtimecnt:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description:
+      Register value for LPTXTIMECNT
+
+  clocks:
+    maxItems: 1
+
 required:
   - compatible
   - reg

-- 
2.47.3

