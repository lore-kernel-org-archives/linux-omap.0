Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456285;
	b=MCUxLlxaGhLe77I6/MWA8FqndC8VD2aWYcsD4bMwFz22UlVSMzHDauWzRUaXW8Yy6nrF
	 z0Z9K8xXU6jxAI9xG2oWOrEL7twFUxuAdGKQ4bQbiFUjhFWRY1+pDSeyPR8Nxc/rWqQqz
	 QN+g4GNm0mMTZ/4I+29k636v6Z5ans271sBBpjRMhPdgwPQsPmh/FEaP2d7fkOoE7aEtw
	 WbxCQ3rnaRqcHG/lfAubSQpoS4PPu0L1cS9rIdwprQJRxeIwjVKVgRqlsf6MEVquWLwuF
	 GYsREFvZEaA24ncuyuhJV3pakYM8fYz6kHvNk6SO+TmCInMpKKW/r1+SCXtHZotEMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456285;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=e4a1znRIJHgplyS9vg5DHmENVNeVLrdenvRvjpRsBmQ=;
	b=nbU2JQKCqRBeivRMaxZKwlsANkmLcR51uUTToszRO1ZmTroBbQLYRRhbw4Jq46xuVssu
	 ju6do/PeN00FlHy+KT0IISUk5ZZ518UOWkd2zfZEBJRxNDqiXRC3IkNVT0R4vqtpi5WjI
	 M7cYf2EignhxsEmEIrhAC171WAfWYTCsPtTDmTSfjVVDLNGq2YTXsF0wL8dgIAwwE5S8/
	 zr/Sftu9NOSI3nTmWl3zRZbqVYQxFc51Av75eC1K5ytkZMQ7yuSuAzFFu7ecTEggdinbo
	 /fgqb8rTv8Qls6LNyBcIw8QRCxxWf/nyP2LX0Ul5T+iK2CyCZMUGgtIRCDcsMIhbkhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=iRNfUnis;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303FA60A2605;
	Mon, 28 Dec 2026 11:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 303FA60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=iRNfUnis
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=e4a1znRIJHgplyS9vg5DHmENVNeVLrdenvRvjpRsBmQ=; t=1798456285; x=1799665885; 
	b=iRNfUnisU6mYBO4k2Zudin4jnP0R7UG3reNIK8pmPdNP5eBgLmcjUp9fVp3tEQe4DLmVoV/v65F
	ZEwN8OlK5kzKmb6wiJckxC79AnVTiitTe+E68rboAggOpp47Gdd2sj9nZ7RS9DhdEHDQHcUFKl2Id
	eoJYYlSuAfeD454W7qu47rO0irRQM5tJPrgwKUioyXS+dCkQisfm1hZ9nCRqgk9AA+kd9zzEBm15W
	VDf6/MxybC2f2kLrPUjosm9vI4kMq0FRJfJ6us3oMIQXPH17oOFPJuL72w+gLwX7CKmJG3idMTUNj
	NRVdVWbsXh1owXJ1Zw966HGnQVCjeOhKQP9A==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:10:00 +0100
Subject: [PATCH v2 07/11] drm/bridge: tc358762: read back ID register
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
Message-Id: <20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3144; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=OCHUoG5s8JHeQJqVIBnxjz5RnKpHNpyw/iNeHG/EUUY=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOmlhRPrIdncXl2YIfyN5iqOZ7DhFDlEjjY0
 P4S2oaCO5KJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDpgAKCRCEYUX6QCjc
 8et5D/9C8NRK6dnP3g2bJ1swAvy93fWR++5C+LMjXclKhKd0W+xD9vZ6UN1qv8GPOYK5u2Krgl3
 +3pP3AKbSfQh0G01RKRRatQ1TQ+TL6gKaCkfT+wCmLTy0JR6LJtHIzzu6sBskzRnPRntMHyk57x
 mRYavu5wY+WmkNLweAZtsct8g5+3iovFxYAKFz8dSR1ZbRd1uOWPGq5daAwqCkkYZyK8ntBbbI7
 nB97AIA9luZG9qYCHvTGfFs9/DeUm3TzUoj3bfXsc3seQXOC3LyyuNcyEyUgcjxQQ31+qKfR40y
 JeezyaywsdpJq+7oWi7kUYq7BBZPxgR1DOmGpkuVbxgQh64eR+vEmLcXpGkcJpZU025++e1qNnN
 GXiX52OfapfKr994c6mS/aG/APduDWYAlm2HEdXMBNqUi4nXqBTBGop0LSu40T7RUM/ztU6Va3M
 SegvfZcslSZlm17RS+r3VFoR1mo87mq4wLktZfYCZ2uQckMg2myTWN2YvhW39/PYxSid/nJPoKc
 Voc39nXU28ppjAWQNxQK8ZyhvEv6ktuVXeAFmKAyM3BgSjhe0DG8Y61dDqwbz1BTI8iZFT6fuAl
 /yYbizaC6ja47+oFILPIMncMfKBFiYFZw/MJS/0idC9Q5OR0WjzCK89M6q5lvejnUtfZeSAqOS6
 yHyiwjW1GjQ8yuA==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

to check if reading works and in preparation for the PLL setup, read back
the ID register value. Also this produces better errors if chip is not
connected. In the Epson Moverio BT200, the DSI busses are on a (probably
not hot-) detachable cable.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/gpu/drm/bridge/tc358762.c | 40 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
index 929d330a86188..26278729a4823 100644
--- a/drivers/gpu/drm/bridge/tc358762.c
+++ b/drivers/gpu/drm/bridge/tc358762.c
@@ -52,6 +52,8 @@
 #define DSI_LANEENABLE_L0EN	BIT(1)
 #define DSI_LANEENABLE_L1EN	BIT(2)
 
+#define RDPKTLN			0x0410 /* Packet length */
+
 /* LCDC/DPI Registers */
 #define LCDCTRL			0x0420 /* Video Path Control */
 #define LCDCTRL_MSF		BIT(0) /* Magic square in RGB666 */
@@ -99,6 +101,8 @@
 #define SYSCTRL_PCLKDIV_DIV_2	2
 #define SYSCTRL_PCLKDIV_DIV_3	4
 
+#define IDREG			0x04A0 /* Chip and Revision ID */
+
 struct tc358762 {
 	struct device *dev;
 	struct drm_bridge bridge;
@@ -122,6 +126,27 @@ static int tc358762_clear_error(struct tc358762 *ctx)
 	return ret;
 }
 
+static int tc358762_read(struct tc358762 *ctx, u16 addr, u32 *val)
+{
+	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
+	ssize_t ret;
+	u8 addr_buf[2];
+	u8 buf[4];
+
+	put_unaligned_le16(addr, addr_buf);
+
+	ret = mipi_dsi_generic_read(dsi, addr_buf, 2, buf, sizeof(buf));
+	if (ret < 0) {
+		dev_err(ctx->dev, "gen read failed: %d\n", ret);
+		return ret;
+	}
+	dev_dbg(ctx->dev, "read return %02x %02x %02x %02x\n",
+		buf[0], buf[1], buf[2], buf[3]);
+
+	*val = get_unaligned_le32(buf);
+	return ret;
+}
+
 static void tc358762_write(struct tc358762 *ctx, u16 addr, u32 val)
 {
 	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
@@ -189,6 +214,7 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 	struct drm_connector *connector;
 	struct drm_display_mode *mode;
 	int ret;
+	u32 id;
 
 	ret = regulator_enable(ctx->regulator);
 	if (ret < 0)
@@ -212,6 +238,8 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 	 */
 	tc358762_write(ctx, LCDCTRL, 0);
 
+	tc358762_write(ctx, RDPKTLN, 3);
+
 	tc358762_write(ctx, SYSCTRL,
 		       FIELD_PREP(SYSCTRL_DPIDATA_IO_MASK, SYSCTRL_DPIDATA_IO_4MA) |
 		       FIELD_PREP(SYSCTRL_DPISTB_IO_MASK, SYSCTRL_DPISTB_IO_4MA) |
@@ -287,6 +315,18 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 	if (ret < 0)
 		dev_err(ctx->dev, "error initializing bridge (%d)\n", ret);
 
+	/*
+	 * This generates an ack with error if the device is reinitialized
+	 * without reset, ignore the error here, the second read should be
+	 * successful.
+	 */
+	tc358762_read(ctx, IDREG, &id);
+	ret = tc358762_read(ctx, IDREG, &id);
+	if (ret < 0)
+		dev_err(ctx->dev, "read id  failed (%d)\n", ret);
+	else if (id != 0x6200)
+		dev_info(ctx->dev, "unknown chip with id %x\n", id);
+
 	guard(mutex)(&ctx->spi_lock);
 	ctx->pre_enabled = true;
 }

-- 
2.47.3

