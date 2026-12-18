Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601805;
	b=QrPmR/z300QMvlcE07wprTAVbHSdfy/R1cUqpbTQHd98uxOFonmAxxzQbjgvroNGcDxh
	 RVAPYDa5YM5CILDV6bjOSjQG0Em8w8c2/iczJXA8zee8ZTwRYxYYe7byVU3lDbL41JfwV
	 GT2c+0Crzz2LpLDeTPxAW4axLE1dy6TDI7FtXG0ktJmXWlnxiyqk7l3wgdWc9+tkATfA+
	 q8G+WvTinIr3BcEUacUcr+C2+SEXQ8HNVaJbA+GhFJwxzpDp8q2G8cmjC3zyP2yFYA/ey
	 pfD76ma5ybSCkKXSZjdHnjeKAU4N5iTMcGS4sgTQ2ks3dI0+BhESe5ry+nqINnyn1TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601805;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=AehVnZtCtLEJO5q0Pydg/deUg1M81qsQxUuk+Avd6jA=;
	b=yDOiWkUvdaGHg/Vf8xGtN8ZGeDBHxomgSdJkKLtk/Vupjf13xFYuiZetQV9woFoJzyPk
	 pm+cw3DJp5Aprf588NrlzZO/gSil5NlEw25I2z77s08+P46GBZ8OoVRn8lYGrG5/WGfl/
	 +1iqy03iHNAh5p0UW+EZVgWOX4mVikU/bGT5NNwinLDJ/KFsuIJj8c1gD5noQE2aY2ZQB
	 a4Silp/2YX1evHlYkLzbmILUtswMSHcv1yD+QpK1tOl6y23DlCNiKUzDxQujEakQYxkPd
	 Gb18eDhoDsKVKsvZtAxSxzKKch0QsuKeHK19OGO1y0AgFHRN2tnPl0a7Cp0oHsrq/Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=gWHmV+O+;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69153606A32D
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 13:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69153606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=gWHmV+O+
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261218135000eaee95c7ef000207ce
        for <linux-omap@vger.kernel.org>;
        Fri, 18 Dec 2026 14:50:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=AehVnZtCtLEJO5q0Pydg/deUg1M81qsQxUuk+Avd6jA=;
 b=gWHmV+O+q4vWMlgEqs/M0LhsIx2EFhErqd0p/k99v01l5RnDr0gpfXIie8X2hJdkoJeqGn
 RH7orWQS2b/DDOesHUpry4AsZKv3dnQc68qHryAHVKjzRfdQ/FA+/JqA1PIN5SHCZqnRSS2h
 V/QsqEOFIHbU6+J5LJu/RuSQDjtueje+UXbPv1gqZx1aIakamVlvoyfcH0FSWJibVWLdu3jj
 SB3du2ZA90vmk7bskzsB4u9iwTNQBTlRIXBbyTbK5w+7sgyahpA7ZzT9+4RmcmWeoP5ShpTG
 F0DOzT1j+hrbE+FCj7ruoPCMw8jCtg1WJ+bl7NKqzruzifgX4hxax+vQ==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-i2c@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Vignesh R <vigneshr@ti.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Tony Lindgren <tony@atomide.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Shubhrajyoti D <shubhrajyoti@ti.com>,
	Felipe Balbi <balbi@ti.com>,
	Wolfram Sang <wsa@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	linux-omap@vger.kernel.org,
	Lukas Stockmann <lukas.stockmann@siemens.com>,
	Antoni Pokusinski <apokusinski01@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 5/5] i2c: omap: Reset the controller after arbitration loss
Date: Fri, 18 Dec 2026 14:49:53 +0100
Message-ID: <20261218134956.2170858-6-alexander.sverdlin@siemens.com>
In-Reply-To: <20261218134956.2170858-1-alexander.sverdlin@siemens.com>
References: <20261218134956.2170858-1-alexander.sverdlin@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

On arbitration loss the controller clears CON.MST and drops off the bus,
but the driver only reports -EAGAIN and leaves the controller as it is.
After every other bus error the controller is reset and reinitialized.

The reset was dropped by commit b76911d2fe14
("i2c: omap: don't reset controller if Arbitration Lost detected"), arguing
that AL is reported correctly and that the driver never creates the
condition of advisory 1.94 (OMAP3) / erratum i595 (OMAP4), "After an
Arbitration is Lost the Module Incorrectly Starts the Next Transfer", as it
always sets MST and STT together. This only considers losing arbitration to
another master, which finishes its transfer with a STOP. Losing it to a
glitch is different. On AM335x, with SCL briefly pulled low during a read,
the controller reports AL and is left with

  CON=8000 STAT=1000 (BB) IE=601f BUFSTAT=8003 CNT=0003

i.e. no longer master and the bus considered busy, as no STOP follows.
Without a reset, BB stays set, and omap_i2c_wait_for_bb() after the failed
transfer and again before the next one waits the full second each time,
until it gives up in omap_i2c_recover_bus().

Reset and reinitialize the controller before returning -EAGAIN. This clears
BB, and the bus-free detection of the BB-bit workaround runs on the next
transfer. That detection is only done on IPs newer than OMAP3430/3530 since
commit 23173eae7b9a
("omap: i2c: don't check bus state IP rev3.3 and earlier"). On the older
ones, BB would be wrong after the reset while another master is using the
bus.

Fixes: b76911d2fe14 ("i2c: omap: don't reset controller if Arbitration Lost detected")
Cc: stable@vger.kernel.org
Cc: Alexander Kochetkov <al.kochet@gmail.com>
Reported-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
Changelog:
v3:
- no changes
v2:
- only handle IPs newer than OMAP3430/3530

 drivers/i2c/busses/i2c-omap.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index a0f8c572bf3b5..843bb2bcb87bf 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -1055,8 +1055,16 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
 		return -EIO;
 	}
 
-	if (omap->cmd_err & OMAP_I2C_STAT_AL)
+	if (omap->cmd_err & OMAP_I2C_STAT_AL) {
+		/*
+		 * No longer master, start over from a known state. BB is 0
+		 * after a reset, so only do this if the next transfer waits
+		 * for the bus to be free, as another master may be using it.
+		 */
+		if (omap->rev > OMAP_I2C_REV_ON_3430_3530)
+			omap_i2c_reinit(omap, polling);
 		return -EAGAIN;
+	}
 
 	if (omap->cmd_err & OMAP_I2C_STAT_NACK) {
 		if (msg->flags & I2C_M_IGNORE_NAK)
-- 
2.56.1

