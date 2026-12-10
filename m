Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941376;
	b=GLeo2uG+iO98BDo/egNRlHyyImn6uU5NNm2dn6Kn0LtjjSgGoeq+G4BI0vLG8pz7inRc
	 v8FUyB0oKrAfIP7Tp6NZXQ0MbfAg/ioBebHz2aGuaVsETGRrcH5KGxq66RK6ItxIt7dLn
	 jk0EQMtwcN8C2Qv7Fbqgt48WjRGp+zJ+6R9ir1Xz5V2IaybV0mhayM6aEZb0vQDKcbzXi
	 VhhHvMuYgJj/4X/1P1svTiaNIumaOlnClzUyPUBBVZgAnRlZczPaF4mzR1VlM30G082wz
	 +tOeKzIzdEA1o3aybbWbstvM0XIDvbCGPUKiif9EE+sOOLeubuSSwhSGt6fVpsbyzVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941376;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4kYvqkwTOGjurm1WgAIZOzJ/AVHvNzSTwS/kt5S7TG0=;
	b=AP+UHAZBi67KRiYyDIQbVugFVcLbb7qUkCRV/zKRJVaKO2BMvgz8IYDqT1J9KewilTm0
	 pRyekSO2KuPOsZnt32K0gYLa/shNTmZehla9ZTqth3WvzgR+O6RZmvS53yslrzWdNjpMT
	 Zvfg9EUAtv5D4MpWxggan0V0HUe6907BsWOT0XvqA0g8m1fgIdeZipZzkbA7s2ndzUBW8
	 rsorHd8TKYkIMYDCNKr3WQT4oCAwh0NxGpK5W0/xTuYCP79SscTq0DyJTlEHCh5PvH8IE
	 g58Ez2XFyj4wSb7hwCEcFjq7XISqZhKGtsF8jYcQ3Vt5JH6Y1N9u/PPSOqHn+VqlNKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZ8jfFvi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7A6606A329
	for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 22:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZ8jfFvi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAF6B1F00A10
	for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 22:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941375;
	bh=4kYvqkwTOGjurm1WgAIZOzJ/AVHvNzSTwS/kt5S7TG0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gZ8jfFviejJkC0kWnjZbVBd55DseC9oj/VKJV9Saia9qImH+SUpfP2j+lqfX9oY3K
	 FSKIwTLxb1DPjnBxTniBRESPxrIuljoI4V3/zu1iKVwNkrV92Hfnslj5o0ogLeDZv4
	 1CpEsqpTXQ6t8uN1aG6x7a2iMemzNVAUW0Snhou3bNE4zU/8ZBmXd1ht5DkDKZz5+6
	 jOGDo+rB8wulM19+YY/6Uxeajcgc5NwIspFR3UV3QScjHWJU+nkbvmTLzWSjYCJpjs
	 9RAX3FvspH4lvJpqhkDtuWtj62EUPS4BOBoA9OMiY+2suC/DTkOgNzWYpuPKI7hNhq
	 VnN42sb9/xdKg==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so3438661fa.0
        for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 14:22:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHZeQMvUSsKK4yTDJ7upYCOZQF2OEEYtsVTXKrz5He8BD1MoapfX5f1TQmMtf4DdqLTzjMHKyB60skb@vger.kernel.org
X-Gm-Message-State: AB4q+uGcSKgtJsKlXJycI4h6LIuirwkvFZlnv2DJjN26NpHXqTY4XkhJ
	I0Comh+1B6jfQHv4wkdo7VT0xQl3RxHpieJssKbCdnYbtdqld6zFZoCjhFDPPwmd/ouywUtzf0S
	pOvPsqx8Qo2I2tRkzNaOZRkdbWDwmAHg=
X-Received: by 2002:a05:6512:2512:b0:5c3:35f6:bc44 with SMTP id
 2adb3069b0e04-5c50553647amr151123e87.42.1796941374618; Thu, 10 Dec 2026
 14:22:54 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208153145.1241156-1-lee@kernel.org>
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 23:22:42 +0100
X-Gmail-Original-Message-ID: <CAD++jLm0_aNdu=V8o+zaTAb2MBP4ZgDb-Qbgs7Sza=bieG_xPw@mail.gmail.com>
X-Gm-Features: Aa3M54pSxIRLL3uMlwKsH9Yz1A-D6k867RPBJ4lZnpHRTPxIn3vEzXFPHjMF6A4
Message-ID: <CAD++jLm0_aNdu=V8o+zaTAb2MBP4ZgDb-Qbgs7Sza=bieG_xPw@mail.gmail.com>
Subject: Re: [PATCH v2 00/11] pinctrl: Fix 11 critical and high bugs across
 pinctrl drivers (batch 3)
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
	"Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>, Alexander Sverdlin <alex@sverdlin.org>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Andy Shevchenko <andy.shevchenko@gmail.com>, 
	Antonio Borneo <antonio.borneo@foss.st.com>, Dmitry Osipenko <digetx@gmail.com>, 
	Dong Aisheng <aisheng.dong@nxp.com>, Fabien Dessenne <fabien.dessenne@foss.st.com>, 
	Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
	Gary Bisson <gary.bisson@boundarydevices.com>, Gregory Bean <gbean@codeaurora.org>, 
	Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>, imx@lists.linux.dev, 
	Jacky Bai <ping.bai@nxp.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	Jonathan Hunter <jonathanh@nvidia.com>, Kees Cook <kees+treewide@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-tegra@vger.kernel.org, Lokesh Vutla <lokeshvutla@ti.com>, 
	Mark Gross <mgross@linux.intel.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Nishanth Menon <nm@ti.com>, NXP S32 Linux Team <s32@nxp.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Shan-Chun Hung <schung@nuvoton.com>, 
	Shawn Guo <shawn.guo@linaro.org>, Sowjanya D <lakshmi.sowjanya.d@intel.com>, 
	Sowjanya Komatineni <skomatineni@nvidia.com>, Thierry Reding <thierry.reding@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, 
	Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 4:31=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> v1 =3D> v2:
>  - Rebase onto next-20261207
>  - Drop pinctrl: sunxi patch to avoid conflicting with Yang Siyuan's earl=
ier in-flight submission
>  - Rework pinctrl: imx group parse error handling to preserve non-fatal m=
alformed DT behaviour while preventing uninitialised group_desc insertion
>  - Clarify why pinctrl: stm32 must retain pctl->irqmux_lock with hwspin_l=
ock_timeout_in_atomic()
>  - Collect Reviewed-by tags from Antonio Borneo, Bartosz Golaszewski, Fra=
nk Li, Ju Nan, and Neil Armstrong

Ripped out v1 and applied this v2 instead.
Much more successful!

Only two patches needed a bit of fuzzing now.

Yours,
Linus Walleij
