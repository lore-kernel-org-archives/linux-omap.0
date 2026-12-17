Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499623;
	b=wKkqcG5HTeQofo95X5DfHhM33KGL/1j0fdkh0A7WqMG+76VXL/YmxlHIChpv3MhWgoss
	 FLpxZ/Xt5QoLI2oWepJzA2dad+2KyZPLyV7KRzamATjTU4BwvUIBrp4pgG+MLxkfgydMl
	 s3iFnj9hSZmzo/CC6XlN0Zm3OI0fNMZo/4FzMHhmsRv4R/MwTyNKok40dDU/Jq+Zn6rdf
	 M93RR34A2Eb9/eDQGOGHugOhRwH++5yqUSWVDhAhbU8gVIImxM/i9HKoZZmAqUxT3w6gV
	 yphrGlFys8rR51sIm2tTI7zmIzdw0xJWrFs0suJTb+9cUJO0aXEq0jF2YnVFdJ0Py2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499623;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=wXxAKH1qgiUUgQxm1e1fwqGrJH6nnbgt5oiPghxotWY=;
	b=o0uNM7DyXRuWca+Gxjlp+fiYxxa7Yduptf1E7ef3rbI3yFxvHG/OjuXU0jC7a8mJLQo0
	 IWjBuLwwmHDoNSQWs1OrKZ1rA5DfDQVUr8Aiy0HTnUHpirpesqIL6VhDjHfOUIczaw/PR
	 JpRP3BakgVyGItpKsPIqLMmdkMxMWuemzctxR1jX2eFU3lq6Y4Q/79oYZj85JLIsyIT7g
	 M79ZBe5MD8JDN1Hw5tqg0QlTu5eA5uUv/zMsq1DIQE9gJUmrg+jZ/pE6yb5WMkZsiWIik
	 SQRLO/DwgAw/rnPaTOvNonHEyJt1OevfQvR7WnDRqO+feDWvaYGLL21HC4tUhpDDsVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=H540eScx;
	arc=none smtp.remote-ip=185.136.64.228
Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A62606A32F
	for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 09:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A62606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=H540eScx
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 20261217092654a319f8fe6f00020771
        for <linux-omap@vger.kernel.org>;
        Thu, 17 Dec 2026 10:26:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=wXxAKH1qgiUUgQxm1e1fwqGrJH6nnbgt5oiPghxotWY=;
 b=H540eScx84Tqx8GIIakxcZuxRGHs0XY/rTIMIZAqCWynsTdaEuzHCoCfHoAgJ/x8CDGv9K
 PnYvTv+OCDj6DZD1Pl9Kv5MWtgpary5GOuWz9V7PXuJy3proZ4ybZA2/5EIB1IakXvATdu2u
 zUauLqnk2Tr894pSY0npmd8/xQssQFIC1idmoVYkwsGcLkCgI/LbOawAVbBE+KxdlGs0RRoO
 anRx209X7Pv7UFBe2e+p09StnNizRSFRrWp8+qEiApsjYAXqcBMZS56L+PQiWEg0usiNFLeh
 18ujtIDCkfmUNCnJVEUAsULVVwTWBCi/zOj/xVIAx/UxEkqdcF87ZZPQ==;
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
Subject: [PATCH v2 2/5] i2c: omap: Abort the transfer on persistent wrong-direction status
Date: Thu, 17 Dec 2026 10:26:32 +0100
Message-ID: <20261217092643.1091500-3-alexander.sverdlin@siemens.com>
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

omap_i2c_xfer_data() drops enabled XRDY/XDR events while receiving and
RRDY/RDR events while transmitting without acking them. If such an event
persists, the interrupt stays asserted causing IRQ storm.

This happens on AM335x after the bus has been disturbed during a repeated
START, e.g. by pulling SCL low while an EEPROM is being read:

  CON=8001 (EN, STT; MST and TRX cleared) STAT=0010 (XRDY)
  receiver=1 buf_len=128 CNT=0080

The controller has left master mode with a START still pending and keeps
XRDY set, even if acked. The only recovery is the timeout in
omap_i2c_xfer_msg(), but the task waiting there may never run: with an RT
task of lower priority than the IRQ thread (FIFO 50) doing the transfer on
a single core, the storm is endless.

Ack wrong-direction events instead of ignoring them, and read STAT back.
One stale event will be cleared. If it is set again, disable the controller
interrupts right in the IRQ thread and fail the message with -EIO after
resetting and reinitializing the controller.

The interrupt enables are restored from iestate, which is set up in
omap_i2c_init(), but overwritten with the IE register on runtime suspend.
IE is now 0 if the controller suspends before a reset, and the interrupts
would never be enabled again. Don't save IE on suspend, it only ever holds
iestate otherwise. Also reset the controller when the START condition
doesn't complete on the controllers with b_hw set.

Fixes: 079d8af24b94 ("i2c: omap: bus: add a receiver flag")
Cc: stable@vger.kernel.org
Reported-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Co-developed-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
Changelog:
v2:
- interrupt enable bits are restored from iestate (unmodified since
  omap_i2c_init())

 drivers/i2c/busses/i2c-omap.c | 66 ++++++++++++++++++++++++++++-------
 1 file changed, 54 insertions(+), 12 deletions(-)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index 8eae59f2a4373..1ecd6ee144125 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -184,6 +184,9 @@ enum {
 #define I2C_OMAP_ERRATA_I207		(1 << 0)
 #define I2C_OMAP_ERRATA_I462		(1 << 1)
 
+/* Driver internal cmd_err flag, not a STAT bit: reset the controller */
+#define OMAP_I2C_CMD_ERR_RESET		BIT(15)
+
 #define OMAP_I2C_IP_V2_INTERRUPTS_MASK	0x6FFF
 
 #define OMAP_I2C_SCHEME(rev)		((rev & 0xc000) >> 14)
@@ -240,7 +243,7 @@ struct omap_i2c_dev {
 						 * the I2C bus state
 						 */
 	unsigned		receiver:1;	/* true when we're in receiver mode */
-	u16			iestate;	/* Saved interrupt register */
+	u16			iestate;	/* Interrupts to enable */
 	u16			pscstate;
 	u16			scllstate;
 	u16			sclhstate;
@@ -974,6 +977,7 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
 					omap_i2c_disable_pio_irqs(omap, pio_irq_mask);
 				}
 
+				omap_i2c_reinit(omap, polling);
 				return -ETIMEDOUT;
 			}
 			cpu_relax();
@@ -1027,7 +1031,8 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
 		return 0;
 
 	/* We have an error */
-	if (omap->cmd_err & (OMAP_I2C_STAT_ROVR | OMAP_I2C_STAT_XUDF)) {
+	if (omap->cmd_err & (OMAP_I2C_STAT_ROVR | OMAP_I2C_STAT_XUDF |
+			     OMAP_I2C_CMD_ERR_RESET)) {
 		omap_i2c_reinit(omap, polling);
 		return -EIO;
 	}
@@ -1131,6 +1136,25 @@ omap_i2c_ack_stat(struct omap_i2c_dev *omap, u16 stat)
 	omap_i2c_write_reg(omap, OMAP_I2C_STAT_REG, stat);
 }
 
+static void omap_i2c_disable_irqs(struct omap_i2c_dev *omap)
+{
+	if (omap->scheme == OMAP_I2C_SCHEME_0)
+		omap_i2c_write_reg(omap, OMAP_I2C_IE_REG, 0);
+	else
+		omap_i2c_write_reg(omap, OMAP_I2C_IP_V2_IRQENABLE_CLR,
+				   OMAP_I2C_IP_V2_INTERRUPTS_MASK);
+
+	/* Flush the posted write */
+	omap_i2c_read_reg(omap, OMAP_I2C_IE_REG);
+}
+
+/* Fail the message, omap_i2c_xfer_msg() resets the controller */
+static void omap_i2c_abort(struct omap_i2c_dev *omap)
+{
+	omap_i2c_disable_irqs(omap);
+	omap->cmd_err |= OMAP_I2C_CMD_ERR_RESET;
+}
+
 static inline void i2c_omap_errata_i207(struct omap_i2c_dev *omap, u16 stat)
 {
 	/*
@@ -1320,6 +1344,7 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 {
 	u16 bits;
 	u16 stat;
+	u16 unexpected;
 	int err = 0, count = 0;
 
 	do {
@@ -1327,11 +1352,34 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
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
+				omap_i2c_abort(omap);
+				break;
+			}
+		}
 
 		if (!stat) {
 			/* my work here is done */
@@ -1876,13 +1924,7 @@ static int omap_i2c_runtime_suspend(struct device *dev)
 {
 	struct omap_i2c_dev *omap = dev_get_drvdata(dev);
 
-	omap->iestate = omap_i2c_read_reg(omap, OMAP_I2C_IE_REG);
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

