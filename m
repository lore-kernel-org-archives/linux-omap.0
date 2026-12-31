Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719879;
	b=r4TmnjXOol8DfkWbmcZ6k+6GHWFfyQtcm/YP/5jzQqtNsOhtJxpUQxuIvWBgWk3WI4Wk
	 aeL4y/lAy/GMFGjI41u2X0DpAgjqF100jNK5/8HHOp5xw2I3pmjp6vJRkEvtwiZJB0t4v
	 l0KVlsW1d/IHqAqdr15h2nFv+NcRHeDZbhQbxWvdm32Sq4I8iagDzK9KXps0AlM99kez0
	 RkvSfgL0tVoXBm7IqmPKN9eLr6HYGdq9TaKrTO7bbrgQ652NFfQLgb2f+QwBvRvTQIJJH
	 do+aDRV41hnMIyIPwFJFvw2cBU3KoqZ7x+eY+aiO5VxPhgqwgrO5Ym3aIeBChulDJmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719879;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qZEqjez8eRmDXY0cxGsjo9n2XF1e0p9zaDTCGSa4jS4=;
	b=Y47KACdDvbmHdSZLxTPCol+L7udEaGccNlaCetFTN31HToEenIelQ51NfT+HLsGU0FxM
	 6SuVcPpQOBt73UxD0bxVIfiulMkKS86Fs5BFNOSA87mL+Q3Uif7A/0eqKKxRU2v3ienzQ
	 +QFSwH0Nv+p16NzIYhghyq19NUUxv5dzBy5I6o7kw7gxcobi/9bM2EZhp5q/jvFb61tKX
	 l3z8EC3oDRsOxzRrt2GluaZ8Vu4U9tkuDExKc22tpDpsj/9tLQsqsEVlmQ/DY0O2ycUrr
	 9bbAVv1HwNugLkt4FDQh6vA+ZluBNH2AV8JDBXREr2M911bFy1pbsSFawI1IjjIaI9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJYE4Ylh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E574A606A31F;
	Thu, 31 Dec 2026 12:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJYE4Ylh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61DB1F000DB;
	Thu, 31 Dec 2026 12:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798719878;
	bh=qZEqjez8eRmDXY0cxGsjo9n2XF1e0p9zaDTCGSa4jS4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RJYE4YlhRih/tvT+rDk+czID9wcWqwzmDRNTxKrt9IQWPcBKuO6QKJtam9mVj0iNA
	 YROhNj0p7z7ifLTTERA93juwIwS/VspifPyC5FEAAD4uHzFtRUEkojaRg9h2FDhF/6
	 TT2U2E2JlYQIH0Vh2SUmstS5+uVqoqPwzP8K3frUNOlrFM3/vo8v9Ew9CaDop8VXne
	 ALV55yX2k3pIfeHmJbGHSuuIOx9FG9x2wSjh0KW8F21XCZPOJATWOaFBconv3SpUHV
	 C9jOml24U3RMPE0UdekyR9J6XbHIn4UiLFU7G6SQx5e/B0nQXsekFp29nAXosELEIy
	 A6+UcqasEpFOA==
Date: Thu, 31 Dec 2026 12:24:28 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Carson White <carsonwhite060@gmail.com>
Cc: andreas@kemnade.info, khilman@baylibre.com, aaro.koskinen@iki.fi,
 andy@kernel.org, bavishimithil@gmail.com, conor+dt@kernel.org,
 devicetree@vger.kernel.org, dlechner@baylibre.com, krzk+dt@kernel.org,
 linux-iio@vger.kernel.org, linux-omap@vger.kernel.org, nuno.sa@analog.com,
 robh@kernel.org, rogerq@kernel.org, tony@atomide.com
Subject: Re: [RFC PATCH 0/3] iio: adc: twl6030-gpadc: Provide voltage for
 the Galaxy Tab 2 ALS
Message-ID: <20261231122428.697126dd@jic23-hlaptop>
In-Reply-To: <20261231031457.56-1-carsonwhite060@gmail.com>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 31 Dec 2026 12:14:53 +0900
Carson White <carsonwhite060@gmail.com> wrote:

> The Galaxy Tab 2 7.0 and 10.1 connect GP2AP002 ALSOUT to TWL6032
> input 4 through a 24 ohm shunt. The channel selected by the current
> DT exposes only raw temperature codes. The shunt needs either a
> processed value or a raw value with scale or offset information.
> rescale_configure_channel() therefore returns -EINVAL.
> 
> I would appreciate feedback on how to represent the dual use of
> input 4. This RFC appends logical selector 15 for calibrated voltage
> while keeping selector 4 and in_temp4_raw intact. Both select the
> same physical input. Is this preferable to describing the pin mode
> in the firmware?

In what senses is is dual use? Is there any temperature specific
circuitry or is the assumption that it is wired to an external temperature
sensor?

If it's an external temperature sensor that should be defined for
other dt and the channel should always be voltage.

So my immediate assumption would be this is a simple bug and we should
just change the channel type, but perhaps I'm missing something.





> 
> Patch 1 documents the selector, patch 2 adds it to the ADC driver
> and patch 3 switches the two tablets. Please take the driver before
> the DTS change. Old firmware retains the original raw-only route.
> An old driver cannot resolve the new selector.
> 
> I have no tablet for hardware testing. I traced the firmware and
> driver paths with Coevon. In a separate QEMU test on x86_64 and
> i386 I used the actual ADC conversion, rescale and lux routines,
> with simulated register reads, trim data and completion. The new
> route converted code 2048 to 624 mV, 26 mA and 398 lux. The old
> raw reading remained 2048. These are software test values.
I'm curious to how the old route gave anything at all. Would have
expected an error return.

Ah well, mysterious.

Jonathan

> 
> Both board trees compiled. The binding passed dt-doc-validate and
> the two DTBs passed the targeted dt-validate check. Codex assisted
> with the changes, harness, test runs and patch descriptions.
> 
> Carson White (3):
>   dt-bindings: iio: adc: ti,twl6030-gpadc: Describe input 4 voltage
>   iio: adc: twl6030-gpadc: Expose TWL6032 input 4 voltage
>   ARM: dts: ti: omap: espresso-common: Use voltage for ALSOUT
> 
> base-commit: a999f037d999464714494a93d3c784a0b8014c43
> 

