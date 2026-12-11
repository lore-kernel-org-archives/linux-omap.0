Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993838;
	b=BS4IbvblI5AuuhSBm5di4bca0rLvvr8uNSw76Ig7h6MLNVkzCgFDRonqkGngaKXux6Cb
	 uEIhqvQZc+TW0/EfKR8ijjwF09dkEqTOWSt1JSoV0Mk1rgONAhCbWX6mpgC0ZmAy7LbMw
	 qwCj+OT0Px6C09RYriqZyXxxngoM/4XuubsAl2M3jTNYqAMmpQJn2HGprasPtSMJhzydG
	 eqM1wRTcdw80f60V/7rAEAfJkl+tjRBqxyHN5Wf2uoh2kc8o5JVOZmSWJgeUUF/iBf6ib
	 NKKO83A4Pik/47Lws/XUH0S8c6KYXqCgBsnXrJOkvFPy9dFM6puKa4zbLrXqblIgisg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993838;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=K8mG0LF50b56g7mtkWpYvJfESKa250n+U50z0zr6qdA=;
	b=wP75MADRsF7LFjdiBXVlKUTlvqdyo3uhCXUI8sbxyiLVnmEU+751pP8c2scPU1SCTUKJ
	 /+EoiLwxxXIGckv0/rGkA+ksBgkzFnzeXUeG5EcbJ+caCWnGtnIhcs4WjMbu/6Y6Pjveh
	 /L+dMUwdYySfxyP+X6hdt4fncr9sX+F7ryV756ZUa0nwFnE/BB0zf7cWHWfwOua2IU7OU
	 ynej3hUVVlpZVSz9r0O6E0ETeOykMgn2zGTzdheTW5ibqmJuoimE0KjSNLoTUHef+S983
	 GTFNVdFXH6thPx/jzwjoK5MefQbOxgTpSu3+6F9+/WfyeJ0pSpP2yCutELudU6a+llA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsXiFHUq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE117606A681;
	Fri, 11 Dec 2026 12:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsXiFHUq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 616171F0093B;
	Fri, 11 Dec 2026 12:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796993838;
	bh=K8mG0LF50b56g7mtkWpYvJfESKa250n+U50z0zr6qdA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AsXiFHUqOTfhlExz3M0bATmhY7fEB4hMHvccTJnNeTxdA7pPPYx//+cQ17HP4ZY4x
	 SEG4w82m61ExySWRnLXJLjMS2e3q+tUh7iQMxC7cBhZvXVoNzOOOL6nwc5Cuc43wTq
	 5hYF5a5jfc9v/VFs2tHuUBJ0AfUVM9chQeIpbj1iI/7NXtoTpyL4uRsBKCUi7xRsY2
	 yalDunBLaODw+r4lm1nvOyqvHsrLSA/AE11oonT6O/JMyi196teJ5huSZXSpZwN3wY
	 VeB1l4gzIM4f6Q5RFQIUPOAKiTBksnBpRS9Q+xEdZ3E7vx8MtgxIHE8WFnKFonIH0b
	 jlulV0egnQkwg==
Date: Fri, 11 Dec 2026 12:57:10 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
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
Message-ID: <80926393-bd1e-4ec8-9989-ba9ab1411099@sirena.org.uk>
References: <20261210145513.2606807-1-lee@kernel.org>
 <179692712516.176092.5077743597174008568.b4-review@b4>
 <20261211090029.GG49569@kernel.org>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="zUoFz86KlmmxQUgN"
Content-Disposition: inline
In-Reply-To: <20261211090029.GG49569@kernel.org>
X-Cookie: Never trust an operating system.


--zUoFz86KlmmxQUgN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 09:00:29AM +0000, Lee Jones wrote:

> Sorry Mark, but I very much disagree with this.  I just complained at a
> contributor for doing exactly this.  Sending 10s of individual patches
> would be all kinds of chaotic.

Not on my end, I'm working with the series as a unit here and "whatever
Lee sent today" isn't really a useful unit, nor is most of the series
at all relevant to most of the people you've CCed here.

> If you prefer applying patches individually, please apply the ones you
> like and I'll respin the ones with suggestions.  Then patches can be
> grouped and applied as a set if applicable, and no one gets unnecessary
> "no functional change" / [RESEND]s.

This causes annoyances due to special casing which for this sort of
minor stuff is at least as annoying as having to read everything again,
and like I say look at the CC list.

--zUoFz86KlmmxQUgN
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsb8yYACgkQJNaLcl1U
h9DhDAgAgf6Zs7YsRC/4WjS8ZXmfYRtfFYSD8YvaM5yxwfPNnJZ6+C6+a7vQgyNE
pejWqERiaGaXYUmJ5Xd3wuqlEVEgfKEp0QwEADmAsqYpHKMgBFvAV4rBCwAE7ovk
s/NBl8T3T1CLtz9Mq+jYW4ADr7Zy/L1UCLAobVa1AUThqEQsTUNu1jpYimZt/S/0
20WpjVodWtMFtzz8ZRG0DflIegLOw+ahi+cBae+R8geLvBfBhiv+ew8z+N/p5w/S
AEiL5QCvLzsiEskv87D2nsXXzicxoQqsOzDxjrjO/c+mZbnyfHJaCmwH8idToRyG
RVgXxYepz2mXTtd04nSVwwaHdZdciA==
=shdb
-----END PGP SIGNATURE-----

--zUoFz86KlmmxQUgN--
