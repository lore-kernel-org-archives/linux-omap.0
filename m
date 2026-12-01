Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165079;
	b=IBbLGBDplN4zJQMxgHDayEVSD/e//Wwx7zxfmAvmEkGwB8ECX6kGoRBOHwb32HLKP/dY
	 +RC/pX49tBLnl2tptZk67VUjkAZGH6y2ApCYXy+v+/H2SnPL3XEYsJrLYsgK4BdPkQYlu
	 Ls999cwfslSUeB6w3O+/qpq+ut+ObSXLUgvO4Z4Bimb6SgfW4JQWMPCqeNALwgthnzJ80
	 eMQOr9VFo8u7ya+fHB9LKLG+AepOQpSQbrNdedR+MMDnzjmZRtN9ywbo8Ybbjy2g3dCtE
	 1CCxeFYtTOEgeZcGH1+M/FO91dDooZtL6/iVeGm6njr+GQCOjSoNP1zIA8CjdstxrEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165079;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rXMOIRkvLF1p+9S48GOnpsmZw5zePAAtPERKjzz+37o=;
	b=myUMwCjipdVOPy1ZYixB982s4VjkDIfouZ4yDQTdg65faB97LjlumbUR3NMfizK2Yb74
	 pFNaIW/I99D2dHuzDtl3Oq7NJqUiKzwfZKko+fRZbKTEnLBN7cumHx7kwOHQfUAbtagnQ
	 GNmeMQyXqT4doDSDLB0FL87S8UZozz2JcmyMg1laG8un6fWhC+RhST0zIZ1bV4hWRcypr
	 gAbYKj5l/i/0R1bwUn7yewZ07P069Oynm2e9VpER4V+gAHKm6VAI0ukfIJqNjQGiqmXsw
	 AKDYqa46L34p7X5kz9axUXwUuGrzwBzrw2RbrUhWrH8t+/Udcl6LyDy3LENpwqAzKQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BdKDPhVl;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FAD606A322
	for <linux-omap@vger.kernel.org>; Tue,  1 Dec 2026 22:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4FAD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BdKDPhVl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=rXMO
	IRkvLF1p+9S48GOnpsmZw5zePAAtPERKjzz+37o=; b=BdKDPhVlWJur9BabN3dK
	tZjL1FxjWq9F3Mz83R04qBbZCfu6rvM+lLe4sldvLCpxgeJjFKH3fLbcIZklfHly
	rubZw6u5GgANhNtXGpSGgLP2k1blIWcnPE3oC/Az+9fIVS63whk0TXTBZgQmnEF7
	ggOgGpktkWO9f4vWmVTEzA1yCC9FEYyiwWSeil9U4CV36bafyherLeilwjdzUe21
	NpG2vfj6KxCZSCXj+/YccZAkae4g1yRMQJzvLau1L3aVE6xjO/F1xVLSZ1PydTob
	hHw6rzH3YqXqCYAwworbOu7dLTdsxYI2tqcwTjIFdtpnfHVz3F0v1h0/yrNdAq+4
	5g==
Received: (qmail 481736 invoked from network); 1 Dec 2026 23:44:31 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 1 Dec 2026 23:44:31 +0100
X-UD-Smtp-Session: l3s3148p1@RX8CRZphuK0ujnuD
Date: Tue, 1 Dec 2026 23:44:30 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Tony Lindgren <tony@atomide.com>, Vignesh R <vigneshr@ti.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Linus Walleij <linusw@kernel.org>, linux-i2c@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	linux-omap@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, Peng Fan <peng.fan@nxp.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v2] i2c: Convert to subsys_platform_driver()
Message-ID: <aw9NztSKBUzQPvvW@shikoro>
References: <20261130-i2c-subsys-v2-1-54bc7dcd0bee@nxp.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-i2c-subsys-v2-1-54bc7dcd0bee@nxp.com>

On Mon, Nov 30, 2026 at 04:08:08PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
> 
> Replace the open-coded subsys_initcall()/module_exit() platform driver
> registration with subsys_platform_driver().
> 
> No functional change.
> 
> Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vz@mleia.com> # I2C PNX
> Signed-off-by: Peng Fan <peng.fan@nxp.com>

Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Applied to my for-andi branch, thanks!

