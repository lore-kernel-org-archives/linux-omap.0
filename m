Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731003;
	b=XYJw2qABxDIlo3t7Wm4HKaMrPkrZTQf14JV8LG/cBpedq+Rbpo65+tg62jU2wsILf5Bq
	 hE8fFpRQ7WyUmKxVd7uXnMmu6DiCjjvV8jPCAv7lGe/LpH6IQyYICS9Ix+UB+BqNuCiJn
	 UbdD4vy37DVjTI6BXo61p7XtkPPQzVFP2FhLazwPV0Vhd3801K7OQslJj6qkZ5RTrKVyy
	 auPuXfrFaHcOMCccDz9dJY8K6cVaz3HWaecszZO3rtp8kZNrBt02GaVSyXGDHeLjmc2lq
	 k4Yb5T10eNRHq+zQywure6j9mlpIq4OZYBLUiiDSd10wFY7SmtTrUcheMki1nOoxqFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731003;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=TRSjlG5wKIeoQQqkCigwaFEPApszjByfCFNBshv0H/0=;
	b=Hw9LwXaO3JVXPNuwYzLVw2y2CLa2+m7CpvpenKWSDPpaUypM9r+WHVBn4dOD1XFOS4wJ
	 d3neGN0tshiABvf/pz8pLkqNUIB5HSL65YspkQIOib6bYZvNb0gSFcLwcpMTDFYGZNPIp
	 lz+6jfP61eqE2MQ+GmKtgpYmqFM7w3v2u27USVjcJLGdLVN7dY8JEkQWIWm1XjtBEnoNJ
	 n8LylEhx6ew7ctALzxq3AVH18e1e4Vb529A5sQX4mU11ImBcTYNW4JiKodiTpTOgHlQo+
	 Tv0iy5GlQim+ucxwMeAVu+/oeNjjNo6RI3R1cpTtzfUEWWGwaCvVCuCShOXv5IaLqDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=z4v7Rbc2;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A01A606A31D;
	Tue,  8 Dec 2026 11:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A01A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=z4v7Rbc2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=TRSjlG5wKIeoQQqkCigwaFEPApszjByfCFNBshv0H/0=; b=z4v7Rbc2MgJwbnSo2P1uIF2lal
	pMyAlGAKdnmE6+eX9kFBYkvoOmrqUIfi1scIIAUBHmnmWHaxNIJmMJLXM3hFfxvsFxs1VEbswFf0k
	cXE/BQZI0laem9aXPAck/6dKg1FGBWox7Lbu6RJ34a+FvV4Eu5v0ahB1M1phcbdCpyFOgAdntgn/u
	iqueGvQFSFhXn5Zcb1bdY7oFeWwhLDVWkXBAjlxia6KfFPxEkOau9IS4HqwrdiBHH8ffwMEGc0bPT
	pmkvG3br1diUv8r4+U1iIyDh+ZR20d6kCRW48TAHFuzCnTIw7VLJJOCwIF+jwC/o2S5Cw9AYAtLAx
	N3/SXgCw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Ajay Neeli <ajay.neeli@amd.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZyAoVGhlIENhcGFibGUgSHViKQ==?=
 <u.kleine-koenig@baylibre.com>, Christian Marangi <ansuelsmth@gmail.com>,
 Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>,
 Andi Shyti <andi.shyti@kernel.org>,
 Abdurrahman Hussain <abdurrahman@nexthop.ai>, linux-i2c@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, imx@lists.linux.dev,
 openbmc@lists.ozlabs.org, linux-omap@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
 Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Claudiu Beznea <claudiu.beznea@tuxon.dev>,
 Michal Simek <michal.simek@amd.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Jochen Friedrich <jochen@scram.de>, Bartosz Golaszewski <brgl@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Nirujogi Pratap <pratap.nirujogi@amd.com>, Bin Du <bin.du@amd.com>,
 Paul Cercueil <paul@crapouillou.net>, Stefan Roese <sr@denx.de>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Peter Korsgaard <peter@korsgaard.com>, Andrew Lunn <andrew@lunn.ch>,
 Aaro Koskinen <aaro.koskinen@iki.fi>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Vignesh R <vigneshr@ti.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
 Alain Volmat <alain.volmat@foss.st.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Ard Biesheuvel <ardb@kernel.org>
Subject:
 Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in the
 drivers
Date: Tue, 08 Dec 2026 12:56:25 +0100
Message-ID: <QRLNOIAkTvWMsW6lBlVBew@sntech.de>
In-Reply-To: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>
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
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Montag, 7. Dezember 2026, 18:46:35 Mitteleurop=C3=A4ische Normalzeit sch=
rieb Andy Shevchenko:
> The drivers may use predefined constants where it is appropriate.
> Some of them are already using these under slightly different names.
> We will convert them later to use newly introduced defines.
>=20
> While at it, replace the kernel.h with units.h.
>=20
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> ---
>  drivers/i2c/busses/i2c-rk3x.c              | 18 ++++++++---------

Reviewed-by: Heiko Stuebner <heiko@sntech.de> #busses/i2c-rk3x.c=20



