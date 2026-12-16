Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412453;
	b=NezHThZoWJW/LMX2ZOBcbZEhRdZa7bTFd+73Y2c6OFwHk5Agui0Un/t9Ky9EmNXEFvDe
	 hHpJcXpENi6R8TfbA50Ik/PMe2kTw7gcsOxEidPk4Pn59mjSvytWb0m10qUrAG8V0ETUt
	 4v5cYbm0xPQTV9hyU4VbaSWzeISkvQp87fZiq/4aZI9zImu4rb2Q9uGuXRSj4R/3BbQoN
	 E+EkZX5/BWY2GADP5aQXN3NsBHtM+qAtKcbys96CKrQpiJO1vvtpiKIUY15nHoUraT3LA
	 kzI4aGEy+80efTt9FRc2vuWTgAFEPL8WTTXTzp7Qh3nHk7lCrY6kJpitvNzsEWNuP9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412453;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1OrKOZqrm1c2zCMeJeRCxg/XXKuFIcc687oIV1Y216Q=;
	b=upRIKObMh3xcGAmQ32I77LRSngnv2wXy6Wo4yYy4iOY1F+xs/xErUaWMuqMsaHNvzjrp
	 KV0P0JjHGJHOsGboRMO9Ey+U81tvI83LrSkrma/AKlSVk0W9yP4Izi/0h62c+xLEkAPbs
	 KjbID+cauaS5ilecsk45kN6MLgRqxsZg3hNM01tBhQeCNr1w6LIVK4QTj/Oe9eYjnVZdT
	 qtwNm/4gs5MauIcBYkAGYqyAf51ZJRQy5Z39H7Ji4NRuIaDDdYt07SrFLM1TKezg8kDI6
	 tuNjBFGQBTPX7Dar3fVwq/N19poZEB//UAbZ2asjnwDLycZnrBF5mpw9HabefOveTVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7lAv4IM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247A1606A321;
	Wed, 16 Dec 2026 09:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W7lAv4IM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D431A1F00936;
	Wed, 16 Dec 2026 09:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412452;
	bh=1OrKOZqrm1c2zCMeJeRCxg/XXKuFIcc687oIV1Y216Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W7lAv4IMGejLB1euLFBpjcaGvCX+DfQcChJ/RZ8gEyPbXwsEGMjh0yNuDv/Uv0h7+
	 GeVuB+6Wgn79QF1ngG3UYqL0ZfaaCy1nTC29DMQrS5NlYrqSQBjlhn7r/Zf6alz74h
	 PA00+f4EhCDBAb3bK9gCEEtKj7bClWWoavSvnDlSda5f1KWRvkt08cuYX0W0lK7tXa
	 Y85AnbSk3XeC/YypH84DHwaUCMiU5tq+9ex1jNpUBpvLO3rgV3HBepFVWHLgX870L9
	 4RH3ZiPGCVe7e86tlis0KARAAXDhwjP+UkdoMeBIXCA7ppzJw1muEpaEIzVrjk9cMB
	 EdPS/xov5QpuA==
Date: Wed, 16 Dec 2026 09:14:06 +0000
From: Lee Jones <lee@kernel.org>
To: Mark Brown <broonie@kernel.org>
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
Message-ID: <20261216091406.GJ87716@kernel.org>
References: <20261213174258.3583965-1-lee@kernel.org>
 <179727868471.34690.10297018807437620157.b4-ty@b4>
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
In-Reply-To: <179727868471.34690.10297018807437620157.b4-ty@b4>

On Mon, 14 Dec 2026, Mark Brown wrote:

> On Sun, 13 Dec 2026 17:42:47 +0000, Lee Jones wrote:
> > regulator: tps65910: Fix OOB read and bit shift in external sleep config
> 
> Applied to
> 
>    https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Did you mean to apply this?  I thought you had review comments?

-- 
Lee Jones
