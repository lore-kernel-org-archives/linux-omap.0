Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074815;
	b=EY2myh0qCr/Pge8g4jGKY4mYUxsUSlD7fCQOyGS0D7E3SMoBXXlPzkgCxipG2v41QSWj
	 dsZACGJ1b7RfVbzcn3AEH0H4nOMJXbljVrGM5oMa9ijCrY9fn4en70KJ7dPo55pvO07uf
	 4GLBRmSFRfuljVvq7HxNMm0Pm7KMYmLy2rogG01kn4qeWV5B7wHXHskOG1tRt5k0M69wS
	 SlZV/iLxyJAKFzHhSK/mIcsN5ocdCcpcyCMptvYnp26a6Ag9jjKrV97+A0a/38gcdbsEr
	 zcCSs7FxhuhmJF3vo8nif9leXexWVALUvpkR9nqJNqp33T70A9ullddfBC3FisolbJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074815;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jtzBxC90HfE3At+OgjqLD3KtUd/eg4rWWGYgRrEG66o=;
	b=cJnG97D0R7gIRaTbyxy4g6Q0ZWOVEl1FmU+wKXS0czMetrJrh6wPNRrOJvATBtbaZWtB
	 U5B/EphYZsEYWQJOdCqOofapWHZriRAb3zk9eKhrqVktrB8xbslvnyA0LLZMG35LNwEXG
	 5n5z+Vt3Uo8iC64r2hpFpwjd43/W4mDohXrTgXzdbr//GPulwmCnKDMoeWUltb3EWoSwU
	 /ZIu7AIIwRMLd5iEdOaTIax0ymPUp8WO40fzL5T4GisrH4dIzjrQU3z8IsGla2DRsT5G6
	 W/sgiaon1bDYEi6FMo72d/d+GUhEdH5nL5VptYl5celKoN5N/rO92gMtfWZ+dDj3A2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=iKeQy21M;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4040D606A31A;
	Mon, 30 Nov 2026 21:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4040D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=iKeQy21M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Subject:To:From:Reply-To:Cc:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=jtzBxC90HfE3At+OgjqLD3KtUd/eg4rWWGYgRrEG66o=; t=1796074814; x=1797284414; 
	b=iKeQy21MbWMWaU2bhJFGryau7ZJ8p1YKqW8WcY2fADAXx7sb/9UZx8G0w9qIPpoZRLWcS5gPgJP
	S1p0QrtrcctMM6lPEorq7lgrwR4YjwLip/Rc9MsPWogBwBQtbXHtvsECo1MKnZxiITjZA/FiB8l/4
	/AXHD4MaEJsiaqycC3hY2jiwDyLaW8HzoLN9NXt/w2NpPGrSC4hXPe/YD4Nmmh1t4hIDHDPiIFoVU
	aPMG5AZDZpBk6rV6iU/ImqECHj36plvGXI7J8Zz0vNn2NtNmd7We5pHL+IhwEvg7ew0XfrHx5NxOP
	X/b54Ri2ErSguZM9XtEIoXEhGRN8MxqjSz6g==;
From: Andreas Kemnade <andreas@kemnade.info>
To: aaro.koskinen@iki.fi,
	andreas@kemnade.info,
	khilman@baylibre.com,
	rogerq@kernel.org,
	tony@atomide.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-omap@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2] ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature sensor
Date: Mon, 30 Nov 2026 22:38:25 +0100
Message-ID: <20261130213825.3927544-1-andreas@kemnade.info>
X-Mailer: git-send-email 2.47.3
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

The Jorjin SOM on that board has a temperature sensor.
Type indentified by looking at default values and register width.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Changes in v2:
 - style corrections

 arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
index d51913620f06b..bacc03f27a4e5 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
+++ b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
@@ -413,6 +413,12 @@ tlv320aic3x: codec@18 {
 		reset-gpios = <&gpio2 23 GPIO_ACTIVE_LOW>;
 	};
 
+	temperature-sensor@48 {
+		compatible = "ti,tmp102";
+		reg = <0x48>;
+		label = "som";
+	};
+
 	mpu9150: imu@68 {
 		compatible = "invensense,mpu9150";
 		reg = <0x68>;
-- 
2.47.3

