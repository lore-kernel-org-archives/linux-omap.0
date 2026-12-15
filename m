Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348689;
	b=t4j+qogBvr871mkbAnZDjx48uDa2usgzUvuExVTNSYPUdR2bBjID9oLxZzjZ1MzI4pRx
	 /KybgZneT1K/gGy6PufMZWi3Q1bXPHvQdX6K6Ijb0FWB9wkLANNT+OUM4pVNxLRFlKzR3
	 3j3ibxnrtI+l7sajjtarOQdyu0GiaxM1SWBeOR5AFGsXcnL5NF7jXYEqYwCvLoPF17mj0
	 TuJjz60D4wTONdAQibCy8u0O02Tp5SH3RlNJtvQ383qT19gU+q13BbpO0zU3ghN1oQaAN
	 6347gXi7OagU4sFNHg5YMYOGYvTYahM//JialttTUihtJc6bJFmvYa7mvcL0V5afiNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348689;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UI/IOZqT2WvoLepf1Wiyx8VFKe6no6+z0kUias/YToc=;
	b=LSqTS8FYs/6GL1YOYdmnjHYL+s6vbu0fyZ+bS7WGtnEI2HevHEO/lRzGtPAlaNH4XXtU
	 X8vEURaMVmtTTp18jnjkvmnYPhyeM+Q/hhhm7s58G19VsM//qZzE1uR0+EVseFeoIATbS
	 U5lhaYnZN+ke38cGv7oQsvXELWyjuGsAZnWvfIoqSD6Ote89wUoiqaHkjFz4xDY/lL5/f
	 S7Bc3h+gJkNVLMUtQV5L4ED1Pnqnuf6IayuIyr1ojR/Ocb5F+NqlJMJWBr4Q/YHfCOiOJ
	 XdsjxqOu5aZm6RvVyUL/1u8TZxQgFytz08Iftwf5AbzWCQ7EglW/lTpnB7bGlM0fPbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YnJn/N18";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B3D606A31D;
	Tue, 15 Dec 2026 15:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnJn/N18
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E73A01F01564;
	Tue, 15 Dec 2026 15:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348688;
	bh=UI/IOZqT2WvoLepf1Wiyx8VFKe6no6+z0kUias/YToc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YnJn/N18HURqKFZQwMfuuSEQxBVRSdM5OuxjkYKJkswy+gQ00pkgYa4OZmiaYOirq
	 nTXwqevBIhY/QU5ZHJJusUvZ8fRF/S1Q0MUQfV/g+qSWiwVofywLKxKFpSZM+eHWX0
	 i9s/8bVVoyczFitBBvoB3c+30QbKW17R8vzLlk0fdnMci+2lx16fkLnWDx9L77Z80l
	 Ag2aUtad6AHzSCGldxmXspauYkZ/YbZP+ZLGMx0ovC0cZwT0dmHA0rDhgfwg9prurf
	 aKsA0KiNLnpzmLrqnj3EkkPpPDmIsCGns5+Lg/iB+S8pNvV83vB3T86y/64xcNVSUH
	 zcqxeC3+vV7kA==
Date: Tue, 15 Dec 2026 15:31:24 +0000
From: Lee Jones <lee@kernel.org>
To: Julian Braha <julianbraha@gmail.com>
Cc: aaro.koskinen@iki.fi, andreas@kemnade.info, khilman@baylibre.com,
	rogerq@kernel.org, tony@atomide.com, linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev, linux-omap@vger.kernel.org
Subject: Re: [PATCH] mfd: remove unused tps65911 comparator driver
Message-ID: <20261215153124.GA87716@kernel.org>
References: <20261206230239.3574694-1-julianbraha@gmail.com>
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
In-Reply-To: <20261206230239.3574694-1-julianbraha@gmail.com>

On Sun, 06 Dec 2026, Julian Braha wrote:

> tps65911-comparator.c has been dead since it was merged in v3.0 with
> commit 6851ad3ab346 ("TPS65911: Comparator: Add comparator driver").
> 
> In reviews to add the Kconfig and Makefile entries, it was expected that
> its config option TPS65911_COMPARATOR would later be selected [1], but
> this has never happened.
> 
> Let's remove this dead code.
> 
> Link: https://lore.kernel.org/all/BANLkTik7kNzrCs9yv2DxTZykWGLw_QDDnw@mail.gmail.com/ [1]
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>  drivers/mfd/Kconfig               |   3 -
>  drivers/mfd/Makefile              |   1 -
>  drivers/mfd/tps65910.c            |   9 --
>  drivers/mfd/tps65911-comparator.c | 175 ------------------------------
>  include/linux/mfd/tps65910.h      |   2 -
>  5 files changed, 190 deletions(-)
>  delete mode 100644 drivers/mfd/tps65911-comparator.c

We'll need some time for people to complain about this.

I'll take this after the merge-window.

-- 
Lee Jones
