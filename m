Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904747;
	b=omCiozVd3lZlsGmHzQo5wdYaf0ae1cmn1ZSxyNeaxMU6PCs1RWSDpQ0RndzNhLv84vCj
	 F7rDlORnc2agtgVcANNNPIcy250BE3m+z1wDidOEC0caXadsrA/NaUZUXUIYw8Jce0WCC
	 PPLnK+T3l8wM1xVZw2q9T0KczAC1dfGH1XetlebYvxMIeIPboJG8OJ9hLeuPKXMe/Ukq5
	 /wb8ocEVdUQrfwLEQEh8YYcaa88tbj4z2cyyE8tZk5CV5ANJpKy3hW0W6OZMpIQPANOAm
	 hUYy2uErqhvhAo/t5+BgP64OnHfzeHNfbnD05gTbI+r1NZeszgD9RhAxIyhd96GSw2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904747;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=p7zMu+QEJMupEPVzYWVEWe089H4tBHIdwYRtGyYT8Yo=;
	b=yUoIzSVe1VFQ7RptpkM58SDVOV3HabRaBH6T4fsaniaw0ZCFoUUFfuKMxmy1HNaNljIP
	 +zK5xfs6bUhgJVdWhtzAiWvSCiaEv9fm8kb6tiaN9jdhE16taRWZqcBWTW7w2FrM7HgDr
	 utuuGiOlGDcoBGHOBcrTIjtXbbgUF7KK1RB7LvfK4mc+hU6cebOCMw7g0vex4OVUv+999
	 wBvY63MgEO/Srz/U8qxulgUbc7m2ydnbteVMdT+i8h9R+YlRmnNh4PW8aBwvZnn0XV3/V
	 nK3ggaR6soZik1On5hkegVUJOlmEAg4IOXXvJe5AKcWFkWlCoDxtW1Cb4RgD5r5gCjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lw4LVC3j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591F7606A31D;
	Thu, 10 Dec 2026 12:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lw4LVC3j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796904747;
	b=mk5D1FroPjhrmTTs+cPaSwlu71Yr+CQxkFK3Ga8ziZa96gc/t69I8M9i4v7yYEM6guU3
	 d8pUSELgP9+tsh42AC/6vZPCNEP7gUD8X68OMAG1XpVxcC4/rhsJ6cD1MsX0ZjMcpuL0M
	 Ri+VH3qJJkVPZKFjmitN4Kdku419uIHmieMp2Zltit9fAlnTQHMpUV43gsnw8glhED7lP
	 qYAUNvbd9+VH43375v99HPf2GTwBOSnoIr9a2pW8UQOWZEtS5Sx/7U9QPRJYHChHa0UxI
	 B24KoEYvpfGYMw9Oh91cEZpZ+O106bA5mqeKduBP5rPaqojBpB9oJNuOLi/BLoUfbeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796904747;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=p7zMu+QEJMupEPVzYWVEWe089H4tBHIdwYRtGyYT8Yo=;
	b=dj0HCHBNU3iurUWbxR7GoLcxcUB0O7k9Dez/Y5LYShnMcCDzGVq8jpwLytpoLh6bITXL
	 sbUVF1/AIUMJVBcJXKwEeHS7m05Py7rD5yl4psl4wT5Pc6V+epR0tr7ACHc3hw65yGbui
	 B23wG+1MI6jTnldhFRmJH2RojoTadv977YeT8Y5cKtl9NDyIi0rftE/H5naD0eAgaBs83
	 gwzvkDBlzjkauYaqI9xZnj43laKEZOsg2bwcgYHhFdlqsG3lxAx8lAmpq5YkZ5DKx0IwV
	 tw4g+dllqBMoK4Xp8fK32UYgUpRQcNyiUXDMzEkpXeRBo6d/I0HC/H0ztK9TcsI6qMA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 86F511F00A11;
	Thu, 10 Dec 2026 12:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904747;
	bh=p7zMu+QEJMupEPVzYWVEWe089H4tBHIdwYRtGyYT8Yo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lw4LVC3jzWuau7UirJfqkNnCGrCvP87z+Ic5RJ26fLCT8PlkOr6/sbkDcHeDhRGYU
	 64ukCVLKbqIYw8z3YVPps3lij4kI8SV/ZnENeKaYXCG/8kfHqOrA5MW+AFZYgy5AMX
	 JMV2GN23L0stU3eWBrliGkGg1cqwbhW+bvJxj2QrtBJ0SKJeGgI6tA5Gh/XeHiVyRO
	 b7NnW1AuvFPpTjXZwDiU3FJPH4rWvoorBm+T1H4Nhd3oZ9kCacpakZRr7AQC/SqLqG
	 cdG6SxlFGUOzreHD6Ugu3Lsxa08gKQ3VXhlArL674xEpq7szlveLE/FTqN1ypW7jma
	 zgk+Ev1ALby5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7E8D51FFC;
	Thu, 10 Dec 2026 12:12:25 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:12:25 +0000
Subject: [PATCH] fbdev: omapfb: lcd_mipid: Fix leaks of md and the reset
 GPIO
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-lcd-mipid-v1-1-a4aab16c4280@gmail.com>
X-B4-Tracking: v=1; b=H4sIACiXGmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MD3ZzkFN3czILMFF0jY0sLEwNDo5QUi0QloPqCotS0zAqwWdGxEH5
 xaVJWanIJyACl2loA6iGlZW0AAAA=
X-Change-ID: 20261210-lcd-mipid-23984012dd8a
To: deller@gmx.de
Cc: linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796904744; l=2104;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=Mp96th30mjPncMwbZj8iI4n2pKaPzARNPFyI8z0Qsqs=;
 b=xzKq9tShTd9vATgEatq0gNNIGXoAXCa5Hn0eHkpuLN0Qi1LLKnyD/E+lOB3chQca6/TYEU5/x
 KgN43TuyQXwCr+BSsd0AOwv4YrWVPY5VYNkYcWQxJfPcsXM4L1OM5la
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

mipid_spi_probe() allocates md and then gets the reset GPIO. If
gpiod_get() fails, for example with -EPROBE_DEFER, the function returns
without freeing md.

The reset GPIO itself is also never released. It is not put when
mipid_detect() fails, and mipid_spi_remove() frees md without putting
it.

Free md when gpiod_get() fails, and put the reset GPIO on the
mipid_detect() error path and in remove.

Found with a static analysis tool and checked by hand.

Fixes: 767d83361aaa ("Input: ads7846 - Convert to use software nodes")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on arm (W=1). I don't have the hardware.
---
 drivers/video/fbdev/omap/lcd_mipid.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/video/fbdev/omap/lcd_mipid.c b/drivers/video/fbdev/omap/lcd_mipid.c
index 72c2a56943c2..cd130a333f66 100644
--- a/drivers/video/fbdev/omap/lcd_mipid.c
+++ b/drivers/video/fbdev/omap/lcd_mipid.c
@@ -560,9 +560,11 @@ static int mipid_spi_probe(struct spi_device *spi)
 
 	/* This will de-assert RESET if active */
 	md->reset = gpiod_get(&spi->dev, "reset", GPIOD_OUT_LOW);
-	if (IS_ERR(md->reset))
-		return dev_err_probe(&spi->dev, PTR_ERR(md->reset),
-				     "no reset GPIO line\n");
+	if (IS_ERR(md->reset)) {
+		r = dev_err_probe(&spi->dev, PTR_ERR(md->reset),
+				  "no reset GPIO line\n");
+		goto free_md;
+	}
 
 	spi->mode = SPI_MODE_0;
 	md->spi = spi;
@@ -571,12 +573,14 @@ static int mipid_spi_probe(struct spi_device *spi)
 
 	r = mipid_detect(md);
 	if (r < 0)
-		goto free_md;
+		goto put_reset;
 
 	omapfb_register_panel(&md->panel);
 
 	return 0;
 
+put_reset:
+	gpiod_put(md->reset);
 free_md:
 	kfree(md);
 	return r;
@@ -589,6 +593,7 @@ static void mipid_spi_remove(struct spi_device *spi)
 	/* Asserts RESET */
 	gpiod_set_value(md->reset, 1);
 	mipid_disable(&md->panel);
+	gpiod_put(md->reset);
 	kfree(md);
 }
 




