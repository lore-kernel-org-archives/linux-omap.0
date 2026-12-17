Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499618;
	b=u0SSwpuSTYgvhJlLGRHXXhJO5lu1Sov8bi7FbRfhz149aXzKdr1Ji8MkeTpRcPXm76cv
	 PSRHuJiRng2nTrrtKgd27/zefN411jDDxMepXXBmMjCp/g0CrM46O3f+DLKPdvzhs37Sz
	 0ptwfIq9MLItfdbPGj2WfCjkZ34SsNP0A9FogJ49orHgGHbvCJEnIflWylFoeHKSDGs7g
	 kp4KMrI72qA3cFpKcKAgm9kx2PncQ20G/otzDfd9V5rU/F9m2v5NUkvDPFQsGINa+8osY
	 4gMtrBg23enr0NzMHpYUOWeBKqdz55nC5P9Fo21RRPjvgXpkvcY0JfaltGraoNn+ykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499618;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=TuKotTcmSWMsq4Tl8a/41CBnKc6gbvfrzq/OsL9O6VI=;
	b=tTu1pABGcsXyhcSn3OMxfKQmVJH5BuAQNxVQK6T+ghzuqr7gZfxTcVnlrcdZ65xghz9H
	 FL62Il+DdhRmjVHTb0pJLsPVy6L2KF1sqtBxLM3j58RZfkYfvfvACZPYgBDxcOpb7OdZl
	 +nYg0fL27/j/XnY5mpjmBxpCbGc4M1lyYrftlYS6xS0QxjWEypHSNg2yLBEh6kMD9w2s8
	 lHm0mAq4+7TetrVVJTCi1C5MVEzQ25H4afrx/7YQ9jKJHs9akGwiPOCflnKIPrxs4Clk2
	 vzbpRvX5Lu3zVgzLlGn0hgVBtIH1+fL4PePPFG16C2uvDmne2997B3BkKbmUk55oXiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=QlbXpXsd;
	arc=none smtp.remote-ip=185.136.65.225
Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF06606A32D
	for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 09:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF06606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=QlbXpXsd
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 2026121709265502fb3bf81800020707
        for <linux-omap@vger.kernel.org>;
        Thu, 17 Dec 2026 10:26:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=TuKotTcmSWMsq4Tl8a/41CBnKc6gbvfrzq/OsL9O6VI=;
 b=QlbXpXsdbDx+A//w9t6+mCGfVv9Y6pSOLfqF+D/tU5geJ9ln8OtPBLMPI6LahipHwWlsk5
 SgivoRARvH+9Id69od7rIahQHqNIaABeIGOur8ETeSLTVi9HETWLMa1hb91sZyMEdbOPVtz8
 nz7dUBagFdO6iZiVhva9qJxKMA49mqOygoWxdqXv+479SBzR4f9Y3aGvsXK0b/vbXCeiBFD5
 QQYXkgCLafA8I+eagFcaE+LYvUlO03Qu82NEFVt+y2Wt4dw1UOF3sQCq640GaimIqMEfKrDU
 rcvtXLr5zB07NXqTCiOKA+/hkOMFnsUX9udExfOGGa+OaXw5rvtdVGrA==;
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
Subject: [PATCH v2 3/5] i2c: omap: Never move more bytes than the message has
Date: Thu, 17 Dec 2026 10:26:33 +0100
Message-ID: <20261217092643.1091500-4-alexander.sverdlin@siemens.com>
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

omap_i2c_receive_data() and omap_i2c_transmit_data() trust the caller's
byte count and don't look at buf_len. On RDR the remaining buf_len bytes
are read regardless of how many the FIFO holds. After a disturbance on the
bus this was observed on AM335x when a 128 byte read timed out:

  CON=8402 RAW=0180 (AERR, BF) CNT=001c receiver=1 buf_len=0

The driver had consumed all 128 bytes while the controller still had 28 to
receive: 28 reads hit the empty FIFO (AERR), and any further RRDY would
have written past the end of the buffer. On XDR the remaining buf_len bytes
are written in the same way, truncated to the u8 count, even if the
controller only takes fewer.

Both were done right once. The FIFO support read the RDR and XDR byte
counts from BUFSTAT.RXSTAT and TXSTAT on all IPs, until commit 6d9939f65141
("i2c: omap: split out [XR]DR and [XR]RDY") replaced them with buf_len,
assuming that buf_len "will always contain the correct amount of data to be
transferred". Commit ccfc86635667 ("i2c: omap: fix i207 errata handling")
brought RXSTAT back for the i207 affected OMAP2430/OMAP3 only. The buf_len
checks in the data movers were dropped by commit dd74548ddece
("i2c: omap: resize fifos before each message") for the same reason.
Restoring them was proposed in 2014 [1], but the RFC was never resent. The
trace above shows that the assumption doesn't hold on AM335x either, which
is not affected by i207.

- On RDR and XDR, move the number of bytes the controller reports in
  BUFSTAT.RXSTAT and TXSTAT on all IPs with a FIFO.
- Stop at the end of the message in both directions. If the controller asks
  for more, disable its interrupts, which would otherwise keep firing, and
  fail the message with -EIO after resetting the controller.
- Don't report success if a message completes with bytes outstanding: in
  that case the read buffer was not completely filled.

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
Changelog:
v2:
- only transfer BUFSTAT.TXSTAT bytes on XDR

 drivers/i2c/busses/i2c-omap.c | 64 +++++++++++++++++++++++++++--------
 1 file changed, 50 insertions(+), 14 deletions(-)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index 1ecd6ee144125..d23d38d909862 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -1027,8 +1027,15 @@ static int omap_i2c_xfer_msg(struct i2c_adapter *adap,
 		return -ETIMEDOUT;
 	}
 
-	if (likely(!omap->cmd_err))
-		return 0;
+	if (likely(!omap->cmd_err)) {
+		/* buf_len only counts down in PIO mode */
+		if (likely(use_dma || !omap->buf_len))
+			return 0;
+
+		dev_err(omap->dev, "Transfer ended %zu bytes short\n",
+			omap->buf_len);
+		omap->cmd_err |= OMAP_I2C_CMD_ERR_RESET;
+	}
 
 	/* We have an error */
 	if (omap->cmd_err & (OMAP_I2C_STAT_ROVR | OMAP_I2C_STAT_XUDF |
@@ -1287,12 +1294,25 @@ static int errata_omap3_i462(struct omap_i2c_dev *omap)
 	return 0;
 }
 
-static void omap_i2c_receive_data(struct omap_i2c_dev *omap, u8 num_bytes,
-		bool is_rdr)
+/* The controller wants to move more data than the message has */
+static int omap_i2c_data_mismatch(struct omap_i2c_dev *omap)
+{
+	dev_err(omap->dev, "%s beyond the end of the message\n",
+		omap->receiver ? "Receiving" : "Transmitting");
+	omap_i2c_abort(omap);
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
@@ -1301,11 +1321,14 @@ static void omap_i2c_receive_data(struct omap_i2c_dev *omap, u8 num_bytes,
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
@@ -1314,6 +1337,9 @@ static int omap_i2c_transmit_data(struct omap_i2c_dev *omap, u8 num_bytes,
 	u16		w;
 
 	while (num_bytes--) {
+		if (!omap->buf_len)
+			return omap_i2c_data_mismatch(omap);
+
 		w = *omap->buf++;
 		omap->buf_len--;
 
@@ -1321,7 +1347,8 @@ static int omap_i2c_transmit_data(struct omap_i2c_dev *omap, u8 num_bytes,
 		 * Data reg in 2430, omap3 and
 		 * omap4 is 8 bit wide
 		 */
-		if (omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) {
+		if ((omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) &&
+		    omap->buf_len) {
 			w |= *omap->buf++ << 8;
 			omap->buf_len--;
 		}
@@ -1430,28 +1457,35 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 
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
@@ -1460,8 +1494,10 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 			u8 num_bytes = 1;
 			int ret;
 
+			/* Fill in what the FIFO asks for, not what we have */
 			if (omap->fifo_size)
-				num_bytes = omap->buf_len;
+				num_bytes = omap_i2c_read_reg(omap,
+							      OMAP_I2C_BUFSTAT_REG) & 0x3F;
 
 			ret = omap_i2c_transmit_data(omap, num_bytes, true);
 			if (ret < 0)
-- 
2.56.1

