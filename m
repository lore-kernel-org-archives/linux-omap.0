Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456288;
	b=oaDec30qWPKHyIdKOo8nCRXwKGbW6t26L65iZQV4Q2OCff2MTEsDSM4MszLC8s1rNAOo
	 xUw2zRqQogKRm4ErOxY0kVgWPiA4kgu1SGw9EAUOrH9NAerf9oQEVEggnsvMq0whjxwS9
	 tXvgjVUJ1NmfJrJmHfIWJEB2FdR1ZZZYrAnvauuV6L33SfsPw4lFU2Jqpitipri2uXUKO
	 BHgqSJgyiny/Nc38pJBs1laR01InESm6KBsASk9oAkIPAJ0qTHL1JiIsthHablxFwQMq4
	 Trbdoh3mJfDD3NW579d6E5cXcwRnSMuEBIwalcgEcV5EfVz103UqiEQojJmt6Q58H/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456288;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jHl4v2bxCnlAEqqjtUiqpr3CSTZ6j0R7tsCYtFzujrI=;
	b=zqRQhMpiHjgpUdJrhMoLdT+vN71iJFAn2tjTzm/D9IQNkurlyl30BLKWw3rspLjENibV
	 vtDXs+Epd9U5X2v3lrVTRp49/Qlo5NHvJRMWusNQZPvM9/vrZDXp0RY2YR/ImYVF56lgL
	 U9djKudH+9WA1EM8cv/9itIlyryFR06hGZCtag0f7cms6bUrBqG6s08nYhqMbkw7usGYh
	 +xrLu6xjn/KKekTWILgZPbGEqviKnMo5PBrLFTfCkcSava8vYIL5K8mOQjHRwMxbGVf6Q
	 FNFbNU5wu4IfhcI/76b7QDtsmu3ylHtZ5l33hAv+YI1IoefEBaebg84OftY0o2/UuWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=UEgYuBzi;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3610760A2615;
	Mon, 28 Dec 2026 11:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3610760A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=UEgYuBzi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=jHl4v2bxCnlAEqqjtUiqpr3CSTZ6j0R7tsCYtFzujrI=; t=1798456286; x=1799665886; 
	b=UEgYuBzixnYjtSDj/udrniMpagrx6kKbdY9sC9poljcFCVWdXccGq4SdpmwrYTITGwnUQvUlOdf
	Ph7WUlyGKCOqsN6OUBCN5kmzdgkzey+/Dd82VYTw941KLIs7rl0+d8w0rPrtXzLzbmh32iC2VZBl6
	dT5ah7NDX11/JQoAamuIdHb/rg18nHsdl9nsYycoGZURFRsuqZhf8BfJ55UEPlYeFOccRjsbr9x7K
	JTCY3hzvAyPMiRauPXND2fGyine379SuMhatIp8aXGBUMEZ0IYpe3Zg5QxGepHKJBcC6NAv8f/NMf
	+j8CU8AVRRTPCqTlQiYLH68EwI/OdM5DFhuw==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:10:01 +0100
Subject: [PATCH v2 08/11] drm/bridge: tc358762: Basic support for 2 lanes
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
Message-Id: <20261228-b2-panel-via-bridge-v2-8-d33db8c0c0b5@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8609; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=q+7rN/03JzBb1wSW3uA8yuWN9dwHcUdSJKES7ypNFeo=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOpQycjdfqDxt9DGwYb34EVGQ5UfwiJxsz/F
 /hhLZ+Hv9eJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDqQAKCRCEYUX6QCjc
 8ScuD/461r1+Zl3HPWdVbu31gn4fddQOpnloA+8np4yuMtGfLwT3SJ11rHAPkT+46mvBsz6usov
 rKeMzZZ0kOXS3EZYDBA1BZvn1IWYm2Rd6SoXg+JvPnj9flmypK6syuW7KCFc+1NRH1//1xd7jYE
 0X/aVL9eBrr6h/mfdAtwBwQ5zESXPLvZ38bbL+wrFBKg3mMN32OQJS73ZZTnL6l0U3BDHCnNcYf
 1wiMZJTOpvo6FAq+V9exGERCBp8yXQFqRPaDNdJ1VREo4jCcy7HihiOoMqHKkXJTjgjo+jmCDi4
 gDn7Ur4XVOzVs3SONne5RpNWFiyM6LFG3bk6B3+uknVKCiSjB+IVjSt00Vyj4c6DaOqsyoAFDka
 1tVA8ziVkIb8qI5JG5y/jIMixXNm5RlFWYMRaCFSnH3EwTabk/A7A+KnKpHFBXYy2WziasmVdgX
 iWJp+HtHbSvsTkwITgmQwrTPARZ9WCcfqPg/h3HXkaxs6JpXeNiQA3NsrDHMMif5u0nrmFx9JMW
 7wtdVMyrYtp2yafPL5JlAoSSqTafcFFL/2bXMERxHZ8Ja8I0NZQQd5pYo/X0G8ziED+OIfqeU0j
 kC7eHddlGfmtoXKWl1Rp4BrPxtUmlnvdOAXcbHmDpjXvnwcKe4qD2ynE025h9VP5dQSnB4647l5
 p7ggwbsc9JDnbqQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Add support for 2 data lanes. Enabling the PLL is required. This are
the values working for the Epson Moverio BT-200. With the standard mode
flags, the panel mode was deemed unusable, adjust them to have more freedom
in case of 2 data lanes operation.

Setting the required register needs special sequences, entering ULPS in
between is the way to do it in the vendor kernel. It seems that some
stop mode transitions are also good. This all seems not to work
if LPM is used for writing the register, to temporarily disable that.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/gpu/drm/bridge/tc358762.c | 157 +++++++++++++++++++++++++++++++++++---
 1 file changed, 148 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
index 26278729a4823..283aab0e0ee8b 100644
--- a/drivers/gpu/drm/bridge/tc358762.c
+++ b/drivers/gpu/drm/bridge/tc358762.c
@@ -11,6 +11,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
 #include <linux/module.h>
@@ -101,8 +102,19 @@
 #define SYSCTRL_PCLKDIV_DIV_2	2
 #define SYSCTRL_PCLKDIV_DIV_3	4
 
+#define SYSPLL3                         0x0470          /*  */
+#define SYSPLL3_INTE_MASK	GENMASK_U32(31, 26)
+#define SYSPLL3_REFDIV_MASK	GENMASK_U32(25, 21)
+#define SYSPLL3_OUTDIV_MASK	GENMASK_U32(20, 16)
+
 #define IDREG			0x04A0 /* Chip and Revision ID */
 
+#define MIN_ICO 200000
+#define MAX_ICO 400000
+
+/* define some invalid value to return if nothing is found */
+#define INVALID_SYSPLL3 0
+
 struct tc358762 {
 	struct device *dev;
 	struct drm_bridge bridge;
@@ -111,6 +123,7 @@ struct tc358762 {
 	struct gpio_desc *reset_gpio;
 	struct mutex spi_lock; /* serialize SPI writes and pre_enabled */
 	struct spi_controller *spi;
+	struct clk *refclk;
 	bool pre_enabled;
 	int error;
 	u32 lcdctrl;
@@ -118,6 +131,46 @@ struct tc358762 {
 	bool use_vtg;
 };
 
+static u32 tc358762_calc_syspll3(unsigned long refclk, u32 pclk)
+{
+	u32 sclk = pclk * 2;
+	u32 best_freq;
+	u32 syspll3 = INVALID_SYSPLL3;
+
+	/* lets use khz */
+	refclk /= 1000;
+	/* add some max margin */
+	best_freq = refclk * 4 / 5;
+
+	for (u8 outdiv = 1 ; outdiv < 32; outdiv++) {
+		u32 ico = sclk * outdiv;
+
+		if (ico < MIN_ICO)
+			continue;
+
+		if (ico > MAX_ICO)
+			break;
+
+		for (u8 refdiv = 1; refdiv < 32; refdiv++)
+			for (u8 inte = 1 ; inte < 64; inte++) {
+				u32 f = ico * refdiv / inte;
+
+				if (f > refclk)
+					continue;
+
+				if (f < best_freq)
+					continue;
+
+				best_freq = f;
+				syspll3 = FIELD_PREP(SYSPLL3_INTE_MASK, inte) |
+					  FIELD_PREP(SYSPLL3_REFDIV_MASK, refdiv) |
+					  FIELD_PREP(SYSPLL3_OUTDIV_MASK, outdiv);
+			}
+	}
+
+	return syspll3;
+}
+
 static int tc358762_clear_error(struct tc358762 *ctx)
 {
 	int ret = ctx->error;
@@ -186,6 +239,7 @@ static void tc358762_post_disable(struct drm_bridge *bridge,
 	if (!ctx->pre_enabled)
 		return;
 
+	to_mipi_dsi_device(ctx->dev)->mode_flags |= MIPI_DSI_MODE_LPM;
 	guard(mutex)(&ctx->spi_lock);
 	ctx->pre_enabled = false;
 
@@ -210,12 +264,15 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 	struct tc358762 *ctx = bridge_to_tc358762(bridge);
 	struct drm_connector_state *conn_state;
 	struct drm_bridge_state *bridge_state;
+	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
 	struct drm_crtc_state *crtc_state;
 	struct drm_connector *connector;
 	struct drm_display_mode *mode;
 	int ret;
 	u32 id;
+	u32 sysctrl;
 
+	to_mipi_dsi_device(ctx->dev)->mode_flags |= MIPI_DSI_MODE_LPM;
 	ret = regulator_enable(ctx->regulator);
 	if (ret < 0)
 		dev_err(ctx->dev, "error enabling regulators (%d)\n", ret);
@@ -240,15 +297,26 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 
 	tc358762_write(ctx, RDPKTLN, 3);
 
-	tc358762_write(ctx, SYSCTRL,
-		       FIELD_PREP(SYSCTRL_DPIDATA_IO_MASK, SYSCTRL_DPIDATA_IO_4MA) |
-		       FIELD_PREP(SYSCTRL_DPISTB_IO_MASK, SYSCTRL_DPISTB_IO_4MA) |
-		       FIELD_PREP(SYSCTRL_PCLKDIV_MASK, SYSCTRL_PCLKDIV_DIV_3));
+	sysctrl = FIELD_PREP(SYSCTRL_DPIDATA_IO_MASK, SYSCTRL_DPIDATA_IO_4MA) |
+		  FIELD_PREP(SYSCTRL_DPISTB_IO_MASK, SYSCTRL_DPISTB_IO_4MA);
+
+	if (to_mipi_dsi_device(ctx->dev)->lanes == 2)
+		sysctrl |= FIELD_PREP(SYSCTRL_PCLKDIV_MASK, SYSCTRL_PCLKDIV_DIV_2);
+	else
+		sysctrl |= FIELD_PREP(SYSCTRL_PCLKDIV_MASK, SYSCTRL_PCLKDIV_DIV_3);
+
+	tc358762_write(ctx, SYSCTRL, sysctrl);
 
 	msleep(100);
 
-	tc358762_write(ctx, DSI_LANEENABLE,
-		       DSI_LANEENABLE_L0EN | DSI_LANEENABLE_CLEN);
+	if (to_mipi_dsi_device(ctx->dev)->lanes == 2)  {
+		tc358762_write(ctx, DSI_LANEENABLE,
+			       DSI_LANEENABLE_L0EN | DSI_LANEENABLE_CLEN |
+			       DSI_LANEENABLE_L1EN);
+	} else {
+		tc358762_write(ctx, DSI_LANEENABLE,
+			       DSI_LANEENABLE_L0EN | DSI_LANEENABLE_CLEN);
+	}
 	tc358762_write(ctx, PPI_D0S_CLRSIPOCOUNT, 5);
 	tc358762_write(ctx, PPI_D1S_CLRSIPOCOUNT, 5);
 	tc358762_write(ctx, PPI_D0S_ATMR, 0);
@@ -327,6 +395,52 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 	else if (id != 0x6200)
 		dev_info(ctx->dev, "unknown chip with id %x\n", id);
 
+	if (dsi->lanes == 2) {
+		u32 syspll_wanted = tc358762_calc_syspll3(clk_get_rate(ctx->refclk), mode->clock);
+		u32 syspll;
+
+		dev_dbg(ctx->dev,
+			"clk rates: refclk: %lu mode clk: %d mode crtc_clk %d, syspll: %x\n",
+			clk_get_rate(ctx->refclk), mode->clock, mode->crtc_clock, syspll_wanted);
+
+		if (syspll_wanted == INVALID_SYSPLL3) {
+			dev_err(ctx->dev, "cannot find valid PLL setting\n");
+			return;
+		}
+
+		ret = tc358762_read(ctx, SYSPLL3, &syspll);
+		dev_dbg(ctx->dev, "syspll reg: %x\n", syspll);
+		/*
+		 * as handling of these registers is bound to certain
+		 * conditions, avoid write if already set
+		 */
+		if (syspll != syspll_wanted) {
+			dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
+			/*
+			 * SYSPLL3 seems to get set to 0x47000000 without it.
+			 * Also trigger some stop mode transitions
+			 */
+			tc358762_write(ctx, SYSPLL3, syspll_wanted);
+			ret = tc358762_clear_error(ctx);
+			if (ret) {
+				dev_err(ctx->dev, "error writing to SYSPLL3: %d\n", ret);
+				return;
+			}
+
+			msleep(20);
+			/*
+			 * control read to see if this worked, probably also includes
+			 * stop mode transitions
+			 */
+			ret = tc358762_read(ctx, SYSPLL3, &syspll);
+
+			if (ret || (syspll != syspll_wanted)) {
+				dev_err(ctx->dev, "failed to configure PLL %d\n", ret);
+				return;
+			}
+		}
+	}
+
 	guard(mutex)(&ctx->spi_lock);
 	ctx->pre_enabled = true;
 }
@@ -368,6 +482,7 @@ static int tc358762_parse_dt(struct tc358762 *ctx)
 {
 	struct drm_bridge *panel_bridge;
 	struct device *dev = ctx->dev;
+	u32 lanes;
 
 	panel_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
 	if (IS_ERR(panel_bridge))
@@ -380,6 +495,13 @@ static int tc358762_parse_dt(struct tc358762 *ctx)
 	if (IS_ERR(ctx->reset_gpio))
 		return PTR_ERR(ctx->reset_gpio);
 
+	if (!device_property_read_u32(dev, "dsi-lanes", &lanes)) {
+		if (lanes > 2)
+			return -EINVAL;
+
+		to_mipi_dsi_device(ctx->dev)->lanes = lanes;
+	}
+
 	ctx->lpx_period = 3;
 	device_property_read_u32(dev, "toshiba,lptxtimecnt", &ctx->lpx_period);
 
@@ -476,13 +598,30 @@ static int tc358762_probe(struct mipi_dsi_device *dsi)
 	 */
 	dsi->lanes = 1;
 	dsi->format = MIPI_DSI_FMT_RGB888;
-	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_SYNC_PULSE |
-			  MIPI_DSI_MODE_LPM | MIPI_DSI_MODE_VIDEO_HSE;
-
 	ret = tc358762_parse_dt(ctx);
 	if (ret < 0)
 		return ret;
 
+	if (dsi->lanes == 2) {
+		dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
+				  MIPI_DSI_CLOCK_NON_CONTINUOUS |
+				  MIPI_DSI_MODE_LPM;
+		/*
+		 * should be kept enabled as long as the PLL is enabled, procedure to
+		 * disable it is not known, in case of shared resets no guarantee
+		 * can be given that the chip gets reset, so keep it enabled for
+		 * simplicy.
+		 */
+		ctx->refclk = devm_clk_get_enabled(dev, NULL);
+		if (IS_ERR(ctx->refclk))
+			return dev_err_probe(dev, PTR_ERR(ctx->refclk), "failed to get clock\n");
+
+		dsi->hs_rate = 800000000;
+		dsi->lp_rate = 9200000;
+	} else
+		dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_SYNC_PULSE |
+				  MIPI_DSI_MODE_LPM | MIPI_DSI_MODE_VIDEO_HSE;
+
 	ret = tc358762_configure_regulators(ctx);
 	if (ret < 0)
 		return ret;

-- 
2.47.3

