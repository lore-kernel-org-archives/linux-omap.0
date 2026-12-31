Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722146;
	b=Fm6sLVt1Y0omXtXMmNkklBJAXtzV64VyxwgwtCeXMRT506h0M5ifjGVAj9D2ZJiB9yCe
	 qGFi7sQsv5fvmkTJZTcrJ5JCACTCOXL3priZGmKjYKiAr59KF7RCydvmr1qiu9wbRivmy
	 KFyviX5yDsiXHh3x633S7EVZisqxVliwTCZZav8zE33zFsZOVmtT0Iu0+tgfUNhmToUhD
	 tjYY4OasnTpSJ7KkdCJ/vJUSv8ki4YtQyXRKgOxqMYNqsKlrO2YGQfvwABKw0JRaN5fgi
	 R98qX+QflSFl/g4GlBpxgK+ouMnsbIrJv2dpoJvXj7Vg+KBh0iOswxhOTgt23+Z90TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722146;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1qe9UEyZ/rntCoBHPBq8R2xtGDxqCWM0sAwAVaMGPQE=;
	b=bDOkOJzOJp5VHL6yn+Qc5QUVZOprMoGIGlCTs47rPT3YC22yut5kg877Ni9n2MRxYQKQ
	 MljbarRr6vuXhSdh3YSf8B5ny06gWVMzV+V4xBVBp3RKfBzKRiWO+znymmXabR/5jd6Av
	 9ZNIcicxhHucQU5dCCNEjVlp3fsmit3Q9oql+bPIA/ANI+QNelG7DsHzkoYuV8NIWVZQR
	 dDaRO0uW9ug1goqYv8dUev4Jo9tccYtzohEz6t2mU+VXd3l9mSbqTvvrZdaZGZlh4+uXw
	 fhRoYZ0vXY1xS0u9GkwMRsR/gTqstKMzHFN2tVfGaVCeXeimAh5d6/fr6PvT8qMY79A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=GpOfjQAx;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92629606A31F;
	Thu, 31 Dec 2026 13:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92629606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=GpOfjQAx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=1qe9UEyZ/rntCoBHPBq8R2xtGDxqCWM0sAwAVaMGPQE=; t=1798722145; x=1799931745; 
	b=GpOfjQAx8IVMWp7iMAUsGm5nowQI9iT3sGog3dSdtQs2IkuebRnNH8g0sX7Zn+bHxWRbB7jkQeJ
	gGyt2dAlitD/9RnSn3Bu6YL5EevXjqu0Q0kUCrk01d3Zc/ukcg7MgyKAKpMY2v962cKu4m51Oljs9
	bkiCPbT1wwAVzDop0YsCW8+KkPsVCMbVfYkpEiq9hr1aWd6587zQTc/b4wWToy3OSDIqk2olsu1od
	LG27PZBl2IrH6xiEA6KipwM1xBx/0FWCU6Q9MMW3QS7qrVZrqifQczQQY3Z/ftc6Eo0/WPfLvBIPZ
	XZUN/ye9a+Z43HqCOix3/+np6LF4Iq8msLqA==;
Date: Thu, 31 Dec 2026 14:02:08 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Carson White <carsonwhite060@gmail.com>
Cc: jic23@kernel.org, khilman@baylibre.com, aaro.koskinen@iki.fi,
 andy@kernel.org, bavishimithil@gmail.com, conor+dt@kernel.org,
 devicetree@vger.kernel.org, dlechner@baylibre.com, krzk+dt@kernel.org,
 linux-iio@vger.kernel.org, linux-omap@vger.kernel.org, nuno.sa@analog.com,
 robh@kernel.org, rogerq@kernel.org, tony@atomide.com
Subject: Re: [RFC PATCH 0/3] iio: adc: twl6030-gpadc: Provide voltage for
 the Galaxy Tab 2 ALS
Message-ID: <20261231140208.3bf6b426@kemnade.info>
In-Reply-To: <20261231031457.56-1-carsonwhite060@gmail.com>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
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
> 
My opinion here: Drop the temperature conversion from the driver for
that channel. The temperature conversion can be described externally
just the same as your shunt current reading is. It seems not to be a
channel somehow explicitely tailored to temperature measurement.
I see little risk of breaking things.

Regards,
Andreas
