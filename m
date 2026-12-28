Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456283;
	b=bltvrP1YmVWVMgDC0YDPCYD010iNO0L8pkeQekK4Bkt0N0PMdNO4GhmQaM9HEbMmY04j
	 eqQ12g4L/TeMvTQZsKVqlaAIp87UY7H1EdEzzKGI+Qx4uv6ix5D4uUk+vmZAFcKxDlUby
	 AgLUEC7fBDOptNvlfHc/KTkXwf73qwzQoH/NRDkemHB6r8y4wsDcVu4SgQImZqA7jkada
	 7ZSpeELLrPspmjCTrJcKwiXV44J7OOJYBNHD+pbVNfMRWMjgeeL3S5gknmh036crknvrm
	 bmq4/CwdndiXW0GLApeelFg9o8sHs/bnlWykjwHifXHFAjoWWrYIt8zMt2cPFxxgDDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456283;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZSJ5NIlZnKM0ylDnvAd/QmAm+hOPHg9AO3EH3ULyaKE=;
	b=3t9IvySwzvdf6FVQ/3G0iJwk8DWemOCM8K9wUtAmqGYjdexFjrTRKmRQbAq0vlM2ug49
	 sR9dMJlijL92thLSdd7CBR7lFDsgcf/YprCFgXLgiF0zk/mopjpfSQBnlhCpQW6AnZsQZ
	 zXSTNLv1aVz9HSmFbUzPZWnNJaq8a94jCF/rYOpaP0+055QkTbps5sF+AgmpWLJihB1rj
	 F6pxP9ECk7KQUJ/CxzXyysuxLLEzW+1U8QcQU4/NWDJD1P0oUllFHGwiciP+tY+L3KWMT
	 XulfAn9j5xwNTamxaedicw6Fjy8GBQl9k+xyBT+OiOBElf/IMXxhWvfWxgVe3hAsEeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=gxvdDWOk;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E8F606A69A;
	Mon, 28 Dec 2026 11:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E8F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=gxvdDWOk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=ZSJ5NIlZnKM0ylDnvAd/QmAm+hOPHg9AO3EH3ULyaKE=; t=1798456283; x=1799665883; 
	b=gxvdDWOkTWWHBj8ZZcYk427AyWt503UOr8PouVMNE3BOsivRa1q+BksX4NMNDzrsEmqwCkNI1Ej
	FUGW+eWG/cXErgTEWKQGdtjqT1uVM9dETwMc4+h5z9tvcNFanL7zOWFtCzw3BnOsJjeMaIHzkZzzW
	/TLXezAKjGt7N+jmZ33fM3AogVhCcwg8L45M2hb9m8QkhkHOMwjUhE4SroKgfpUXKaYQI1VJbzlEK
	vQenjOvqdr0f2yoDrzlXl00bDvVVOjBe9yAkUgIEYxWog0JpvV94Ha+CHsit0WWOJEetukAJZCAl4
	RsV8Pk8DP9FkZHH/ChafJ4JXRYAvRxNqby9g==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:09:58 +0100
Subject: [PATCH v2 05/11] drm/bridge: tc358762: add SPI master support to
 control panels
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
Message-Id: <20261228-b2-panel-via-bridge-v2-5-d33db8c0c0b5@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4718; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=cXVH+DGex5/JqICFudQnng8lrIu7rWBRHwerU3yBkc4=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOfwPgGu1kyhCjtVVVVr5XdgimdP2ew48L3F
 HiflE3x4P+JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDnwAKCRCEYUX6QCjc
 8XjhD/4wc42F6N2aVlbhIxJnpJdH6QQxB/lT2kyEuaAwyx4q5h14XEnileHNN+OnPSBJC8uk/g5
 41DEhECKXNkfLiJ61YZOrjoU0kw0bVW9rGFADATYR6/OXpUtpR7Ei86AsKNhyWRZoNSEapRj9xx
 cwEtD/wWHeBBfTa2NFraD1vRcDII22rCHNi2Fa1Qxswpud9F2ug3yJLR1Q/oCwumHK5BQ+D7r5c
 /AliISR1CeQor6/whvvP1DLXNjr6V1CHqRAlfTSC27+VxIeAKde0MAbWEfmWB1sPPMUCIzi/qiy
 kBA331vmxNWtf33c889VJBX16RYvqp6PcITWqrx+obZpAWJsvVx5eIfI2u2JTW7D+puHYomN6w3
 5aaLFuEgSynr2P+jXb9Cpbw8msbNZbG8kMnnj624ndI7l66V2xluAwFui8389vK3BHTO63Gxpnz
 4V3cZ1p8yMY0iTDr5arxk2hPqaWzcrlKU1EQVpapuAaNJThcgKCJMDtpbTXtgrfOrh1ELDsTBzo
 r83kKoQuVV9SLywg/qs8nbXtHKhZtzQ9CJH7xeePnDpyw/jCwHGN+T9LBEsO2zfZT/dc+54ddg+
 w11l18am8wutPevEHztbrlJIwmr0eQLZjGd2qf1UDiu2Xhm2rtJP4jHzQerq3ztg0LbgkQt8n24
 Wc3DSi5GXYjkwlg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

To allow to use panels with their SPI port connected to the bridge, add
SPI master support. Due to lack of a complete datasheet, mode and speed
are not configurable. It is also unclear how CS behaves.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/gpu/drm/bridge/tc358762.c | 80 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 79 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
index 58f798b2bc024..c5ddfce549bfb 100644
--- a/drivers/gpu/drm/bridge/tc358762.c
+++ b/drivers/gpu/drm/bridge/tc358762.c
@@ -14,8 +14,12 @@
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of_graph.h>
 #include <linux/regulator/consumer.h>
+#include <linux/spi/spi.h>
+
+#include <linux/unaligned.h>
 
 #include <video/mipi_display.h>
 #include <video/videomode.h>
@@ -72,7 +76,11 @@
 
 /* SPI Master Registers */
 #define SPICMR			0x0450
-#define SPITCR			0x0454
+#define SPI_SEL_CS0		0x0002
+
+#define SPITCR1			0x0454
+
+#define WCMDQUE			0x0500
 
 /* System Controller Registers */
 #define SYSCTRL			0x0464
@@ -98,6 +106,8 @@ struct tc358762 {
 	struct regulator *regulator;
 	struct drm_bridge *panel_bridge;
 	struct gpio_desc *reset_gpio;
+	struct mutex spi_lock; /* serialize SPI writes and pre_enabled */
+	struct spi_controller *spi;
 	bool pre_enabled;
 	int error;
 	u32 lcdctrl;
@@ -151,6 +161,7 @@ static void tc358762_post_disable(struct drm_bridge *bridge,
 	if (!ctx->pre_enabled)
 		return;
 
+	guard(mutex)(&ctx->spi_lock);
 	ctx->pre_enabled = false;
 
 	/* Turn off the DPI output */
@@ -253,15 +264,30 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 	if (bridge_state->output_bus_cfg.flags & DRM_BUS_FLAG_DE_LOW)
 		ctx->lcdctrl |= LCDCTRL_DE_POL;
 
+	/*
+	 * value just copied from vendor driver, no idea which settings
+	 * are configured
+	 */
+	if (ctx->spi)
+		tc358762_write(ctx, SPITCR1, 0x00000122);
+
 	tc358762_write(ctx, PPI_STARTPPI, PPI_STARTPPI_STARTPPI);
 	tc358762_write(ctx, DSI_STARTDSI, DSI_STARTDSI_STARTDSI);
 
 	msleep(100);
 
+	/*
+	 * no idea when CS is actually asserted, maybe once per handling of
+	 * one packet written to WCMDQUE? Maybe just after setting SPI_SEL_CS0
+	 */
+	if (ctx->spi)
+		tc358762_write(ctx, SPICMR, SPI_SEL_CS0);
+
 	ret = tc358762_clear_error(ctx);
 	if (ret < 0)
 		dev_err(ctx->dev, "error initializing bridge (%d)\n", ret);
 
+	guard(mutex)(&ctx->spi_lock);
 	ctx->pre_enabled = true;
 }
 
@@ -317,6 +343,41 @@ static int tc358762_parse_dt(struct tc358762 *ctx)
 	return 0;
 }
 
+static int tc358762_spi_transfer_one(struct spi_controller *ctlr,
+				     struct spi_device *spi,
+				     struct spi_transfer *t)
+{
+	struct tc358762 *ctx = spi_controller_get_devdata(ctlr);
+	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
+	/*
+	 * limits to be determined, just define something which is
+	 * enough for current use case.
+	 */
+	u8 data[8];
+
+	guard(mutex)(&ctx->spi_lock);
+	if (!ctx->pre_enabled)
+		return -ENODEV;
+
+	if (t->len > sizeof(data) - 2)
+		return -EOVERFLOW;
+
+	/*
+	 * Half duplex is supported by the bridge, but due to lack of testing
+	 * possibilities, support only simplex write.
+	 */
+	if (t->rx_buf)
+		return -EINVAL;
+
+	if (!t->tx_buf)
+		return -EINVAL;
+
+	put_unaligned_le16(WCMDQUE, data);
+	memcpy(data + 2, t->tx_buf, t->len);
+
+	return mipi_dsi_generic_write(dsi, data, t->len + 2);
+}
+
 static int tc358762_configure_regulators(struct tc358762 *ctx)
 {
 	ctx->regulator = devm_regulator_get(ctx->dev, "vddc");
@@ -330,6 +391,7 @@ static int tc358762_probe(struct mipi_dsi_device *dsi)
 {
 	struct device *dev = &dsi->dev;
 	struct tc358762 *ctx;
+	struct device_node *spi_node;
 	int ret;
 
 	ctx = devm_drm_bridge_alloc(dev, struct tc358762, bridge,
@@ -341,6 +403,22 @@ static int tc358762_probe(struct mipi_dsi_device *dsi)
 
 	ctx->dev = dev;
 	ctx->pre_enabled = false;
+	mutex_init(&ctx->spi_lock);
+
+	if (IS_ENABLED(CONFIG_SPI)) {
+		spi_node = of_get_child_by_name(dev->of_node, "spi");
+		if (spi_node) {
+			ctx->spi = devm_spi_alloc_host(dev, 0);
+			spi_controller_set_devdata(ctx->spi, ctx);
+			ctx->spi->transfer_one = tc358762_spi_transfer_one;
+			ctx->spi->dev.of_node = spi_node;
+			ret = devm_spi_register_controller(dev, ctx->spi);
+			if (ret < 0) {
+				of_node_put(spi_node);
+				return dev_err_probe(dev, ret, "register spi controller  failed\n");
+			}
+		}
+	}
 
 	/* Always use VTG */
 	ctx->use_vtg = true;

-- 
2.47.3

