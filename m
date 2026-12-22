Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797940207;
	b=FrD34yKgv5VD4DIXpDppYk/n9WjbHo0UGCNewl7+emRygqy3yHyvSnA6Vlm4pgFnWhCf
	 GI7ZNVyhbkcTWZWtZVzAuWZUoHwMGqpmCGxbWp6Vkz+hY7Kx1d1aynCdxB/TKrVKIGbl8
	 XEMnN8bQ4BB8iaZrTy1J3bj7JQsK7OWiaAn75+m833JpgYv2TIhEOrhHsQvcP3Iayd3X5
	 PY43ulxhbeoK8hQMT6OxX+Y2tHVIMTVYxksP+Lr1IifW+s73kVA/G3gl9CASEvCQ4klFD
	 lqSLKBDGB7K2OvYhQVXG0WoDhoJy9Qv3snH/oBiS3o+Zh+eA4sLhoau5gVcPUIFOgFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940207;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ovxiPgFVd7I9+AEut6P7bxyWfpPWSwlTRyBV45LSZ+E=;
	b=GnEiu2PaCr5jbquGRzb5gPl016dfh2zjDWeVSDkBsO0oHKkQRkNUEAFyx02sGYLz/RpT
	 p+5LuXTHwoAnIZ2ZKj+4fAPgwTcwa9JiQhQdh8brMm+qe+52X7LXfMG5kVjTv3pYUq1T5
	 h9WVeELi7h0JB66YAePj1PJzNv2+ZWvGK1Cxw5qUIPZjVQzQ28hDR1FrIoL3LvcNRznd3
	 MCIj/TvDK2QnUxpLmKpusLxS6gDliNCAigldlZNXIW7cVX0b9qs5GLgoInSctWeoabDbe
	 AnqMgsvegEedsUzK8U//4qKroxehnkwuYVjpIQ4zQ9H/fE/WTxcxoVt/oE5bZ6mc7SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omtR4tHp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A164C606A6BA;
	Tue, 22 Dec 2026 11:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omtR4tHp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797940207;
	b=RYpnAxzdKrIAJgw5E2hQmpo3wwe5/qDE3b4HQ8SFzf2UkrcpOO4B4MUD99afbLCdD0ol
	 u4FWuaOdEhx8i070Pr7PctrQ4Q+OxYj3wP5VN+G+oJ0gIRcJX/7MX+8o/HPl3SVxHCGhH
	 P1RdooiQbHP1l0C9omWOy4GVgWdqWJrtecS/0sxN+cxbS9Qzoxi2/ZvlL5T5jBwLm0X8m
	 ka55Y/GM1pxbNVfdDkQNtZGL0lmvL/dqhoVvHLam+pPYlhpuVExWVUzbAUTpFiQcHor1J
	 n9f5NWISf1ffrDZqs4+/eY2P2vIzyJrfwSp4jWx44/Ld0PYlPTvYjZ3jhytZccipLow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797940207;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ovxiPgFVd7I9+AEut6P7bxyWfpPWSwlTRyBV45LSZ+E=;
	b=U7Nnt/V8twOodTxMkCJMzc1kyOvpoNrcAg+l+x9zqUfHaG2g3r2GU7K+eqLiX/iorUln
	 KOyIhfiyaKHc6Z5z/IAuqRBzts7OJ9E0VyaY9y5AMDf2wR6TqP0TKRlxO+HAL27+9mb/o
	 OshY6z76ph8Fk8UYSc0Y0iOl1t8Gh8zuGEMj2uyR4T8sJr7BYgAeGCKLR91Aet4dsP3Al
	 60FWIGqndvlBUpQOS//Hzq8q/k1jMy6x7sWqpl/7dOhEXZITbLAfkV4YKkJ6wee/a+CdA
	 qGbE+j5wW1LkBs2Zn6D2xUroGm1WBga42H4zCqC1tfj6QazDKeXZ2LvpbPolLAHSBBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 009DF1F000DC;
	Tue, 22 Dec 2026 11:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797940207;
	bh=ovxiPgFVd7I9+AEut6P7bxyWfpPWSwlTRyBV45LSZ+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=omtR4tHpRsR0SWnozLXdTf8nTTDxN7HQ12aTCoPxfEoY/LW1g64yrAu6bVina9Is1
	 3yKU/xU/ZGLJPAvETIcg5vZoNUiXl1PXF91xbQKdrIOoG/GlTFZGeYtviS241GADLt
	 r1Xv5pwSG1lfrEDaJinHtG+QFRya6d71mooGeHcz9hteRzEB+w7/rOStwRfjuyBv06
	 A/SeUyHHKUWG3CJaNb6fyRGFjQgMC5YsJOwMaZDBhka3i5WTfpfU4sddDoZUay/PN3
	 3mft57aAB1ArHrcw2623C7rpkWYCbG0JQsYrkWu0rCJLvEUCp0vfaAssdV86syTUJ+
	 0dcFMl4/9cvIg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8563A56764;
	Tue, 22 Dec 2026 11:50:06 +0000 (UTC)
From: Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 04:50:04 -0700
Subject: [PATCH v2 2/2] ARM: dts: ti: omap: overo: add the CPU supply for
 voltage scaling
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
Message-Id: <20261222-overo-fixes-v2-2-8543c7e5609c@gmail.com>
References: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com>
In-Reply-To: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-omap@vger.kernel.org, devicetree@vger.kernel.org, 
 Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797940205; l=1407;
 i=andrey.vyetchnost@gmail.com; s=20261221; h=from:subject:message-id;
 bh=kBaFobS2/UaPQAXyECdF7lGBZzbhx56fX3gyu9RlYp4=;
 b=cD1kwzBIj+fK4z8K8WcvgfZzC8zn69C9doUkXnW5Lh47Ogz+MqB3R3k7tCGv5yiP0SrKPNtbY
 iDDEasDy+/oDHiM/8KToscC1zv7zSWXNQNEhevvZU5P/GtkU/ArG+zl
X-Developer-Key: i=andrey.vyetchnost@gmail.com; a=ed25519;
 pk=BY/vTaNMJOYvKhLwato2Ci6YRKgX5gQp+diwUL2/zlM=
X-Endpoint-Received: by B4 Relay for andrey.vyetchnost@gmail.com/20261221
 with auth_id=1954
X-Original-From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Reply-To: andrey.vyetchnost@gmail.com
Content-Transfer-Encoding: 7bit

From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>

The Overo device tree gives cpu@0 no cpu0-supply, so cpufreq switches
the MPU between the operating points of omap34xx.dtsi (125 to 600 MHz)
without changing VDD1, which stays at the 1.2 V the TWL4030 starts
with. That is the 500 MHz operating point: 550 and 600 MHz need 1.27 V
and 1.35 V, so under load the CPU runs below its rated voltage.

Link the CPU to the TWL4030 VDD1 regulator, as other OMAP3 boards with
a TWL4030 do (omap3-beagle, for example), so the voltages of the
operating points are applied.

Tested on a Gumstix Overo FE (OMAP3530 ES3.1) on a Tobi with
Linux 6.18.67. VDD1_VSEL (TWL4030 0x4b, register 0xb9) read 0x30
(1.2 V) at 600 MHz before this change; after it, it reads 0x3c
(1.35 V) at 600 MHz and 0x36 (1.275 V) at 550 MHz, and the regulator
summary lists cpu0 as a consumer of VDD1.

Signed-off-by: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
index 54b16e9be..c115d20f5 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
+++ b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
@@ -8,6 +8,11 @@
  */
 
 / {
+	cpus {
+		cpu@0 {
+			cpu0-supply = <&vcc>;
+		};
+	};
 
 	memory@0 {
 		device_type = "memory";

-- 
Git-157)


