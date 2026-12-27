Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798399869;
	b=fhTcAGCOsQ0z5HavMM1FPB6c5wtcv+XtCcYtzj5cbwVj911MHwSWq1H6UgOnAfwkMGxS
	 bvnfWsXSM/J7vEqwVnvsyZEst0yhZXbvXrxUpokm5jJhkTURjLU1PLmiovAYu3wIJccb8
	 uUiBd+tsSy52Z7BeO3OyIeVngilVHkrcfky6YDaay4P2a+F3qPmdQTqtdltSmHSVOWtsO
	 k8hGQr1CNoU9oQvNtTJY5mnJhZ/QxUS4Lx+rUFBvMjbZUZI9tWkWMneSIQTbvETwagULk
	 +jamC35eRSYmg+bozguPOOdHRHcxTbrysd82YzCsl/8r0sOpji4IOpfzg+4v7f955Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aVGYsA5BMq3bdl32g3N1dRKL9Gvm8I+7yitEd7LEY7Y=;
	b=hPj72LbxjkUhAK241uY56WDpRxYaWr1v2PeV4BdgxyiJO/HiJSEGPS8ZmVLlD9R20LvV
	 GjKaH3goV6TmxCj5QJ6L0gzbFlTQ+18/nxEQ4w3AMM2u0fbXqmtsntOG/9uuhO9XS7RGr
	 XlYWEhKGSf46p7hUsQ6q8n2mTROU4Del64nkYRF28BV/fqZjAdvXqLA6yPnVYUchVxmcr
	 J5Pcyswot8e45LgNzrNOzlQ+xUfaIw5uHYKZtq4UFbBcN1OJvzSvPD8B31pKh/R+YiCqP
	 d0/y1E5qacfORQXj3YOVoeWJrxOhpp01NLYO6BZqqfAbAbL2b23yx24z0eF8UVzHOAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jIL3sJ/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0C4606A31F
	for <linux-omap@vger.kernel.org>; Sun, 27 Dec 2026 19:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIL3sJ/2
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7dd8885b129so2086964137.0
        for <linux-omap@vger.kernel.org>; Sun, 27 Dec 2026 11:31:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798399868; cv=none;
        d=google.com; s=arc-20260327;
        b=VOINoxTj3m7Y12517zSxEny3ArEDw7wpCvPkC3Sw5bx09gnuurTwnG334mSrS9Y4Pp
         KoyJMImfefZj7+3ivwY1jPp/c6Gw7/20zbg2yTk37dS8XH//oq3UTOV+Y4g75ARUsOop
         r9cpcjnD82CtB7r3O3BIKH8uAtBKkjWgQ34Q9WsM7KeVo3KjY/GG/XFLtl4bth0yEcJO
         ewd0n8IesJjW8ZlZRTkkU+Vk6+9LAFGwkt/PJvRK8GtFbdl98k655iPSzvl3YptsW1st
         /DP8OzESIRzaYvOKM5YhIZXb3gtfa4q8kP0GLOh9KI/c3h3r4Wn3OtR3i8SEkXbBsgi+
         2zZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aVGYsA5BMq3bdl32g3N1dRKL9Gvm8I+7yitEd7LEY7Y=;
        fh=kwKCG6oz53iRKStBkDADTlZRw9vRKE3Cz3Br6GCBE4g=;
        b=kxWuJH9mgC3Gd7ke9NxLLRK5jV/k8VpQXmLH4RpTiTv7JHrQJASe4+SvPU5x55geZU
         o0zSthRk1I+xKPgzPfy58zPla2impuiukUSI291MQSR1abFqdcDoS+xKSPMvFeNDZq6m
         JJLe6t7UaM/WWqBrHZ1Tm5jOwrlDA41B7LmZp7vQNBxFaNCRWgIjB49OOWFtlOr3/QzX
         DXXI8CVjn0ZVxbo9+2v1b7QiYul1+Ku1yUznCyJj0icOv+RJFJNHKrJ8g0SLwSPSUc4h
         Yw4zsHp0+fGb3yt8NCUV2aLLkJyGX5AU+/JacZKgTV+2+tdrcZLxV5IJkr+w7ERqh7nb
         ZUxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798399868; x=1799004668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aVGYsA5BMq3bdl32g3N1dRKL9Gvm8I+7yitEd7LEY7Y=;
        b=jIL3sJ/2ZUX4Iz9KxHb522R5T71WxXrAlZGXjMxX2i+EKCFuOZ96zanc/K4gMkY0FR
         6mi7H6hndVX7b9cs3jMiSHKAYacJaX26p4K9rieV3dUGvITH+EOeqF7TKwaYvmbuQ6hS
         n626SQfV7DhOO7seNF1dmRlP/6cd0irBH6cmmEhXYkVknVpPYG/12wv1cMwEHh8XEh3P
         M6XiCXNAsGXPBhvpY1jAP1Raj7K0Iz+wQkyymmozRmNKBC9zxQ6tGJ1Uh8WA7UMKl95M
         cD5q992+lVBXE2FBn1KwK11DoCTF5KicZl4dqg+Wkn1cosV3/czW9WFvcAd7X9lfAQxT
         tajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399868; x=1799004668;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aVGYsA5BMq3bdl32g3N1dRKL9Gvm8I+7yitEd7LEY7Y=;
        b=zpa5GxDkgX9ajClYzaa2rNx5uuirCGwiofXOEUAmSWz8eTvZ8ECPF0dbY8nMB/aLYV
         YTE9qF90YO3jnnymNtr4Ts3N4d+kONYc+vMfs3gDnXrFL891HuL8mCLtaOxkye+MNy9F
         JiWgExYITiZO+d3bSCGTigkcNTKublaRFD4twV6w15p1lAQCI7tDyuJSkdoWYavGZCsY
         uARQNoiTaf/KasFG6BELanOTJVS/sFoyXOMMgk1ts0lKAQadgfFdwre9xrwXeGemxF8P
         w862BqkVgmuvOYEUI5oQi9RAeJadYX4svPt0gPX38AOLCe2QdRt4lx1mvmPIIsblkzy2
         qZUA==
X-Forwarded-Encrypted: i=1; AL+hErF0uFAfKAXfmVbcYBuLeHUj8FqCoA6NuGFaEUbaPw3tyZlFG7Wr69jCF9grrCoRTSoWalk2nqpzHW34@vger.kernel.org
X-Gm-Message-State: AB4q+uHVKYtPty5zw04xZMxbArU28F30LyLSGfDB6ggFVzwMdSdvGxo+
	mQqmMaxc6L3rWUPJUZIjLb9qkr0M2G1I4EGu4D6kQ7EZ8eeIRj1QhEzcUCDQKSK/buQWLpkRSdH
	97r+/vpPY/5s67P6icwPOLy9GiRifNnU=
X-Gm-Gg: AZFdTZftSLQ7XftET7vwXA7p3VT1VAfH2NQEbkhWC6pK5mJVaL2YLIzn5J1FSsSi78z
	MTsSyfT9AgRJKSvNbJnPvY3QIFSJ7GY0FqgV39KNom19IciyOgcWZpHO289YFi/Lkeo2K1DO6na
	5cNtwaZ1TDkKIGS5NCjgrA8jgi7ySs1A6oqe56RAMXNweVxytdBykDlsIX0eDvGF7x7dk6Q3sGW
	9W+dvkKoBZnh+ytj5Pxlz5IfX7Vx6/HqByqnqStIFTQ3/BIUAfOQuVkjIYj7Rco3XnBweoj3qPh
	0pQyvVg/Wn5GPYhuQxqvZQjq0UTYTD8ke2NHVuP6ex1b+r9I2uMob2wneqloD2CfDjJ3Um/ck4H
	shAtSyzYdKqt88rc8rO+p/CBU/kunJ6QB1Nu2wClGXamBk8iOWyraoXTPGu50UuLqsTXjKeyIbr
	of0Qm8
X-Received: by 2002:a05:6102:cca:b0:7db:110f:d257 with SMTP id
 ada2fe7eead31-7ddbc09b268mr3843065137.12.1798399867830; Sun, 27 Dec 2026
 11:31:07 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com> <20261223195539.34aa0052@kemnade.info>
In-Reply-To: <20261223195539.34aa0052@kemnade.info>
From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Date: Sun, 27 Dec 2026 12:30:57 -0700
X-Gm-Features: Aa3M54rNwadyUXilf6FoBB9kkCoeDouGdJj-bF6N36jQMR2p__UuZ9fZWxnEKdM
Message-ID: <CAKs2nDeUx9b7+s1iKaQVRySftdZQ8W49tVo3_G-CJyAvx5e9UA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] ARM: dts: ti: omap: overo: WiFi nReset and CPU supply
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-omap@vger.kernel.org, 
	devicetree@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 11:56=E2=80=AFAM Andreas Kemnade <andreas@kemnade.i=
nfo> wrote:
>
> On Tue, 22 Dec 2026 04:50:02 -0700
> Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kerne=
l.org> wrote:
>
> > Two device tree fixes for the Gumstix Overo, found while bringing up an
> > Overo FE (OMAP3530 ES3.1) on a Tobi with Linux 6.18.
> >
> > Patch 1 makes the on-board W3CBW003C WiFi work: its nReset line is
> > described as a fixed regulator without enable-active-high, used as the
> > vqmmc-supply of mmc2, so powering up the card holds the module in reset
> > and it never initialises. It now uses mmc-pwrseq-simple instead.
> >
> > Patch 2 adds cpu0-supply, so cpufreq raises VDD1 for 550 and 600 MHz
> > instead of running them at the 1.2 V the TWL4030 starts with.
> >
> > Both were tested on Linux 6.18.67; they apply unchanged to mainline.
> >
> > Changes in v2:
> > - Patch 1: describe nReset with mmc-pwrseq-simple instead of adding
> >   enable-active-high to the regulator (Andreas Kemnade).
> > - Patch 2: unchanged.
> >
> Reviewed-by: Andreas Kemnade <andreas@kemnade.info>
>
> BTW: regarding bluetooth see
> https://lore.kernel.org/linux-bluetooth/20181110232034.17277-1-andreas@ke=
mnade.info/
>
> That is missing reset handling, but can be an interesting base anyways.
>
Thanks, that's very helpful, it's a close relative of the chip on the
Overo. The W3CBW003C has a separate Bluetooth nReset (gpio_164), and
it comes out of reset at 115200, so it also needs the CSR vendor
command to switch speed. For now I do both from userspace with gpioset
and hciattach.

I'd be interested in picking this up as a separate series once the
current one is settled. Would you be fine with me building on your
RFC, keeping your authorship? And do you remember whether a
device-specific compatible was acceptable in the end, or was that
still open?

Regards,
Andrey
