Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456287;
	b=3QA5r1PHRSw+w6pGmIaISh+8rP9bL88Uy+Q0YGbgn94i+yT/vqNafs2sblzw6CR5bxSu
	 jFmWN1SjqI7+8t16i71ufaVg5T8XSkcNlmSqieTikbqRdNHvetPAb/sZ5V6NkFuBQic/6
	 FAJKM5V7D2GXKyJX94PWhspRIOSmx7DKLVtFyk0hFG+rgzUrN20cyUjXDh18jHRODJwkF
	 Fho+nHZTlNh43I3AsWYclTukug/HCqFMPWwdZybrxneULb/Cwmup4ledprzHfqi6Q1m/Q
	 nXq7pQY/G1u6lJsusIfbgVuzL+QP8RYWAXw1CEynhhLiBkq77lgpvXpGfdIXvUKUagQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456287;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6r2VyUCNmWEsS3jt58ZI737c5Tz/oKlb0VbJP9iNC4s=;
	b=CA4TOwj9jDyMa4g++omCceFGCZ+wyLhja9CRWVInyijWScmiPC6M6NIqrTaHsvq9P6GJ
	 lEc+nIEMKzvXN+tiFw2R8ivTjNhnoOEec/BgAUGikbM3W8tuzvJSa4atCil5P/rQtmMu4
	 pScUCHqQOcY0XaBzdOUOmeETdkJEVrB/US8qvPYwnikvVHCWwFhY0fog4SgnKZ8eMJqlR
	 XzADAIHcQ82a1HEnRpYcgewGGSbdjkeDGusZu/HidHuC3p1LFdCkUBApgY5B7J4UxNEfP
	 bP8WMRj0BSEnkSgCy30bfSvJFKrzO0FwSmJADloNuowgfdjbq8xcsQ15ZKMsWZyTfcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=x4l30EVS;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5915760A2619;
	Mon, 28 Dec 2026 11:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5915760A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=x4l30EVS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=6r2VyUCNmWEsS3jt58ZI737c5Tz/oKlb0VbJP9iNC4s=; t=1798456286; x=1799665886; 
	b=x4l30EVS6jYxfM61DSBrsXhXEOZ0dgWgtCHR3GdvXRm71M5xSqhHcok30yhifOk0TRT39isfIDq
	vqMuqn3yXTqOedNO0g/MtR9uCcfLYl3k8SMkGyXiTORiN2NPOiBnDPiCv1ATrnyhrS4NUja/9388n
	KlSZTIQUX0OJfLGIChUZgTGh3lka0ksnWNsJblE1LkX/6kgZzHYhW4PcBKxOdwZtck6LR6HDAiT2T
	I3bay7mEaF3itfPut/Ew6K5saCx1VrAlmIyR77Nmd2w+pmPjiIJUsZJd/ZauO04e+2RPogbBPITMy
	ultJrQRGQskNGK8rFRWqNQ/OH7xBTcT2B3JA==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:10:02 +0100
Subject: [PATCH v2 09/11] ARM: OMAP2+: enable shared gpios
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
Message-Id: <20261228-b2-panel-via-bridge-v2-9-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
In-Reply-To: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=757; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=B+HNWGxoSQI7ehKxFRPKXbGvEJ7gRA/r6xyjrXu3hVc=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOtc+Zw2rab04NPQA0Yf3mqlGiyuVQvREa2E
 Li1Q2pTObKJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDrQAKCRCEYUX6QCjc
 8Yc0D/9T3tGBBVeh6TcUQsx+FfTtj2RdUuahaU4SRMQYDwxcrf3FEb5WSriVOYeHAiUuLyEJaBV
 DAqewa9Hs7P43F9gXrJ2EyAGcKmlQYOdbqpW43qzmCNSPYJXabAQxZN9Ecr+JMcLI5aYtK8WI8I
 9+/aZkYB1nnz5Ke5aTuF21tK/PENhj0bm0vD5WORFxK8sla8aSfnu1wfiZv0yxPtd8x/A7gXUnI
 gg6rtDlkayvRGZfkH7XSBCwsVJNWOegxNAuUluO2rxltkraTzh2Q2r3X/gr474y+//6y7yijxWa
 UVYHXZsz4L7gC0cqNijmRavpaoiP56onx4Vb5MoyH/mPlTpgkkxwy/0SK9JbYqQ/XAM7oUTTE93
 kE88qr1jErWyVMf4Y3GXSquhWcWJzzJjzKxcdi0EtvtLBoEsG87wcjB/WrpJm91I15bD0QGnBmb
 8a4KgjrYE/EsHSad3Tj+gM+gyRhW79D6686tMj+GcUpCFaFdIRFpyux7oqganXgB8T5mU9AQi6l
 9LaurYU70Bdh16PxlFuhofGN0flyjgUKOgcpdGCT8y5UQ8HfuYdu9R0RyE1m9eY8nEGf1Qnyclz
 6sC3kL/gKY/kWJa2C4pAVPCNJi+KjVmsYlJ/Ucq7WJld9elO/0vVZo9O5LnTJ4BZ3YKv4tvBEig
 rh0NlZIGr/q5PWQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

There is a shared reset pin on the Epson, CONFIG_RESET_GPIO in combination
with reset controller does not help due to not parsing of gpio quirks, so
enable shared gpios.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 arch/arm/mach-omap2/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-omap2/Kconfig b/arch/arm/mach-omap2/Kconfig
index 79f8afe3a6bfa..c137e5e8f9caf 100644
--- a/arch/arm/mach-omap2/Kconfig
+++ b/arch/arm/mach-omap2/Kconfig
@@ -35,6 +35,7 @@ config ARCH_OMAP4
 	select ARM_GIC
 	select HAVE_ARM_SCU if SMP
 	select HAVE_ARM_TWD if SMP
+	select HAVE_SHARED_GPIOS
 	select OMAP_INTERCONNECT
 	select OMAP_INTERCONNECT_BARRIER
 	select PL310_ERRATA_588369 if CACHE_L2X0

-- 
2.47.3

