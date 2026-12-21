Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892897;
	b=2VOZwZnIfi1xOmh97gvJNaEA55qSZasRd+xIOyaKImoD6KQc3BACqsyOxOUGDrNNa3OB
	 OovyltaBTexau8lXB1H6qOFTnH6NJBs3YpBO/CX6XIyy4Y6ATIFubJ28mSDF87o/Fd4pt
	 3DSBURTIWOp3g82SPjGg68pHtCqIvZlfaaeEI35Eyss+oz/OncKnwCWlKPPG22SGGxKvP
	 Eu/I6VinDN7brn3+jjuTQLM9IGu9fI7vkOmPJ98eBSswRwVd2R7roNMlpA1lupG7oY13d
	 nQj3a2HEC1wHylp5Yll5XAoXr6Z03CX6k3Dgx+9rFQax2oTU/bnvq8JF48jHooHcgFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892897;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UnCMNi7hmIcHfa0nR4Y15JGtlaebEiSJWklhsGOh2sA=;
	b=SFS/ETeRXXU8zRDBqgXoe4BQMmRVxPccZHgR6wOstltZ2g2Ac0+W+F/WHWbXjNdVQsRi
	 K+U5zgIH8tASKVa42+4nIFTR1k56yOu7zTYEFmtw1gGbtOpZVjdvImCiZ7Oqnwems12jI
	 kVjBUJX4Wpp8kJJ71LKDdXwYAqAjjH8fAgLojMqrWsLNBNHobSgFWbD8piY/kF5N4IbCC
	 74WshuqpBR/j2SCXvugoEqNh+X7n1jHW+6ApmrdXdSAQewtNnyQVH0fQRA243zSfr18+9
	 ZG0GJsND9uWVffZenZnYbQm/BFUG607q2QuHVDSKMr3P9DCrflkC85z2eC0u4gV55lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsfqeu6m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A25E606A336;
	Mon, 21 Dec 2026 22:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsfqeu6m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892897;
	b=TTJDcoNCpKqgv1GG0nWQjIzebVFVseVLypRLyhS0uqn3xRM5NK3kwEBsRsKz4bIVn7ZV
	 efpMVbv+7q7M1UB8LlRi+5D/iQJMr67J1iytBk6koIzJycliGkFyTmHtNlfFpB/VVFRkQ
	 X+2QYvpWz8Z5k/qhl48HNnVSqCA7EtT3vxXPDN+/in2XQQlshtPkAYwuUdyPL3veUuoWF
	 gv1Vgsj+fAjQuuA6+dYvELXr9cKJhSB6ZcghcuyVBUF0vyl/yJWwoiUhwbkQBax2Yyrr2
	 OBpqevzeuoDgRMB0+Y7Ny+y0eq6uTeQuzhr4AedUT3hxv/vyA366AH5SD3eR+8uGGZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892897;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UnCMNi7hmIcHfa0nR4Y15JGtlaebEiSJWklhsGOh2sA=;
	b=WexFSm19vnAKApAtrCFKmomVjak/eQ7n92id/DtHqNIfUHQJLIuLCPvPKw/0XSD1r/bR
	 h9p5Zq3H1BnlVU6cGHue5XxBrcBjMi644/Dvt2IqK270iAPA3phoceT8tKD0tcWiAKwZE
	 ZJAn7X163nWR3ftoWLDHIXmrUMV4M8GsjzocVO1peBPRXF0Rhgjo0ualJobwnlt+3WiOq
	 mncfW/7MWP5SrETuXCs9u41vqjDXOaRyjh9xbQd46tuQ6mPicb7o1kiKvkZ9bWSj4xBoc
	 UIFu1sc5X3MyZwLW6tqP9TvZkpzQVzmFMLFYh4g9HTPVUFzJwF/vTjxDPhtXhIU9sjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D59B91F000DA;
	Mon, 21 Dec 2026 22:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892897;
	bh=UnCMNi7hmIcHfa0nR4Y15JGtlaebEiSJWklhsGOh2sA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lsfqeu6mR2tiad5ha0rR7Wq1pxSCnbzmzgyVqQN7J3hDsKsovesYIh512u3HYo9JL
	 G5q8bAzzK9zJZtUBVLdeS96ZKe9B0euJDxpYECEb6CBuT7VE+QDUjBY7T2slcuQasW
	 qtKFsxWdt4LBev6XrNvzV/Zs7XQqr7JFxqV9HDwu0GBg8KF8OSVfmF6mgZpaUBVhdi
	 gMaXatJ2+xr9xSr1okayGWpmmNT0NKVtsV0rULq9JpO2/JTADUtIXeyBm58sN/iWVr
	 zXG8VxgAVcWYWmrvs6z+H/WmTYqB6ADZ862zMaZdgCvq+00c/3eh0PdTQrWmXgjfq9
	 W2JkursigDX4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67652564D4;
	Mon, 21 Dec 2026 22:41:36 +0000 (UTC)
From: Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 15:41:33 -0700
Subject: [PATCH 1/2] ARM: dts: ti: omap: overo: fix polarity of the WiFi
 nReset regulator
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
Message-Id: <20261221-overo-fixes-v1-1-7de627965441@gmail.com>
References: <20261221-overo-fixes-v1-0-7de627965441@gmail.com>
In-Reply-To: <20261221-overo-fixes-v1-0-7de627965441@gmail.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-omap@vger.kernel.org, devicetree@vger.kernel.org, 
 stable@vger.kernel.org, Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892895; l=1593;
 i=andrey.vyetchnost@gmail.com; s=20261221; h=from:subject:message-id;
 bh=hfnC51Sc/1ZZvVofwbWo6hmh8mF4Rpu+r0bbr6oKOnE=;
 b=fvWWcpmtcvYCdtCVQ4SDC9bMMAkPL4MfiW1LCAO5EZcRjOVKkVOH7QtGnxO2A4/gxm/ObCICi
 UHXR2ZumI1/DNDt8gbBj9Pq2SBv+kylvFRvP7EKm2rA55gQpsHLRLOM
X-Developer-Key: i=andrey.vyetchnost@gmail.com; a=ed25519;
 pk=BY/vTaNMJOYvKhLwato2Ci6YRKgX5gQp+diwUL2/zlM=
X-Endpoint-Received: by B4 Relay for andrey.vyetchnost@gmail.com/20261221
 with auth_id=1954
X-Original-From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Reply-To: andrey.vyetchnost@gmail.com
Content-Transfer-Encoding: 7bit

From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>

The W3CBW003C WiFi module's nReset line (gpio_16) is described as a
fixed regulator, used as the vqmmc-supply of mmc2, but without the
enable-active-high property. A fixed regulator without it is active
low, so when the MMC core enables vqmmc to power up the card, it drives
nReset low and holds the module in reset during initialisation:

  mmc1: Failed to initialize a non-removable card

Enabling the regulator has to release the module from reset, so the
line must be driven high. Add enable-active-high, which also matches
the GPIO_ACTIVE_HIGH flag already in the gpio property. With it, the
SDIO card is detected, libertas_sdio loads its firmware and wlan0
comes up.

Tested on a Gumstix Overo FE (OMAP3530 ES3.1) on a Tobi with
Linux 6.18.67.

Fixes: 94647a30124e ("ARM: dts: omap3-overo: Enable WiFi/BT combo")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
index 2793821b2..dde53b9eb 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
+++ b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
@@ -70,6 +70,7 @@ w3cbw003c_wifi_nreset: regulator-w3cbw003c-wifi-nreset {
 		regulator-min-microvolt = <3300000>;
 		regulator-max-microvolt = <3300000>;
 		gpio = <&gpio1 16 GPIO_ACTIVE_HIGH>;		/* gpio_16: WiFi nReset */
+		enable-active-high;
 		startup-delay-us = <10000>;
 	};
 };

-- 
Git-157)


