Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412214;
	b=YsLA26cIhsIZfbMb5zcyK5YQ0HkYcXdoFvLEBDxRumOlRFPO0joMHUaz091SMqCuXAPl
	 uOmsnuxtvfGubhcBpwKNngd86KoaNS8153w5xhtZxAca8TRALf+7wjAPb1Zk2NfLnKO66
	 nPsxwT/CObsLCKP6HCvqGyh3QAkFXNeoYn/wEgO8QO9lag0UF29rIHG63jKAhhbH8Olur
	 SS0YNqJn1UyjYukRim7D1uB4moIC1WUe0z2WE5Rf/w9fE8OIEO7KiG9QU2ODbPib6o/go
	 6Pn+Rv3FhBYIq63+l7gPiloj36D2BcLlrVXp2xVzYX+mqFGGimM6lOhjOLktsHESRsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412214;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KX2wOp6QCcVNUfcz6Qu5bHNoakGEJzoYfnZz1Lu0YMw=;
	b=p5CnmM6tyMEIC4XhrqBoOATE2EpKco2vqtRGW3P9P+YpWzwaaBlPTLLitdYBVr9eizyY
	 xgh7BHaAV94Bq6bMxu7/XEGDYh378ALsBIoYwo7q4DyGd6WatlA8Jpv4fX7zQlzdvR21d
	 UHXMZ4mwDcs5+B9QvqTss0tCIQV8kT62BFlQ8YfHv/fd+vmuM0kXyx8KRmOAC7yeHFtyc
	 5nee3vOavFb1cYWh9KxyWLZxyDpZn4J/6MBEr42ueK/g6yEXeEIAnnas9JahN1efv7qR6
	 OCU8IePA681VHcQKjCOY3MzXZPx1xWQxKZrb15gVm3EQQeEskoJP/XxqwrTMdJ0qKuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxdzGsP3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C2F606A31F;
	Wed, 16 Dec 2026 09:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxdzGsP3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7B4F1F01565;
	Wed, 16 Dec 2026 09:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412214;
	bh=KX2wOp6QCcVNUfcz6Qu5bHNoakGEJzoYfnZz1Lu0YMw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jxdzGsP3dv3S+BDOiOJlkal4al1EIzPC09H9QQziJMZEvHMXYnV0djA0D1jsc7db+
	 bHbw83FEOFCh86l2DoRqd4NEdYeENTOuY7HVPAteSKspqTM0tSOLmbvrNuJaKvN18z
	 tiUewt2Q3J9EjIjEmNYXIhzjazKVW6+EO5qK/A+2cJVeWz7t2zDUIavctIZOhw8+yC
	 MKdn5xDjB+zMMMtrVTaTA1UqBl+9O4FIP8knZlfBHx6OxiKY8e0LzfxcW5ptf2ud1E
	 JTw+glXOilNzZF54uYf9CaLHixzuRBejl3WYb102ebC5Hu9JfmRFsHlhIIsqagJMXV
	 xjoU+322b2ioA==
Date: Wed, 16 Dec 2026 09:10:08 +0000
From: Lee Jones <lee@kernel.org>
To: Mark Brown <broonie@kernel.org>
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
Message-ID: <20261216091008.GI87716@kernel.org>
References: <20261202172935.1641341-1-dev@chrispinetinega.com>
 <20261202172935.1641341-3-dev@chrispinetinega.com>
 <20261215122308.GZ4353@kernel.org>
 <9e5794bf-c795-4449-b723-4e375472135f@sirena.org.uk>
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
In-Reply-To: <9e5794bf-c795-4449-b723-4e375472135f@sirena.org.uk>

On Tue, 15 Dec 2026, Mark Brown wrote:

> On Tue, Dec 15, 2026 at 12:23:08PM +0000, Lee Jones wrote:
> > Mark,
> > 
> > Can I just take this with no PR?
> 
> Sure.

Sweet, thanks.

-- 
Lee Jones
