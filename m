Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914557;
	b=Hhtbqer4Qj87jjX2UUA4UKBzvUnNs3uB6EyNohjXTUHIQk603iYQv77ZqpFDOW1rspgE
	 k4My3u/1f4+HkJcAaszYuTBYlY06UaV8VpzQLkcMD5tIiLtGUMovmU56Ow+DaDjTS9H6M
	 wlEN6zza9S5Y0SnNnPPrGUe5K+rHuCU2XAe5QtHnV/gQCGXrAhWCGupNMqyG7GWCx1nsX
	 Spf2xZuyozQHJwt5/GL8Y5okokCBeKO71BS2EF/9fdpCe4bQG1pR8ghGIlHpPpyDty1fY
	 7K/Fc9iHDEZnnMMzkJP9WFMRKN15LXTxzE2Biy5MJC0gK2X963eohWF9TcXY3CxYyYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=edng7AmDLfk4pJTA88bqS8gFPEgA9BBKD8YE9G9b4IM=;
	b=V9T4J4ZaSAXM0/vuh4toYX1mOrRumhnzxNOPSlxXWtVNC9Ks7xIrPdZZBtApkuDML4T2
	 e7jUAS1V0p/cWwq9twql1/UmULLhUMIISjYBFI9PXjtemhjZma1p/JbEg1L+juPEYS13M
	 cPkg0UpuOScQSBF42xrB6Ysk5wcEfiROC7wh3ax418Un8pN+/bd0m7C8cfypORCii72/f
	 R4Rgx65sxIY+BbUbGj+vE+ugrzxTeQqXXoYAOpaGnjiEpLMWuY41LcqTnlQbQ484Ft8Af
	 7V3K1ny3RzOanB+PJeWwPvUrl6Y2W1NkNayrhGNI7F32tn7PmBaKXFWN5CuomWNpWjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHOKTyT5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841BE606A32D;
	Thu, 10 Dec 2026 14:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OHOKTyT5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFC391F00A07;
	Thu, 10 Dec 2026 14:55:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914557;
	bh=edng7AmDLfk4pJTA88bqS8gFPEgA9BBKD8YE9G9b4IM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OHOKTyT5pKrlJOHbmTRdUWJcffRGQW1pBMmDKo4aLhgh4vXr9s0UOKnyovr3+eTZ8
	 T60pX9fjPScG+RDHUssHT0dWcwnz1rCHNMK7V78qyxzJnUtd+l37+WE7Vbaw+F+6r/
	 MG8Inn2T4xqvbdlfFPsFHlYzrxyJz8wRtGgdhdIKe3S7n0Q1zy9ahwrlkQaL2kas8k
	 vWhDMY5L9vphsRWeikjerPcXUEUPi+5Ei28DbSF/vW/GivHo2Nb6IPGfo1cvbsEmff
	 LLwghs7Kt1HaxGjlju8kzW4vIZUJKRxUzD/vhxbBnwmzYQOLMSxeP7wZC3/k4QXFnt
	 j+2TwuNbCXdCg==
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
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 5/9] regulator: tps65910: Fix OOB read and bit shift in external sleep config
Date: Thu, 10 Dec 2026 14:54:20 +0000
Message-ID: <20261210145513.2606807-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210145513.2606807-1-lee@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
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
checks, return early in tps65910_set_ext_sleep_config() for unsupported
rails, and use BIT(pmic->ext_sleep_control[id] & 0xFF) for bit_pos.

Fixes: 03746dcbde75 ("regulator: tps65910: Add backup battery regulator")
Closes: https://sashiko.dev/#/bug/linux-ed3bcc60-149e-497b-93aa-50138953c49a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/regulator/tps65910-regulator.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/regulator/tps65910-regulator.c b/drivers/regulator/tps65910-regulator.c
index b99923773701..d42ffc237bf4 100644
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
@@ -822,10 +824,16 @@ static int tps65910_set_ext_sleep_config(struct tps65910_reg *pmic,
 		int id, int ext_sleep_config)
 {
 	struct tps65910 *mfd = pmic->mfd;
-	u8 regoffs = (pmic->ext_sleep_control[id] >> 8) & 0xFF;
-	u8 bit_pos = (1 << pmic->ext_sleep_control[id] & 0xFF);
+	u8 regoffs;
+	u8 bit_pos;
 	int ret;
 
+	if (pmic->ext_sleep_control[id] == EXT_CONTROL_REG_NONE)
+		return 0;
+
+	regoffs = (pmic->ext_sleep_control[id] >> 8) & 0xFF;
+	bit_pos = BIT(pmic->ext_sleep_control[id] & 0xFF);
+
 	/*
 	 * Regulator can not be control from multiple external input EN1, EN2
 	 * and EN3 together.
@@ -1104,6 +1112,8 @@ static int tps65910_probe(struct platform_device *pdev)
 	switch (tps65910_chip_id(tps65910)) {
 	case TPS65910:
 		BUILD_BUG_ON(TPS65910_NUM_REGS < ARRAY_SIZE(tps65910_regs));
+		BUILD_BUG_ON(ARRAY_SIZE(tps65910_regs) !=
+			     ARRAY_SIZE(tps65910_ext_sleep_control));
 		pmic->get_ctrl_reg = &tps65910_get_ctrl_register;
 		pmic->num_regulators = ARRAY_SIZE(tps65910_regs);
 		pmic->ext_sleep_control = tps65910_ext_sleep_control;
@@ -1117,6 +1127,8 @@ static int tps65910_probe(struct platform_device *pdev)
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

