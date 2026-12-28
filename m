Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456285;
	b=p3RnuEN+6xBp5/oQe3W3jTqEAZKSyM+aVj6PYVBfWpL1oBkIjPMT4HqC+BJsc6X5S9F+
	 YqQDGB/uB8jrBVMHeuO06mJzN3BRq7EYbF0+eN2ntKRLI7dk8hlo96VF1ll57TtaC5XOB
	 IcCbzR5YXtdLRHWoECD3Geq7Z8mh9Bv5WO5jraQ1w7cMOVXOKxg+DXotjbYk7svndrmEE
	 AU6tmFJ4Xqc9FyEGS3ZXnfKSXOTI38cFcQ/dM/ogxY6l7F/vHUngKMzfVJm+eZwa12/Q2
	 NYr1NJsx1m1LrYosNAtdn5X3t3iBkVrQl5RH8n+t1rAFVcW0dWT25rVwBJfTW96ug1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456285;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gUxNWtyO8GVKQEmYGOhmpAENs/7gnKrFh7PZSj/Z9UY=;
	b=niR35Fl8n4lMbOZbPE3IP2ZIyasZuc1lvSbz1QmJ11PSUKs3eCDfmeqScOpamoIG51Vd
	 zzH98PnKUi02CQmETG9NvBdGiTR3G17YEbdgpIcd1HfXCMYq8qo0d6dQMVJWBuaCLr+8D
	 POvYoxfk2PgJ0ArGWl0RlmFexIzuXCGeRpfB81ktH+d8PjpnQ2kpxkxDzE0pOMaEjkbkB
	 wwRmd4/BFUYEGmYz9OtvnFv/Ot2etUDeS8s18Gy+KnWi43DxiqxHqsflonneZLs7efnyF
	 aXFRT7+MP2xCNr+N8MtKyhCUrsYFCuM+dTcZCl1PJyYJ9Zpc7vWrkkO5QCFCowI8Fag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=EouQ9BIe;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65DCA606A697;
	Mon, 28 Dec 2026 11:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65DCA606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=EouQ9BIe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=gUxNWtyO8GVKQEmYGOhmpAENs/7gnKrFh7PZSj/Z9UY=; t=1798456283; x=1799665883; 
	b=EouQ9BIepBNMDP9vZMI+wI8Bk004r4rca3M54fj7/Q/FLsOFrBB0yYnMkbQLx/vEAcUmsd5Zgai
	6Nt/4YyROu2rBi98r4G5JtT7DahCWwXL8Nu+DsU3HdcAy4RHrScx02vDYzshdVsPpGzNamTjSV0xm
	5Ml6zcELTfYL9OcZr2wuHmP7UMBHKJ6kCtNsKF31lXcj+twN41+sbN6saufKCPbHCjOy4C9+JjRCy
	wT9hHSS/khjs//0T43DpZ8Uz6IRu1kXbfPvlLbYWkiSYrFBXXaLagqGY7kzG/8hoE+HT91lB3DM3j
	HtkceTNCWN8aElCdzmX2+8I74HJtHXGRcHYQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:09:57 +0100
Subject: [PATCH v2 04/11] drm/bridge: tc358762: Move initialisation to
 pre_enable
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
Message-Id: <20261228-b2-panel-via-bridge-v2-4-d33db8c0c0b5@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3609; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=QtNzF5W5m4bKuFBfxx0ZgvqsyL2m74pgB+KL5hgQ54E=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOc5J53AirnfLNfG2bCWEI5LSC7lGcX+nVrv
 m7xIfBEN7WJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDnAAKCRCEYUX6QCjc
 8fNxD/95HQpS6fTSWchAq28cWFPSJRWnSFi6rqWD8B5gF8h/92RQlC+hbeumOARsJmZbpoNr/zX
 ofhJRaiYMPk6eaQyKa0J4SqPLLoV5GXA7eoExZA4uWswQrJUZQYOl4HRbmlUIf+FyQxA3jube2R
 oQa6n32j1gAYMhsrm53cmPXzCCaOk+YiK4d+wXfujWvsnJCtKEZpt5NSiqwBceFdUFkB9cR7jm8
 V9c9JzTsRtQCbKA4Rr0J9OVDBQj3npXvgxYNx/dUnp/rnHmrBHemSdibBcmqE5A05iKSSrT0e03
 SyRT2Xt3ONL8S8xTQHY8q6yjKua+pcyWdY/+4MjuAmE4BZm1Yg0MxCbPB13Yfyzn1HsqIkJOJNX
 m46yWMtNmU/tK64Z75vo26ct6au43wh61DK9JsPwIerlxPp9EUxgFoZvINIkkL9l+pligj/1t9S
 8X/zS2uyaF2ZkZF+YgEPUKXuJMPKSDPPI8YwVZ7qGulsItHlgJchHw9JdQ7dI5uEl+1X+sVKgon
 JwIX7FbShYYpWkqJYUFENsOcEOjbW9ayRDj78NpuE0avbeVaJsHAZd94ZTZ6A5lD4npjjzKL3WO
 P7LB8Qbmxs4v3+9jf+3Wd/uNmqvXILlzjb41JPcFHFGh/bL/qLbGndnEIXkCC4waaNuy5Af+gNZ
 7Q8nOwo0BG/NHbQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

To allow panels to use SPI already in the prepare function, have things
already setup here, but do not enable output by setting LCDCTRL there yet.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/gpu/drm/bridge/tc358762.c | 51 +++++++++++++++++++++------------------
 1 file changed, 27 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
index 4e9da4bf41d2c..58f798b2bc024 100644
--- a/drivers/gpu/drm/bridge/tc358762.c
+++ b/drivers/gpu/drm/bridge/tc358762.c
@@ -100,6 +100,7 @@ struct tc358762 {
 	struct gpio_desc *reset_gpio;
 	bool pre_enabled;
 	int error;
+	u32 lcdctrl;
 	bool use_vtg;
 };
 
@@ -171,6 +172,11 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 				struct drm_atomic_commit *state)
 {
 	struct tc358762 *ctx = bridge_to_tc358762(bridge);
+	struct drm_connector_state *conn_state;
+	struct drm_bridge_state *bridge_state;
+	struct drm_crtc_state *crtc_state;
+	struct drm_connector *connector;
+	struct drm_display_mode *mode;
 	int ret;
 
 	ret = regulator_enable(ctx->regulator);
@@ -182,21 +188,6 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 		usleep_range(5000, 10000);
 	}
 
-	ctx->pre_enabled = true;
-}
-
-static void tc358762_enable(struct drm_bridge *bridge,
-			    struct drm_atomic_commit *state)
-{
-	struct tc358762 *ctx = bridge_to_tc358762(bridge);
-	struct drm_connector_state *conn_state;
-	struct drm_bridge_state *bridge_state;
-	struct drm_crtc_state *crtc_state;
-	struct drm_connector *connector;
-	struct drm_display_mode *mode;
-	u32 lcdctrl;
-	int ret;
-
 	bridge_state = drm_atomic_get_new_bridge_state(state, bridge);
 
 	connector = drm_atomic_get_new_connector_for_encoder(state, bridge->encoder);
@@ -244,26 +235,23 @@ static void tc358762_enable(struct drm_bridge *bridge,
 		tc358762_write(ctx, LCDC_VFUEN, BIT(0));
 	}
 
-	lcdctrl = FIELD_PREP(LCDCTRL_PXLFORM, LCDCTRL_PXLFORM_RGB888) |
-		  LCDCTRL_DPI_EN;
+	ctx->lcdctrl = FIELD_PREP(LCDCTRL_PXLFORM, LCDCTRL_PXLFORM_RGB888) | LCDCTRL_DPI_EN;
 
 	if (ctx->use_vtg)
-		lcdctrl |= LCDCTRL_VTGEN;
+		ctx->lcdctrl |= LCDCTRL_VTGEN;
 
 	/* Note: DCLK_POL affects pixdata, de and syncs */
 	if (bridge_state->output_bus_cfg.flags & DRM_BUS_FLAG_PIXDATA_DRIVE_POSEDGE)
-		lcdctrl |= LCDCTRL_DCLK_POL;
+		ctx->lcdctrl |= LCDCTRL_DCLK_POL;
 
 	if (mode->flags & DRM_MODE_FLAG_PHSYNC)
-		lcdctrl |= LCDCTRL_HSYNC_POL;
+		ctx->lcdctrl |= LCDCTRL_HSYNC_POL;
 
 	if (mode->flags & DRM_MODE_FLAG_PVSYNC)
-		lcdctrl |= LCDCTRL_VSYNC_POL;
+		ctx->lcdctrl |= LCDCTRL_VSYNC_POL;
 
 	if (bridge_state->output_bus_cfg.flags & DRM_BUS_FLAG_DE_LOW)
-		lcdctrl |= LCDCTRL_DE_POL;
-
-	tc358762_write(ctx, LCDCTRL, lcdctrl);
+		ctx->lcdctrl |= LCDCTRL_DE_POL;
 
 	tc358762_write(ctx, PPI_STARTPPI, PPI_STARTPPI_STARTPPI);
 	tc358762_write(ctx, DSI_STARTDSI, DSI_STARTDSI_STARTDSI);
@@ -273,6 +261,21 @@ static void tc358762_enable(struct drm_bridge *bridge,
 	ret = tc358762_clear_error(ctx);
 	if (ret < 0)
 		dev_err(ctx->dev, "error initializing bridge (%d)\n", ret);
+
+	ctx->pre_enabled = true;
+}
+
+static void tc358762_enable(struct drm_bridge *bridge,
+			    struct drm_atomic_commit *state)
+{
+	struct tc358762 *ctx = bridge_to_tc358762(bridge);
+	int ret;
+
+	tc358762_write(ctx, LCDCTRL, ctx->lcdctrl);
+
+	ret = tc358762_clear_error(ctx);
+	if (ret < 0)
+		dev_err(ctx->dev, "error enabling bridge (%d)\n", ret);
 }
 
 static int tc358762_attach(struct drm_bridge *bridge,

-- 
2.47.3

