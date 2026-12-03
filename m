Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322777;
	b=u9LYNewS179nWoJW8MDZ+o9PRWUPiw8PZsmXSJxG9c32lvfauZWTi5otRa3tCuvQRVlX
	 Clfz2aKWtgKcPYfQjPEBSfYi5aY3YA6Oscp1zL57eWxq2OsFYxzlHLsmoaGY3LhcnrlYi
	 oLbbxfPkicF6QXLQbb7W6LNSKoxi+U73Y8h1okxR/wJr5AG/a4OljGlgdNEeJmFD4DFGm
	 dOsb33Xy17Xgzw/TqkricyGJQjR8f8/DzseXGN6hpx3jbRFpUs+tfSG9u9fTxmXZIojU7
	 2NKaF5/WPSXFXL9EqS3c/ZKLXPH1jWfXWuPblSgT2EKz3bdPKehXF0ajdFrG3WakyQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HaStpqMCUdFsuZWX2gBU1Waa7uHWehqBqNJWDFRJfBg=;
	b=qPN7+xNJNPW7BMPkG4FJfaU08HJWNns9uhqjTeH5Lx6DyKfhsTNybzxvGrPYh332HOxR
	 FzT5PXZ040Ie5FpXecNOiUF1QQr55H+AkD3WERVYdKLdRcdT11GrKjkYrw53OzmRZN5cY
	 6X06payBJP/YpfRU2WYeryA80VGg8IRuFzwL6BbdT14f0qyKnB5Z6yQNQ6MpWA7Hjv5vQ
	 NL9JhpFiUA+7yecPyeoG9jYriQMZY7EQtvCZVyeYbX4hbQ+GUqKMaiYz9B269PcS+o/aT
	 ihdhKcVZXLP9s9Wn28MtyGOP+wKKASnncT1ebZ9kXrn5ea4FOZcFy7004HVCGpR5OtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jkq+jErP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DC6606A322;
	Thu,  3 Dec 2026 18:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jkq+jErP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9C9D1F00898;
	Thu,  3 Dec 2026 18:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322776;
	bh=HaStpqMCUdFsuZWX2gBU1Waa7uHWehqBqNJWDFRJfBg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jkq+jErPzpWdGUH3FBxiBJBKbhxxLusy08Vq9DPdJApZkzfXdZzxe7twNiDSVv5zs
	 iKo+2Uxx7iwJlkxZ6lZ+jUdOTAXr2Q/lmwyWVMCkuum/tWCwcx9gDRHW0lQdwGk/0O
	 JdSwHDtdfyif2jvJhwET8HsC0iDQK3oBsfPS77WJ+8ENGOH7UzUR6vqoEh9VnpsiVR
	 EGksKd5IwbPcmX5Ub1oXofP3Bi9AGiLCTa2TMhbAqHz2g/SP2eQbELZbanYLcfi0dX
	 XVVVBqGwoWBma6CJKeklRY+VO0815sX6vu4FdPYPiC96eOwcpIdVr/UYgh9+ozzzc9
	 1aiN52ZSLkNeg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Vignesh R <vigneshr@ti.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Imre Deak <imre.deak@nokia.com>,
	Juha Yrjola <juha.yrjola@solidboot.com>,
	Syed Khasim <x0khasim@ti.com>,
	Nishant Menon <nm@ti.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Shubhrajyoti D <shubhrajyoti@ti.com>,
	Felipe Balbi <balbi@ti.com>,
	linux-omap@vger.kernel.org,
	linux-i2c@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] i2c: omap: Check buf_len before buffer accesses in data transfer helpers
Date: Thu,  3 Dec 2026 18:31:08 +0000
Message-ID: <20261203183214.1939736-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203183214.1939736-1-lee@kernel.org>
References: <20261203183214.1939736-1-lee@kernel.org>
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

omap_i2c_receive_data() and omap_i2c_transmit_data() dereference
omap->buf without checking omap->buf_len.  On controllers with
OMAP_I2C_FLAG_16BIT_DATA_REG, any odd-length message reads or writes
one byte past msg->buf and underflows omap->buf_len; FIFO counts
exceeding omap->buf_len also overflow the message buffer.

Guard all omap->buf accesses and omap->buf_len decrements against a
zero remaining length, matching omap_i2c_omap1_isr().

Fixes: dd74548ddece ("i2c: omap: resize fifos before each message")
Closes: https://sashiko.dev/#/bug/linux-288ca65a-55c7-4651-8d27-2629e158106e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/i2c/busses/i2c-omap.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index 6a577db3cb64..4684e0d64cff 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -1003,14 +1003,17 @@ static void omap_i2c_receive_data(struct omap_i2c_dev *omap, u8 num_bytes,
 
 	while (num_bytes--) {
 		w = omap_i2c_read_reg(omap, OMAP_I2C_DATA_REG);
-		*omap->buf++ = w;
-		omap->buf_len--;
+		if (omap->buf_len) {
+			*omap->buf++ = w;
+			omap->buf_len--;
+		}
 
 		/*
 		 * Data reg in 2430, omap3 and
 		 * omap4 is 8 bit wide
 		 */
-		if (omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) {
+		if ((omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) &&
+		    omap->buf_len) {
 			*omap->buf++ = w >> 8;
 			omap->buf_len--;
 		}
@@ -1023,6 +1026,8 @@ static int omap_i2c_transmit_data(struct omap_i2c_dev *omap, u8 num_bytes,
 	u16		w;
 
 	while (num_bytes--) {
+		if (!omap->buf_len)
+			break;
 		w = *omap->buf++;
 		omap->buf_len--;
 
@@ -1030,7 +1035,8 @@ static int omap_i2c_transmit_data(struct omap_i2c_dev *omap, u8 num_bytes,
 		 * Data reg in 2430, omap3 and
 		 * omap4 is 8 bit wide
 		 */
-		if (omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) {
+		if ((omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) &&
+		    omap->buf_len) {
 			w |= *omap->buf++ << 8;
 			omap->buf_len--;
 		}
-- 
2.56.1.911.g883d8bcb20-goog

