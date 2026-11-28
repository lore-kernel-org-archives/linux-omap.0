Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795907778;
	b=LOqreVQ2xtNvewn4a5dgsCZkcFJa6x8ttvlXXU7za/5YfnUtMsnjqF6MpeF6VpP7dqHl
	 p860kLH5f+0Gk/CEvLQLnI9ULw1D/BUPll/RMxJHwCfPkJnkeV3iOZ9cCBckqGb2zpQ/n
	 TW6ChjrvgGAWIl5SHrF75AuOIRAyLjaOJxqb2mjjT9PPe9NO1lvD9aGvLzrJ6pUXWKF7y
	 wBez2402cb9/uzkYduRkbVSURK33Rhzbri0jiYnb+enUpKJgkQcK1IBM8+f2RNxjgOIu2
	 UT4/qQxC/uj+t5LI0VPmHCK+JXP/K+usrui3jCN704IX7q1IjP88i+hHlU40Ed0FE/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795907778;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eKRbt1nHVsbaZfSgDjvBYzsvqAewoyVfPWsUeJzM1n8=;
	b=sXG2VH4wyCcRapzr3zxHWqTPcufrkeBDbATj4swqsyyXlnwfsHWgxFRqHH5OUjf0d/ME
	 FonXOEkLpa+9/Byd5mgSzrNDncWdi0hdbfF0SNiqkqHxKmZGJyz6XYZ8gZujR5Dp0OnxR
	 awIQeQAXQP7sVJRwTevl+Asm7balf+WhjzQJIH6LzMbmDZotRcxlkmEpUeLDmnSeE8Y9J
	 rvM0yGjnloJXDlKGoeWmKTI8LqdlvpDNbKat8bWYtt0aimbzgDin3bZ0xKRW/U7bxqIQJ
	 HsILE+Uz8/TrB/3gcg7mXdMHE6bs+8w1RyDbOYuUjKf4AqKUkIHCfM+aV3oCHJ7OX+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=FvG3a+8b;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DD9606A31C;
	Sat, 28 Nov 2026 23:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55DD9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=FvG3a+8b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Subject:To:From:Reply-To:Cc:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=eKRbt1nHVsbaZfSgDjvBYzsvqAewoyVfPWsUeJzM1n8=; t=1795907778; x=1797117378; 
	b=FvG3a+8bVuxIyudRY9pMwWoLD4bWX2En3NoqPdBkNqbFHBx0GR9ilxprvmlzOCWVpuQx8AnCriz
	5Rp2czhNtha2yjPf8V+EGSSD2EEj6J7197WyfireJeng6cwUz76iwCVH89nmj8bhZw4wtMNIbqgze
	/i1qf2fboChcbcDbPTGf7ktjn8pR0XrjPRp4iPYzZWtAuhRiPyYsFF9UFxGzeUnShe0thesMYWcok
	QhMyAk0wKTnirHiDirIj81CTQmH9oOve0hsINTM5D2q/Ls2mVUfEfeQESpV2pfBIbVarfDKchK4w0
	rNMajRm72qTkZzOPZBK+ZrvWuq2Urgk+V3VA==;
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
Subject: [PATCH] ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature sensor
Date: Sun, 29 Nov 2026 00:15:52 +0100
Message-ID: <20261128231552.2067233-1-andreas@kemnade.info>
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
 arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
index d51913620f06b..ee385423c7b76 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
+++ b/arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts
@@ -413,6 +413,12 @@ tlv320aic3x: codec@18 {
 		reset-gpios = <&gpio2 23 GPIO_ACTIVE_LOW>;
 	};
 
+	sensor@48 {
+		compatible = "ti,tmp102";
+		label = "som";
+		reg = <0x48>;
+	};
+
 	mpu9150: imu@68 {
 		compatible = "invensense,mpu9150";
 		reg = <0x68>;
-- 
2.47.3

