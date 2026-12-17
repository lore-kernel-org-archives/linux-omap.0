Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499618;
	b=QpOqC8glsDmTnLdJM/yu/ePwEIyZrCvyOGJ2WpVY/XCdHwfAa672X/S1NEf0LxA/LPdE
	 rrjLe5CQuwKQnLqasdTRM/ycReuk0W5xu0h8sQKT5a8dIrZEpjc837PWrukHa2zZmeLFy
	 aBJ2lw2/D9agwzSUTHkcoBxB8DcQOZycMGUs2eROMtq8ozLM3akl3DOwPPFo/TKxwjqI8
	 KgrcsuwPDYR0Ea4sWyGpuL1wS4D3iykhRmL3jCCozoWyiBEXgZljT0X3nynUPZ+mQwyRq
	 gPhWvHzGSR+PbU2GUXBvrM/N0Y5+w9iodSk4oQ8Z1UE6/a44iM/k8hfhN2Q2jL0aJyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499618;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=MmO4/CQea493ySyGdRj5fyY+rcGIkPxsgI6jNHdpu1g=;
	b=I8yhHZMlbPe3IkJ/Pgpgly0aVH7CO4HgVMWKlrOv+dH1Og0KmNbx8DHwq74Eb854BsGm
	 6Na0EjBE6d/fHqjeLxIUESdJ297lYY7qPXrOv97z9uwUgMeGpc90pjAmssLovsL/3xAbf
	 sspCmpMVyVBfsWUFu7MxS5K7bgNZHqhymvmBb/fNqTuReG2Kinn1EjSTGm1qIYs+s5xtG
	 aXw3ej1LRXhrKDqc1E7fp9Cq0vQH7TmWsfEiR9ppk/khu2AizXXze59ndUDRiHhE04v5M
	 QkpzRPxPsYdlRCw5HTqEr/j0g9B/OEpy5mSX62f1tRiAsBdSM7RNYDY0sNdKq3TTDvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=FvsJhxnk;
	arc=none smtp.remote-ip=185.136.65.225
Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F174606A32C
	for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 09:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F174606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=FvsJhxnk
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 202612170926546fb85d022800020754
        for <linux-omap@vger.kernel.org>;
        Thu, 17 Dec 2026 10:26:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=MmO4/CQea493ySyGdRj5fyY+rcGIkPxsgI6jNHdpu1g=;
 b=FvsJhxnke9dM1to8qWlhZj7QzHnUE3o91sQLnij8RP9m4dFwBUvSSjLihYLV4Tc5m+TQNW
 EDsyx3Qg/XLSNs6gq56JwvSKPznfZmg37Cno7BS6pBWZvX6Js2c7c2skgbygulV/WRBYn3cQ
 5uPZzo3syPiWOFZnSF8MGDenf7F1K3QsMn4DudkIDlxaQmPotqsWjeoixXZA80TJ14HNiWNa
 Gw+gRgNeyqBgTltrS5HZyoj4yyhjrH7X3ZvPhjlvMK42pFWzt690hyg6DUaRJCg0adla2g3i
 +Dppf49O4xkNgIOlilRKZ4s3KoozwkSBybFmByeiSF8DXM9HzgcuhPRg==;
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
Subject: [PATCH v2 1/5] i2c: omap: Don't reset the controller under the IRQ handler
Date: Thu, 17 Dec 2026 10:26:31 +0100
Message-ID: <20261217092643.1091500-2-alexander.sverdlin@siemens.com>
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

omap_i2c_xfer_msg() resets and reinitializes the controller after a timeout
and after an overrun or underflow without synchronizing with the IRQ
handler. After a timeout, the (threaded) handler may still be running on
another CPU or be preempted on the same one. It then accesses the
controller during the soft reset, and may still move data between the FIFO
and msg->buf after the message has been returned to the caller.

Disable the interrupt around the reset in interrupt mode.

This was found by Sashiko when reviewing changes which make the handler
disable the controller interrupts [1].

Fixes: f38e66e00776 ("omap: i2c: Add i2c support on omap4 platform")
Fixes: 3b2f8f82dad7 ("i2c: omap: switch to threaded IRQ support")
Cc: stable@vger.kernel.org
Link: https://sashiko.dev/#/patchset/20261203080245.572992-1-alexander.sverdlin%40siemens.com [1]
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
Changelog:
v2:
- patch introduced

 drivers/i2c/busses/i2c-omap.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index 2f2ca97944c09..8eae59f2a4373 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -853,6 +853,18 @@ static void omap_i2c_disable_pio_irqs(struct omap_i2c_dev *omap, u16 mask)
 				   mask);
 }
 
+static void omap_i2c_reinit(struct omap_i2c_dev *omap, bool polling)
+{
+	if (!polling)
+		disable_irq(omap->irq);
+
+	omap_i2c_reset(omap);
+	__omap_i2c_init(omap);
+
+	if (!polling)
+		enable_irq(omap->irq);
+}
+
 /*
  * Low level master read/write transaction.
  */
@@ -1007,8 +1019,7 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
 	}
 
 	if (!time_left) {
-		omap_i2c_reset(omap);
-		__omap_i2c_init(omap);
+		omap_i2c_reinit(omap, polling);
 		return -ETIMEDOUT;
 	}
 
@@ -1017,8 +1028,7 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
 
 	/* We have an error */
 	if (omap->cmd_err & (OMAP_I2C_STAT_ROVR | OMAP_I2C_STAT_XUDF)) {
-		omap_i2c_reset(omap);
-		__omap_i2c_init(omap);
+		omap_i2c_reinit(omap, polling);
 		return -EIO;
 	}
 
-- 
2.56.1

