Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183783;
	b=xXeH3XowfJ/VOOOZoa6ZaZpv8ANhbp/FSwO+ol2zuVcO5G7hOITdplNfjLhFJQT6glzt
	 /PjxItOU8rKJV2fwWzdUBoVTo32YfK+2wmlB+g4YKYiatXJX/JEYKXBTwBZgsXpPsBxmL
	 8xEoIJ8JKqBG+LsIm2GJ1S8JIIGlvLeOdICCwIOWGTxfqvCsI7LVlP/OS08WCmPBfJiDG
	 0xoypoZ/fiI17JDZzu/J2HZM+Zt9L7ShBc1wacmtY8e+/59ztLYaEUNM0Yd19sTwVvnaz
	 3uniIVNVugHwHt8n+fsMv/F+kwTIqRVUDwRHfyKkQ11/KoLoum22eCBuS32koeRkbIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183783;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V7RW22JUZSxMHPlV6dTz4CcjYcCsBZUsp0dVQpMZRR0=;
	b=bHfZS48Hf7qnDn5tg5VDJRd3bT8VqAGmwsTl+dTGuyGfDbPoemkO1LiiGBvMTqT9TYiZ
	 drAGDB5uCjnt4cqYJq6nS25cxO1MQSjXO80damQOEbvRlPXmUwOXyE45my1Zhd5BZ3HQw
	 yD2FCt9jvyeqZrah0u+H+JLF89b/hDtJnWtNBSkzecjWKy3C9IkGaHvdTh9CQzg4t884R
	 +Cg0DhWTI5ZDF0HIk7hXgS6s9cEbXwxxm8j5NvDS5Ft0hhazVJ1Ai3k4xHcCfg5gCwWVx
	 hM05m1qwcQ/SbG8OLbnrRhnhM1DjqPJJ/r+k7yxPi8RG58En+f1r/1QrndT+AJWAJJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjW3eurV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73088606A31D;
	Sun, 13 Dec 2026 17:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjW3eurV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF6D91F01562;
	Sun, 13 Dec 2026 17:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183783;
	bh=V7RW22JUZSxMHPlV6dTz4CcjYcCsBZUsp0dVQpMZRR0=;
	h=From:To:Cc:Subject:Date;
	b=KjW3eurVSy6Ns0VBUBPtIMNZMVXXqTSmSMwvH8PD3Qi5QQQ96Q/qwevh5bsO9vqyC
	 6ndNTJnmAFlgHLRbviTTRryADJr7O36sBP6wCRFcv8u3upwaT/0N7HZkH+nnFvIiGf
	 Ws2eJS/wafgGv3td5vwOsdlX03z6BBnEceQ410UKeifC5w2KG//rYm4BiNJ9W/aGxu
	 lN7asellH8PivTokeF0KPSFOz/VwS7s6nNd80pO8eH30YOpqFk5LkN3T/H+F0SUHx5
	 OhBbjwlYbXGn3TuGFn8RkIQVxXDSvek42kIAtU0CatdltNRpOhT5hPzY38GmfyjCrI
	 l8jaMQA8fvFyQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Graeme Gregory <gg@slimlogic.co.uk>,
	Eduardo Candelaria <jedu@slimlogic.co.uk>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Laxman Dewangan <ldewangan@nvidia.com>,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3] regulator: tps65910: Fix OOB read and bit shift in external sleep config
Date: Sun, 13 Dec 2026 17:42:47 +0000
Message-ID: <20261213174258.3583965-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

tps65910_regs contains 14 regulators including VBB at index 13, whereas
tps65910_ext_sleep_control has only 13 elements.  Both tps65910_probe()
and tps65910_shutdown() iterate up to pmic->num_regulators and index
pmic->ext_sleep_control[id] out of bounds for VBB.

In addition, unsupported rails such as VRTC use 0, which collides with
VMMC and LDO6 (offset 0, bit 0), and computing
(1 << pmic->ext_sleep_control[id] & 0xFF) shifts by more than 31 bits
whenever regs_offs is non-zero because << binds tighter than &.

Introduce EXT_CONTROL_REG_NONE as a distinct sentinel for rails without
external sleep control (VRTC and VBB), add BUILD_BUG_ON() array-size
checks, reject non-zero external sleep configurations on unsupported
rails with -EINVAL while returning 0 when unset, and use
BIT(pmic->ext_sleep_control[id] & 0xFF) for bit_pos.

Fixes: 03746dcbde75 ("regulator: tps65910: Add backup battery regulator")
Fixes: 1e0c66f49762 ("regulator: tps65910: Sleep control through external inputs")
Closes: https://sashiko.dev/#/bug/linux-ed3bcc60-149e-497b-93aa-50138953c49a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Return -EINVAL with an error message when a non-zero external sleep
   configuration is requested for an unsupported rail, returning 0 only
   when unset (matching shutdown), per Mark Brown
 - Add Fixes tag for the earlier external sleep control commit
 - Submit individually per Mark Brown

 drivers/regulator/tps65910-regulator.c | 27 ++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/regulator/tps65910-regulator.c b/drivers/regulator/tps65910-regulator.c
index ed9628548e3c..6ae58dbace7e 100644
--- a/drivers/regulator/tps65910-regulator.c
+++ b/drivers/regulator/tps65910-regulator.c
@@ -271,9 +271,10 @@ static struct tps_info tps65911_regs[] = {
 	},
 };
 
+#define EXT_CONTROL_REG_NONE			(~0U)
 #define EXT_CONTROL_REG_BITS(id, regs_offs, bits) (((regs_offs) << 8) | (bits))
 static unsigned int tps65910_ext_sleep_control[] = {
-	0,
+	EXT_CONTROL_REG_NONE,
 	EXT_CONTROL_REG_BITS(VIO,    1, 0),
 	EXT_CONTROL_REG_BITS(VDD1,   1, 1),
 	EXT_CONTROL_REG_BITS(VDD2,   1, 2),
@@ -286,10 +287,11 @@ static unsigned int tps65910_ext_sleep_control[] = {
 	EXT_CONTROL_REG_BITS(VAUX2,  0, 4),
 	EXT_CONTROL_REG_BITS(VAUX33, 0, 5),
 	EXT_CONTROL_REG_BITS(VMMC,   0, 0),
+	EXT_CONTROL_REG_NONE,
 };
 
 static unsigned int tps65911_ext_sleep_control[] = {
-	0,
+	EXT_CONTROL_REG_NONE,
 	EXT_CONTROL_REG_BITS(VIO,     1, 0),
 	EXT_CONTROL_REG_BITS(VDD1,    1, 1),
 	EXT_CONTROL_REG_BITS(VDD2,    1, 2),
@@ -822,10 +824,23 @@ static int tps65910_set_ext_sleep_config(struct tps65910_reg *pmic,
 		int id, int ext_sleep_config)
 {
 	struct tps65910 *mfd = pmic->mfd;
-	u8 regoffs = (pmic->ext_sleep_control[id] >> 8) & 0xFF;
-	u8 bit_pos = (1 << pmic->ext_sleep_control[id] & 0xFF);
+	u8 regoffs;
+	u8 bit_pos;
 	int ret;
 
+	if (pmic->ext_sleep_control[id] == EXT_CONTROL_REG_NONE) {
+		if (!ext_sleep_config)
+			return 0;
+
+		dev_err(mfd->dev,
+			"External sleep control not supported for regulator %s\n",
+			pmic->info[id]->name);
+		return -EINVAL;
+	}
+
+	regoffs = (pmic->ext_sleep_control[id] >> 8) & 0xFF;
+	bit_pos = BIT(pmic->ext_sleep_control[id] & 0xFF);
+
 	/*
 	 * Regulator can not be control from multiple external input EN1, EN2
 	 * and EN3 together.
@@ -1104,6 +1119,8 @@ static int tps65910_probe(struct platform_device *pdev)
 	switch (tps65910_chip_id(tps65910)) {
 	case TPS65910:
 		BUILD_BUG_ON(TPS65910_NUM_REGS < ARRAY_SIZE(tps65910_regs));
+		BUILD_BUG_ON(ARRAY_SIZE(tps65910_regs) !=
+			     ARRAY_SIZE(tps65910_ext_sleep_control));
 		pmic->get_ctrl_reg = &tps65910_get_ctrl_register;
 		pmic->num_regulators = ARRAY_SIZE(tps65910_regs);
 		pmic->ext_sleep_control = tps65910_ext_sleep_control;
@@ -1117,6 +1134,8 @@ static int tps65910_probe(struct platform_device *pdev)
 		break;
 	case TPS65911:
 		BUILD_BUG_ON(TPS65910_NUM_REGS < ARRAY_SIZE(tps65911_regs));
+		BUILD_BUG_ON(ARRAY_SIZE(tps65911_regs) !=
+			     ARRAY_SIZE(tps65911_ext_sleep_control));
 		pmic->get_ctrl_reg = &tps65911_get_ctrl_register;
 		pmic->num_regulators = ARRAY_SIZE(tps65911_regs);
 		pmic->ext_sleep_control = tps65911_ext_sleep_control;
-- 
2.56.1.987.g2ec0ab4260-goog

