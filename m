Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499625;
	b=wXq6L3Fzp03k+L3Cbk1azct6eJKG2pgpeNjGA+DRG64YKpniIsriYjUFbwchiefsN9LV
	 zwynnYoQ5wc7QvoFf7I9XqdgRhMeWRLIZHdhoV9d6gH6H/roiS2+RAudr5AWq90uAaxCD
	 E6BtAIitelB+WoKUcxYxiapSYj4sK/JJRDt7t2gWq8OuohBHV+zZ4oGQLFcbimodPmP0k
	 IikfeeNzwnzB4MMc4SQf+eM6SQ4kMjH+XfC3GdNwjyCuuDFtnbp7eeiHHaSZ0wNd5v49/
	 u5XkueqDY4OiGlMM4rUKNDBMdtPOH19Ost7ovFUQdTnPw+BRKT9k2+5B4t+15G2x8Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499625;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=y8XJNg9sJEuRJhblAciBRM6EUiyjzHdubAAJU/WE7uM=;
	b=11U0Z6cBIALgCEvwgiLf1mCZ5i7Iy+FAm0OO4ESIOOzXHO6cjkytDU5AQZQmq+Lbnass
	 /zY1oEnJLt/RGPP1x/9txyS5cy+DkPEaAdkds3EH0mbrgtdzdMtGY7yIg3koJZWAmsdyA
	 79DWYFEgYUTGDks5reD8hdPnA0v0lVMB3OZUHju+lB2l9n1va9+gyCkFohPRXApElXDIg
	 26UpnRgk1VAD1iW1rU7XXP6xHlfYbgTs3P7ceMfblF8fDFKyCUHN7WtvLjMIlNfqv1buM
	 kDU1/Mp1CHv0QsA5SvR9BkcZJ/AV9ZhrGoZBtH2Xp8FCYoVnCDFCGiC+ScCHdw5Xzsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=W4rTnnoF;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CF0606A33A
	for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 09:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CF0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=W4rTnnoF
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 202612170926569b2a0408f3000207f7
        for <linux-omap@vger.kernel.org>;
        Thu, 17 Dec 2026 10:26:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=y8XJNg9sJEuRJhblAciBRM6EUiyjzHdubAAJU/WE7uM=;
 b=W4rTnnoFiS0OZL4I+SRPCgr78tc5rLCwa8xC1g6za7hOOHE1zq7pvzPypw6GYaQKQmLjo2
 a20ImzPts0l4v52I6F3a0O7ATnSbch+7OKddWr64Aod/U9mBSz8J+bfVCtufB+AL1uKUVQqq
 TXJbcbfABWOSncHp4FaAxqQCkitUNPiJdgWsTWkcIt7wjGi72BGhszdPZVvP+7Ms3SMbde3v
 7Fs9AVekashBOkrnbPTlZiwb/hva/IXCvXcOMl9O+tePqVtBd/Fj6cv+R4Ac3MzU+RpygaWg
 TpcKRY3mfYwdPT9xb9k4a5fqUA6m8krfSyebkO40IiEPr06QSXcEbARA==;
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
Subject: [PATCH v2 5/5] i2c: omap: Reset the controller after arbitration loss
Date: Thu, 17 Dec 2026 10:26:35 +0100
Message-ID: <20261217092643.1091500-6-alexander.sverdlin@siemens.com>
In-Reply-To: <20261217092643.1091500-1-alexander.sverdlin@siemens.com>
References: <20261217092643.1091500-1-alexander.sverdlin@siemens.com>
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
bus, which is the usual cause of an arbitration loss, so don't reset them.

Fixes: b76911d2fe14 ("i2c: omap: don't reset controller if Arbitration Lost detected")
Cc: stable@vger.kernel.org
Cc: Alexander Kochetkov <al.kochet@gmail.com>
Reported-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
Changelog:
v2:
- only handle IPs newer than OMAP3430/3530

 drivers/i2c/busses/i2c-omap.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index 71574741c4528..94f31a47b00e5 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -1044,8 +1044,16 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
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

