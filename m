Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456284;
	b=k5woRXr8aw1rKCoN2UnMCKzT/f6VxGq+SCcCoP2GijocPL/Lx74nKwYjq96cVADSBkim
	 o/KyhrOxSUSuevqtC3GahP1TJjVzNhE/FBB+K/W34LvNG02ziTAw+nuIMnfJ9a+RmnPBv
	 IWsBjj+kK6pTBq8H9CE2eqkYjuDoQdVJpXf20e6rfWSc0WvlOdKMY4xSqK5YpcXZ/T+kc
	 NsGzakCZdZil1eKRERK8iMWz2uNTzuw/6q5HI9c/QGp6bQbjNNEa+GP0G69yaD6KKW9Kj
	 uCfKxrDkkIxfONLGzEQGxQlkUtnAAUkFaYuSotmVZQcHLqibexqb3NOVEmisgJAb54w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456284;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Y5HrRFzxSg2w1vfK4QXbCL8RrB+pak38b80t/i70Mzc=;
	b=XjeS1d0Fvzz5MjKEIFYqHUEOhksnU7xVKtCG8QksS0shFd/r0f/xntFX2jja3pVTTyEq
	 2QHbbrYHCWE8VSMO+3apCyPutqB2eBvjxJ04FM/FIDYu7g+Dmb2P1LFadc2r8GRxC/OKu
	 TlTlt5+wtXymFNfrIIeywCnIrzCrMu5CI0CyXLUbMkk3gj56sSVjIiBqciS73ZwMu16pT
	 iEhJ5uxsf4zxOea/cw6VpJzOnZXQ1ru6E8Jh1CDBj7/CfyS+Hw8WIZ2o9d/BWv0k/8Wpt
	 JyTLcm0tJ3vKGXfhxHKeHIqvhtEmfnuq89zOm0HURp6pBOtZEqvVmqjyOyMqlCAFjNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=mmf94Mju;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F4B606A69B;
	Mon, 28 Dec 2026 11:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F4B606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=mmf94Mju
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=Y5HrRFzxSg2w1vfK4QXbCL8RrB+pak38b80t/i70Mzc=; t=1798456283; x=1799665883; 
	b=mmf94MjuuPnKbQB6GvrVJse2a07k7pK37kzdBYBhSA+F9FHLu5jnoVbuYCsikV0KWQTXAQSRZxd
	8o4NntKhx8vi3ZreHnwqPi5UkK7JD9zwcCZvwODSzJ2TMu2BgSKELjl4TT4RdmkZ2NgF4N47XCoNl
	VTh347GZ5Tw2eoRhMqOBwz+Lc3SasjeoA0mHfHX2SlIPXmFndAxoTT7gcexdghhf5bRUtwaivp3aG
	VuUCXCb1x88qK7VbYUMTWOeRGEnSFhqjGLCDKiet0mdWv4UbAHjBpA5oXWKfnIIX5y8K7/+h8jdKn
	SGumYufgLuCeTE+gRAJbdn8emEaMEKP3o3bQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:09:55 +0100
Subject: [PATCH v2 02/11] drm: panel: Add panel for Epson Moverio BT200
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
Message-Id: <20261228-b2-panel-via-bridge-v2-2-d33db8c0c0b5@kemnade.info>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12140; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=hC+cI6OWKKLuc5he4nr4TI5uaGslifurAO/aKm5YgmA=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOV1NZsMwSgDLMJNabem94E+JOhrBQxw6VQh
 r/N6RHOlT6JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDlQAKCRCEYUX6QCjc
 8cnHD/0cwAs+ncDDKg0wdCRHDU7412rHV/orY04jot1eHhQMK/iC+7CdcU4OBo6DbyRW+M+R62T
 FWoBW0cjxGijeYCHw7lAhgISz57nz4iq4jdWd8L/JenoEeN+TRf7jsWJbY7h8y8XRaC3h5bAiCN
 B1YZ4163/o7FqQ7L7Q81/PK2GzOxZwXEkmS6KTmCHqMfWXxTt5OKXEpfjxZ7jSzRvk+hvDewuJ9
 wvOg08l2skqS+bzZM6H0TU1hHCrmtsNg1B/niEmVHGYV7XcwfHQWUIF62QooqAd/uiu7AXAw158
 w9FtozkH6QcKG9VIyBo/z0++uYxvaln7GCnnx8JF3NR+DYglkUFcJIu+iCHx5G4XiLtp38alVHO
 NEZL9uBrHWMO+6G/ziEtsLR8/hOMY1Pln1wivWrK7b+uDzo7NFfInD5Qbd78f439/OlZagtXZjM
 JKq5BtZk7w2KfwZLK8qmpWSiAC73rSs0FlqEWhOVMdl5fbv+uwSsEssoRekuGIqqplF3R6Ezhop
 3Ym2w0ilSexj6jBnQhDbSLn93UcDqdMSdV4InPKHqFKDGpObnx++fEntHuPXTjvex79g2DcJgnY
 B0Tiy82elWA5UQWCXuyqB4sTB2vCHjwtUqqSJFBPkbdk0tbgH4kXyUqtjeHlxGJYIwU5VVXFIZ6
 CmW2tW32Avm3YOQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

Not much is known about the panel, initialisation sequence
and parameters come from the vendor kernel. As it is located
in glasses, it is hard to disassemble to find out more.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/gpu/drm/panel/Kconfig             |  10 +
 drivers/gpu/drm/panel/Makefile            |   1 +
 drivers/gpu/drm/panel/panel-epson-bt200.c | 367 ++++++++++++++++++++++++++++++
 3 files changed, 378 insertions(+)

diff --git a/drivers/gpu/drm/panel/Kconfig b/drivers/gpu/drm/panel/Kconfig
index 40d186d41eae7..9e38d44769e19 100644
--- a/drivers/gpu/drm/panel/Kconfig
+++ b/drivers/gpu/drm/panel/Kconfig
@@ -175,6 +175,16 @@ config DRM_PANEL_ELIDA_KD35T133
 	  KD35T133 controller for 320x480 LCD panels with MIPI-DSI
 	  system interfaces.
 
+config DRM_PANEL_EPSON_BT200
+	tristate "Epson BT200 panel driver"
+	depends on OF && SPI
+	depends on BACKLIGHT_CLASS_DEVICE
+	help
+	  Say Y here if you want to enable support for the 960x540
+	  pixel panels used in the Epson Moverio BT200. They are used
+	  together with the TC358762 DSI-to-DPI bridge. To compile this
+	  driver as a module, choose M here.
+
 config DRM_PANEL_FEIXIN_K101_IM2BA02
 	tristate "Feixin K101 IM2BA02 panel"
 	depends on OF
diff --git a/drivers/gpu/drm/panel/Makefile b/drivers/gpu/drm/panel/Makefile
index 964d7c889c63b..040bc2564af99 100644
--- a/drivers/gpu/drm/panel/Makefile
+++ b/drivers/gpu/drm/panel/Makefile
@@ -19,6 +19,7 @@ obj-$(CONFIG_DRM_PANEL_SIMPLE) += panel-simple.o
 obj-$(CONFIG_DRM_PANEL_EDP) += panel-edp.o
 obj-$(CONFIG_DRM_PANEL_EBBG_FT8719) += panel-ebbg-ft8719.o
 obj-$(CONFIG_DRM_PANEL_ELIDA_KD35T133) += panel-elida-kd35t133.o
+obj-$(CONFIG_DRM_PANEL_EPSON_BT200) += panel-epson-bt200.o
 obj-$(CONFIG_DRM_PANEL_FEIXIN_K101_IM2BA02) += panel-feixin-k101-im2ba02.o
 obj-$(CONFIG_DRM_PANEL_FEIYANG_FY07024DI26A30D) += panel-feiyang-fy07024di26a30d.o
 obj-$(CONFIG_DRM_PANEL_FOCALTECH_OTA7290B) += panel-focaltech-ota7290b.o
diff --git a/drivers/gpu/drm/panel/panel-epson-bt200.c b/drivers/gpu/drm/panel/panel-epson-bt200.c
new file mode 100644
index 0000000000000..70c045b4187d5
--- /dev/null
+++ b/drivers/gpu/drm/panel/panel-epson-bt200.c
@@ -0,0 +1,367 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+#include <linux/backlight.h>
+#include <linux/errno.h>
+#include <linux/delay.h>
+#include <linux/module.h>
+#include <linux/nvmem-consumer.h>
+
+#include <linux/spi/spi.h>
+
+#include <drm/drm_connector.h>
+#include <drm/drm_modes.h>
+#include <drm/drm_panel.h>
+#include <drm/drm_print.h>
+#include <drm/drm_probe_helper.h>
+
+#define BT200_POWER_REG 0xa
+#define BT200_POWER_OFF 0
+#define BT200_POWER_ON 1
+
+#define NVMEM_DISPLAY_INIT_LEN 256
+
+static const struct drm_display_mode default_mode = {
+	/*
+	 * Vendor kernel uses 41600 together with a larger
+	 * HFP value in omap_video_timings. 36800
+	 * justifies the vendor TC358762 PLL setting with an input colck
+	 * of 19.2 Mhz.
+	 */
+	.clock			= 36800,	/* kHz */
+	.hdisplay		= 960,
+	/*
+	 * 33 in mentioned in the vendor kernel as HFP and the TC358762
+	 * is configured accordingly, 176 is passed in omap_video_timings
+	 * randomly missing lines are seen with
+	 * - clock = 41600 HFP = 33 both in TC358762 config and display mode
+	 * - clock = 41600 HFP = 176 both in TC368762 config and display mode
+	 *
+	 * Stable picture was seen with
+	 * - clock = 41600 HFP = 33 in TC358762 config and 176 in display mode
+	 * - clock = 41600 HFP = 33 both in TC358762 config and display mode
+	 *   and TC358762 PLL setting adjusted
+	 * - clock = 36800 HFP = 33 bath in TC358762 config and display mode
+	 *   and vendor TC358762 PLL setting
+	 */
+	.hsync_start		= 960 + 33,
+	.hsync_end		= 960 + 33 + 20,
+	.htotal			= 960 + 33 + 20 + 86,
+	.vdisplay		= 540,
+	.vsync_start		= 540 + 9,
+	.vsync_end		= 540 + 9 + 3,
+	.vtotal			= 540 + 9 + 3 + 12,
+	.flags			= 0,
+};
+
+struct bt200_panel {
+	struct drm_panel panel;
+	struct spi_device *spi;
+	u8 *nvmem_display_init;
+};
+
+static int bt200_panel_write(struct bt200_panel *ctx, u8 addr, u8 data)
+{
+	u8 val[2];
+
+	val[0] = addr;
+	val[1] = data;
+
+	return spi_write(ctx->spi, val, sizeof(val));
+}
+
+static int bt200_panel_write_block(struct bt200_panel *ctx, u8 start, const u8 *data, u8 len)
+{
+	int r;
+
+	for (u8 i = 0; i < len; i++) {
+		r = bt200_panel_write(ctx, start + i, data[i]);
+		if (r)
+			return r;
+	}
+
+	return 0;
+}
+
+static inline struct bt200_panel *panel_to_bt200(struct drm_panel *panel)
+{
+	return container_of(panel, struct bt200_panel, panel);
+}
+
+static int bt200_disable(struct drm_panel *panel)
+{
+	struct bt200_panel *ctx = panel_to_bt200(panel);
+
+	bt200_panel_write(ctx, BT200_POWER_REG, BT200_POWER_OFF);
+	return 0;
+}
+
+static int bt200_unprepare(struct drm_panel *panel)
+{
+	return 0;
+}
+
+/* found this table in vendor kernel */
+static const struct {
+	u8 addr;
+	u8 data;
+} lcddr_init[] = {
+	{0x01, 0x00}, {0x02, 0x00}, {0x03, 0x00}, {0x05, 0x01},
+	{0x07, 0x00}, {BT200_POWER_REG, BT200_POWER_OFF},
+	{0x10, 0x03}, {0x11, 0x44},
+	{0x12, 0x44}, {0x13, 0x55}, {0x14, 0x03}, {0x15, 0x00},
+	{0x16, 0x2A}, {0x17, 0x20}, {0x18, 0x00}, {0x19, 0x10},
+	{0x1A, 0x12}, {0x1B, 0x0E}, {0x1C, 0x0F}, {0x1D, 0x10},
+	{0x1E, 0x0F}, {0x1F, 0x1B}, {0x20, 0x0F}, {0x21, 0x00},
+	{0x22, 0x00}, {0x23, 0x00}, {0x24, 0x00}, {0x28, 0x14},
+	{0x29, 0x19}, {0x2A, 0x17}, {0x2B, 0x2B}, {0x2C, 0x99},
+	{0x2D, 0x13}, {0x2E, 0x2A}, {0x30, 0x0B}, {0x31, 0x00},
+	{0x32, 0x00}, {0x33, 0x01}, {0x34, 0x00}, {0x35, 0x0B},
+	{0x36, 0x04}, {0x37, 0x21}, {0x38, 0x00}, {0x39, 0x46},
+	{0x3A, 0x01}, {0x3B, 0x06}, {0x3C, 0x03}, {0x3D, 0x00},
+	{0x3E, 0x06}, {0x3F, 0x04}, {0x40, 0x00}, {0x41, 0x0D},
+	{0x42, 0x00}, {0x43, 0x2E}, {0x45, 0x08}, {0x46, 0x00},
+	{0x47, 0x01}, {0x48, 0x00}, {0x49, 0x00}, {0x4A, 0x0B},
+	{0x4B, 0x38}, {0x4C, 0x03}, {0x4D, 0x04}, {0x50, 0x0F},
+	{0x51, 0x04}, {0x52, 0x01}, {0x53, 0x0E}, {0x54, 0x11},
+	{0x55, 0x9F}, {0x56, 0x36}, {0x57, 0x00}, {0x58, 0x68},
+	{0x59, 0x01}, {0x5A, 0xE0}, {0x5B, 0x00}, {0x5C, 0x00},
+	{0x5D, 0x10}, {0x5E, 0x36}, {0x5F, 0x36}, {0x60, 0x00},
+	{0x61, 0x04}, {0x62, 0x12}, {0x63, 0x00}, {0x64, 0x80},
+	{0x65, 0x00}, {0x66, 0x80}, {0x67, 0x1C}, {0x68, 0x00},
+	{0x69, 0x00}, {0x6A, 0x00}, {0x6B, 0x00}, {0x6C, 0x00},
+	{0xF1, 0x00}, {0xF2, 0x00}, {0xF3, 0x00}
+};
+
+/* these look like some correction tables (R, G, B) */
+static const u8 calib70[] = {
+	0x00, 0x55, 0x44, 0x33, 0x22, 0x33, 0x22, 0x22,
+	0x33, 0x22, 0x44, 0x55, 0x00
+};
+
+static const u8 calib80[] = {
+	0x00, 0x66, 0x22, 0x33, 0x22, 0x33, 0x22, 0x22,
+	0x33, 0x44, 0x44, 0x44, 0x00
+};
+
+static const u8 calib90[] = {
+	0x00, 0x77, 0x66, 0x33, 0x11, 0x33, 0x22, 0x22,
+	0x44, 0x44, 0x33, 0x44, 0x00
+};
+
+static const u8 caliba0[] = {
+	0x88, 0x88, 0x88, 0x88, 0x88, 0x88, 0x88, 0x88,
+	0x88, 0x88, 0x88, 0x88, 0x88, 0x88, 0x88, 0x88,
+	0x88, 0x88, 0x88, 0x88, 0x88, 0x88, 0x88, 0x88,
+	0x88, 0x88, 0x88, 0xa6, 0x88, 0x88, 0x88, 0x88,
+	0x88, 0x88, 0x88, 0x88, 0x88, 0x88, 0x88, 0x88,
+	0x88, 0x88
+};
+
+/* another set of correction, with a curve going high -> low -> high */
+static const u8 calibd0[] = {
+	0x36, 0x26, 0x21, 0x1f, 0x17, 0x15, 0x13, 0x10,
+	0x08, 0x08, 0x18, 0x1d, 0x1f, 0x27, 0x29, 0x2b,
+	0x2e, 0x36
+};
+
+static int init_lcd(struct bt200_panel *ctx)
+{
+	int r;
+
+	r = spi_setup(ctx->spi);
+	if (r < 0)
+		return r;
+
+	if (ctx->nvmem_display_init) {
+		for (u16 i = 0; i < NVMEM_DISPLAY_INIT_LEN; i++) {
+			if (ctx->nvmem_display_init[i] == 0xff)
+				continue;
+
+			r = bt200_panel_write(ctx, i, ctx->nvmem_display_init[i]);
+			if (r) {
+				dev_err(ctx->panel.dev,
+					"failed to write initial config: %d\n", r);
+				return r;
+			}
+		}
+		return 0;
+	}
+
+	for (int i = 0; i < ARRAY_SIZE(lcddr_init); ++i) {
+		r = bt200_panel_write(ctx, (u16)lcddr_init[i].addr,
+				      lcddr_init[i].data);
+		if (r) {
+			dev_err(ctx->panel.dev, "failed to write initial config (write) %d\n", i);
+			return r;
+		}
+	}
+
+	r = bt200_panel_write_block(ctx, 0x70, calib70, sizeof(calib70));
+	if (r)
+		return r;
+
+	r = bt200_panel_write_block(ctx, 0x80, calib80, sizeof(calib80));
+	if (r)
+		return r;
+
+	r = bt200_panel_write_block(ctx, 0x90, calib90, sizeof(calib90));
+	if (r)
+		return r;
+
+	r = bt200_panel_write_block(ctx, 0xa0, caliba0, sizeof(caliba0));
+	if (r)
+		return r;
+
+	return bt200_panel_write_block(ctx, 0xd0, calibd0, sizeof(calibd0));
+}
+
+static int bt200_prepare(struct drm_panel *panel)
+{
+	int r;
+	struct bt200_panel *ctx = panel_to_bt200(panel);
+
+	r = init_lcd(ctx);
+	if (r)
+		return r;
+
+	msleep(50);
+	return 0;
+}
+
+static int bt200_enable(struct drm_panel *panel)
+{
+	struct bt200_panel *ctx = panel_to_bt200(panel);
+
+	return bt200_panel_write(ctx, BT200_POWER_REG, BT200_POWER_ON);
+}
+
+static int bt200_get_modes(struct drm_panel *panel, struct drm_connector *connector)
+{
+	struct drm_display_mode *mode;
+
+	mode = drm_mode_duplicate(connector->dev, &default_mode);
+	if (!mode)
+		return -ENOMEM;
+
+	drm_mode_set_name(mode);
+	mode->type = DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED;
+	drm_mode_probed_add(connector, mode);
+
+	return 1;
+}
+
+static const struct drm_panel_funcs bt200_panel_funcs = {
+	.disable = bt200_disable,
+	.unprepare = bt200_unprepare,
+	.prepare = bt200_prepare,
+	.enable = bt200_enable,
+	.get_modes = bt200_get_modes,
+};
+
+static void bt200_free_nvmem(void *data)
+{
+	kfree(data);
+}
+
+static u8 *get_nvmem_data(struct device *dev, struct nvmem_cell *cell)
+{
+	u8 *data;
+	size_t len;
+	bool found_data;
+
+	data = nvmem_cell_read(cell, &len);
+	if (IS_ERR(data))
+		return NULL;
+
+	if (len != NVMEM_DISPLAY_INIT_LEN) {
+		kfree(data);
+		return NULL;
+	}
+
+	for (size_t i = 0; i < len; i++)
+		if (data[i] != 0xff)
+			found_data = true;
+
+	if (!found_data) {
+		kfree(data);
+		return NULL;
+	}
+
+	devm_add_action_or_reset(dev, bt200_free_nvmem, data);
+	return data;
+}
+
+static int bt200_probe(struct spi_device *spi)
+{
+	struct bt200_panel *ctx;
+	struct nvmem_cell *cell;
+	int ret;
+
+	ctx = devm_drm_panel_alloc(&spi->dev, struct bt200_panel, panel,
+				   &bt200_panel_funcs, DRM_MODE_CONNECTOR_DPI);
+	if (IS_ERR(ctx))
+		return PTR_ERR(ctx);
+
+	cell = nvmem_cell_get(&spi->dev, NULL);
+	if (IS_ERR(cell)) {
+		if (PTR_ERR(cell) == -EPROBE_DEFER)
+			return -EPROBE_DEFER;
+	} else {
+		ctx->nvmem_display_init = get_nvmem_data(&spi->dev, cell);
+		if (ctx->nvmem_display_init)
+			dev_info(&spi->dev, "using EEPROM values for display init\n");
+		else
+			dev_info(&spi->dev, "using default values for display init\n");
+
+		nvmem_cell_put(cell);
+	}
+
+	spi_set_drvdata(spi, ctx);
+	ctx->spi = spi;
+	ctx->panel.prepare_prev_first = true;
+
+	spi->bits_per_word = 8;
+
+	ret = drm_panel_of_backlight(&ctx->panel);
+	if (ret)
+		return dev_err_probe(&spi->dev, ret, "failed to get backlight\n");
+
+	drm_panel_add(&ctx->panel);
+	return 0;
+}
+
+static void bt200_remove(struct spi_device *dsi)
+{
+	struct bt200_panel *ctx = spi_get_drvdata(dsi);
+
+	drm_panel_remove(&ctx->panel);
+}
+
+static const struct of_device_id bt200_of_match[] = {
+	{ .compatible = "epson,panel-bt200", },
+	{ }
+};
+
+MODULE_DEVICE_TABLE(of, bt200_of_match);
+
+static const struct spi_device_id bt200_ids[] = {
+	{ "panel-bt200" },
+	{ /* sentinel */ }
+};
+
+MODULE_DEVICE_TABLE(spi, bt200_ids);
+
+static struct spi_driver bt200_driver = {
+	.probe = bt200_probe,
+	.remove = bt200_remove,
+	.id_table = bt200_ids,
+	.driver = {
+		.name = "panel-bt200",
+		.of_match_table = bt200_of_match,
+	},
+};
+
+module_spi_driver(bt200_driver);
+
+MODULE_AUTHOR("Andreas Kemnade <andreas@kemnade.info>");
+MODULE_DESCRIPTION("bt200 panel driver");
+MODULE_LICENSE("GPL");

-- 
2.47.3

