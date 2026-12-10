Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900973;
	b=BOKE63jZ70SF5qQ4mv4AfZsQMgYYnHZ0H/LU+sMThw6ib1A1YSwa9unTUTiA4VETv+2S
	 kUCJKorPKqN/Xr9oMJ4DrDdZyY1dJ1HUYNVdJh4XbCCjoUNQSRg8JiFbc19AsbD9Hh70f
	 26X1xTLEq/vUGE6VRGeZe0Mfc7SjVfnmCPk5zX6zxceDf8X6H6vVS94Hgn/0mBB0CKly5
	 OSCphvexRkKiA5iCgezGy9eY4y2VlVYeBBHsYVWOquWUY2Lp+4zAa/+CJPM8CM8FTj2sm
	 wE2hDb762Te6A9VBPhJ2P9l1V9RqBWEreVNP9W03F9zY5pk9gQD/dqwtAh4L8YxYU2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900973;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=0AQIoEYxbhx0cFgyS0Ophq3WJdfAPCCIcPowadyOM4Y=;
	b=ZOKh/1w1PGWMQHu2IJsQeO/6kN1+mbBy45xEHfq7Jrl/h3YizLVBQsZuDfftk8Rt5+bp
	 yvB/fST0/3HpuR4v4Wpymw5pQWMj2lhAwIHCZK8W7s6ADkY0RuCOPS89TH4ci0KRw+llc
	 +n6fgnsQ2sFBiHTREfM2IsmmsFckFpufAyY/6LEACkEixk6iGklbcJi2QYNc00fB/4PLN
	 8D8ugbzbIMr26h/PHNLuu0qGkEq37VO5lIadCzAOctz2ss4t2vXfhdZ0HdAWctucF3dYX
	 GGEugvUq42s6LwY7Bd3Oz6ZKUlvaqN3uLo94rlb7KtMZ6d9gdMBbBSPNrCxUMxH2odw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=UZHfq9qp;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C61606A325;
	Thu, 10 Dec 2026 11:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52C61606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=UZHfq9qp
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jlVMm69RVz5B0yy;
	Thu, 10 Dec 2026 19:09:24 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796900964;
	bh=p7J2CIb4WOzACeX6UsFeiX4CInCgq19N0r7eNjbjIHc=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=UZHfq9qp/C49tL/YRBxOHVJ93Xw7KA/PXNXkSkc54J7rtUeEk93Q9tfaRL3m3TTgE
	 BTh6zCdgKjL/5+K+9LFqF6UGCOXK6wY8EgpWkjuFG2i5F9YDGFyEH9NsLi2Zuwm9Ya
	 jEctugfD5k29cs64E5hIuPD/tiTSsV19sXN8Xg91aj12aqdGudOR6/mHQ5TQBXNttC
	 ZokKV70T2NSDaE6UKfm/2yNOnYDJd3kvYancT63uz5D0wwvjZC2islIa1prnLLBisu
	 jiVUn3D2OVb9LbfUbs5cS/K0XsngsQpuXd7aWNuPFqgpSpn12rKkKLQ30tdTD5gzLr
	 CB1uNJ1NM8NdA==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BAB9Geg018669;
	Thu, 10 Dec 2026 19:09:16 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 19:09:19 +0800 (CST)
X-Zmail-TransId: 2afa6b1a885fed0-ddd12
X-Mailer: Zmail v1.0
Message-ID: <20261210190919513Kf5i8mu7QQmOJabHc_5fB@zte.com.cn>
In-Reply-To: <20261210190917080--DFrRQ4TMHC4y8RAiusa@zte.com.cn>
References: 20261210190917080--DFrRQ4TMHC4y8RAiusa@zte.com.cn
Date: Thu, 10 Dec 2026 19:09:19 +0800 (CST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <lee@kernel.org>, <mfd@lists.linux.dev>
Cc: <tony@atomide.com>, <linux-omap@vger.kernel.org>,
        <support.opensource@diasemi.com>, <patches@opensource.cirrus.com>,
        <ckeepax@opensource.cirrus.com>, <alexander.sverdlin@siemens.com>,
        <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYzIDEvM10gbWZkOiB0cHM2NTIxOTogRml4IHRoZSBUUFM2NTIxNCBtYWluIElSUSBiaXQgbWFwcGluZw==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BAB9Geg018669
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 10 Dec 2026 19:09:24 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A8864.000/4jlVMm69RVz5B0yy

From: Shao Mingyin <shao.mingyin@zte.com.cn>

The TPS65214 sub-IRQ table has seven entries because INT_SOURCE bit 6
is reserved. Regmap IRQ indexes the table by bit number, so the power
button status on bit 7 accesses the table past its end.

Initialize each entry at its hardware bit index. Bit 6 is implicitly
zero-initialized, so regmap IRQ skips it without reading a status
register.

Fixes: 7947219ab1a2 ("mfd: tps65219: Add support for TI TPS65214 PMIC")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
Changes in v3:
- Add a comment for the reserved bit 6 entry (Lee).

Previous version: https://lore.kernel.org/all/202611271217367487h3LD_GuX64e0UExSRdAR@zte.com.cn/

Build-tested on Linux-next next-20261204 with GCC 8.4.1 for x86_64.

 drivers/mfd/tps65219.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/mfd/tps65219.c b/drivers/mfd/tps65219.c
index caabb84fc740..36a4b6a20f4d 100644
--- a/drivers/mfd/tps65219.c
+++ b/drivers/mfd/tps65219.c
@@ -262,13 +262,14 @@ static const struct regmap_irq_sub_irq_map tps65215_sub_irq_offsets[] = {
 };
 
 static const struct regmap_irq_sub_irq_map tps65214_sub_irq_offsets[] = {
-	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit0_offsets),
-	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit1_offsets),
-	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit2_offsets),
-	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit3_offsets),
-	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit4_offsets),
-	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit5_offsets),
-	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit7_offsets),
+	[0] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit0_offsets),
+	[1] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit1_offsets),
+	[2] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit2_offsets),
+	[3] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit3_offsets),
+	[4] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit4_offsets),
+	[5] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit5_offsets),
+	/* INT_SOURCE bit 6 is reserved, so this entry stays zero-initialized. */
+	[7] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit7_offsets),
 };
 
 #define TPS65219_REGMAP_IRQ_REG(int_name, register_position) \

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.27.0
