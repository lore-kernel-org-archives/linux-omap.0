Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726522;
	b=QU+froD2BxZH/KdARzeVy75eVhUofFTOi5yIqHKiai5WNd5rOT3x/QzDoZxU5s2b8cRP
	 Ja4AM7EZOx7/mhv+7d2UhDJWhYBfCblhjWNz9W753pjSMjUjPW2vtTcMgVRxI4mEfv2JW
	 3bB42sNL/Ap+j7TLEEYomq/2FgQZ1GI2OkQwiSF6yM/3EYncrnR2Bo5IYtJINv9kCESEq
	 6NNaLQxUFd5CHAZQMERdgqPbcH/KfhHbMbOfRVD438/NeZV8vdCudo5JW72oSOsqEDoN+
	 PC+qvbwKtiDSVhlr6Cm18nYcFNrkNAtwDP8UstzJI6XV93RCV3DB2U5mFMzLI1BNaKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726522;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jZaBMneG2RUstzMh5CWMDQEvOQaNieYoHNnYHYljO4s=;
	b=GzzYGUSqosNYsDUos8h5BdMES5uq2/N5N8y4kZGXuR41V1CfClqwRTPqObs9SBl/wDyk
	 WaL83scPxU1tXMkMpbrZJSF61IWtTWsKHsaL2An8r7HZfgw8LbN4Bja8wObEXgKyy1YKx
	 5Azr0FBzx+v1b+qfkyghEAGm9RAUsdJ8bpATheFcCBkDKyBBvvRBvIGVArl3bwvZRSTxt
	 aiE5+QmazjfxqVpjTl7xaZ8Ae+yAKH/vjHanYNA0Nh1UeS6hmz8vkTWciBESePJUmwg9m
	 iiHPqAYhEa5A2i0p3AEhYqSqzwtKDRpvC8HDxLmb3VnRhT1+nwAr5K7IZX9fQVqnErA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=WR8I4hCL;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12B6606A683;
	Thu, 31 Dec 2026 14:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12B6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=WR8I4hCL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=jZaBMneG2RUstzMh5CWMDQEvOQaNieYoHNnYHYljO4s=; t=1798726521; x=1799936121; 
	b=WR8I4hCLpy3BITrlbt7qYKDSin0jq9nue3/AzDWpX8N9NmnfwQLC3Z//4mK9kzk3l4MNuenpIm0
	6qH7CVoaaqZHxLE7Ghy2q5bwI35UCmxid4SoxdJy6NKnJETocM156pza6qMCkFdGGfLebYBR6+KXJ
	D0dxTmxbYMOz7xAbb23RR6axxF3Jyw7TVtD/fKRnIC62w2lo1dQDW5UQTz2ricPR7vt2clTQm4Ti6
	+cKBYxDxBx4GSHts0C17KkrNDY4WPu2Iv8t8TRgHeze5tCEu2LgTPVVLx4OiGeYgUPjc4SO40uOG9
	asT2QojRZ1Pbae5f028B3mzaoiL0yIV/M2/A==;
Date: Thu, 31 Dec 2026 15:15:09 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Carson White <carsonwhite060@gmail.com>, khilman@baylibre.com,
 aaro.koskinen@iki.fi, andy@kernel.org, bavishimithil@gmail.com,
 conor+dt@kernel.org, devicetree@vger.kernel.org, dlechner@baylibre.com,
 krzk+dt@kernel.org, linux-iio@vger.kernel.org, linux-omap@vger.kernel.org,
 nuno.sa@analog.com, robh@kernel.org, rogerq@kernel.org, tony@atomide.com
Subject: Re: [RFC PATCH 0/3] iio: adc: twl6030-gpadc: Provide voltage for
 the Galaxy Tab 2 ALS
Message-ID: <20261231151509.6215461e@kemnade.info>
In-Reply-To: <20261231122428.697126dd@jic23-hlaptop>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
	<20261231122428.697126dd@jic23-hlaptop>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 31 Dec 2026 12:24:28 +0000
Jonathan Cameron <jic23@kernel.org> wrote:
[...]
> If it's an external temperature sensor that should be defined for
> other dt and the channel should always be voltage.
> 
> So my immediate assumption would be this is a simple bug and we should
> just change the channel type, but perhaps I'm missing something.
> 
That is also my opinion here, given the fact that there are just a few
device trees in the kernel using it. There is a similar issue with the
twl6030 btw. But there I must check. 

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
Added that snippet to a system with a twl6032:
[    7.672943] iio-rescale current-sense-shunt: source channel is not supported
[    7.672943] iio-rescale current-sense-shunt: probe with driver iio-rescale failed with error -22

I guess it just flipped through during testing.

Regards,
Andreas
