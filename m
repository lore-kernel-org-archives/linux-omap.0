Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421487;
	b=jmtz1ysS73W1G6+N04GV3gsDZtN56KRaFM3duXBRDOes1goHFXXg+bQ+Ech8fmOa1+Nc
	 Mv5X0eYzdnTFfflbMtP2Mv5tMYv/bL9aKTG11zOognxmWQeC9lIj4JBkfKMLzQJjoBH1S
	 N+WJwK1VcqOlMFPeXolRCEK3ZXvQgw56zc0H3DAQhwey1PlIShRobQEEikYZqQhdTRHsI
	 iQyXZSSzls3wZyUF7zPENwOb7kCQp9oYu1SSclE5RBjccu6meSgJEZIJwIWZ1cNwud/Fm
	 VyUHdC5ZAkF0d8nZ26w446j19sdw6mtbYnRa1mYleXackDsFbTrz0JVovIIfC2OK/Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421487;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=/WFHm08t0kvvm+Ta6Jolia6HrL/uo2G2DLBOyZssAhg=;
	b=XTypeUvN/69Faf1F/CFsFz/UunDKt1eZbcf/Neb5y2XTbELCfdCYqJTDK84giqlrXqPV
	 JAI0kO+jnOFXG0xCJ/Ea9Ox0luFedD3g/4QPg25H4GZJuI0vcragDkyyz3FEVmhMki5tj
	 IRYLzuT9pRmXlSFY2DX9J8oCPYK/KJiSJCZJzdPyplFCYeVbspOmipJSM0rTOoAuH7zyE
	 8C5DY0ytgP1ROu7t0o56mTXIY72SqGx7hlKljW5ovZzWfQ4lO3biJFAJax+FFPeL0XNYC
	 /FgbhALZ4hLdYyh+aZwLaiNhNJI/YKfQSX41ZklUGW9ezm6aS3xcGIOzCe/4CFhjpIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWPPPXnk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DEB606A31D;
	Wed, 16 Dec 2026 11:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWPPPXnk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 909231F01562;
	Wed, 16 Dec 2026 11:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421487;
	bh=/WFHm08t0kvvm+Ta6Jolia6HrL/uo2G2DLBOyZssAhg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QWPPPXnkPDxIBndqM01zSTEDEvZT+V1cOajI2jkWN1Pbttagsvb6YainVTE8XV/Xw
	 SV63E3PTy4hOmem7AvmaxL+ZZv3XnbAGO3aUkrbrVEB13obRmIrYPDDECsdEG/7+oO
	 rwF2nPDuHfS4lSUa1KCWlzZK0q9TvLSW611CAGmoUpQaD7Tiw/+IN7b+8SNwhCpEKQ
	 hdJSZJrdjXzq2SGS7SrsEeHGqGpl0R4Z9lYPoQL8Eb5W1hF4ZNOZVp2znPSKEBGx99
	 s0r/m0NgqcFRuW7Iu3c97RWRRyfQeOEDntpRk9th4KmY0zdli2l4sDi/taqLK0VKjA
	 TRRAP4oxGHkVw==
Date: Wed, 16 Dec 2026 11:44:34 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Graeme Gregory <gg@slimlogic.co.uk>,
	Eduardo Candelaria <jedu@slimlogic.co.uk>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Laxman Dewangan <ldewangan@nvidia.com>, linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] regulator: tps65910: Fix OOB read and bit shift in
 external sleep config
Message-ID: <868cbc9c-5039-4657-a466-652e541e992a@sirena.org.uk>
References: <20261213174258.3583965-1-lee@kernel.org>
 <179727868471.34690.10297018807437620157.b4-ty@b4>
 <20261216091406.GJ87716@kernel.org>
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
	protocol="application/pgp-signature"; boundary="yEaHDLsAfUKaajIm"
Content-Disposition: inline
In-Reply-To: <20261216091406.GJ87716@kernel.org>
X-Cookie: Auction:


--yEaHDLsAfUKaajIm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 16, 2026 at 09:14:06AM +0000, Lee Jones wrote:
> On Mon, 14 Dec 2026, Mark Brown wrote:

> > > regulator: tps65910: Fix OOB read and bit shift in external sleep config

> > Applied to

> >    https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

> Did you mean to apply this?  I thought you had review comments?

I did, you should fix the binding too but a change there is not going to
change the code.

--yEaHDLsAfUKaajIm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsieaEACgkQJNaLcl1U
h9Ax7gf/dYky8Zq4DhnTcLulFSv3G1a1isIw8ajwmTNFcKJotGYo/+aCkw/MUVkt
g4rQpaO2FVDCnllLZAmpNUNK4p62ApXiQCq9ba2ujpbOL4fSs09nsdhlRxF3FV1K
VTC+l3AfLwr6prd3MmWyymvtMLKHZazr2DPIhLAOXeUbh6FVeVqvSKJWecO1E8Br
mLg673bOKTO8q1D/h2hkogFTEDUaymEZpO3iC56hngUGLBZuQnUZWH9y0wAzk9qs
Huu9X6Mkd8xZsP5nzU7EVqSLavsx3CrpfGaWPlmDejPTGmaMkQ26EH6CVUczSLjm
GYbzXQso6Dc6mD3HyZh8BixzeKyLlw==
=TSKp
-----END PGP SIGNATURE-----

--yEaHDLsAfUKaajIm--
