Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674387;
	b=bz9sTV5WH5hIARQsDNf5F2uNGBHQdSlbeuVhxCxMZ7ZNcZQuWfcREMwNjWuL+NqjDyl9
	 yWvv5fgsj7vConK4czQuFcu2hrciZ1EobXmhqQOzBsKwv0znAOiRs+fSAeg5TwaEA0Mse
	 aiyAaSxmkxDlIT3qgC41TepI3n5wb5yCV9pEQ/JbQsBkig2YTa77j4PaOU6yetFfSxxrw
	 BLK+o38pu1G/xzSMrqAhOM9yyj9lt9mReVnBTd6Bw16VyBAgwHL97PQD7GAbQ3ryyK8CU
	 n1glKr4BKyFrLO9mnn1wMl1ClUrCjdtuZ7chrr4pD3HoaArbY9IR3DVMdtY3KFLHIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=7Qu8cCZYq0KMlEYKEU4VDJREmwDJVohy9hOuO+IllHY=;
	b=KWSyFdHrs/cl8o2ahzf3L8Ztym1/6oCB9UUGpsJbkkBmaNfjNoG803LsATSUV+5XhKkO
	 dslXTHhP3ed9nszNs7zZ3yDliTFQ5Ol93f7LDToLM77mC1NTEOXI8pbr8kCUfCodOuKAB
	 QS7p2WJnt8JGWQteKRsV5htO/AyTP4uLymXPlOXKjx5UFneua5l6x9D4Fk87geAOaqjiG
	 fGV1zHb57XUzoHHBweeoxAmW/JWLQFgQkvvuoF5kGpDwgqMOS5fF1FhP7W7kRQ0hJisOt
	 QJu+J4dCmI6sMjJ+GrhilSARr5JXedZlrmegR3aC3WV3hqxvULiYSkBPixrwrc1xYtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="Mf/S+7JG";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C32D606A31D
	for <linux-omap@vger.kernel.org>; Mon,  7 Dec 2026 20:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C32D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Mf/S+7JG
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b402824d07so2417740a91.1
        for <linux-omap@vger.kernel.org>; Mon, 07 Dec 2026 12:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796674386; x=1797279186; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Qu8cCZYq0KMlEYKEU4VDJREmwDJVohy9hOuO+IllHY=;
        b=Mf/S+7JGBJ0yB5DvQ3rbb0WPstqRtjbkj9UwB6jYO+S5DPKIMHISj3Fr1Mju3uAOWk
         Vy10548vTcTX9SO1M6dmhmz4xb4OmQZrtVF14JpbJ6c6OthzVp7TZIRhLY5XryLxDlQI
         IauLczAo/5YmvsJ9WHat90qaikg2xJCeaMluvord2tm7/iWp3evDsdqJ2NLexfWbnjbK
         in+GfU5lHsmlPcHjr44VxhaAle3O7N1TrD9kujbwWF7lYlGRSn6OCvaV+2FEjdwH+L/S
         jnr6chQ3tO80v78F6bh16sm6/B/27TdeA8Xe48a2aCMMGqh120f4uYJYFHGUCIn5egnu
         LEIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674386; x=1797279186;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7Qu8cCZYq0KMlEYKEU4VDJREmwDJVohy9hOuO+IllHY=;
        b=H5jDFjEP4hrc6qWouc2dhZ1vT6OqkDuoGoyd8+Pkz6K+KW7YZaEDC/0/QpJUKCM/gr
         wdAN+e8gwLNdSfyC+5vGy7erjVqY8cE4SgB4W/wLBwh0SVJqZ4DfB5rrIY4ZMkAk0qN5
         iaTuMXPL0DFdUcQf6vWaaAol1SrOxSuZmocT/pidG1UABOMthhjrsCkG14dJxPzvInmT
         ARCbl6Vc959qPWEA8KPDX1kGTOGUnxEjgwKt+YG1W6LepSLvnxzoP9agMekuBZR2kv5Z
         xmkeLuGok9fc3OAHa8R+oatsIIV94COh9mAVTuKz1PwT8hUHPzp6v2ovNnt5+FIiU1j8
         zz7Q==
X-Gm-Message-State: AB4q+uHXE2A4xQrrzGFVYgOJHzQ+RBrKRiqlC6h7NGSTrJ5akg0FtEvm
	nkM+JG2j3d7LUWA1p75wxR5+juItRK8dOinN/7716ghnpDlHpTnVUbfqrOMV1MxLiD4=
X-Gm-Gg: AZFdTZfwZNxB56y98NfPTxt/C6q8FRco6reEiCkPSKeh9pvxa5XFfD2uVd0PXde/eEN
	5A3GaFvBbr/lzbKrSP5UmgvYk0xRY7F9UyZPbtZ+GXN0mzkaVfAL8EdHEejMTYyAQ43PdEHBD2f
	VxYI6o4mtjvCPKv2uzJfauicRjuJPKOC38CHs6N/vu6OPrOBofvxVl3XBEOg0LMZuZDygrujZUM
	x5f/PRLi3qpjBY5WctjO9CLk6fBJ+M//sZrkymPvkB6jArrWHhJbhySSLE6KZj+aDVVLFZDpoOf
	aerBEyccGzvjvNxu//6EVq/OD0qDDIARAwz8o6T0d1SMRA7xsj2qNCAwQzRBP7YKCdsCD1/kcVn
	QlGPqEGJ8T9Ye67JE3vZoyaJcbCF8ztjlUswBXDc6laHFefIVm5n6cDY4XBTaFiSYXXmKGavRiP
	d1SFwzMzf3sFXcxC8AvtlxFPdSPcTZajOOTy1K8YeFYtMbz8F6Rno0VSj2suB7hk7DKeAL0oHTo
	4TLJG6LJkyRwdNBh961AsYrrwALA7sKPvo1D4Ga03aTawbgAYaCi8dLvTw1/rPa7QuDiteG3qK+
	1yw2z3yybx3SLbUuUnQmETxSOQ==
X-Received: by 2002:a17:90b:1641:b0:3b3:b8f1:f152 with SMTP id 98e67ed59e1d1-3b5e054945fmr10236804a91.2.1796674385916;
        Mon, 07 Dec 2026 12:13:05 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b84f5f7075sm27142a91.1.2026.12.07.12.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:13:05 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: soc@lists.linux.dev
Cc: linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] ARM: dts: ti/omap updates for v7.5
Date: Mon, 07 Dec 2026 12:13:04 -0800
Message-ID: <7h33s8onn3.fsf@baylibre.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git tags/omap-for-v7.5/dt-signed

for you to fetch changes up to 5e299f153a87c8bce75f29f3e6773c5f52c3d345:

  ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature sensor (2026-12-02 16:18:29 -0800)

----------------------------------------------------------------
ARM: dts: ti/omap updates for v7.5
- more conversions to DT schema
- updates for dm816x (incl. removal of the related ti816x hwmod data)
- new board: BBB RevD
- misc fixes

----------------------------------------------------------------
Andreas Kemnade (1):
      ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature sensor

Andrew Goodbody (5):
      ARM: dts: omap: dm816x: Fix pinctrl range
      ARM: dts: omap: dm816x: refactor and align MMC node
      ARM: dts: omap: dm816x: Update USB node
      ARM: OMAP2+: ti816x: Remove hwmod code for USB
      ARM: dts: omap: dm8168-evm: Correct SD card pinmux

Bastien Curutchet (1):
      ARM: dts: ti: var-som-om44: add local-mac-address property

Bhargav Joshi (3):
      ARM: dts: omap36xx: Add unit address to ABB regulator node
      dt-bindings: bus: ti,omap3-l3-smx: Convert to DT schema
      dt-bindings: bus: ti,omap-l3-noc: Convert to DT schema

Christopher Obbard (1):
      ARM: dts: omap: dm8168-evm: enable MUSB multipoint support

Ettore Chimenti (3):
      ARM: dts: omap: dm816x: Add specific pinctrl config defines
      ARM: dts: omap: dm816x: use dedicated SoC pinctrl
      ARM: OMAP2+: ti816x: Remove mmc1 hwmod

Krzysztof Kozlowski (1):
      ARM: dts: ti: omap: espresso-common: Fix magnetometer interrupts

Robert Nelson (3):
      dt-bindings: omap: Add BeagleBone Black RevD
      arm: dts: omap: Add support for BeagleBone Black RevD
      arm: dts: ti: Enable overlays for BeagleBone Black RevD

 .../devicetree/bindings/arm/omap/l3-noc.txt        |  23 ---
 Documentation/devicetree/bindings/arm/ti/omap.yaml |   1 +
 .../devicetree/bindings/bus/ti,omap-l3-noc.yaml    |  71 ++++++++
 .../devicetree/bindings/bus/ti,omap3-l3-smx.yaml   |  68 ++++++++
 arch/arm/boot/dts/ti/omap/Makefile                 |   2 +
 .../dts/ti/omap/am335x-boneblack-ite-hdmi.dtsi     | 184 +++++++++++++++++++++
 .../arm/boot/dts/ti/omap/am335x-boneblack-revd.dts | 166 +++++++++++++++++++
 arch/arm/boot/dts/ti/omap/dm8168-evm.dts           |  17 +-
 arch/arm/boot/dts/ti/omap/dm816x-pinctrl.h         |  20 +++
 arch/arm/boot/dts/ti/omap/dm816x.dtsi              |  78 ++++++---
 arch/arm/boot/dts/ti/omap/omap36xx.dtsi            |   2 +-
 arch/arm/boot/dts/ti/omap/omap4-epson-embt2ws.dts  |   6 +
 .../dts/ti/omap/omap4-samsung-espresso-common.dtsi |   3 +-
 arch/arm/boot/dts/ti/omap/omap4-var-som-om44.dtsi  |   6 +
 arch/arm/mach-omap2/omap_hwmod_81xx_data.c         |  46 ------
 15 files changed, 587 insertions(+), 106 deletions(-)
 delete mode 100644 Documentation/devicetree/bindings/arm/omap/l3-noc.txt
 create mode 100644 Documentation/devicetree/bindings/bus/ti,omap-l3-noc.yaml
 create mode 100644 Documentation/devicetree/bindings/bus/ti,omap3-l3-smx.yaml
 create mode 100644 arch/arm/boot/dts/ti/omap/am335x-boneblack-ite-hdmi.dtsi
 create mode 100644 arch/arm/boot/dts/ti/omap/am335x-boneblack-revd.dts
 create mode 100644 arch/arm/boot/dts/ti/omap/dm816x-pinctrl.h
