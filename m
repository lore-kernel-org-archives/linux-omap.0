Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361361;
	b=Y/Zasddd9fF4Xi6yM89Z4zzJBl0gpbzEEhRBFPJrzahuocZgk7IYBbiVFVhzt+TxsOYh
	 GSvh2/uS7p1Hw9elE+xqs5ob+BxsdsMM83PLsu6xdNS6Mff7V8x9qHYUBQ+e8mB0BQ4Kf
	 v4w7oorX3/LasDlET01SB88OUlYCmnNxeUSevCUZMEqxpZR4ZuRmpcRHlWaMiGp6tmEf1
	 4spbpIKm2dn/F4QetoFd+tkMeBOdFFNJeRf5zDi0k/unai09riJnHPZRJvqbHNM4usIPl
	 cCM8htBBB61IUaCkypPGcLndBaUIokt4nbikSgVLZXFFzYFS3XDYyj3cWK7DFmQ+0hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361361;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=cah4GEJ18IrL2nnzzRmQ14DJYnaeTJLRgep2/fYWDhY=;
	b=atMD/GSJgi4O1J6QJyrosI5wzOAyzTKD2YHj6L9WY0FD1yBt9no6UVeF8QNfjgv0F70m
	 kXipJcvC1NnCXixtzRkicpTOlD3VHmibivu0yGHbTAfBZodYtA+Bgd8XgKou1gtva010j
	 jBCK9AMoZfV3/seU+KYGTWSWMoFZy9yEqTFAMYV4v8EsamTN5RiaxCFJlLxFsP4BqWvfU
	 V1Ps1wmhS5WgCBnEEu83tZFof1U7ekGEv4fc223Kg9zhIIVc2wqbxKm1AAoZefNKv6DW0
	 njMI5APq8hltWl+J36N3mZMNR3+t5n/MBfIrdoJtrmjUTKrajwb02ZNYtQJ2N75u/Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiZT7YJ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC77606A31D;
	Tue, 15 Dec 2026 19:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiZT7YJ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D647F1F00936;
	Tue, 15 Dec 2026 19:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361360;
	bh=cah4GEJ18IrL2nnzzRmQ14DJYnaeTJLRgep2/fYWDhY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jiZT7YJ5EpHGjWQM6A5wGL95WvyIKr4kb837Fj+wq+Lw+tfe0Giir+NgbmD9CyK1A
	 0ovaeG4Qk6EHK0Wk34WwyPWkzd2sdml5Vz6FiuvUWNKKyfC2W+zpXSqIJf3d6CN9Xe
	 2yYk5JOBXI3C9lwO+3JdudWwX5VAlAIFhBol/YL4U3UvIhUoxD8Ltz5qIe29Zg5cRa
	 v8wIrs77cX8ucqGBnY+RvZHIzdcKJJry302NadoJjqOVt/Smg290MUHat4Yaj0W0sB
	 xg0G1yPKsiRujKruZKx9fkEb7JxGTgN1vkZ33Ybws2bwXOnWEllO6uzFm+tPw9ClPz
	 ZvvnQ0xxz6Kjw==
Date: Tue, 15 Dec 2026 19:02:33 +0000
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Chrispine Tinega <dev@chrispinetinega.com>,
	Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
	Jerome Neanne <jerome.neanne@baylibre.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-omap@vger.kernel.org, mfd@lists.linux.dev,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 2/3] regulator: dt-bindings: ti,tps65219: Add
 ti,no-warm-shutdown
Message-ID: <9e5794bf-c795-4449-b723-4e375472135f@sirena.org.uk>
References: <20261202172935.1641341-1-dev@chrispinetinega.com>
 <20261202172935.1641341-3-dev@chrispinetinega.com>
 <20261215122308.GZ4353@kernel.org>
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
	protocol="application/pgp-signature"; boundary="uUPmAZ+XDvA1tKrr"
Content-Disposition: inline
In-Reply-To: <20261215122308.GZ4353@kernel.org>
X-Cookie: Slow day.  Practice crawling.


--uUPmAZ+XDvA1tKrr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:23:08PM +0000, Lee Jones wrote:
> Mark,
>=20
> Can I just take this with no PR?

Sure.

--uUPmAZ+XDvA1tKrr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshjskACgkQJNaLcl1U
h9C2hAgAgXiGFZ+8UazCNp0/t3LLcnzoHarM6tnsJXbCBoPPfnww6htTB95diWrk
6595qciydAjRIf7xEQANIW0/xRexMNkaAuMQ0Ixx7ojh3Nl94fH5Wh26IMcpbn7e
yTmgRUQWP4bftcXIR9tud+zWEV85pPVbzHJ4jn20JkRfde6wi2TmX8/bsDri8Ywa
6X1lIRsUNZ6uylvlgyH4pzWbXivdvsJbk9W2AS5kYsTB7rY4XfJAfRRn/PpBDhSb
AVwU7tNe+32HZnfs6fxQ+IJKQ4UJVaqk67w+WfAEYb+7akQBw81RJgy4R9xjp28w
+/ngUGw20bXv/1jk3t3Oc/lH9iG+FQ==
=M7o1
-----END PGP SIGNATURE-----

--uUPmAZ+XDvA1tKrr--
