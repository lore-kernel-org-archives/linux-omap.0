Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198189;
	b=TqqLGv+C7OrMoYLGfHomFlVn6OWyFBtXTx+9k+y9d33X1kiuG35vtAbWys0MFMruOgtB
	 /GRo3QokSh/oyqf66FfhJTySe4iee4XghU8gmcF9l1In9I+Na0+g7gS6kIZR/LeFZPQug
	 8VHPfiJFlVCqdPTVo3PC3/t8fQKFT/1pYJJ7xqw94H6/hHHe/a49CNDV+N8YjYdiurjxh
	 1aOOn0eAsvHxHpqac3rO6RZcQXE+feMeYbwWUj1Wc7U2igQWji/wn99n1bDma0HzjTyAB
	 yOr4odHu32z/cfRKG+L+StufvLxmQw+danU1Cf1/57RYxZ1sKx8YkaRtlxnC+OQinxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198189;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rZuwBgU1sS7td+B+dcteF1qXy/smIHenpy7mjJgpjOk=;
	b=OmlTMIsXQRAn6LytBUI2cnTO601J+AdPwgu4nk33ruCk0XtEXrFUN3BKeRZ0m1bPg6S0
	 Mrir797yeCXsUaaO8RZqPmy183H6sIrN0Q6Jt+i8sUDMz33UO2H8mV/9KabqFKegMdWJd
	 OmWUJZ1vN1T7slzklRHOT9nq1ZjLDRYjbdeATLs+vvroAm+bZCo6OFpS9Lbh34NdjH4/a
	 Gvb3NAymFuQQOdc/IcINfJL+uspkepV60yEDNx0cffY7oWXE7IenD+IEmilTdpyg4nPpc
	 AZk53G8pUSViR4cK3PnzUc2qRuS3MrOZTBFdkmUiAE0bXU5UZO0jA29mygzQaPxqpnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b="Aa8/wNTQ";
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C55606A323
	for <linux-omap@vger.kernel.org>; Wed,  2 Dec 2026 07:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C55606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Aa8/wNTQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=rZuw
	BgU1sS7td+B+dcteF1qXy/smIHenpy7mjJgpjOk=; b=Aa8/wNTQNnGSMyPXNK7D
	6BEjIKWDgtFiJg/hB7VkP1Xi+6NDMI/uwFqsl6mcSoOokVydEpFNI3vjCQP01AQh
	AIFDN6XyL2Wtvqe9paszQ+n6Q1Ib8+pnzO2z8XewDfuavAAp6mIVdqFa77vKUOtU
	t3vgeAzXlzJp4AFDHJ3UNjaqhe13yAMjtIX8Io+ReGWTVxAdXmXGXqdiCoDegFri
	uM49b0/gfiWvlX/NeRJkJOApm0aM9CrEhy6jU7lfTWm//8+0LLROwTn7jIZGHhw0
	AV9T4TZFYzJPOWjIGHvPtqvvlH4Wnd3ibMfnM3jZsxwZL/XDe1cfCHFBwKyRPmvR
	3w==
Received: (qmail 640461 invoked from network); 2 Dec 2026 08:56:23 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 08:56:23 +0100
X-UD-Smtp-Session: l3s3148p1@99Gk+qFhyOcujnvT
Date: Wed, 2 Dec 2026 08:56:21 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Andi Shyti <andi.shyti@kernel.org>, Lee Jones <lee@kernel.org>,
	Support Opensource <support.opensource@diasemi.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-i2c@vger.kernel.org, mfd@lists.linux.dev,
	patches@opensource.cirrus.com, linux-kernel@vger.kernel.org,
	linux-omap@vger.kernel.org, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 1/2] i2c: add subsys_i2c_driver() macro
Message-ID: <aw_PITyPXekXKI-v@ninjato>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
 <20261201-add-i2c-subsys-mfd-v1-1-e7b1db408abf@nxp.com>
 <aw9PM_y9LYe8hcEI@shikoro>
 <aw-_qlLgnGMK7mEK@fedora>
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
	protocol="application/pgp-signature"; boundary="T3cpul206qn81pKR"
Content-Disposition: inline
In-Reply-To: <aw-_qlLgnGMK7mEK@fedora>

--T3cpul206qn81pKR
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline


> Sashiko reported minor issue:
> https://sashiko.dev/#/message/sashiko-outbox-243018%40kernel.org

Ah, I didn't get this mail.

> I am thinking to use below simplied version, do you expect a V2 or the applied
> version is fine for you?

Please send a next version. My for-andi branch is not in -next, so can
be rebased.


--T3cpul206qn81pKR
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIyBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsPzyEACgkQFA3kzBSg
KbZfNg/4qCQshw7GHTL2cb+k0Se1Pb9aiKjSkxsXSpHWbHeZOmgy31Tfi5ukJLtF
XQiJG5S0MOIEfHwOBMNew7iFbkQOPi3CauNvMjnnjOskf41PuRvGFcJi6zAw9ztl
FHwReE7jDIR/8fjuQwTvWQVu5POrz8YPa6qWcdhdeLo3XWUzsbQ4zRsOFvNjX9Gm
aZDIeDsFFYoXhlMLpXFXvAhWaPDUOwlGMjpeVXOCuTlA/6ST8H9G4KjIb2T2k10V
QuN8kYrjtrmqPwwvqH3UqCLzsen0PbYgNNvpqIoScdv1PzXn6Tc0A7sjZchiC0Te
PJF0V51XwJ27N1TzFWhV9zFV7jtkWJHByBTOezwjMMadldzoF5cIHb6njmQi5Emr
Pm7fNMOLqHACXTfsQTIgwmpAOefo97eo/2opIeMnc/kl/pQzTjT/yJey8JMFcSUp
uqRJ6SeXC9yxvAVwI5erpU/f636JgjNj4DRptnTcjPxOB/7WZ06IyND8pN76uuPv
YQ2F1L2M4IcAxoQneQRv3g34iUMBWsMeNmDGogx2D0t8qmE4CzVBMT4kMQGcUdKA
KZgDvDHBIg/+SvZAGKpbETfGw2eFRiMQf2vjO5XHbk65xoW430yNK3Sck4OWRsH8
2qnbv6yhjbr5ddKF2UFFWdeTyuzAmidiYm/z4v5au+1qxaIYpg==
=N3W/
-----END PGP SIGNATURE-----

--T3cpul206qn81pKR--
