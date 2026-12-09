Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827933;
	b=Of++uxee32+bs+oYvYypLcE8dEhfMQZuVCL/WOS/yRaaJO5GVXqqYtC7joA/kMZVb/Xy
	 gQFylUerUlS52VM+wNUxjN0FPogZund3hAZsRY/0ntla5CC4Kjxo1Vpb+R9H4n48YCo+u
	 ilb1Mwu6TwQRKInB2uHXnJv5BAq7+BIAXmim100mbSHCT6Pdi7bPYksbOmka1E4mMI9O+
	 aVGcxCRuNHcDhJZ0ggOzm99BnYNYMj+6ZDMeAQT7dbUboNizfYgc9ppmHIMqap5JiEVyK
	 vsbPOzCkJ75lMNqfgKPnjblGKzxHIAGxAG/xHTBVL6Y+SxPs6nDjH3I4b83JemyDWmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827933;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7+PO6+0xJYQEfNp6tUH8WM8wz6runl3683apa07ZNKg=;
	b=sXHciqzpoDR+1UQtkSqSjTU9U6ige49ghERYgssb55FXvVmVVNhn5Ukkz9i4lsh/lx2E
	 0anpXzHQx7WTMk6P4Ez2RRo8mmuEKU33f7I5aoJK7SnpU6xY/6xodck79vt8HUvCI6J3e
	 cgDdAEzwTfFuMFXUXwWKVs4AUkJLmtnfuvDizoTQN3y9/9u+GoHOuclbctlcVA8Ip9k59
	 PlwOChmnjAfoOqB5/lGC68+1bt3McM0gHIg6dXYmBbFaR8nQMahk45x0BruoQtLIiVGV2
	 r6WR78LXH0dY1hGrxR01LO/Drpzaxb3KsWHUdO90fRQC2/9Ct5tlXoQt8QJXzNUOhdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtIr9hAu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C6E606A31D;
	Wed,  9 Dec 2026 14:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtIr9hAu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DCB71F0092B;
	Wed,  9 Dec 2026 14:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827933;
	bh=7+PO6+0xJYQEfNp6tUH8WM8wz6runl3683apa07ZNKg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dtIr9hAu0DD66zcJER+ioZdz6Au/+MBEv1ZMmpyA63OD12U7HoQ17AjfhWUq3eS+s
	 5wCrHUjVXWiSP0UwAHeyXp5gv0OoIvyY4pi/31A/0alkubuefirdeAezt+iWlICvMK
	 JG8cVlx8kjSd2QRIdCnrmK/+KrA1vXAj+C20IYH+tfATKE+ueKzRkGgkiKJVvTVyPj
	 Z4MDAxMdaCgNs/igbLrJ4Hmg2Smir0oYNyMo8fUGCdheDPbUC9IOoYdqtuKEYKs1D8
	 V1J8Dw7PNrPNqkqu8z3hZuA0ha6WWIYs2Oq7LOZufjB9lOTXkLOCWM7WXdjOzu1HqJ
	 CU2ZBAA3bh8aA==
Date: Wed, 9 Dec 2026 15:52:05 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Ajay Neeli <ajay.neeli@amd.com>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Christian Marangi <ansuelsmth@gmail.com>, 
	Josua Mayer <josua@solid-run.com>, Enrico Zanda <e.zanda1@gmail.com>, 
	Abdurrahman Hussain <abdurrahman@nexthop.ai>, linux-i2c@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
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
	Heiko Stuebner <heiko@sntech.de>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Wolfram Sang <wsa+renesas@sang-engineering.com>, Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, 
	Alain Volmat <alain.volmat@foss.st.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c: drivers: Use HZ_PER_MHZ and KHZ_PER_MHZ in
 the drivers
Message-ID: <axlq8ugoAQO7ti9C@zenone.zhora.eu>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207174635.4006558-1-andriy.shevchenko@linux.intel.com>

Hi Andy,

On Mon, Dec 07, 2026 at 06:46:35PM +0100, Andy Shevchenko wrote:
> The drivers may use predefined constants where it is appropriate.
> Some of them are already using these under slightly different names.
> We will convert them later to use newly introduced defines.
> 
> While at it, replace the kernel.h with units.h.
> 
> Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

looks all good to me. Pushed in i2c/i2c.

Thanks,
Andi
