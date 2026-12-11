Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979637;
	b=Ip1IBz8HZZZWsHR8MlwMXqd/ya8xmY+MlFXCqpgXe6Skn0rxTy10vProJVa2+MsTqMIT
	 tJxcRNRYYWplW9KHVtHWpnbUvd2f8teWuygaLiYV/mXw+4yh8b32HYc+JHjy33k0rNl8e
	 KoNs5vPTVzkCsedgbIkxVsaDO8JJ33j62QR/9CEUiJ/N/l/+hDbjn5qufwBFOtBA8FmvU
	 4YefLrb/JhN03D8BQSC/2eVmMIDN6Qf3/kg7u76qpy2huv/tULUXnI/I0iCp9YQf9t7r7
	 Hy9P6S3Aaw5ZgdLYYkPb2LTN1FCzzzyScOS7RZFodVNHvKXFpkCFjXK+Cm7bnBG2jvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979637;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wr8tU7w1uBddEwopjieXzESWpBkbfsnKY8p10zq7TC4=;
	b=b3pbf6Y0AMkZ6pdq+gZzTMa2XS2WdfVUAMUbkkyQoE6theLEwxpRLjR4Vo/YHFvAmfgP
	 zzHe+bbhVJxMfuLmOT7ox5nXc5zCMSNuxoIEK3F5Q5NHC5H3BnRzl4X1+RsHxIObE7ksh
	 tk5eKVHOqfC0wkIBO0s6xOPBvrF6X9KyliR4StZOl3spDAdOUQenFCUcM0RjcrXd3/Hzf
	 DKdLxaOL+vpMgV3C7r9Iov41oLqaFhw2n+vvNctREHi4FewPnZdv0WNxm2fJz2kvHgJZ3
	 5rwiRLRqt3mx6s5wpiJlPNbCbcmzFzwTanxaYznLNPRxSLIMXir8U26Ev8hI2dg5WGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9P5+aHH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6BC606A682;
	Fri, 11 Dec 2026 09:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9P5+aHH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D87A1F0092B;
	Fri, 11 Dec 2026 09:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979637;
	bh=Wr8tU7w1uBddEwopjieXzESWpBkbfsnKY8p10zq7TC4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d9P5+aHHYyQxuBg7rnOcgLo7M9v3tiqUYqUyuV0njG6PuME5JMAGp6ZfBgpiiVYaU
	 LowDg4sxdRWp4pOzNEtLL9Urf+CEPQcy+KtuB2+M5VS1YgV1OCSxYZYncWJ3RVCuU0
	 z/ygROJfNj3qBS+aYhCrxk2TIxMJfMyeW8SeQggKpdwHrKhIneSrDGMaGQ2PybRFe+
	 h2Gibfrj3Fc9F8qAkSzJjz26ZOteTGtR62AQVr0MIEVrK9SfdLIR5YwzV14WePXO0Z
	 YOaz/9yRQRh6yjI8ZMkaeYTneitZM7Nq/bDw+9HoybroSX2Fb8rfKKfdTL7jsTxWAi
	 vH9qz+KkBOE8w==
Date: Fri, 11 Dec 2026 09:00:29 +0000
From: Lee Jones <lee@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Alexey Charkov <alchark@flipper.net>,
	Andreas Kemnade <andreas@kemnade.info>,
	Corentin Labbe <clabbe@baylibre.com>,
	Douglas Anderson <dianders@chromium.org>,
	Eduardo Candelaria <jedu@slimlogic.co.uk>,
	Esteban Blanc <eblanc@baylibre.com>,
	Graeme Gregory <gg@slimlogic.co.uk>,
	Gyungoh Yoo <jack.yoo@maxim-ic.com>,
	Jerome Neanne <jneanne@baylibre.com>,
	Jin Park <jinyoungp@nvidia.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Liam Girdwood <lgirdwood@gmail.com>, linux-omap@vger.kernel.org,
	Mal Nadar <m.nirmaladevi@ltts.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Rajendra Nayak <rnayak@ti.com>, Roger Quadros <rogerq@kernel.org>,
	Samuel Ortiz <sameo@linux.intel.com>,
	Stephen Warren <swarren@nvidia.com>,
	Tony Lindgren <tony@atomide.com>
Subject: Re: [PATCH v2 0/9] regulator: Fix locking, OOB read, lifetime, and
 global state bugs (batch 2)
Message-ID: <20261211090029.GG49569@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
 <179692712516.176092.5077743597174008568.b4-review@b4>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179692712516.176092.5077743597174008568.b4-review@b4>

On Thu, 10 Dec 2026, Mark Brown wrote:

> > These issues were reported by Sashiko.
> 
> > This series (batch 2) addresses nine Critical and High severity reports
> > across regulator core, OF helpers, and regulator drivers, rebased onto
> > linux-next.  The fixes cover event-forwarding teardown and deferred
> > supply cleanup in regulator_register(), supply disable locking on
> > enable failure, NULL device_node validation in
> > of_regulator_bulk_get_all(), per-device state duplication in max8907
> > and aat2870, tps65910 external sleep config OOB bounds, and tps6594
> > external regulator IRQ handling and child platform device binding.
> 
> I am not seeing any benefit in throwing a pile of unrelated changes into
> a series, it's not like these are similar fixes in different places or
> anything.  It does nothing to help review and means everyone gets more
> mail.

Sorry Mark, but I very much disagree with this.  I just complained at a
contributor for doing exactly this.  Sending 10s of individual patches
would be all kinds of chaotic.

If you prefer applying patches individually, please apply the ones you
like and I'll respin the ones with suggestions.  Then patches can be
grouped and applied as a set if applicable, and no one gets unnecessary
"no functional change" / [RESEND]s.

-- 
Lee Jones
