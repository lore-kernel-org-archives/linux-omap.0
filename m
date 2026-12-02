Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219073;
	b=1EZN9M2vaaaNO3UiYj2r74n4BkEPDmue1Uz6hSVNiX/tZa3CnMSstWuSbaHpvQMz5DWw
	 pNHBAT/zFbCk544qwy03wzSKERlf2HsJqx5mNgdD2yvS05FUya9ac3dhyoPjbC1tRGv//
	 Z4yMm5f6iGD1E0UNfvs26a+NE9GuJDrCOpmLDOuws1xr5He5PyPPTQbLA/Vfp5mEgCXhK
	 UhwUTXMaFe7EoQHi+VW9cDaC34vc9K1qUgccuA6LpFRcJQAKZH5iive6W5TUKmxl0Cxsz
	 JFMR2tb78+CCqVvkiaPtd1U94aKHgaOAXNctFPgvGPlCi+NsCjoqJYnHqKfnVyBn20w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219073;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=AVoncKdjcELagHVTEBQFBWATImhfvjD7ekfLkzz6GpE=;
	b=OWw1K5JFlKO9DvHXYxsVCtIpy22GsFniBGI861FbcjNjSuqe7pO4Hx+dHI49W48uFCdL
	 HdnWTA7CMij/ptLV7Up2dNKj2MzIrS9kkM23EzGk4xWcIhVhyZRBsaDaa+HXZYXc/vaCs
	 xQD3GR/kvSa4LPxFV/a2bu3R8CKOtiJh/DOSlIegylsw3l1VK/uoAhb21Spn06pbMQYf+
	 y/sBeGJLGVcAMsvL4qAoeL1eKMDDqu7P4q4vO30+KR+BY7VlRClxUTmOg8MW0+5Degg5r
	 Fmk3nVYVTupzNRMSi1vTPnU9mG1UI/fLYUFnkXBoXb6e8Qq7kZD3Npiqz7JDtCJazUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AglCz28l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65822606A31A;
	Wed,  2 Dec 2026 13:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AglCz28l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D21D1F00897;
	Wed,  2 Dec 2026 13:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219072;
	bh=AVoncKdjcELagHVTEBQFBWATImhfvjD7ekfLkzz6GpE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AglCz28lQGYFTszeucy2Mk+ZLo+OA7GkFCMr4PsSG369JPk6gei93BdSPqhpU8+o9
	 7+BwhsJiwtk/EP0yrcTUrSvlYRltrfnXOHr5c1zBAbT0emaGJA1SCxnyGkSNwQwe12
	 2gWk8vfR/9VexQUCP3gwgEOvbHdP9FLxA28QDYN0hCdRcLKM84qaJuAeSW+Pvufqgo
	 GLabQcMNbmRODadEqV2BXumsDbAvlUQyprC9hFDRed5czXxAYv7OWQw9nJiJ1ubfty
	 ez/JOOKkrBNqmdSclqyfyeKmqqjladWN2TaWZwVJlj+v3sYs+ojXKrAxWf4tolbFHx
	 FAHOE/2BzomJw==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 mfd@lists.linux.dev, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-mediatek@lists.infradead.org, Benson Leung <bleung@chromium.org>, 
 Guenter Roeck <groeck@chromium.org>, chrome-platform@lists.linux.dev, 
 Xu Yilun <yilun.xu@intel.com>, Tom Rix <trix@redhat.com>, 
 Michael Hennerich <michael.hennerich@analog.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Marek Vasut <marek.vasut+renesas@gmail.com>, 
 James Ogletree <jogletre@opensource.cirrus.com>, 
 Fred Treven <fred.treven@cirrus.com>, Ben Bright <ben.bright@cirrus.com>, 
 Support Opensource <support.opensource@diasemi.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Samuel Kayode <samkay014@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 patches@opensource.cirrus.com, linux-renesas-soc@vger.kernel.org, 
 linux-sound@vger.kernel.org, linux-omap@vger.kernel.org, 
 imx@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com, 
 Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, linux@ew.tq-group.com, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Tim Harvey <tharvey@gateworks.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Sven Peter <sven@kernel.org>, 
 Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Saravanan Sekar <sravanhome@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 =?utf-8?q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, 
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Liviu Dudau <liviu.dudau@arm.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
 linux-samsung-soc@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 asahi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 Peter Tyser <ptyser@xes-inc.com>
In-Reply-To: <cover.1795431460.git.u.kleine-koenig@baylibre.com>
References: <cover.1795431460.git.u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH v5 00/17] mfd: Use named initializers for arrays of
 *_device_data
Message-Id: <179621905524.59988.15018570618278620920.b4-ty@b4>
Date: Wed, 02 Dec 2026 13:44:15 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Mon, 23 Nov 2026 12:17:58 +0100, Uwe Kleine-König wrote:
> there were two conflicting patch series with a similar goal:
> 
>  - v4 of my series:
>    https://lore.kernel.org/cover.1794347059.git.u.kleine-koenig@baylibre.com
> 
>  - Pawel's "mfd: use designated initializers for acpi_device_id"
>    https://lore.kernel.org/all/20261104-acpi-mfd-v2-0-64b9dee3baaf@thegoodpenguin.co.uk/
> 
> [...]

Applied, thanks!

[01/17] mfd: bcm2835-pm: Remove member of struct bcm2835_pm that is only used locally
        https://git.kernel.org/lee/mfd/c/7654ec2d88fe
[02/17] mfd: bcm2835-pm: Drop unused header
        https://git.kernel.org/lee/mfd/c/4fde71ec5b9d
[03/17] mfd: kempld: Simplify device abstraction
        https://git.kernel.org/lee/mfd/c/f7a3792734d9
[04/17] mfd: lp87565: Explicitly set driver data for the generic dt compatible
        https://git.kernel.org/lee/mfd/c/4b57d265d7fc
[05/17] mfd: mt6360: Drop irrelevant __maybe_unused
        https://git.kernel.org/lee/mfd/c/58fd8eab11c3
[06/17] mfd: rt4831: Drop irrelevant __maybe_unused
        https://git.kernel.org/lee/mfd/c/df234b15e6f0
[07/17] mfd: Drop unused assignment of i2c_device_id driver data
        https://git.kernel.org/lee/mfd/c/cfe04a2e3580
[08/17] mfd: Drop unused assignment of platform_device_id driver data
        https://git.kernel.org/lee/mfd/c/5dfd85940708
[09/17] mfd: intel-m10-bmc-pmci: Use named initializers for dfl_device_id array
        https://git.kernel.org/lee/mfd/c/62323dda44be
[10/17] mfd: Use named initializers for arrays of i2c_device_id
        https://git.kernel.org/lee/mfd/c/24341678f6b1
[11/17] mfd: twl6030: Use named initializers for of_device_id
        https://git.kernel.org/lee/mfd/c/a4888eb36e82
[12/17] mfd: Use PCI_DEVICE* macros to initialize pci_device_id arrays
        https://git.kernel.org/lee/mfd/c/966e11d4a361
[13/17] mfd: Use named initializers for platform_device_id array
        https://git.kernel.org/lee/mfd/c/70bd8a4e7abe
[14/17] mfd: Unify style of dmi_system_id arrays
        https://git.kernel.org/lee/mfd/c/61973ca1c10a
[15/17] mfd: Unify style of i2c_device_id arrays
        https://git.kernel.org/lee/mfd/c/9cb6282f94d8
[16/17] mfd: Unify style of of_device_id arrays
        https://git.kernel.org/lee/mfd/c/148373786240
[17/17] mfd: Unify style of pci_device_id arrays
        https://git.kernel.org/lee/mfd/c/ccb0560566e7

--
Lee Jones [李琼斯]

