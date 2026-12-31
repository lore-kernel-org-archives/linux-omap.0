Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798736976;
	b=Z8V2Fs0q3hZ4NYlnv7jHB2DmykxEgzfq9/qmM4UkI8jJ7+CJ8/h3tsdRaaDKQ6v0Nalk
	 7e4WzslIoK1oKb2dRMgbU/fpuQvE5zO53xEwYRZ2zZuYvMgpI7CIY6oGU1NQT9uV2beBj
	 NZFdajt+VQbXG2rGN9XS1ML47AoHeZm9QgrrKVu9r6R3rOv9n7g41UzvtBa2Kh/IJNdoT
	 tNj3fsQfR4dxlVgUgl8on4Xuh155VqJTCzwTVfg/ekXt7/j62cwCBlIxAhQtD4xF4FFdX
	 NhWX4Jfac9aZHN/ij5dl4i9oadIgizpTuyf7XwnoSsnfjVK2SCccRYN637tEQihBSww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736976;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F6N1W2L5H/yRdqY+YZjSL1mP8kdHyxMRBAt6kvwvqWM=;
	b=lZu+QK3tzfmYv3R7j6M0HGmNc640vbt3SAOsv7Y2hDegO89ji5WQcG61TlF43L3SIZgC
	 snFR9HzHfKb/MJei7nFLOtkaW9BvMIYhLoOXtv1shWxWoNcueHuTfG2V2RM/cq4MERVgL
	 XC5XrU5gS2bGtZl00P8rWPP3pAS8vjHY4Oj3eNsXw2wlemjChxoTgsOjuVk7E2MaRcza7
	 O1oBOaKYjss3WugF0KzougMOdMwM7exUy16tZi3ee328s4gTfBiVTqqGa/wK8VZeSdhIQ
	 Djx7uMtwUUPwVYXEsvsEBIQ3ocnX6fWIWnG5LyxUz3VaxHNh2PrRkiOzqq4euUvuLBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohodDFtd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF74606A31F;
	Thu, 31 Dec 2026 17:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohodDFtd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4578F1F000CA;
	Thu, 31 Dec 2026 17:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798736976;
	bh=F6N1W2L5H/yRdqY+YZjSL1mP8kdHyxMRBAt6kvwvqWM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ohodDFtdB1qEVCP0Wyh5TPbfWNZgKMSAShKmZfK4ef7+NyLGt/cZ7GQr7GmSFr5DA
	 j29WFTBrzLxpL2XbeXeSMOC/4aD4ZBoMy8iNMMzJSpYhKimlLhm+EJ6PxVrhNSzxes
	 GkpZupQSCrxQT+1ZfOCtJWjLF6omyvEbkMrDHYoKQoAtqBzL/bM1B6Q5OEibqUD2fF
	 DTkx0JnK8QxU0Z+gZJ4cXS4tgZLNX0PhpCEN7DZTi7LlrnfBkambCfOIIPpdr6s2I+
	 DS4J2j+CoBzn4/H27059g0Wdvt4ihEPGu6m7bNRwGp4QDFYvEkiagpZ1cp/NBDG0IP
	 HfkifzKpcGzkw==
Date: Thu, 31 Dec 2026 17:09:27 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Carson White <carsonwhite060@gmail.com>
Cc: andreas@kemnade.info, khilman@baylibre.com, aaro.koskinen@iki.fi,
 andy@kernel.org, bavishimithil@gmail.com, conor+dt@kernel.org,
 devicetree@vger.kernel.org, dlechner@baylibre.com, krzk+dt@kernel.org,
 linux-iio@vger.kernel.org, linux-omap@vger.kernel.org, nuno.sa@analog.com,
 robh@kernel.org, rogerq@kernel.org, tony@atomide.com
Subject: Re: [RFC PATCH 0/3] iio: adc: twl6030-gpadc: Provide voltage for
 the Galaxy Tab 2 ALS
Message-ID: <20261231170927.4795a1c0@jic23-hlaptop>
In-Reply-To: <CAMrKeeGofNgistm-QXtPBEhigW2LwZ-RKMo9G4r9zK4rHb4UfQ@mail.gmail.com>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
	<20261231122428.697126dd@jic23-hlaptop>
	<CAMrKeeGofNgistm-QXtPBEhigW2LwZ-RKMo9G4r9zK4rHb4UfQ@mail.gmail.com>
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

On Thu, 31 Dec 2026 22:20:33 +0900
Carson White <carsonwhite060@gmail.com> wrote:

> Hi Jonathan and Andreas,
> 
> > I'm curious to how the old route gave anything at all. Would have
> > expected an error return.  
> 
> You're right. I read the ADC directly with iio_read_channel_raw()
> before setting up the shunt. With a simulated ADC code of 2048 and
> zero trim, that read returned 2048. rescale_configure_channel() then
> returned -EINVAL as expected. The old path never produced a lux
> reading. Sorry for the ambiguity in the cover letter.
> 
> > Is there any temperature specific
> > circuitry or is the assumption that it is wired to an external temperature
> > sensor?  
> 
> By "dual use" I meant the external wiring. The TWL6032 calibration
> table describes input 4 as external temperature / general purpose.
> It uses the same trim as input 5 and the driver does no conversion
> to degrees. TI's public block diagram [1] shows GPADC_IN4, but I
> don't have the full data sheet (SWCS057) to check for a bias circuit.
> 
> The only in-tree TWL6032 input 4 consumer I found was the ALS shunt
> in omap4-samsung-espresso-common.dtsi. I agree that a board using an
> external thermistor should describe that separately in DT.
> 
> I tried changing just the TWL6032 channel 4 entry to IIO_VOLTAGE
> with IIO_CHAN_INFO_PROCESSED. Changing the type alone would still
> leave the shunt without a scale, offset or processed value. With
> selector 4 unchanged, the shunt configured successfully in QEMU on
> x86_64 and the same code gave 624 mV, 26 mA and 398 lux. I haven't
> tested this on a tablet.
> 
> I'd drop selector 15 and the binding and DTS changes. My remaining
> concern is that this would replace in_temp4_raw with
> in_voltage4_input. Does anyone know of userspace relying on the old
> attribute?

Impossible to know.  Given it seems to be incorrect ABI as it stands
we generally just fix it and see if anyone shouts regression.

Jonathan

> 
> [1] https://www.ti.com/lit/ds/symlink/twl6032.pdf#page=3
> 
> Thanks,
> Carson White
