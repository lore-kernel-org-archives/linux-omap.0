Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284975;
	b=ywJhAHzo0IoGRmq4r5LZzYBYHsnPQVqP3XH4pkfp1KgFjxL1QacTcZVec1JUTf9yKIZX
	 DhGoyJLvvPW4IqRWctP/c4lsD4UJe32TurKepaxC58SHr8STS6R4K2KPQ+am+SXBzWz0p
	 ThNhjifn4wW43azA+CQ721LtoZhOl6bCaDsEAwiC43uwPymH7vopo+Xm8l+j6tK9hxn2h
	 xjSUJyrtG9p28pykGFpavzI+oFHfWdn7udOGfAsg8jAZfc29aI/jcSDLDaexWf9Kgv2QV
	 e46ipG4oqJadOgo7tur7NfzSkKbF4rv6o2WpOa5gMflWT4b6Q4HGVAxnrAEme0+1MwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284975;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=c0gRm6LVxqd7CCiBAOiEUUfptiOj/aK0i6W9OgVdTAo=;
	b=pKFmeplJM/U+g6LRn/zrByzyTUev+TqKisT+0jlrKhWGGAmHtimznL2TBPo9uOB8bdGh
	 J5Z1GhqnLnDq0yXQ2Zfx7rgpozWDtttopu03CvEpngcgr5qd7y76Ud5f6b6df4URVU4xb
	 SmSkhpwwd/r+u7nYkR1NHi13vj22EgjYuGvv1E/X2sbo8cgb6ChxYmiEZDCgYogpU45iU
	 +GjAGZDEuC8j9EBs63QlxD3F/EayGER3qfNBZxnfs62nBqnEKjSEU99gD/lhx2i4UlX0k
	 unF160IhJJGc8nuFQBY2XueJWHJng6v43FV9ctVGOLZENH78sZR6jzhi/sagQyxHPtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=UrRiH8ug;
	arc=none smtp.remote-ip=185.136.64.227
Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27404606A32D
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 08:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27404606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=UrRiH8ug
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 202612030802518e114554e7000207e2
        for <linux-omap@vger.kernel.org>;
        Thu, 03 Dec 2026 09:02:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=c0gRm6LVxqd7CCiBAOiEUUfptiOj/aK0i6W9OgVdTAo=;
 b=UrRiH8ugZzJw7sroNH/X0bpzfyf8H0Op4Gj9IidLVglfy0bcjSK4hNt365eD9+zlbFUXyH
 pDtHP4SzLhGjhnLJT427G59iBIUvGYzcd9z3FHYQ3WoWtVG7v+GR/7bLbJC4HIT7biR5qF47
 UTIy+t67TxdDR0Po8qfCXObXyvgzt48InceF+QxCuAQqjAiiCQghZyPpwBGn9E3biGy/8jYS
 ydL4p9zb977TUASgNy0sgu2d8OJYcUtJFhpkffKydwSvbGUSy9Reb5rkBGh4w0qO+jXQJ9gC
 yghuu0aspyqafeTfcGjwOvCB6h13o1AZImX4Mzrvv1d/uk3xUhljLtsA==;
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
	stable@vger.kernel.org
Subject: [PATCH 4/4] i2c: omap: Reset the controller after arbitration loss
Date: Thu,  3 Dec 2026 09:02:40 +0100
Message-ID: <20261203080245.572992-5-alexander.sverdlin@siemens.com>
In-Reply-To: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
References: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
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

On arbitration loss the controller clears CON.MST and drops off the
bus, but the driver only reports -EAGAIN and leaves the controller as
it is. After every other bus error the controller is reset and
reinitialized.

The reset was dropped by commit b76911d2fe14 ("i2c: omap: don't reset
controller if Arbitration Lost detected"), arguing that AL is reported
correctly and that the driver never creates the condition of advisory
1.94 (OMAP3) / erratum i595 (OMAP4), "After an Arbitration is Lost the
Module Incorrectly Starts the Next Transfer", as it always sets MST and
STT together. This only considers losing arbitration to another master,
which finishes its transfer with a STOP. Losing it to a glitch is
different. On AM335x, with SCL briefly pulled low during a read, the
controller reports AL and is left with

  CON=8000 STAT=1000 (BB) IE=601f BUFSTAT=8003 CNT=0003

i.e. no longer master, the bus considered busy as no STOP follows, and
the interrupts of the aborted read still enabled. Without a reset, BB
stays set:

- omap_i2c_wait_for_bb() after the failed transfer and again before the
  next one waits the full second each time, until it gives up in
  omap_i2c_recover_bus().
- About a second after the AL, with no message in progress, the
  controller raises XRDY, which can't be acked. With the stale receiver
  flag this was ignored, resulting in an endless interrupt storm, until
  "i2c: omap: Abort the transfer on persistent wrong-direction status".
  Now the interrupts are disabled, and the next message times out after
  another second.

Only that timeout resets the controller. The bus is unusable for more
than three seconds:

  [  214.816380] omap_i2c 44e0b000.i2c: Arbitration lost
  [  215.891106] omap_i2c 44e0b000.i2c: Unexpected status 0x0010, bus lost

and the next read times out at 218.0 s.

Reset and reinitialize the controller before returning -EAGAIN. This
clears BB, and the bus-free detection of the BB-bit workaround runs on
the next transfer.

Fixes: b76911d2fe14 ("i2c: omap: don't reset controller if Arbitration Lost detected")
Cc: stable@vger.kernel.org
Cc: Alexander Kochetkov <al.kochet@gmail.com>
Reported-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/i2c/busses/i2c-omap.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index af8364df32582..c9c70e9b3f3be 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -782,8 +782,12 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
 		return -EIO;
 	}
 
-	if (omap->cmd_err & OMAP_I2C_STAT_AL)
+	if (omap->cmd_err & OMAP_I2C_STAT_AL) {
+		/* No longer master, start over from a known state */
+		omap_i2c_reset(omap);
+		__omap_i2c_init(omap);
 		return -EAGAIN;
+	}
 
 	if (omap->cmd_err & OMAP_I2C_STAT_NACK) {
 		if (msg->flags & I2C_M_IGNORE_NAK)
-- 
2.56.1

