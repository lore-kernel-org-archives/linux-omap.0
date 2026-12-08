Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719453;
	b=AE9vtog1dqNi3oTaWqL6CeM3fzhy/JMTDkNO9vg9YzDp8vDYGtbRjPeenmbiS808l5PY
	 heb4HywPYxDDULDX0KB7+aGYJph+BOWR6yNqhSp4JuYbRsKl28O+s12IayuFKK1fAteXv
	 nyPdFfYf7Pbmcw0pmuH/7u5P5nAH+yfzpKCv5fLMQnPrlqk+qvIuGm1o8ziR2mNV9fchG
	 CoThWqpXTmDcbraxqatDaIRXQGKodiSjlbG5ubNCiLuoHyzEQFhRIoejxivJZo0Ex4sKf
	 Lc2xOZ27MdA9A00PIczaZE0ukB3biSzahU1AUdDkv9mJ9s2pu05SPWIxrY0MnJtp0Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719453;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=AtEPum24SZZljy76dvU6I2FbRhgigLT4nh0LlQzRi+U=;
	b=5bLKjf+n4yGRS67D/oQMGxF+tJDJ7BHvRn7RI3GkssSK2yUOCpeaQjPGIkLY4yPXpcQN
	 h85as2zpuSiIlCsaULwJH5fQFDvCNvsMuv4isNMmX1WeY4ZRA/aXxpBGQhS48OFMWX922
	 odll1siEqgYNjKUIrUl+EmiNddx3er+Tcn1fyskmz0GudYPxFJLyB1tCZSpZ/AJV9Qf77
	 frHFz0EwJPKAzOjdpUhmrk6Ir/4ur08rSlDpI5QEB1drTOYfPjHDntBd3bOGrwzi/f6yN
	 3aZYuI0en3vUVWZJQE6W4A1YXvvVSC/Nns1cq1uz0w4BR9nzo5WIdJEYQwuB9U80/hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=jPUyHwEQ;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CDE606A680;
	Tue,  8 Dec 2026 08:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38CDE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=jPUyHwEQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=AtEPum24SZZljy76dvU6I2FbRhgigLT4nh0LlQzRi+U=; b=jPUyHwEQYzwCp3gDtgbuX4LEzx
	qsM1cQCY/uVm8hkx344r+KUzdf216jbzIaEWfId/w6xFY29I3ZCJM/pL/C8lh6NibwrCh2ZZGOqu+
	C2HUSTJPJoNBqFaLQFwUNipHOB6CrDAg+WkXA/R36LFsAuCcfBOdZ+I3AmSK8CArZepxDoHl16nWM
	PP5CzY43wz2/EpdHSrVVDxEev2NTPUJqQK1dP5zVRjttvc/jA6efEz7NE8rTbvfGLjM7m1hQnVe1l
	D02Yz5dGHqsI1MTUjlgyWn5W9w6un7jqmcC+6Su42A3zy7p+EEZ/HyQ46BS9J/4dt9tRQcYq2tKBb
	5VpS+RGg==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaqns-0007Q3-2G;
	Tue, 08 Dec 2026 09:44:04 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaqns-0005V3-0h;
	Tue, 08 Dec 2026 09:44:04 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Stein <alexander.stein@ew.tq-group.com>,
	linux-omap@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux@ew.tq-group.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] ARM: dts: omap: am335x-mba335x: add regulator for mPCIe 3.3V supply
Date: Tue,  8 Dec 2026 09:43:48 +0100
Message-ID: <20261208084351.1402365-4-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208084351.1402365-1-alexander.stein@ew.tq-group.com>
References: <20261208084351.1402365-1-alexander.stein@ew.tq-group.com>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

Add an always-on regulator for mPCIe connector 3.3V power supply.

Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
 arch/arm/boot/dts/ti/omap/am335x-mba335x.dts | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts b/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
index d03937b2fe00a..c2bf44e4c4a79 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
@@ -60,6 +60,17 @@ reg_mba335x_12v: regulator-12v {
 		regulator-always-on;
 	};
 
+	reg_mpcie_3v3: regulator-mpcie-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "MPCIE_3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&expander1 2 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		vin-supply = <&vcc3v3>;
+		regulator-always-on;
+	};
+
 	vcc3v3: regulator-vcc3v3 {
 		compatible = "regulator-fixed";
 		regulator-name = "VCC3V3";
-- 
2.55.0

