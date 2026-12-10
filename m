Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909659;
	b=AaV1lj/mPH+HDnTSf1y9XO2C0LdlN1NisZTUk7W0PsdI4Jku+QMxsbDnAdWNUvVZjtse
	 G/Ll645E1qPdFxto1GZ69yX8ZE/yIFAoAYaSAU92AmE0doQKz4+SmVlm1o8UW0DtEdFK+
	 m7I3GtlRy64ybWf6BR1FBt87o82PCrNbxJ8L3JKWLdy6p09BxwLPISNzWlbupgtR+qPN3
	 ML41sxtRzOxd3gZbDN/2vj7bXNEunbt8VCFwJBn6ZSapiKMXlV8uU+C6RTdJBbNZuZ6Ma
	 G9PpsZI0CFeC+LXk/07cb0J/n4n9ERtgYgpBseR+uz1rnR77qsJKFkib/vo8Ff+S2Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909659;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PeDpC0tqGeX6fY0bLBcju8zQdlrWKMlica+Q4M1CfrI=;
	b=SEYU+j1tj48hkwQLuRTcXUu00ihm2x+0RFrbXzU6Z1rVG3ZC8H+hB0xL1B93uStzP5hA
	 bH9T+SeCpBSXPiMWUYO07hgrR3h62VGWqkiUuLNdoLa9xbl9RpJhzsIHAjHpAPXlW0wrg
	 e83DITfnkyB45KUmFWmFM7IvRjtVCKmN3mA/PWkY9onoSKkj/6Aoi7D1DOn5Lb6tEqVPP
	 ahwGTdctso/wqQJUMMZ5lzoYRG9+ny9UCpp6s74psH2Wnu+DUIyxrqCcuoJQtFIxG3dcX
	 zL7hOwEkl3P+LIq+jniXx2Ny0yxIo6j//5ApYFd0OPUx6eidKD2xYRlc+1DxyhW6qLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JLrbObhu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE7F606A31A
	for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 13:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JLrbObhu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392391F00A12
	for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 13:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796909659;
	bh=PeDpC0tqGeX6fY0bLBcju8zQdlrWKMlica+Q4M1CfrI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JLrbObhufTi7638w9aeceGdn87zdUlwd89kMjCcUSVp7hKSfVYJHRo5d8mzuD/fEk
	 sXb0dJwLf1EZ0dgCWWhPCY9Y8sjaUcA5P7s4xZHlzbWHCEx/E61MQnyXsnpj8Iy+Vk
	 sGAIvfwzuMEec+9dNXHTePPQaANoNZU6HL5sdzjvBENmKvMlX/rZ3I/abLwI5fcp0r
	 bCjWJrHX1j2zPVCCFbvc7b82rZZ/APO5SypYozMTMBds/V3MVJXDQR4UF8IUf6Au1C
	 Hyed8ZBxyU4viMUX19p/Fks0gWWageQPOlWLfw1lYyeNVjHeYiYQIiY13mbIkr6Hvy
	 Ryt3QCVxSOQDw==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso465834e87.2
        for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 05:34:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFH8LWuaF70jrcGKY5H/bgSKsnYAsk4PA5W2xdkXiJYBESLyk3vq+qQWOPWLZtqHXpYKfmgvnjrPRaG@vger.kernel.org
X-Gm-Message-State: AB4q+uGh/vUVQ9BqbWQuLVOqxS77OmsvSHzD6iMihx+Bzn+hPXB3OMWX
	RObtX3d3Ypboz1Lrb4oJE645S9M2UwmNhMsSrvqtYsklyBSdpggDLvCt3t9aB/MJEtcItQ0PFf1
	9+f1anI5nHk8bjViOkYCcTFAhe7wpnh8=
X-Received: by 2002:a05:6512:3a94:b0:5c3:a845:c336 with SMTP id
 2adb3069b0e04-5c3b4bb3df0mr1485100e87.32.1796909657666; Thu, 10 Dec 2026
 05:34:17 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796203691.git.lee@kernel.org>
In-Reply-To: <cover.1796203691.git.lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:34:04 +0100
X-Gmail-Original-Message-ID: <CAD++jLkxFA7JjXfQYpMgDLhrabzKW62Cws-Vw88CFODnzU6m=Q@mail.gmail.com>
X-Gm-Features: Aa3M54raA5WZgytcnn7Uidc41k22HoE4a_peoHObdL80pmS6Nl9tYp5V5ESBK2E
Message-ID: <CAD++jLkxFA7JjXfQYpMgDLhrabzKW62Cws-Vw88CFODnzU6m=Q@mail.gmail.com>
Subject: Re: [PATCH 00/12] pinctrl: Fix Critical and High issues reported by
 Sashiko (batch 3)
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Andre Przywara <andre.przywara@arm.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, Antonio Borneo <antonio.borneo@foss.st.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Bjorn Helgaas <bhelgaas@google.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Dmitry Osipenko <digetx@gmail.com>, 
	Dong Aisheng <aisheng.dong@nxp.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Gary Bisson <gary.bisson@boundarydevices.com>, Gregory Bean <gbean@codeaurora.org>, 
	Haibo Chen <haibo.chen@nxp.com>, Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>, imx@lists.linux.dev, 
	Jacky Bai <ping.bai@nxp.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Ju Nan <junan76@163.com>, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-omap@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
	linux-tegra@vger.kernel.org, Lokesh Vutla <lokeshvutla@ti.com>, 
	Mark Gross <mgross@linux.intel.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Maxime Ripard <mripard@kernel.org>, Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Nishanth Menon <nm@ti.com>, NXP S32 Linux Team <s32@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, Rosen Penev <rosenp@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Shan-Chun Hung <schung@nuvoton.com>, Shawn Guo <shawn.guo@linaro.org>, 
	Sowjanya D <lakshmi.sowjanya.d@intel.com>, Sowjanya Komatineni <skomatineni@nvidia.com>, 
	Takashi Sakamoto <o-takashi@sakamocchi.jp>, Thierry Reding <thierry.reding@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
	Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>, 
	"Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

thanks for persisting with these patches, much appreciated!!

On Wed, Dec 2, 2026 at 10:31=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> Lee Jones (12):
>   pinctrl: stm32: Validate npins against STM32_GPIO_PINS_PER_BANK
>   pinctrl: imx: Validate pin_id in imx_pinctrl_parse_pin_mmio()
>   pinctrl: single: Protect group and function updates with
>     pctldev->mutex
>   pinctrl: imx: Propagate DT parsing errors in imx_pinctrl_probe_dt()
>   pinctrl: tegra: Require at least one register bank in
>     tegra_pinctrl_probe()
>   pinctrl: imx: Serialise MMIO register updates with a spinlock
>   pinctrl: nuvoton: ma35: Avoid double free of shared pin configs
>   pinctrl: keembay: Check src before calling keembay_find_free_slot()
>   pinctrl: ti: iodelay: Protect generic group addition with
>     pctldev->mutex

All of these applied. Some had trivial conflicts that resolved
with patch -p1 < patch so I think they are OK.

>   pinctrl: sunxi: Serialise per-bank regulator request and free

This one has nontrivial conflicts with my "devel" branch
probably due to other changes I applied.

>   pinctrl: stm32: Protect irqmux restore with hwspinlock during resume
>   pinctrl: sx150x: Register threaded IRQ after adding GPIO chip

Those two applied.

Keep these coming! (Less work for me, plus avoids the
buzz of inexperienced contributors sending the same but not
as nicely done...)

Yours,
Linus Walleij
