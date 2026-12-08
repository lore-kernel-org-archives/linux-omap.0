Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719453;
	b=QaZzWaZfBcz2KTitDKV01/NCBJDgwueEw3S+aV6mD6fCom8HnE84K7zlce5T9GA+4Xq4
	 /FSaU3J13Gm8oMFXwizE7Gx+gBSqm+OCNWjI92PBUEdFGEkMEVgpTqeRLsaj/YguNcAQx
	 h2UcoiutsrJ++fDSKaA/CIQJRcU5UyH48SZSk63TtxBI9K2qSTLSg+vbRVYCh0IA77mTa
	 fJSs842wKWOOVaK3TjYwOVNfDWLXZyXZNEXRHA45MX1iqo/bkzQKCmea+knb4GOJgPOcM
	 IJOyqlQ51SD9j4hLSfitvyeCgSbjK87K7FA4RoHosaiHBee755pLUAKj3uaBOzu8FNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719453;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=Fa1DvoORzWIuSW+128zFHJ+sovFeeqRf3obGjwTWdzQ=;
	b=3CEsqhK7QGZ/9Z2/DPkvUkAKSkdCBQT0fnoQpi0d29/UBcB30HyRailXKbFO+Nfah83i
	 9VbKLXegjHbioHJK66KllcEfGtFZzTVZLDCqzsmGU6VBRFpvuUsN5S+ZdMlp8mzPGTUvU
	 SMhAxKx7moTe79cx0iKBcvZay8V3n3dR/HvAmUzGgTnP7YT8guBvKQqGd87dtn8XgxWr6
	 mrOFaxsWL1U7lABQtq+EGDRPwZfG1nipks0AYJDo6DeVoR4trqQt+eW5ZmWGdjmtLmhyM
	 YUxOabk5L9x1ay/pMkPTTLu09Li9AgEo26uFjBqE30jQiXNV9v08dy16AE8MPmJVmuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=DyoMcEtU;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3973F606A697;
	Tue,  8 Dec 2026 08:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3973F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=DyoMcEtU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=Fa1DvoORzWIuSW+128zFHJ+sovFeeqRf3obGjwTWdzQ=; b=DyoMcEtUMabPF8XzAoU+q1IW6l
	GpaCuXC0uQxH1nFUJXoRNJ8TAknOGTxMijFxZkl3svOZJDX659bMn0Kgj2DL8h9qo4T8JzmHcUcYq
	B+3HU/lLNfjo5cK7GeS7RDWNdCf8OWBKlpkVIlQ/iIZRHhXvs6oFpk7YUrlBJImf+NqP7QUKLSGmE
	bVdh87C22tfT3T0SCPGDj7io+z6OmYY9EXh+fnvksroDfuUJSsvvBKR1XqEe+PZC7/ivhEGFoFrPQ
	9uyjKoYPRF1x0b4xodAWicv2Xsv0/cRnAGf3pdnVYs0BboYNQHCa4weQZMBghkHjtXHjZB6tXoL/1
	p6ZMfl8A==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaqns-0007Pv-0C;
	Tue, 08 Dec 2026 09:44:04 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaqnr-0005V3-1k;
	Tue, 08 Dec 2026 09:44:03 +0100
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
Subject: [PATCH 1/4] ARM: dts: omap: am335x-tqma335x/mba335x: Add vqmmc supply for eMMC/SD card
Date: Tue,  8 Dec 2026 09:43:46 +0100
Message-ID: <20261208084351.1402365-2-alexander.stein@ew.tq-group.com>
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

This silences the warnings:
sdhci-omap 48060000.mmc: supply vqmmc not found, using dummy regulator
sdhci-omap 48060000.mmc: supply vqmmc not found, using dummy regulator

Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
 arch/arm/boot/dts/ti/omap/am335x-mba335x.dts   | 1 +
 arch/arm/boot/dts/ti/omap/am335x-tqma335x.dtsi | 1 +
 2 files changed, 2 insertions(+)

diff --git a/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts b/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
index 8c0b2a1c99b12..b90ad8dfc06eb 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
@@ -588,6 +588,7 @@ &mmc1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&mmc1_pins>;
 	vmmc-supply = <&vcc3v3>;
+	vqmmc-supply = <&vcc3v3>;
 	bus-width = <4>;
 	no-1-8-v;
 	no-mmc;
diff --git a/arch/arm/boot/dts/ti/omap/am335x-tqma335x.dtsi b/arch/arm/boot/dts/ti/omap/am335x-tqma335x.dtsi
index b75949f0f023a..ae3e415fdc852 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-tqma335x.dtsi
+++ b/arch/arm/boot/dts/ti/omap/am335x-tqma335x.dtsi
@@ -158,6 +158,7 @@ &mmc2 {
 	no-sd;
 	no-sdio;
 	vmmc-supply = <&vddshv>;
+	vqmmc-supply = <&vddshv>;
 	non-removable;
 	status = "okay";
 };
-- 
2.55.0

