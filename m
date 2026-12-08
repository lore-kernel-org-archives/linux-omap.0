Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741787;
	b=Gg+3iWJCwH3XY64htGfZBaOjnsHL1Pf/DIVh7DT5esIVveXecyTVBYX2ETVddY/sqB63
	 tLIuzYidmgYKat2bCOl7S2hhkUtlGofR65qikKNnr0j+vfk28dKWVQSvx3YWdIZXfmDSg
	 2Qti674rGQ50tdWx0axPNIFLXvQEbtn2EOsTzg8d/n8JISLawsKB/pvxohMFHJvKYOfzV
	 K8yN5Y1XtVw8deLIaUxm8d2mmmthnLwpRkXT/t7ZnfMcqevOJjfR+zBY7JKBPq5rqcSmw
	 hwTqbA6t2jFoC1W51Hqg9amF/CXSxadfKeMQZW57wdTELNFPjBbYyoX1TvA7jr7WZFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741787;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=NSGq3O1mbD7/UXuD0AS/yMYcPOqe4l8ul9QTppGEbA4=;
	b=hpoXBE5xXC8sXUBavG0zcbj9m+Pk+5OdlB3hVGVsJ//oxXKw3AKivu4PrBdaCZ5S2FT/
	 8cL2CJnyjK6lvZ/nJ2d64e/MhHpQdxelLuL+tMreK2RSlPX/gkLN6WcJWh3xSLIZxdTWJ
	 quLNTVLdPDJvnO2HLtcay8/yasSBPgEB7TvQBqBWlNSMbJc+EmY5UDJhO7MEs3tcsQhNY
	 swx830p8Wv+yKj6XgNgITW7Hxs47/+XY07v0wAVDlbIl5Z2zrhp2VCmXqXaGo4Gryy/EK
	 7Ab1YdzQcQUO98R90wDVcWHJhhraHyr/2Hia1vzJzYaqKPPO/i7qTIkS72XP707OGvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qvKW26Vd;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5DB606A31D;
	Tue,  8 Dec 2026 14:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE5DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qvKW26Vd
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id ECF144E41866;
	Tue,  8 Dec 2026 14:56:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BFEC460259;
	Tue,  8 Dec 2026 14:56:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B1E2311EA0861;
	Tue, 08 Dec 2026 15:56:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796741783; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NSGq3O1mbD7/UXuD0AS/yMYcPOqe4l8ul9QTppGEbA4=;
	b=qvKW26VdkLqY4bnDkmy9hGjapF0piwjICuiUiE98QZ3tcwPSOH9x04wRapw6aJN0G47VvE
	zx7f9Pfoqd/IN+C/R7TKtzuwnrgFdct+7dU7axZXTCZTFtEuAM89ybqZQhAxGOYpbOr+lw
	mm3IeYJ0f1aEgIjsnCSBn3cMVthvgR9gFGei1f/rNaL2BgYoXeil4Z3S6Izet2/REqtf2y
	BporGfPfHzjxyZwPeifWqRo5Yh5WPbzI7AjnZZvFZZJ5Lw66mLFH2Skq60jKMUMeYd81zs
	RJBEYO00NGO37gisgxUxd+Wfw3jXMQeJvqBtRYz45dN4wE7LIj81jvcbSR/nsQ==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>, Kees Cook
 <kees+treewide@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-gpio@vger.kernel.org, linux-arm-kernel@axis.com,
 linux-omap@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>, Andrew Lunn
 <andrew@lunn.ch>, Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Linus Walleij <linusw@kernel.org>, Jesper Nilsson
 <jesper.nilsson@axis.com>, Lars Persson <lars.persson@axis.com>, Vladimir
 Zapolskiy <vz@mleia.com>, Tony Lindgren <tony@atomide.com>, Haojian Zhuang
 <haojian.zhuang@linaro.org>
Subject: Re: [PATCH] pinctrl: replace remaining GPLv2 license headers with
 SPDX-License-Identifier
In-Reply-To: <20261206214944.225180-1-enelsonmoore@gmail.com>
References: <20261206214944.225180-1-enelsonmoore@gmail.com>
Date: Tue, 08 Dec 2026 15:56:17 +0100
Message-ID: <87tskn3jou.fsf@BLaptop.bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Ethan Nelson-Moore <enelsonmoore@gmail.com> writes:

> A few remaining pinctrl drivers contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
>
> These changes were largely scripted.
>
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>  drivers/pinctrl/mvebu/pinctrl-armada-37xx.c | 5 +----

For this driver:
Acked-by: Gregory CLEMENT <gregory.clement@bootlin.com>

Thanks,

Gregory



>  drivers/pinctrl/pinctrl-artpec6.c           | 5 +----
>  drivers/pinctrl/pinctrl-lpc18xx.c           | 5 +----
>  drivers/pinctrl/pinctrl-single.c            | 5 +----
>  drivers/pinctrl/ti/pinctrl-ti-iodelay.c     | 5 +----
>  5 files changed, 5 insertions(+), 20 deletions(-)
>
> diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c b/drivers/pinctr=
l/mvebu/pinctrl-armada-37xx.c
> index 074b2c626f6f..95550361cfe8 100644
> --- a/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
> +++ b/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
> @@ -1,13 +1,10 @@
> +// SPDX-License-Identifier: GPL-2.0+
>  /*
>   * Marvell 37xx SoC pinctrl driver
>   *
>   * Copyright (C) 2017 Marvell
>   *
>   * Gregory CLEMENT <gregory.clement@free-electrons.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2 or later. This program is licensed "as is"
> - * without any warranty of any kind, whether express or implied.
>   */
>=20=20
>  #include <linux/gpio/driver.h>
> diff --git a/drivers/pinctrl/pinctrl-artpec6.c b/drivers/pinctrl/pinctrl-=
artpec6.c
> index 8c06dc73bd4f..10533340f136 100644
> --- a/drivers/pinctrl/pinctrl-artpec6.c
> +++ b/drivers/pinctrl/pinctrl-artpec6.c
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>  /*
>   * Driver for the Axis ARTPEC-6 pin controller
>   *
>   * Author: Chris Paterson <chris.paterson@linux.pieboy.co.uk>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2. This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
>   */
>=20=20
>  #include <linux/device.h>
> diff --git a/drivers/pinctrl/pinctrl-lpc18xx.c b/drivers/pinctrl/pinctrl-=
lpc18xx.c
> index b154cd22aaef..cc5a031eeaac 100644
> --- a/drivers/pinctrl/pinctrl-lpc18xx.c
> +++ b/drivers/pinctrl/pinctrl-lpc18xx.c
> @@ -1,11 +1,8 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>  /*
>   * Pinctrl driver for NXP LPC18xx/LPC43xx System Control Unit (SCU)
>   *
>   * Copyright (C) 2015 Joachim Eastwood <manabian@gmail.com>
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2. This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
>   */
>=20=20
>  #include <linux/bitops.h>
> diff --git a/drivers/pinctrl/pinctrl-single.c b/drivers/pinctrl/pinctrl-s=
ingle.c
> index 10f52a7a52c1..338e33da88ce 100644
> --- a/drivers/pinctrl/pinctrl-single.c
> +++ b/drivers/pinctrl/pinctrl-single.c
> @@ -1,12 +1,9 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>  /*
>   * Generic device tree based pinctrl driver for one register per pin
>   * type pinmux controllers
>   *
>   * Copyright (C) 2012 Texas Instruments, Inc.
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2. This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
>   */
>=20=20
>  #include <linux/init.h>
> diff --git a/drivers/pinctrl/ti/pinctrl-ti-iodelay.c b/drivers/pinctrl/ti=
/pinctrl-ti-iodelay.c
> index 28c893bcad2b..40991a946be6 100644
> --- a/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
> +++ b/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
> @@ -1,12 +1,9 @@
> +// SPDX-License-Identifier: GPL-2.0-only
>  /*
>   * Support for configuration of IO Delay module found on Texas Instrumen=
ts SoCs
>   * such as DRA7
>   *
>   * Copyright (C) 2015-2017 Texas Instruments Incorporated - https://www.=
ti.com/
> - *
> - * This file is licensed under the terms of the GNU General Public
> - * License version 2. This program is licensed "as is" without any
> - * warranty of any kind, whether express or implied.
>   */
>=20=20
>  #include <linux/err.h>
> --=20
> 2.43.0
>

--=20
Gr=C3=A9gory CLEMENT, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
