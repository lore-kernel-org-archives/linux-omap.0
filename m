Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317707;
	b=3uEEYfm3EjNzrQyu+rZ/AY0dK9+0sB7j1VXUuEVqlyn3s44/flj1U0DcB1Fx7WxfcHr1
	 yh0jqalatiGV7vK6hvi28jjZJZfNigCJHlBRbmtgTyslUHCZLhdLxmD8snErrarcAZbsI
	 T4U4POS9n5/N3rJIYenCpUlMH6pXgbdqtrGakrg3Uw2Mx7cELJyYcqpaBkzaT+ricwyiE
	 JIMRUVRVZh0t+WWCThI43TWE5Go8Y1nAEceCKXWJbvnFpkOli0Z3BVzckPuCDL57BROxx
	 hgRhTnIOYd1Pebg8yTjeChZ0VbT3skdaHNEglYLHikQsdaJMRYHRrJoB+OclSsXJmLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317707;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=61z2PYqfeehJKMxM4agBiaDiAYC/85ENVP+3RUE1YCk=;
	b=EWyNqbifA+rAmaar8E5EvbhuSlQuVQTyd3Q+JmK7aYepVtmoLDtkfiZLM1gO2GHjjLdv
	 R1moF4nAC/YvzNFaolzEjGqC6WLcbteEAywamfU0BZLsdDeWJaex+CbqYRJrd2uPCMMIK
	 jCB7Or53xU96UhUxsJwVycAEvxBwMx47x5OSaRShcD9BX1YkOce3g7IlrKRqNfCPSex3L
	 xRTMu9hMmLE3FDau/45vKIpO2P/FN4FJbvYodgF47HlvZxuAN6AP1HRkdIMoTvTq5mszH
	 r6vIMM4EGCOYlss9qKYcW+edbZJwwBIbl2m7jZo/G4uR1hNon/PGKIEh6N7NJZKdn9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=gvxBHNDz;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC99606A322;
	Thu,  3 Dec 2026 17:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC99606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=gvxBHNDz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=61z2PYqfeehJKMxM4agBiaDiAYC/85ENVP+3RUE1YCk=; t=1796317706; x=1797527306; 
	b=gvxBHNDzEm3sgB2dZKGnAkYazDk5It67fsdnPQBzpGnnx9st5I8gLJemhNkE9LJBz1WMGgC96Hc
	4PM6Cziid5V/wrb5QkMkreUEvHowDhwPOOL3gForvyXtDhpX/svCwPQt2Zw5kqTidEr4rJtAZiR8U
	/edasZL1eTJQPeIK2FN21/IE/O0azDydIljhYn2Ud9jXY3Dv0wX5NbNHKQ8pnsTlikTZqFnMa6YV/
	Mzvj9NfbH5PPQesgpXzJ5JxlcJPmwLiqN5sITMmfUzTNEuQAErV9QRPzRSrDV/yOC28SUoli84t9o
	4EaFsMMa7pDGwWQ3rOkwtiqCWkrVp9aj/RYw==;
Date: Thu, 3 Dec 2026 18:06:59 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Kevin Hilman <khilman@baylibre.com>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>,
 Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi
 Shyti <andi.shyti@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, Paul Walmsley
 <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>, Sicelo
 <absicsz@gmail.com>, linux-omap@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/3] ARM: dts: ti/omap: describe omap3 i2c via
 ti-sysc
Message-ID: <20261203180659.4f15bff2@kemnade.info>
In-Reply-To: <7hbj73ntym.fsf@baylibre.com>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
	<20261110-i2c-sysc-v2-2-490cda69e350@kemnade.info>
	<7hbj73ntym.fsf@baylibre.com>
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

On Wed, 02 Dec 2026 15:28:17 -0800
Kevin Hilman <khilman@baylibre.com> wrote:

> Andreas Kemnade <andreas@kemnade.info> writes:
> 
> > ti,hwmods is deprecated, and the power management there is working a bit
> > different than the one in the ti-sysc way. So if something is changed
> > with pm incfluence, it has to be tested on both. To reduce that maintenance
> > work, convert to ti-sysc. Also fixes an actual crash with OMAP3 and
> > suspend.  That was caused by a commit enabling i2c access in later phases
> > of suspend until the noirq phase. But that causes some state expectation
> > mismatch between omap_device.c code and the i2c code leading to the
> > following:
> >
> > Unhandled fault: external abort on non-linefetch (0x1028) at 0xfa060004
> > [...]
> > PC is at omap_i2c_runtime_suspend+0x1c/0xd8
> > [...]
> > Call trace:
> > omap_i2c_runtime_suspend from _od_suspend_noirq+0x44/0xe0
> > _od_suspend_noirq from dpm_run_callback+0x4c/0x1f0
> > dpm_run_callback from device_suspend_noirq+0x208/0x594
> > device_suspend_noirq from dpm_suspend_noirq+0x1c8/0x3a4
> > dpm_suspend_noirq from suspend_devices_and_enter+0x10c/0x840
> > suspend_devices_and_enter from pm_suspend+0x25c/0x3fc
> > pm_suspend from state_store+0x114/0x130
> >
> > Fixes: 7da7fd7e66ac9 ("i2c: omap: wakeup the controller during suspend() callback")
> > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>  
> 
> I've queued this for v7.6 (after the driver change is merged), but I've
> dropped the Fixes: tag locally.  If I keep fixes, it might get
> auto-backported to stable, but the driver is not tagged so would not get
> backported.
> 
The driver patch has also a fixes, but with the noirq fix in omap_device.c,
this conversion to ti-sysc is not needed as a fix, so it does not require a fixes
tag anymore, so definitively the right thing to drop the fixes tag.

Regards,
Andreas
