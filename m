Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845699;
	b=ds6rIJSPkxd23ft4VbKPPZZtkMeyZVur50is/NPq+qMg2+ZMJHM3GxUYULxjMHbNcqDF
	 p/uq00oV3sBn0+j86eINXej03ZXTB7GdglhyuyXrI+bWE25xk+TpqwJXiMGrc345yx07H
	 +DbfB5taxZfe37Eyl8mBtZICAvsm+FEvF+WOHatCuZf+ERVQAc/vQh547xIHH5chVi2ba
	 +o+FToTW6e7hbjvlsxSiR++wRpXCEt29BJMcEqZwFoApGLkVWzbWEBc20YaLL5tFgytbi
	 yh6YH5rV/ns2JRA2VC/FHNJLWxgNTFR0NfrLIlsOc9O2uYsEXHIWSpW5a8kJCLwzY4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845699;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v9ao3N16q63pp8eC4Pupe3gz3i5ql0mt49Dfffod38o=;
	b=Xww7SZAAkhbccepckwZYX4p1/a4QSGOFuSCKOqicAr2k6or3wtkym12IbIUOAMY6Yp/e
	 EFAHoV5+0Ga7j3AcYrax8rOiZ9pakr9/RsG7cwNxWyqundC6feOWvhSYFaS6FvBlgsxqL
	 /q4E6I15lMNZYVFQjhHYFR8IYEnAhm6KxR1UeOFxQWb/TCE6TfQUFibFmmGYN3gpgfSHH
	 vG7BJWdWcnbP8Pbm7H3+8KFFZSd/BU+yD9YtZ+Bt1g2lQCLcOy4HAYc/haMt8maDA2ESb
	 aYesaI3DXvV0sDxJO4x+jsOxbomI836119hEId/0d02XisggdTs0iQgyDGkLgx7QS3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WhnOZPFm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9C7606A31A;
	Wed,  9 Dec 2026 19:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WhnOZPFm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35F961F0092B;
	Wed,  9 Dec 2026 19:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796845699;
	bh=v9ao3N16q63pp8eC4Pupe3gz3i5ql0mt49Dfffod38o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WhnOZPFmLsQqLSRQCRdFKcX8kme7iZtEJCxzbqkTBAAdy62+261DORh/EoR1wZGW6
	 VDus9CrXcCzhvHzN6gMASb1CSA+tNQaoBFrGeVY1PtLs2fuFD1N2kxrPp4EmBiAQ03
	 FC3oO+Z8WBUvfEOg+2FgYX1Qz7V3f7VlLDhrZvGBxBMjIPoL9mCP03MdTo2sBQbx8d
	 cqrypc04TRiWFlPArli4PaTAPZlpQ8NHF+RELETM78mYMsyyF6vUfrNjG67vBepTVI
	 NopcuYsFWx3qL5nrJhGFKCLPaScqSB1IX7WCtggEUXCblhHgYsykihuzwSo45oSEU9
	 jTuE4wp/+M1eQ==
Date: Wed, 9 Dec 2026 20:48:15 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>
Cc: linux-i2c@vger.kernel.org, Vignesh R <vigneshr@ti.com>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, 
	Tony Lindgren <tony@atomide.com>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
	Shubhrajyoti D <shubhrajyoti@ti.com>, Felipe Balbi <balbi@ti.com>, Wolfram Sang <wsa@kernel.org>, 
	Alexander Kochetkov <al.kochet@gmail.com>, linux-omap@vger.kernel.org, 
	Lukas Stockmann <lukas.stockmann@siemens.com>
Subject: Re: [PATCH 0/4] i2c: omap: Fix interrupt storms and overruns after
 bus disturbances
Message-ID: <axmwFl7xqDSX1x76@zenone.zhora.eu>
References: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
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
In-Reply-To: <20261203080245.572992-1-alexander.sverdlin@siemens.com>

Hi Alex,

> Alexander Sverdlin (4):
>   i2c: omap: Abort the transfer on persistent wrong-direction status
>   i2c: omap: Never move more bytes than the message has
>   i2c: omap: Fail the message on too much work in one IRQ
>   i2c: omap: Reset the controller after arbitration loss

would be nice to have someone from TI/OMAP reviewing these
patches, but the i2c-omap driver looks almost abandoned.

I'll hold a little more to see if we find some reviewers.

Thanks,
Andi
