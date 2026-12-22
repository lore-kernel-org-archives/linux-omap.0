Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944259;
	b=UjYkR+ovUSbZPcdLwUMMKFUXSv5Y3FLIhwka+7r5QFUAfBCNEkZMJpsgNDevrHKCOI1d
	 ung8/hwDtL6gswzCVOeKKQhAOILxWxUIFuo5bxit9dVzzQIeRwZs9Azs4bWGbarkxGZhq
	 LkRhAjjp8Yy8RICneR08Um5oPoP/vrfME0vp7nOVuv8MDUGu6BJoF5tK5GXVhVKb3lI1/
	 Aenf3NX4IrGXHUgKlRF9gEC234RmVl+160EtmOFHojnLqAWyvHuAvfr27VmX7ZQRhYpi/
	 mfasL6+kRhw1SwIqOwWipnO++/XBNsrq9rwChr+p90P+bREPb+8TKc3lFsKW3mh3gOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944259;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DdhqGDLrzNup/CPx+A0+4QcAUXeguLhPAfWlL9WJB+M=;
	b=fxt9/+/bCaRBuIKnNuePqc1x5w6OfJp1+nf3j5/rbVlqGi5yVOB0oN8cJ/7U9X2hmaHn
	 rm0+VaAuzQ+pxPGqOhfE/fJ+Nvxh3482zCLRm1N4QMHJ+pThlFwfLWbbCdasp4SfBlz6J
	 30bziXzLHFe7FE52Zh4WSqkMM/WC+Q8G+VyEZ3OM+yBr639CE6Y8ZCVvrgzxqFQi+Bv6A
	 iouRkwTbW3wyNn/zIVYusVTSUT/D8T4d6vjf4JcTn49JT7+KIsFDHv6zmvh6hZ9jt9jyn
	 g8s8va5hf7EFejS5Tdl3WSyDruqDiXf4LrnCTJ4CRu83+iu5MJ40C1v1IPxsMtEMvRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=IWIfU3Pe;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D7A606A336;
	Tue, 22 Dec 2026 12:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D7A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=IWIfU3Pe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=DdhqGDLrzNup/CPx+A0+4QcAUXeguLhPAfWlL9WJB+M=; t=1797944258; x=1799153858; 
	b=IWIfU3Pe7Zf/l9hnCPi8l89gfwJAd+f99yIjXbd7HShPkfZCxJnuJcxwc4L81gCLySU8YiPdO2p
	Gek/MhFpewjND5LDcv4oQ0IpNaT3qftZeHZQYfxubMFyXp0+MJAkbWqK2BvIWIxeMqJND/5etdwsw
	jJ4pTLQbSkOkuxYz5aESsHcPJoC/3eMxd15K20l523gJ0XKk4T5TBXT2b8C9//0dlrBLYWFBDHisF
	K8Pw0hOQlkEubZwuuqBpiwpp3oek6X/Q4mfsaosrHGoqev1/2mDE5U/OFFV1L+xLcDLFzN/myGT8u
	Xud81eyRa6igIIgXDVRSUFXCcn+nEeq+1GZA==;
Date: Tue, 22 Dec 2026 13:57:19 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Cc: Andrey Vyetchnost via B4 Relay
 <devnull+andrey.vyetchnost.gmail.com@kernel.org>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, Roger Quadros
 <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-omap@vger.kernel.org,
 devicetree@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] ARM: dts: ti: omap: overo: fix polarity of the WiFi
 nReset regulator
Message-ID: <20261222135719.6a943ceb@kemnade.info>
In-Reply-To: <CAKs2nDffpopJnFXzw8-CGsbc7xvNR35rjOV6iTx2gfaaN0Oe3w@mail.gmail.com>
References: <20261221-overo-fixes-v1-0-7de627965441@gmail.com>
	<20261221-overo-fixes-v1-1-7de627965441@gmail.com>
	<20261222094753.57ece96e@kemnade.info>
	<CAKs2nDffpopJnFXzw8-CGsbc7xvNR35rjOV6iTx2gfaaN0Oe3w@mail.gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 22 Dec 2026 04:45:47 -0700
Andrey Vyetchnost <andrey.vyetchnost@gmail.com> wrote:

> On Tue, Dec 22, 2026 at 1:49=E2=80=AFAM Andreas Kemnade <andreas@kemnade.=
info> wrote:
> >
> > On Mon, 21 Dec 2026 15:41:33 -0700
> > Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@ker=
nel.org> wrote:
> > =20
> > > From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
> > >
> > > The W3CBW003C WiFi module's nReset line (gpio_16) is dscribed as a
> > > fixed regulator, used as the vqmmc-supply of mmc2, but without the
> > > enable-active-high property. A fixed regulator without it is active
> > > low, so when the MMC core enables vqmmc to power up the card, it driv=
es
> > > nReset low and holds the module in reset during initialisation:
> > >
> > >   mmc1: Failed to initialize a non-removable card
> > >
> > > Enabling the regulator has to release the module from reset, so the
> > > line must be driven high. Add enable-active-high, which also matches
> > > the GPIO_ACTIVE_HIGH flag already in the gpio property. With it, the
> > > SDIO card is detected, libertas_sdio loads its firmware and wlan0
> > > comes up.
> > >
> > > Tested on a Gumstix Overo FE (OMAP3530 ES3.1) on a Tobi with
> > > Linux 6.18.67.
> > >
> > > Fixes: 94647a30124e ("ARM: dts: omap3-overo: Enable WiFi/BT combo")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
> > > ---
> > >  arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi | 1 +
> > >  1 file changed, 1 insertion(+)
> > >
> > > diff --git a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi b/arch/a=
rm/boot/dts/ti/omap/omap3-overo-base.dtsi
> > > index 2793821b2..dde53b9eb 100644
> > > --- a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
> > > +++ b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
> > > @@ -70,6 +70,7 @@ w3cbw003c_wifi_nreset: regulator-w3cbw003c-wifi-nre=
set { =20
> >
> > so why it is a regulator in the first place? If you want to fix anythin=
g about the reset line,
> > you should use mmc-pwrseq-simple.
> > =20
> Good point. It has been a regulator since the WiFi/BT support was added
> in 2014. v2 replaces it with an mmc-pwrseq-simple node (reset-gpios =3D
> <&gpio1 16 GPIO_ACTIVE_LOW>, post-power-on-delay-ms =3D <10>) and drops
> the vqmmc-supply of mmc2.

At that time dt was handled less strict and OMAP was an early adaptor.

> >
> > And while you are on it, you might check whether whether you want a
> > wakeup irq (some extended-interrupts with &omap3_pmx_core)
> > =20
> I tried that: interrupts-extended =3D <&intc 86 &omap3_pmx_core 0x12e>
> (sdmmc2_dat1). The wake IRQ is registered, but with the 4-bit bus it
> never fires: the SD8686 predates SDIO 3.0 and signals its interrupt on
> DAT1 only while the clock runs, so after runtime suspend the controller
> misses it and libertas times out ("command 0x0006 timed out"). With
> bus-width =3D <1> it does wake and works, but iperf3 drops from about 8.5
> to 5.5-6.5 Mbit/s, so I left it out of this series. Locally I keep mmc2
> out of runtime suspend instead. Happy to send the 1-bit variant as a
> separate patch if you think it is the better default.
>=20
ok, that needs some more careful thoughts. Now I remember I also had some
fun with that chip, but now the explaination makes things more clear.

Regards,
Andreas
