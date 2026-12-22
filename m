Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939963;
	b=TvU2azntRDAEOnEnOfpCQ7Ht3l3Zn5UlJoGP6O8WuVLt98TKJEzqK7ysCEl1xcHFQDPr
	 s4k+Ymv7K14PDDBGOUalfSdZj8/iWaQeqIikH+waEy6D8hrZ6dM6RiEiYeMghP92pg6Kd
	 MWYGvJe75Qlbw2czK+9CyLBltkhEWZTEdlseSS8Dl+fugodXAIPEOYsZw6FZUdbB7bklV
	 5RTls21oz9ewn7rdAKE5Vya3a9fS4Tl/bmABnwJXJvwzuzEc/HzjOkKd+cp6EoRS5Lv/1
	 qqIYzaQLnMygBo6cA4Xgjgqn4TAhRD9EpFg4WRBJ/TKk7Kl56ZO3ZgjyM/BMv7H44Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CAQa/ZbhHJ8i1goWoxzbSFib74jx10EwHTJhmkfyZvg=;
	b=maMLoNspJGx2TrpUvcnjo3f/YG6JqUCK8zdLl2LGQjJYfvyEhuOhivDwP8tuvaDLsCoD
	 4YNqTg1to1PLb/Y2Gn7TWJEjamc/pzJ0DMntSeza42j/QUMkiIKwRd3BRdkDPxWrAOmeI
	 tHYVdB0y0iXAJVQOAlcwogmtFyeSee7u076tjBYW9pUIAAS1MtsnAcSvBtzVlnA8p/VmR
	 b7HxVO5sZbWn+K9mh3fjzPN9xJ1AIe1LLE8wOSc72OxO7FNht8EVV/6slfAl39bRpZlC8
	 SNXY0prNQdeh0KY9rpIg59Hhs5/MxbjmlAr/Vh+bYMMTE6ie8D/CHykzDRKp6u9AzgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX64fP8V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BE9606A688
	for <linux-omap@vger.kernel.org>; Tue, 22 Dec 2026 11:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BE9606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX64fP8V
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-74ab99038afso497270137.3
        for <linux-omap@vger.kernel.org>; Tue, 22 Dec 2026 03:45:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797939959; cv=none;
        d=google.com; s=arc-20260327;
        b=JLRu9Q9zgMxuKsiBTMRz1mw3dYXbuKRJ/yYSBHGm1VxoAPN4324vgaDconVcaIvd8+
         USILRlteGlLShX7EoVp/HQkzKekK5sz5bDI3Mhz6b/YUu+vOBADOxSMLlm9xSZCMCt/o
         ALaG54U2z04RoAtjliCDAyXBwqbpvnk5XemI73Eu2reH8OvGcz0EBPYqhbu2FjuiiUAb
         xVv0SZl6e7VSfOgfXbl7ENU/CjZ9nkYLpsfKmi9eJfeHJqkMlRjJqw800aPkD7C1FPBP
         VMBQZFthwT//HXIpAuS5ksXWLM1QNsPE6Diu+6BuWXow8HWGY+62TJaO0unmjWxczUb9
         maHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CAQa/ZbhHJ8i1goWoxzbSFib74jx10EwHTJhmkfyZvg=;
        fh=sq8xqtECPl4TBjqW+hR9Lz9iQ1sNoZAUmpo+TxqzwiI=;
        b=XV7uju8QXH+voiOvoAI4Yqwv0x/esaBMIX3mX9MXMuSRqDTEr99RF0ax0edvXUX+Bj
         KD4EnipRX6uzS10l8umPzutVBcnXUjZaNv16b6kjj7nY6c//JwqbqfawQToOCRO6gqFB
         G9Zo/VH2GRXKX9m6H0yb/f0UmgCwkBqPawl1m68eBv5ZJ9k25S2DMGBF4YxoW9kJWK4h
         l44BtVxowMPVnhPCOQDdqgsXz33kR0WZ3Kid/TAdAarPx56mRybx1ph4RCLxBj+yJpDR
         2aqHC8o7YBE8cJut9WE+yZMYw2G2Fr3up/2edOLX87jCPIfmbBRfSFb2HFIgre4hVjuy
         SHgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939959; x=1798544759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CAQa/ZbhHJ8i1goWoxzbSFib74jx10EwHTJhmkfyZvg=;
        b=JX64fP8VNCe/MonZfWJ9v6877v8n5uH4o7tyP1zdoqo3PxF9taQsBjNepvcaPDL3P1
         Z6YFHgZzERBINmw7hl9SS8+qJaf4Wzn9XU9RQ5X/VETpVy8QEuf0e7JwdSrKUJUEh60J
         IZWdOhCWz8Rj+Tw1BxsxBA35Qyq8ereRly1F7Cl/jLAMYygaNzbQvldbOwE52JAfknfc
         QDBmzO02sCKtPSlPifde+5GvWdWlZ+vz2LD46byAX4q/FyyySNkp+UUB5DIB8ODT7f3G
         gWxZKVP1soViHGnS1u8agyijAtf6lasPu4FnhAyMngwufW7QWeluCzlkCoBSQ8e7G/i/
         PJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939959; x=1798544759;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAQa/ZbhHJ8i1goWoxzbSFib74jx10EwHTJhmkfyZvg=;
        b=ZBqkT7VupH+vf9Xlqlk54sgs4Ddx0gE54hxEygduHWl0hPWLr+jWExAZbM7eqGlzAa
         zgE6Ge39VTR31p7HLcea9BPh2Hv8S1MIUUIY/nGVwDq33jiNOut6U8Zz3XLjli0jhviz
         TDx9XSzItzdGFmeNTi348Wp5tvR+7sHASUglfeCPkP4TOUSrpyw+PTMEtY3y2C8UMtZ8
         JFI5Z1EO94FLkQBrFCbouvMdzZTBraj/6XVK0eWvQSR+AuKprfQRM1++QEg7Ue8drFd8
         ZSLbvetu9wdZ00w5Vy4vmx6m9MqljLZFmftHp2W0GPpF2dp4BFi7HzjS/CkWf6MsJkdl
         ZS7Q==
X-Forwarded-Encrypted: i=1; AL+hErFmBxs+eFQ/1s/LXHF3vx2EBYKvVNMsukeiPWN79rxwuYikmlF0wecpeGgtgo6YUWxlC59Z/js7w726@vger.kernel.org
X-Gm-Message-State: AB4q+uH/+tF8qnopxfH+frG0PqJCshvI6Shj9/+OPqyUn6ve1BSBVtLc
	NV6KuZ59CNHO1IkdyOJMg+It91A8VOZijtwMsvREDqgnkjRabXedgEUpq3gHO0O6LD0FtUHOXyx
	ar8haukx7aLlKOz1Hd+jl30Y7pQPVF18=
X-Gm-Gg: AZFdTZecCT7xcVhH5YLfAdceOx89FH2s8OlxkKOLRFiTC8BCoVTfnrDkkcUVd/V4d3a
	PS44p6VnEgYl08SEXsuT1HQova32hEKsKrqiBwCcb+uO6uTSCC6jzqz2KaCnjlCXzqqxxbsMQXG
	iJWhwSWIzwY9qhJXtsVeQNaTDwId19gEI3BiKcQjFaYhiH9zzuuboHpeNJK63GFR2502+EMW0Mr
	RUZjz31EVJAmIU4sqfHvBNjQri6WbzSNC1KsYSr6I2tDQMJlhBFAYnwhctQdCHkE3yDBX8v9Pj4
	qfsNaRPBxeKrE/yRN+09Iw1yk6FwWDCRefty3IDbvpOlDbh7pOtE6Xw6yvtOc/MXLrAvddQZvdz
	OjGJyL7NcR0Oi4ZT3dHo8/xMX0lIdLj3VeDsRDtV/WoxZUjhyH/jy68EGOXAjo9qNzPtn4YSumk
	Zri6Jp6P0=
X-Received: by 2002:a05:6102:3fa1:b0:7db:320c:8f3a with SMTP id
 ada2fe7eead31-7ddc003d907mr468544137.27.1797939959104; Tue, 22 Dec 2026
 03:45:59 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-overo-fixes-v1-0-7de627965441@gmail.com>
 <20261221-overo-fixes-v1-1-7de627965441@gmail.com> <20261222094753.57ece96e@kemnade.info>
In-Reply-To: <20261222094753.57ece96e@kemnade.info>
From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Date: Tue, 22 Dec 2026 04:45:47 -0700
X-Gm-Features: Aa3M54quMg0BWcBmNqPYyr_gGiWrAzWVEpvi8D5sJBX5yFyRGP8sYHoqrfzluy8
Message-ID: <CAKs2nDffpopJnFXzw8-CGsbc7xvNR35rjOV6iTx2gfaaN0Oe3w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ARM: dts: ti: omap: overo: fix polarity of the WiFi
 nReset regulator
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-omap@vger.kernel.org, 
	devicetree@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 1:49=E2=80=AFAM Andreas Kemnade <andreas@kemnade.in=
fo> wrote:
>
> On Mon, 21 Dec 2026 15:41:33 -0700
> Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kerne=
l.org> wrote:
>
> > From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
> >
> > The W3CBW003C WiFi module's nReset line (gpio_16) is dscribed as a
> > fixed regulator, used as the vqmmc-supply of mmc2, but without the
> > enable-active-high property. A fixed regulator without it is active
> > low, so when the MMC core enables vqmmc to power up the card, it drives
> > nReset low and holds the module in reset during initialisation:
> >
> >   mmc1: Failed to initialize a non-removable card
> >
> > Enabling the regulator has to release the module from reset, so the
> > line must be driven high. Add enable-active-high, which also matches
> > the GPIO_ACTIVE_HIGH flag already in the gpio property. With it, the
> > SDIO card is detected, libertas_sdio loads its firmware and wlan0
> > comes up.
> >
> > Tested on a Gumstix Overo FE (OMAP3530 ES3.1) on a Tobi with
> > Linux 6.18.67.
> >
> > Fixes: 94647a30124e ("ARM: dts: omap3-overo: Enable WiFi/BT combo")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
> > ---
> >  arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi b/arch/arm=
/boot/dts/ti/omap/omap3-overo-base.dtsi
> > index 2793821b2..dde53b9eb 100644
> > --- a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
> > +++ b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
> > @@ -70,6 +70,7 @@ w3cbw003c_wifi_nreset: regulator-w3cbw003c-wifi-nrese=
t {
>
> so why it is a regulator in the first place? If you want to fix anything =
about the reset line,
> you should use mmc-pwrseq-simple.
>
Good point. It has been a regulator since the WiFi/BT support was added
in 2014. v2 replaces it with an mmc-pwrseq-simple node (reset-gpios =3D
<&gpio1 16 GPIO_ACTIVE_LOW>, post-power-on-delay-ms =3D <10>) and drops
the vqmmc-supply of mmc2.
>
> And while you are on it, you might check whether whether you want a
> wakeup irq (some extended-interrupts with &omap3_pmx_core)
>
I tried that: interrupts-extended =3D <&intc 86 &omap3_pmx_core 0x12e>
(sdmmc2_dat1). The wake IRQ is registered, but with the 4-bit bus it
never fires: the SD8686 predates SDIO 3.0 and signals its interrupt on
DAT1 only while the clock runs, so after runtime suspend the controller
misses it and libertas times out ("command 0x0006 timed out"). With
bus-width =3D <1> it does wake and works, but iperf3 drops from about 8.5
to 5.5-6.5 Mbit/s, so I left it out of this series. Locally I keep mmc2
out of runtime suspend instead. Happy to send the 1-bit variant as a
separate patch if you think it is the better default.

Thanks for the review,
Andrey
