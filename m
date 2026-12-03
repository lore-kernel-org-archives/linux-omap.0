Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284975;
	b=I4bq/XF3uy2NOZ51TSmR9CWgtPKrCfLOuFZH/Vgv2zSzJhr1KwQwIOU+PnpIlG04sLkm
	 UWrNXpTO9Di9MJchcZ1Nyw1cT6u+0pGoUfElXlJTOO/cPi72KYPNNivGKFVwYEs4egZaB
	 u0CspnTI+ersKzXguCkbcQabAK6MFzFGKTaAiuXVCsYy9aOj+yER4qGKFxgw610P/lFD/
	 1l/qg4wICanBIrOkWP2fCPtXafNA8S6/EwUD28Yvz5FWHucUF8Uk5h0m93corPyyeCo61
	 IvkEgE7ncFkLFsmNpiVqGI8/HWDwuebddVz3tZ0tZM6XkCTiXxYFkYy6oCB4XQtFtkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284975;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=cwCRzbtn33tAjEePhsjQpOXN3WgqLMPirznxpHbgx7A=;
	b=1UNvvSkC1uNff5XjIUGCsGV2vv++WyaFc/7nfr+HEjSx+RTYD5thlT/ujFsJsSai3ihq
	 +y9kGOdxiNv5x5ArQupPz2zRIgt6HR+/kyVgUe+dW4z+RaHTa16twl/zAL7al+6JHowvk
	 ezpmVAfZbBjMBnK+X9GM5LtHsCz/wqjHgMG9sMUos3q3AyLkvYBrQtksXK+Fj6M8JIP1V
	 Uzod64lpzC0Qq53brKrUMFHQeTUoWSb1Eh/fa55ofblCAt0WcLDIn8SFsi0L4SY7w4GNI
	 xf9H75PY1vK8qUOHZHgN/Q89pR5l/zWabb5sc7J11Y2X7WSwbTSyfOHbl8RL+UlWRlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=L6nSJVv0;
	arc=none smtp.remote-ip=185.136.64.225
Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430B5606A333
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 08:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430B5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=L6nSJVv0
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 202612030802500b76604bf60002073a
        for <linux-omap@vger.kernel.org>;
        Thu, 03 Dec 2026 09:02:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=cwCRzbtn33tAjEePhsjQpOXN3WgqLMPirznxpHbgx7A=;
 b=L6nSJVv0fIjHUSLYbSwEgUCr7fDNGHLq2FkIoc0GYNPOiO6HgSifHxB86/gAzdGMYDteSL
 bnFwlvsx6DMRsSwg1B3oRcT/MOmcubc8QPZXTSllklUoAxDoV7OGJTGOE1xBA8cMPqFkGMHq
 GncagC2D1Qa3H9u8egjHeQtzLuFK0As34qoqkmynkEuPDZm6dqHFfdiI9i6gZX8so9bnNPRt
 5n1fERZP2jUJWgp3IRHHM2tasRWS4JyWuQIXMBU5Bf+YFejO513XjSLWjqFEUgDUSalTlfsa
 rVJ6X9JLaoGFIxfOZH4tH4A6+km8G1JPcaV/WiWaKJ8yvSePKSRZJVZA==;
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
Subject: [PATCH 2/4] i2c: omap: Never move more bytes than the message has
Date: Thu,  3 Dec 2026 09:02:38 +0100
Message-ID: <20261203080245.572992-3-alexander.sverdlin@siemens.com>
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

omap_i2c_receive_data() and omap_i2c_transmit_data() trust the caller's
byte count and don't look at buf_len, which is a size_t and wraps
around. On RDR the remaining buf_len bytes are read regardless of how
many the FIFO holds. After a disturbance on the bus this was observed
on AM335x when a 128 byte read timed out:

  CON=8402 RAW=0180 (AERR, BF) CNT=001c receiver=1 buf_len=0

The driver had consumed all 128 bytes while the controller still had 28
to receive: 28 reads hit the empty FIFO (AERR), and any further RRDY
would have written past the end of the buffer.

Both were done right once. The FIFO support read the RDR byte count
from BUFSTAT.RXSTAT on all IPs, until commit 6d9939f65141 ("i2c: omap:
split out [XR]DR and [XR]RDY") replaced it with buf_len, assuming that
buf_len "will always contain the correct amount of data to be
transferred". Commit ccfc86635667 ("i2c: omap: fix i207 errata
handling") brought RXSTAT back for the i207 affected OMAP2430/OMAP3
only. The buf_len checks in the data movers were dropped by commit
dd74548ddece ("i2c: omap: resize fifos before each message") for the
same reason. Restoring them was proposed in 2014 [1], but the RFC was
never resent. The trace above shows that the assumption doesn't hold
on AM335x either, which is not affected by i207.

- On RDR, drain the number of bytes the FIFO reports in BUFSTAT.RXSTAT
  on all IPs with a FIFO. This is what the register is meant for.
- Stop at the end of the message in both directions. If the controller
  asks for more, disable its interrupts, which would otherwise keep
  firing, and fail the message with -EIO after resetting the controller.
- Don't report success if a message completes with bytes outstanding:
  in that case the read buffer was not completely filled.

Link: https://lore.kernel.org/all/1417294803-14729-2-git-send-email-al.kochet@gmail.com/ [1]
Fixes: 6d9939f65141 ("i2c: omap: split out [XR]DR and [XR]RDY")
Fixes: dd74548ddece ("i2c: omap: resize fifos before each message")
Cc: stable@vger.kernel.org
Cc: Alexander Kochetkov <al.kochet@gmail.com>
Reported-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Co-developed-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/i2c/busses/i2c-omap.c | 60 +++++++++++++++++++++++++++--------
 1 file changed, 47 insertions(+), 13 deletions(-)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index 4488b777a0359..1c7ddc447ecdb 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -765,8 +765,14 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
 		return -ETIMEDOUT;
 	}
 
-	if (likely(!omap->cmd_err))
-		return 0;
+	if (likely(!omap->cmd_err)) {
+		if (likely(!omap->buf_len))
+			return 0;
+
+		dev_err(omap->dev, "Transfer ended %zu bytes short\n",
+			omap->buf_len);
+		omap->cmd_err |= OMAP_I2C_CMD_ERR_RESET;
+	}
 
 	/* We have an error */
 	if (omap->cmd_err & (OMAP_I2C_STAT_ROVR | OMAP_I2C_STAT_XUDF |
@@ -1012,12 +1018,26 @@ static int errata_omap3_i462(struct omap_i2c_dev *omap)
 	return 0;
 }
 
-static void omap_i2c_receive_data(struct omap_i2c_dev *omap, u8 num_bytes,
-		bool is_rdr)
+/* The controller wants to move more data than the message has */
+static int omap_i2c_data_mismatch(struct omap_i2c_dev *omap)
+{
+	dev_err(omap->dev, "%s beyond the end of the message\n",
+		omap->receiver ? "Receiving" : "Transmitting");
+	omap_i2c_disable_irqs(omap);
+	omap->cmd_err |= OMAP_I2C_CMD_ERR_RESET;
+
+	return -EIO;
+}
+
+static int omap_i2c_receive_data(struct omap_i2c_dev *omap, u8 num_bytes,
+				 bool is_rdr)
 {
 	u16		w;
 
 	while (num_bytes--) {
+		if (!omap->buf_len)
+			return omap_i2c_data_mismatch(omap);
+
 		w = omap_i2c_read_reg(omap, OMAP_I2C_DATA_REG);
 		*omap->buf++ = w;
 		omap->buf_len--;
@@ -1026,11 +1046,14 @@ static void omap_i2c_receive_data(struct omap_i2c_dev *omap, u8 num_bytes,
 		 * Data reg in 2430, omap3 and
 		 * omap4 is 8 bit wide
 		 */
-		if (omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) {
+		if ((omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) &&
+		    omap->buf_len) {
 			*omap->buf++ = w >> 8;
 			omap->buf_len--;
 		}
 	}
+
+	return 0;
 }
 
 static int omap_i2c_transmit_data(struct omap_i2c_dev *omap, u8 num_bytes,
@@ -1039,6 +1062,9 @@ static int omap_i2c_transmit_data(struct omap_i2c_dev *omap, u8 num_bytes,
 	u16		w;
 
 	while (num_bytes--) {
+		if (!omap->buf_len)
+			return omap_i2c_data_mismatch(omap);
+
 		w = *omap->buf++;
 		omap->buf_len--;
 
@@ -1046,7 +1072,8 @@ static int omap_i2c_transmit_data(struct omap_i2c_dev *omap, u8 num_bytes,
 		 * Data reg in 2430, omap3 and
 		 * omap4 is 8 bit wide
 		 */
-		if (omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) {
+		if ((omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) &&
+		    omap->buf_len) {
 			w |= *omap->buf++ << 8;
 			omap->buf_len--;
 		}
@@ -1153,28 +1180,35 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 
 		if (stat & OMAP_I2C_STAT_RDR) {
 			u8 num_bytes = 1;
+			int ret;
 
-			if (omap->fifo_size)
-				num_bytes = omap->buf_len;
-
-			if (omap->errata & I2C_OMAP_ERRATA_I207) {
+			if (omap->errata & I2C_OMAP_ERRATA_I207)
 				i2c_omap_errata_i207(omap, stat);
+
+			/* Drain what is in the FIFO, not what we expect */
+			if (omap->fifo_size)
 				num_bytes = (omap_i2c_read_reg(omap,
 					OMAP_I2C_BUFSTAT_REG) >> 8) & 0x3F;
-			}
 
-			omap_i2c_receive_data(omap, num_bytes, true);
+			ret = omap_i2c_receive_data(omap, num_bytes, true);
+			if (ret < 0)
+				break;
+
 			omap_i2c_ack_stat(omap, OMAP_I2C_STAT_RDR);
 			continue;
 		}
 
 		if (stat & OMAP_I2C_STAT_RRDY) {
 			u8 num_bytes = 1;
+			int ret;
 
 			if (omap->threshold)
 				num_bytes = omap->threshold;
 
-			omap_i2c_receive_data(omap, num_bytes, false);
+			ret = omap_i2c_receive_data(omap, num_bytes, false);
+			if (ret < 0)
+				break;
+
 			omap_i2c_ack_stat(omap, OMAP_I2C_STAT_RRDY);
 			continue;
 		}
-- 
2.56.1

