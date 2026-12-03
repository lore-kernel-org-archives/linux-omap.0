Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284978;
	b=kkVtcreXBZa0DNRiQEtEqqtvE/YBUOQBcdGk1n2NBRJkfam7UA/uaurZ3Sk6mWKh45Iu
	 9fFr+VEC3rv2BelSK+8KZy33+JHUOl074TIQuD8dKArOQTelUuuxeKtvS+ylb76DPr0Pf
	 GPNplPHjZcYB9BTyUVHq2rEcDUB7IwfPjgC3ZxVT/PD+uuCaW60qIapMUiHRQPGFlk4iU
	 ETQFF1GUpgaOdWX03ajA5EKd7FUsc65M7ync+TlfILHGUvb+8ROUlzM40yOacqb44eRYG
	 72eqdnaP36aqgNrDO5GaSoWNbQPtCoVbhMlF1Z/wfFhPjZaYyLEZfbX8uwMGpbY46ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284978;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=b7MQ6ZSd2ur2OXSew84us+yvHPvSZW4QW1I1hLGvxA0=;
	b=QpJNNKw+im/vTGtphrqfSkqWST483Es4QvoAwAjc1xvb4u8SOHlcuP8U37dU1kK/99yI
	 0RQDvTbTXUKy8nRpHe4OCEqNtLbzfFxVW3BHUTsNIjFPMRaDgClpKmLjivYoPbttYPISz
	 iuna7Nz6PDNRoWU2DjqiSy9R7pTv9CWS3dNyAVCaimCSJ0qNeq8qFgVxZAEnUCPxMsEd7
	 /2kjVBbuY5VA41lDY5rK7oVotdwX65+Ub4Ygmb5KgzJTXI8FN4RxnoQlsDprmjGqTG0QK
	 yjqnY9uAgWGFi+5B/XRESLjYFxcU4El63t1EsJ5kVMCPEIuyWZBjaByLFaEEEcO6NlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=gvX9YhEq;
	arc=none smtp.remote-ip=185.136.65.227
Received: from mta-65-227.siemens.flowmailer.net (mta-65-227.siemens.flowmailer.net [185.136.65.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD40606A322
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 08:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD40606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=gvX9YhEq
Received: by mta-65-227.siemens.flowmailer.net with ESMTPSA id 2026120308025091a6bea25200020785
        for <linux-omap@vger.kernel.org>;
        Thu, 03 Dec 2026 09:02:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=b7MQ6ZSd2ur2OXSew84us+yvHPvSZW4QW1I1hLGvxA0=;
 b=gvX9YhEqNcb8QLT1B+8tD5617LiB0tM39jMD3gQNudC3IGq8UK+w5RnAyRAPFmREpXNnNg
 Cl9oQwnj16vwAfW8hccjOAAL3XBMzRA28qWZmBeU09YCcg/Kffw4YZ3oXErW2nvTCW1yNVSs
 RYimdsmfCF1Oj80sAK9MVyBLvs4f/JAGII6LsnnWGBgdKtZaLNm2hlsYSBkZO9Gol9+nnnp4
 dU6FP86vD1nRmcX7CHUWImWOlfHMPgCh64T3y9FR9FGifD1i2zmfJCyj2Rs0CNwWa7lqsXsc
 QTrzS87TJ+C+kil1anbhR6s/vyVpXg4OhrGNg0VGey+rfDgBbkF7vqbg==;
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
Subject: [PATCH 1/4] i2c: omap: Abort the transfer on persistent wrong-direction status
Date: Thu,  3 Dec 2026 09:02:37 +0100
Message-ID: <20261203080245.572992-2-alexander.sverdlin@siemens.com>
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

omap_i2c_xfer_data() drops enabled XRDY/XDR events while receiving and
RRDY/RDR events while transmitting without acking them. If such an
event persists, the interrupt stays asserted and the IRQ thread is
re-run immediately, finding nothing to do every time.

This happens on AM335x after the bus has been disturbed during a
repeated START, e.g. by pulling SCL low while an EEPROM is being read:

  CON=8001 (EN, STT; MST and TRX cleared) STAT=0010 (XRDY)
  receiver=1 buf_len=128 CNT=0080

The controller has left master mode with a START still pending and
keeps XRDY set, even if acked. The only recovery is the timeout in
omap_i2c_xfer_msg(), but the task waiting there may never run: with an
RT task of lower priority than the IRQ thread (FIFO 50) doing the
transfer on a single core, the storm is endless.

Ack wrong-direction events instead of ignoring them, and read STAT
back. A stale event is gone then and is tolerated. If it is set again,
disable the controller interrupts right in the IRQ thread and fail the
message with -EIO after resetting and reinitializing the controller,
which also restores the interrupt enables. No arbitration loss is
reported in this state, so don't claim one with -EAGAIN.

OMAP_I2C_CMD_ERR_RESET is a driver internal flag in cmd_err, which
otherwise holds STAT bits; bit 15 is not used by STAT.

Fixes: 079d8af24b94 ("i2c: omap: bus: add a receiver flag")
Cc: stable@vger.kernel.org
Reported-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Co-developed-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/i2c/busses/i2c-omap.c | 58 +++++++++++++++++++++++++++--------
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index 6a577db3cb640..4488b777a0359 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -174,8 +174,14 @@ enum {
 #define I2C_OMAP_ERRATA_I207		(1 << 0)
 #define I2C_OMAP_ERRATA_I462		(1 << 1)
 
+/* Driver internal cmd_err flag, not a STAT bit: reset the controller */
+#define OMAP_I2C_CMD_ERR_RESET		BIT(15)
+
 #define OMAP_I2C_IP_V2_INTERRUPTS_MASK	0x6FFF
 
+#define OMAP_I2C_SCHEME_0		0
+#define OMAP_I2C_SCHEME_1		1
+
 struct omap_i2c_dev {
 	struct device		*dev;
 	void __iomem		*base;		/* virtual */
@@ -763,7 +769,8 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
 		return 0;
 
 	/* We have an error */
-	if (omap->cmd_err & (OMAP_I2C_STAT_ROVR | OMAP_I2C_STAT_XUDF)) {
+	if (omap->cmd_err & (OMAP_I2C_STAT_ROVR | OMAP_I2C_STAT_XUDF |
+			     OMAP_I2C_CMD_ERR_RESET)) {
 		omap_i2c_reset(omap);
 		__omap_i2c_init(omap);
 		return -EIO;
@@ -864,6 +871,15 @@ omap_i2c_ack_stat(struct omap_i2c_dev *omap, u16 stat)
 	omap_i2c_write_reg(omap, OMAP_I2C_STAT_REG, stat);
 }
 
+static void omap_i2c_disable_irqs(struct omap_i2c_dev *omap)
+{
+	if (omap->scheme == OMAP_I2C_SCHEME_0)
+		omap_i2c_write_reg(omap, OMAP_I2C_IE_REG, 0);
+	else
+		omap_i2c_write_reg(omap, OMAP_I2C_IP_V2_IRQENABLE_CLR,
+				   OMAP_I2C_IP_V2_INTERRUPTS_MASK);
+}
+
 static inline void i2c_omap_errata_i207(struct omap_i2c_dev *omap, u16 stat)
 {
 	/*
@@ -1053,6 +1069,7 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 {
 	u16 bits;
 	u16 stat;
+	u16 unexpected;
 	int err = 0, count = 0;
 
 	do {
@@ -1060,11 +1077,35 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 		stat = omap_i2c_read_reg(omap, OMAP_I2C_STAT_REG);
 		stat &= bits;
 
-		/* If we're in receiver mode, ignore XDR/XRDY */
+		/*
+		 * Data requests of the other direction don't belong to this
+		 * message. A stale event is cleared by the ack. If the event
+		 * is set again right away, the controller has left the master
+		 * role (e.g. CON.MST cleared with a START still pending) and
+		 * keeps the interrupt asserted. Stop the interrupt here, the
+		 * IRQ thread may otherwise starve the task which would time
+		 * out and reset the controller.
+		 */
 		if (omap->receiver)
-			stat &= ~(OMAP_I2C_STAT_XDR | OMAP_I2C_STAT_XRDY);
+			unexpected = stat & (OMAP_I2C_STAT_XDR |
+					     OMAP_I2C_STAT_XRDY);
 		else
-			stat &= ~(OMAP_I2C_STAT_RDR | OMAP_I2C_STAT_RRDY);
+			unexpected = stat & (OMAP_I2C_STAT_RDR |
+					     OMAP_I2C_STAT_RRDY);
+		if (unexpected) {
+			stat &= ~unexpected;
+			omap_i2c_ack_stat(omap, unexpected);
+			/* Also flushes the posted write of the ack */
+			if (omap_i2c_read_reg(omap, OMAP_I2C_STAT_REG) &
+			    unexpected) {
+				dev_err(omap->dev,
+					"Unexpected status 0x%04x, bus lost\n",
+					unexpected);
+				omap_i2c_disable_irqs(omap);
+				err |= OMAP_I2C_CMD_ERR_RESET;
+				break;
+			}
+		}
 
 		if (!stat) {
 			/* my work here is done */
@@ -1262,8 +1303,6 @@ MODULE_DEVICE_TABLE(of, omap_i2c_of_match);
 
 #define OMAP_I2C_REV_SCHEME_1_MAJOR(rev) ((rev & 0x0700) >> 7)
 #define OMAP_I2C_REV_SCHEME_1_MINOR(rev) (rev & 0x1f)
-#define OMAP_I2C_SCHEME_0		0
-#define OMAP_I2C_SCHEME_1		1
 
 static int omap_i2c_get_scl(struct i2c_adapter *adap)
 {
@@ -1536,12 +1575,7 @@ static int omap_i2c_runtime_suspend(struct device *dev)
 	struct omap_i2c_dev *omap = dev_get_drvdata(dev);
 
 	omap->iestate = omap_i2c_read_reg(omap, OMAP_I2C_IE_REG);
-
-	if (omap->scheme == OMAP_I2C_SCHEME_0)
-		omap_i2c_write_reg(omap, OMAP_I2C_IE_REG, 0);
-	else
-		omap_i2c_write_reg(omap, OMAP_I2C_IP_V2_IRQENABLE_CLR,
-				   OMAP_I2C_IP_V2_INTERRUPTS_MASK);
+	omap_i2c_disable_irqs(omap);
 
 	if (omap->rev < OMAP_I2C_OMAP1_REV_2) {
 		omap_i2c_read_reg(omap, OMAP_I2C_IV_REG); /* Read clears */
-- 
2.56.1

