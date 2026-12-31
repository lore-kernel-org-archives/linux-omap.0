Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798723246;
	b=X1yUoE68uqJoBa/PfomfHBxMdgnm3u2fmvF6E4AeZ7apjkDR+/rOP3uwblbeKmkpLL3y
	 kHTolqJFMIOideNBDPEB9lGsr0+lMN/MHQrAsVwCv1S5glW+H+9a9oXGoXd4nV+azsx3p
	 hzjcvf84doEnBzcxTbnEoOPhQJFtMHiY7OpZ5RJCfACODGFFBJbW8RUsGdoydZOsoQ3Cz
	 qutVqVLaohbcuR4TWu2k8Lec/Vl+7xJ/1XwH9TFLVF9Hjko74rwpBcgLRqqWumBX6F+Mx
	 x7aFYuPoSLyDiD3oLzRLiCMlaPQ6UuHGYMz9Fy6dWOx1BMK1PoekmaJ9zFetk7s6WOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qpmR3H8i1c1Y1Lp6XFMTiWkp8qWHswvSifqf85TozD0=;
	b=UqoXqUvvOUoZw9sqsW/qaBrh2YqsnXRHyz/MVK9u/iW9OrObzP4z3L62X+a8COlOiflB
	 SFnxhxki1tcEpOcget3ZcGT/KIsvJxpcfm4iiKv9ZPHbVpwEikL3EAI4UXuyqOElIZAyW
	 U4kWuYc4+/b55tBgMrVOtSuKZvQY/tJrah6vhHfyDnAZXCGQO7tEfnzIuA8UkkCLsMI3R
	 90WvL6nLdKmoPqHjeR44fXgYHd8+ezfEI/NDZlMluX4spGefFdpPLfh+P/3/zWRpOndhO
	 ehVCAKY/TUNupLX+NHcHYTq4YVEvzV6ak1LbPrH+n4jHP8Eg41PKXwYQmGN/sZ5LIjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zMGJeh08;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D427606A683
	for <linux-omap@vger.kernel.org>; Thu, 31 Dec 2026 13:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D427606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zMGJeh08
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56076c6532dso89196401cf.0
        for <linux-omap@vger.kernel.org>; Thu, 31 Dec 2026 05:20:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798723245; cv=none;
        d=google.com; s=arc-20260327;
        b=Iuocq80DZTw4BvCYqeXuMW1dC40HFMsrDQcuMMcMlmb3htVDwoZVht8o6cw51eZ2pV
         ECygTWvuV1rMOw/OlBzi7ygmJOt1pKltiYUE0tIDFTag8+0E9/BZLdRLf5VSLBlinr29
         Rw2g3AKbCOlWizEVJRS8Om11TH05MVqrzVh/1FIQGlI1gLPffcwOQX0sC+Xl5aW2kqnm
         Sfnf7E1FdAS/6HqjbASUah326BBJ960yXQArNVzAHUAxIesxnBMy0n50la9nh/qpexOV
         qct6WtNwBKdzQhJ+pm/unEtTZI2e/VGX4R7XXGCjNiRlJnvyawknijmd7oxJd6V+WIre
         J4lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qpmR3H8i1c1Y1Lp6XFMTiWkp8qWHswvSifqf85TozD0=;
        fh=B9/BEvNNy1V7uHRrn7M+8oXj+ddUMgcdyAUwwG2jceg=;
        b=g4galmgeoeyvzVSlBsPdm+8ROSZsflKULejEgXk/UxjH+86nIC8S05dod19P+zO0x9
         qxkFZ0wjUUcFDJQPR/7W8WKEuhEUAiLJ0dFXq6PK8rXGqpFNEbqNOmdySwFj6uKELL/+
         GceFLBbtwtFuBVm8cN0Z+B1tQNpHmjKjNqSPHP3MAtqgkKuNvYwfNajohUAns6GIOkHI
         BIfPpu6HbQgsfRDgBjSRiBWovDtvIe3wt0tv5K8rfIYyGlODGrCJyYd0KLlQe7gRADHI
         FYXHup920khGK6cTRYXN22saOXr+VkL1PwAM27tamFh/sRIJrcnCckEGXGfYJBrMib69
         dr4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798723245; x=1799328045; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qpmR3H8i1c1Y1Lp6XFMTiWkp8qWHswvSifqf85TozD0=;
        b=zMGJeh08EpQRqcfkWbzNfS6UgspQGNkr8VT6BA9YzZJgHx7wnW7dvmIjGobucnrv/K
         1SViS9wsjQ2x0NxAUUrN0BzjnCOUa7WJgWnJp2HeExhdQLqMAKteBfljY9kR5oNis5XB
         i7De8VniZOyTkOwf8xZ5cQvXBvNvC95VYs6/q28ZPgKX2BEmOj56TE3AoyU4QN+vokno
         UV7Hmr0q+HDSuC5H4/PTniqQ3nqQu4TjGuLeCGyrYktqFuVzjufICbIBuOXVuEKhjdVs
         tM2xRuQ9NHyfNcACbv916QUvUA3qcXh6oSzMmrSO0UjmswTm7bUTIOsjHt9dgEK3R2GR
         LbRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798723245; x=1799328045;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qpmR3H8i1c1Y1Lp6XFMTiWkp8qWHswvSifqf85TozD0=;
        b=R30wnutS7ZuyvNACWzFWcsf//32A310UqkKcofuyHNfjx7m64h/bMHRn854P+yYYq9
         no+yd+qR54qVAnfCdWuNzbOtHaFaqO7Zd9d0n7mtD9iV4ge3rNlIuuKGiUluUdy5jsBk
         fXuRMuRN+50v8O3YaMcqZ7LYrQQhW/WbjhmHwMHwPaHscFgu6N0xIJz3opYTeZXI4Wbj
         tyQ0I8VymQgEJlVUIfAEnGrNy6aEyFccRR3/fnx1C3tdfnLnmQHpkntrma1pXiRkqzFc
         i74KnbOM98ZzHwTEHivO6AOjzdTKxU94P1hc49XvHSzColTLNG7eTgmJ1U0cWNFWNt80
         4CEw==
X-Forwarded-Encrypted: i=1; AL+hErEkhPFj9e/0ezAEv5adlY+v9yyqkNq1FvCWkybe4xiLKt3BWOhCJ3w++Oqu1FjVM1wTOh6ddbx/gzDz@vger.kernel.org
X-Gm-Message-State: AB4q+uFKJ+mKNW13sVA1fj4dtxqCmVSxe/CN+Bv3PoGM3lspu1xxfOF1
	cdGH+f/h+/XiiMXf3o5vysg4ytWuZkyyNTI13ijFfc6gojX8q7alvk+wBAmjM1v/PFlZ3SQWCgQ
	fmrXrB/L0CtB0NVl/AizTzJoBkflBcTI=
X-Gm-Gg: AZFdTZdgwagIwSjUkJvwPUl31/wMV64SYAEKxh4VyiGX3PB31IfL5OG0ciL5CY6cCDf
	qWZgiQCi2lMEewbvIsSPwzJGTOeu1vtSD7jDRGFmw50th1CGjR22hQeG6HutgcsHQr3VHo3xoFD
	hOCf7MGiEIJ9IzvA9OgJK7Hr9ook4QyZKn8zikJvFCbV9dm92fZXtujT6NqWrBoL78u1seDwBT4
	SAbhAg1aEiQcJHJncVL6ygyNwxbQ8aU55LTtrMuQYiTQamYmVpIG3vukfZWw13CUJLM5gR6FbSy
	/G2t3qlyEq/8WN/1B7SFg8VxAsQExTmIlj2cEa8BJSWbsgx7vce9CrsKMNCR54b0YHY9JpJNZNV
	S/B9iSSyT5IJXHi4grvD4wusMe3g9Jvj1vn/bi7skcLefjos45X7NtyQvOAX+skhNZ6w1q9ORom
	Rpt5h3B3UdfjPMgTucQJNO9WAkA0CtsjcJUkntIODXsn9Ybst7vva1R1mg9aWZ7wIw4bjUKxwh
X-Received: by 2002:ac8:5f4d:0:b0:560:21ec:18f4 with SMTP id
 d75a77b69052e-5608f524bddmr463835181cf.57.1798723245201; Thu, 31 Dec 2026
 05:20:45 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231031457.56-1-carsonwhite060@gmail.com> <20261231122428.697126dd@jic23-hlaptop>
In-Reply-To: <20261231122428.697126dd@jic23-hlaptop>
From: Carson White <carsonwhite060@gmail.com>
Date: Thu, 31 Dec 2026 22:20:33 +0900
X-Gm-Features: Aa3M54pPzoQfOoca5Wwo3Mv_jNCxdsX2vBtcu-CY15397P6RsXe65x0ANOo2T_g
Message-ID: <CAMrKeeGofNgistm-QXtPBEhigW2LwZ-RKMo9G4r9zK4rHb4UfQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] iio: adc: twl6030-gpadc: Provide voltage for the
 Galaxy Tab 2 ALS
To: Jonathan Cameron <jic23@kernel.org>
Cc: andreas@kemnade.info, khilman@baylibre.com, aaro.koskinen@iki.fi, 
	andy@kernel.org, bavishimithil@gmail.com, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, dlechner@baylibre.com, krzk+dt@kernel.org, 
	linux-iio@vger.kernel.org, linux-omap@vger.kernel.org, nuno.sa@analog.com, 
	robh@kernel.org, rogerq@kernel.org, tony@atomide.com
Content-Type: text/plain; charset="UTF-8"

Hi Jonathan and Andreas,

> I'm curious to how the old route gave anything at all. Would have
> expected an error return.

You're right. I read the ADC directly with iio_read_channel_raw()
before setting up the shunt. With a simulated ADC code of 2048 and
zero trim, that read returned 2048. rescale_configure_channel() then
returned -EINVAL as expected. The old path never produced a lux
reading. Sorry for the ambiguity in the cover letter.

> Is there any temperature specific
> circuitry or is the assumption that it is wired to an external temperature
> sensor?

By "dual use" I meant the external wiring. The TWL6032 calibration
table describes input 4 as external temperature / general purpose.
It uses the same trim as input 5 and the driver does no conversion
to degrees. TI's public block diagram [1] shows GPADC_IN4, but I
don't have the full data sheet (SWCS057) to check for a bias circuit.

The only in-tree TWL6032 input 4 consumer I found was the ALS shunt
in omap4-samsung-espresso-common.dtsi. I agree that a board using an
external thermistor should describe that separately in DT.

I tried changing just the TWL6032 channel 4 entry to IIO_VOLTAGE
with IIO_CHAN_INFO_PROCESSED. Changing the type alone would still
leave the shunt without a scale, offset or processed value. With
selector 4 unchanged, the shunt configured successfully in QEMU on
x86_64 and the same code gave 624 mV, 26 mA and 398 lux. I haven't
tested this on a tablet.

I'd drop selector 15 and the binding and DTS changes. My remaining
concern is that this would replace in_temp4_raw with
in_voltage4_input. Does anyone know of userspace relying on the old
attribute?

[1] https://www.ti.com/lit/ds/symlink/twl6032.pdf#page=3

Thanks,
Carson White


On Thu, 31 Dec 2026 12:24:28 +0000, Jonathan Cameron <jic23@kernel.org> wrote:
> On Thu, 31 Dec 2026 12:14:53 +0900
> Carson White <carsonwhite060@gmail.com> wrote:
>
> > The Galaxy Tab 2 7.0 and 10.1 connect GP2AP002 ALSOUT to TWL6032
> > input 4 through a 24 ohm shunt. The channel selected by the current
> > DT exposes only raw temperature codes. The shunt needs either a
> > processed value or a raw value with scale or offset information.
> > rescale_configure_channel() therefore returns -EINVAL.
> >
> > I would appreciate feedback on how to represent the dual use of
> > input 4. This RFC appends logical selector 15 for calibrated voltage
> > while keeping selector 4 and in_temp4_raw intact. Both select the
> > same physical input. Is this preferable to describing the pin mode
> > in the firmware?
>
> In what senses is is dual use? Is there any temperature specific
> circuitry or is the assumption that it is wired to an external temperature
> sensor?
>
> If it's an external temperature sensor that should be defined for
> other dt and the channel should always be voltage.
>
> So my immediate assumption would be this is a simple bug and we should
> just change the channel type, but perhaps I'm missing something.
>
>
>
>
>
> >
> > Patch 1 documents the selector, patch 2 adds it to the ADC driver
> > and patch 3 switches the two tablets. Please take the driver before
> > the DTS change. Old firmware retains the original raw-only route.
> > An old driver cannot resolve the new selector.
> >
> > I have no tablet for hardware testing. I traced the firmware and
> > driver paths with Coevon. In a separate QEMU test on x86_64 and
> > i386 I used the actual ADC conversion, rescale and lux routines,
> > with simulated register reads, trim data and completion. The new
> > route converted code 2048 to 624 mV, 26 mA and 398 lux. The old
> > raw reading remained 2048. These are software test values.
> I'm curious to how the old route gave anything at all. Would have
> expected an error return.
>
> Ah well, mysterious.
>
> Jonathan
>
> >
> > Both board trees compiled. The binding passed dt-doc-validate and
> > the two DTBs passed the targeted dt-validate check. Codex assisted
> > with the changes, harness, test runs and patch descriptions.
> >
> > Carson White (3):
> >   dt-bindings: iio: adc: ti,twl6030-gpadc: Describe input 4 voltage
> >   iio: adc: twl6030-gpadc: Expose TWL6032 input 4 voltage
> >   ARM: dts: ti: omap: espresso-common: Use voltage for ALSOUT
> >
> > base-commit: a999f037d999464714494a93d3c784a0b8014c43
> >
