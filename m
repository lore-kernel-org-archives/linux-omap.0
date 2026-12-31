Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686939;
	b=e1yOYIzCuo2KVcZF13yLzwezxb64mEaz6S15chfe7Ip0amH2JlN4jYKv6Wz95BCfPeCM
	 yEg5zRhIMqGDESqMJlgTiHE/fjN9MEGRadqHeclHV4g63WzdaKZs7xPZhEvKznlWjuDg1
	 DrLwwl6EyNET4Px6Th4NI8ppLnAcs8BGX+Tkjlprm/yljO84gHxnQfY/EHGtbniGhQXW+
	 +pJsy6bcgFuNLisqwqRB1yzTpz01ojmO19IkStIZm00fogtVT6e2ksXJYxHzYHRLWTzNw
	 rNAa7VZxc7Cdb/fOHbf2oijSnn0ExKq0SULsZbGGrQOyvDZaWgOtAA7eMnkX4q9HtiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mNXD9pK7C7o4AGeFh7zoWT9GdgXsHzRPwd4nscir374=;
	b=hD7TOZ523fGA03yg/VrFKZxWA0spQkj5GnuCtyxZPyJbEM0dmNvK5rYW1aUhmmelsLW+
	 QqaC0106v/wvg6k28eAg+lZzosVTiuZ2zQDyL8XQv9qZAKf32CBLTunZXVER/5+OzbCD9
	 Bb0WiTMIUSaE2/koDm3gB8ThtARTq3yF1I9RFde1CdS1Fb8Cu2bXrD/5OnaKmLeeimVl3
	 rq4iYLNyLvTowU7PENZNT45Y/OjoxgXmv7/bGvtpp66nGlhDOnEVzcWGHZn31/bqEiFbB
	 nij7RbZiVz2bgJ+rvJSamhM8kzWWU3Q+p6msHVU8ilZCbx7YSZFI3w1kWtuCXxXtakQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oalqQrUl;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202E5606A697
	for <linux-omap@vger.kernel.org>; Thu, 31 Dec 2026 03:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202E5606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oalqQrUl
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f717c96531so46611035ad.3
        for <linux-omap@vger.kernel.org>; Wed, 30 Dec 2026 19:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686938; x=1799291738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNXD9pK7C7o4AGeFh7zoWT9GdgXsHzRPwd4nscir374=;
        b=oalqQrUlV1we17KFYHANzrv5gLnwWWxskPY+D5NMxhI9/qVrigfKFXHFemhcwhBuuu
         2L4FNFgJ9Xk9h5bVRbkUneHljhlwaG81z3+igbZCuRwjcXpCwiy+FEtPTysf+OQNG9i9
         KMlBxq/+/Apt8wkyfkjhILANSV2JDM4m34TkGJwjniYt5tXTCQVTAT88gYBv8CH4WFrv
         lj2Iy54K48L7J8jePiYOV+hLh1KNMJC534vO0kK51nKSbbndgxmWsJyHZRoQbvVG9ZQV
         CrROXM/BtshIoPZF8jnE21yvBvheuy2IpXMx/ord9psW+d9pU6ISDkzYkuyPKgLPpZ4v
         YVwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686938; x=1799291738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNXD9pK7C7o4AGeFh7zoWT9GdgXsHzRPwd4nscir374=;
        b=l0hWB9dWWh86APUeM6ArKeNfc/Qf9i6B+nugifjtMmZsI1EDw9S6CMM5olGkwgTZTf
         0NtqHdGPu2PB7VtaN+Q5wFwmvtsrlWW6QoWDZbiHxkgCV54elg0c/yLoqt24+XPwyWbj
         2KecMvtC0fRElzV3+SBASsNbSJ6gcXHyBNvaZPVJUmzp8HmKzKqBOfu6s0zdgUfmrm1k
         rWvxcJqTQ84fruEcJQySzyXtFWpsj7wM56run0eQ7UU7npP1eO09IoTwal2IvWWpiCVS
         wilohj06Zl7Kk/SJthEibZSIiOd+fvTsiyWf9qSXxbcn003Y06qq/lCEesDmEf5S10dc
         xn9Q==
X-Forwarded-Encrypted: i=1; AL+hErHiOIJgJ/yy3V5tOq4Fb0wFx0tUjOGGKkuEr3sZy/FyLanESR1Y0l48RG2UhsybBQcrk/Hd4b1pHdoM@vger.kernel.org
X-Gm-Message-State: AB4q+uG45w5r4Vx5LIScnLIH4MQJcUTCIy/ZJpTmhOU262e5Ww4T2UyK
	fD/e47nCfoE6pKpqzbqbp4KG2W20g9cXb9wplMU4u31qy1GMdG8YJGxr
X-Gm-Gg: AZFdTZcASOjxol8P4E/TDTPHNXZfDjTg5OmXEsZBY5iu9SnvKKLWg578IvwTMqsN6Iu
	0Lr3953n5i32AgkH3+LrKEx4kqwNkKgua2HU2GpCLr5ebI5QTy4Ta/pKAJcMkKH4IaeHpECaMn6
	UNEHV/lWevIFihT5PK3tGSmyLDuZTOMjdaIPF6qBG8ZBwQ2VeOA2KOGTJafwdXmxn6eCBpVmuZ1
	iAJQiAsosbsvNVCLZqC/R6YNd/eygW5GD86iseJk9np4TMnZc2QZ0IcRcdY6Xj0xvFl8lnjPNdQ
	ELsD3YWxC97DEOp9FrwdpGqLoDcXLPtxem+sNX4DBhEHKfC3iOfrnb6kzZFj6QijFVut7MzGVtf
	cLEuL/l7dCRdjE2vqDH9ZIF+H4RVieG9/Mt12hGpBY8tcUNRfqyQKEurW9Yo5MhCMEiC5UlIKhb
	u7idr4OHMQRAzi+NJUu9ULZ6uDAGY32gI+Mb9f7GRwrWG2w1Awu1GJRROWVjwi5k5ZM1pIi+ruY
	LIVhu6zeNpAPnKgzyLBClK645U8hhKfLNaRA8ASac4Wt0Cg/cdnP4KKlvwuHm45VSswHWHO5dZ1
	InkPzytlsbNPuwQK6XYsuhF3Qp90ymzAcb44pXPCQbCN1aFc0G9Lpr0hQ6llotpcZ8okNPdtdXo
	53NjK8lBLsuIAaDvtP8WZWgh+4Y93ntstYJ70m2Ms1X0uQvbkbvcYNvA3ZvRO01KcN1vOQPy4MX
	U=
X-Received: by 2002:a17:902:e545:b0:2f7:4a19:f48e with SMTP id d9443c01a7336-2f77215fcd0mr218896835ad.56.1798686938125;
        Wed, 30 Dec 2026 19:15:38 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm25561267b3a.10.2026.12.30.19.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:15:37 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org,
	andreas@kemnade.info,
	khilman@baylibre.com
Cc: aaro.koskinen@iki.fi,
	andy@kernel.org,
	bavishimithil@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	rogerq@kernel.org,
	tony@atomide.com
Subject: [RFC PATCH 2/3] iio: adc: twl6030-gpadc: Expose TWL6032 input 4 voltage
Date: Thu, 31 Dec 2026 12:14:55 +0900
Message-ID: <20261231031457.56-3-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231031457.56-1-carsonwhite060@gmail.com>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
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

Input 4 on the TWL6032 is calibrated for voltage measurements but
is exposed only as a raw temperature channel. A current-sense
shunt cannot derive a current from that raw code alone.

Append a processed voltage channel for the same physical input.
Use the existing conversion and calibration path and leave all
earlier IIO channel indices intact.

Count logical IIO channels separately from physical calibration
entries. The voltage channel reuses the calibration for input 4.

Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 drivers/iio/adc/twl6030-gpadc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
index 59f064c4b..86aa83c16 100644
--- a/drivers/iio/adc/twl6030-gpadc.c
+++ b/drivers/iio/adc/twl6030-gpadc.c
@@ -104,7 +104,8 @@ struct twl6030_gpadc_data;
 
 /**
  * struct twl6030_gpadc_platform_data - platform specific data
- * @nchannels:		number of GPADC channels
+ * @nchannels:		number of physical channels in the calibration table
+ * @num_iio_channels:	number of channels exposed to IIO consumers
  * @iio_channels:	iio channels
  * @ideal:		pointer to calibration parameters
  * @start_conversion:	pointer to ADC start conversion function
@@ -114,6 +115,7 @@ struct twl6030_gpadc_data;
  */
 struct twl6030_gpadc_platform_data {
 	const int nchannels;
+	unsigned int num_iio_channels;
 	const struct iio_chan_spec *iio_channels;
 	const struct twl6030_ideal_code *ideal;
 	int (*start_conversion)(int channel);
@@ -841,6 +843,7 @@ static const struct iio_chan_spec twl6032_gpadc_iio_channels[] = {
 	TWL6030_GPADC_CHAN(14, IIO_VOLTAGE, IIO_CHAN_INFO_PROCESSED),
 	TWL6030_GPADC_CHAN(17, IIO_VOLTAGE, IIO_CHAN_INFO_RAW),
 	TWL6030_GPADC_CHAN(18, IIO_VOLTAGE, IIO_CHAN_INFO_PROCESSED),
+	[15] = TWL6030_GPADC_CHAN(4, IIO_VOLTAGE, IIO_CHAN_INFO_PROCESSED),
 };
 
 static const struct iio_info twl6030_gpadc_iio_info = {
@@ -849,6 +852,7 @@ static const struct iio_info twl6030_gpadc_iio_info = {
 
 static const struct twl6030_gpadc_platform_data twl6030_pdata = {
 	.iio_channels = twl6030_gpadc_iio_channels,
+	.num_iio_channels = ARRAY_SIZE(twl6030_gpadc_iio_channels),
 	.nchannels = TWL6030_GPADC_USED_CHANNELS,
 	.ideal = twl6030_ideal,
 	.start_conversion = twl6030_start_conversion,
@@ -858,6 +862,7 @@ static const struct twl6030_gpadc_platform_data twl6030_pdata = {
 
 static const struct twl6030_gpadc_platform_data twl6032_pdata = {
 	.iio_channels = twl6032_gpadc_iio_channels,
+	.num_iio_channels = ARRAY_SIZE(twl6032_gpadc_iio_channels),
 	.nchannels = TWL6032_GPADC_USED_CHANNELS,
 	.ideal = twl6032_ideal,
 	.start_conversion = twl6032_start_conversion,
@@ -961,7 +966,7 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 	indio_dev->info = &twl6030_gpadc_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = pdata->iio_channels;
-	indio_dev->num_channels = pdata->nchannels;
+	indio_dev->num_channels = pdata->num_iio_channels;
 
 	return devm_iio_device_register(dev, indio_dev);
 }
