Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719454;
	b=mA/p2srB94XBof6TJsUdo78L9bnHs1to+yQCaKr5oHuaH2ClP95Hxw8qVo41acmCUhUT
	 xo6IOhIfGylksqBrUtDmbxts8z53hWsKA0F8+FEEdbleTzXFXyJkMJWKkBQ3M5FD181YN
	 vZclJVd8lgkNATpRhyokyT7Mq1UJ8EcTvmu1h86GCkjPi/D2OEUTNchxLgGP1syABSeeM
	 sB9zMS/iz9GY2ecvPLgXOFqAocRx7YS65Dk9R+ggvQHPCgSnT0Y3VUUE2HhtQgvY+PMgb
	 5Wzwv0Wmx4klXo8/CWOfR4DCX4k3ufcFaQ1m6lfSXL1o+m3o2YNGFgiPM4mDiopUr+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719454;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned;
	bh=3Hg9hmubqVV5PBlBIBTblC7tR/cHWL6+8LavsQ5fLrQ=;
	b=ZMnrtDQytDPV20+hfE690X1JdIx8qE1/8gx0xRFA2O/N0nsGNy4Zu7saOgfE1XNNsQ1p
	 RZjZVKPzzrYNFbecY9QcHPXuwrqS8kRhXMV30O2l7NT05JrqtOkk9kB4wkTNbmWAa2qHJ
	 5lQOqsvGIwvLUbNRKPFSizvuf/f6YItcze1hUSYPyAJxByWJqB3AnOC7FMjoaN8CFDvNm
	 hmHMGVb8GUscmTlN57sLlCPng7vXMgqID6OFG/TLPgyFtTPrSX1wFZeoLGGJvAIP8AKAs
	 fSPqKbrBtjG3EkB6PHEQrwYXq4AKY+Q9+eyPDIKpmacKJwgr/+HZXPhynvjQ2s6EjQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=DOQSpRMs;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39CF606A695;
	Tue,  8 Dec 2026 08:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D39CF606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=DOQSpRMs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References;
	bh=3Hg9hmubqVV5PBlBIBTblC7tR/cHWL6+8LavsQ5fLrQ=; b=DOQSpRMs/O9xj9A2RP7rdgCuOU
	7rXcrXSQpKYQp0T/mQ26yps3ZlddZzyogrmK+7unVZZDyQ94PV89mWwbX3p9lgl6mrJ+qdvOrspN1
	FRa3UVt91g6nJi3oyOXYDNmxC1hF+zpcspasgyI0HVK3RfekEjuwlijut/uV8Vf+lzXx1TRHqZRf3
	luKv087vAHR7uJhm/b4e/8JndCzt2a//s9oxO4jySu+5nxE8vBcRqp/YlBzxjwof0mhI9Ep+7TAFx
	AeQBzF6RAfv4/Enk8GeMr8lYXZxkE1JBz4QDzCwgpLd5A5yzbniQde8YJ+jXLVRZIWeq6Ne+IBIbO
	RsLcUK3A==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaqnr-0007Pk-2D;
	Tue, 08 Dec 2026 09:44:03 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaqnr-0005V3-0f;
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
Subject: [PATCH 0/4] TQMa335x DT updates
Date: Tue,  8 Dec 2026 09:43:45 +0100
Message-ID: <20261208084351.1402365-1-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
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

Hi,

this small series adds some small updates to DT. The most important one
is 3.3V power supply for mPCIe which is required by USB devices.
Also add an LVDS display overlay.

Best regards,
Alexander

Alexander Stein (4):
  ARM: dts: omap: am335x-tqma335x/mba335x: Add vqmmc supply for eMMC/SD
    card
  ARM: dts: omap: am335x-mba335x: add missing GPIO hog for mPCIe
    connector
  ARM: dts: omap: am335x-mba335x: add regulator for mPCIe 3.3V supply
  ARM: dts: omap: am335x-mba335x: Add LVDS display overlay

 arch/arm/boot/dts/ti/omap/Makefile            |  4 +
 .../omap/am335x-mba335x-lvds-tm070jvhg33.dtso | 89 +++++++++++++++++++
 arch/arm/boot/dts/ti/omap/am335x-mba335x.dts  | 35 ++++++++
 .../arm/boot/dts/ti/omap/am335x-tqma335x.dtsi |  1 +
 4 files changed, 129 insertions(+)
 create mode 100644 arch/arm/boot/dts/ti/omap/am335x-mba335x-lvds-tm070jvhg33.dtso

-- 
2.55.0

