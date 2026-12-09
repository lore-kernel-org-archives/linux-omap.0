Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800406;
	b=uXAntbXa5rVEXK7cI7mRb4K2zK7RfKGU+8JAahkSPeDbi/rI48O5os6shzwMHbauNzV0
	 6/e/YE0Vs8AsUF+3b7I0rZjk/JoR9+4BECEuKvVt1cOYVkPXxZaYMe5ur4En1YkGy4U1d
	 S2Zb8JMLt7u2aFARoDsBvp+VQqLTWlJEHRtyj4LRdU9TvenjEt9mi2vMwOdK0He+8lgjI
	 Dh77uPtFCtbrHqaDJSwOICTwhu5kQ+dyQIWLe1DpJsuuLB8n4nP2yuxJPyoqkXqCdLQ5w
	 g/NT04SUcURvdcokzM/OrKPEl1wu+ruiciQVrjyQdMUSoOI8ORtfoTpesos6TRNBNmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800406;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b2Szok9+yzhXBRZtTfSNzRveboTkFueb0JJ6Qhi7A+E=;
	b=TiRYTnLaA1FmvrYBh3puE47TnyhecPcn45F5hK95wmdOU1/AfWEPBmpmQTtwHui0nZD5
	 vIn7cmE2EvnYSfTOKUFjBQ8CMSlumUkkL4hTu2+wU+HHfFvBk9nvOx+TqsyDXr2oBBlxH
	 nWyZvqldbTZzWThTtefB5IjWemSO1vdXZNIVHQlwP4uuyMA/i38FDRkHFMq/oW9y9mihe
	 3pAeGWohThnifdHFUmJ3btVtizwaV3ghL6wgsh6gyjsVy+MzX3KOYXQJYjvilPadxcWBV
	 PEWU4r2pas6dMnebqLeHgRyvhnGImpJfs9etpSApycIVDxObWTCXOX5ayYmTaJ+Wwvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr3wbQwW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07488606A32D;
	Wed,  9 Dec 2026 07:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nr3wbQwW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09021F00936;
	Wed,  9 Dec 2026 07:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800405;
	bh=b2Szok9+yzhXBRZtTfSNzRveboTkFueb0JJ6Qhi7A+E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nr3wbQwWzLkEOBUwoYHeDCrYgFR/HS/ba5uHhQmNZc1zumNfrTQhlf9qkgDoyCbSh
	 UvgVu8Rw7evRxq+WXLjitWLRv0vl4CtjwNpZ6Y/1j9SUDKJXf3sdGMtdjxCIhhrNSZ
	 64/4B4JCb2fuG+bCGm5yNJHZ76hZ+LLHSDY856IsQyuOMl3NJq1vrXfeEHeQe3OMAh
	 lGfOsOJ+IHn2tHljvhJX7yFpCOLd2/Mt8LBBZLjbFq8ziMPjfTJtqPj287nH6CRTQo
	 mX4z9Nsii/HdyZCk3Pyz1cAg0qyykaaArhSxMI6XU/LT2RGaBqHxILrli3Jm+ffIc3
	 rCwTg6EKjfUzA==
Date: Wed, 9 Dec 2026 08:13:22 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Ajay Neeli <ajay.neeli@amd.com>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Christian Marangi <ansuelsmth@gmail.com>, 
	Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Abdurrahman Hussain <abdurrahman@nexthop.ai>, 
	linux-i2c@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, imx@lists.linux.dev, openbmc@lists.ozlabs.org, 
	linux-omap@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, Codrin Ciubotariu <codrin.ciubotariu@microchip.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Claudiu Beznea <claudiu.beznea@tuxon.dev>, Michal Simek <michal.simek@amd.com>, 
	Thomas Richard <thomas.richard@bootlin.com>, Jochen Friedrich <jochen@scram.de>, 
	Bartosz Golaszewski <brgl@kernel.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Nirujogi Pratap <pratap.nirujogi@amd.com>, Bin Du <bin.du@amd.com>, Paul Cercueil <paul@crapouillou.net>, 
	Stefan Roese <sr@denx.de>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
	Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
	Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
	Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, 
	Tony Lindgren <tony@atomide.com>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, Vignesh R <vigneshr@ti.com>, 
	Heiko Stuebner <heiko@sntech.de>, Peter Griffin <peter.griffin@linaro.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, Alain Volmat <alain.volmat@foss.st.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
Message-ID: <20261209-great-bald-dugong-2e9cdb@quoll>
References: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>

On Mon, Dec 07, 2026 at 06:46:35PM +0100, Andy Shevchenko wrote:
> The drivers may use predefined constants where it is appropriate.
> Some of them are already using these under slightly different names.
> We will convert them later to use newly introduced defines.
> 
> While at it, replace the kernel.h with units.h.
> 
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com> # s3c2410

Best regards,
Krzysztof

