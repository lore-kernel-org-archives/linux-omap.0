Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171910;
	b=B2w1PV5reyJVTNFphtr4mdbsOfwD0KnBbTfSEz54QDC+VqJ4YA7g//SxF7BKoH/+iTsG
	 aGBLzcmwSZgJFhgmFQijGDm5vT8tAInrYUZRiuIcyqH+D/IuA+ZxiX+xESnvH9DRTTND8
	 Nry3Vg8lTfUnGtsQ0J6ziSqNFsZXJ6D04anclSuOw7adwnsyiAk+ZEn5RS0CU5BwXKpsr
	 4wcjiuSCTItofv53atk8OiUTr03Ee3Y60usk7E/NjQWiAOfXbxHSiytHbubYTlCf32o3a
	 K21FXmlf2MTlMyEesw4ehnKZ2E0yxSi+XAPn0Nuaos5trT0ekYpIcP70XWS9e6EfRkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171910;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fw98ZiOF6ddNgQjgpCQvzJsCBEtdIGJ78O67zw6qYK0=;
	b=CM2i2g4ggHKh68+vFlFU5cIJUWzUcoYt0fS7B7/b5lGJ/n70We7eHdxJqagrN6wbRxr9
	 zORtv6WYcdeEfBKK4D4DmWsmTwWVM0RPK2IXikyDxUsGd9wSPr2Fufm+jGBFn5aw4KJb7
	 9WL/liXXYV5M/iJgMekcmWwFFuKXJ02q+2+i0BY76iR2X7lrGhTSnrdA5P5lypZDZMoEt
	 uEtRysyizAkRJGcrhu1Go/KHlmDGomsP8Gjys0g+QJ4dIwig4hUQqLz+GZ5hbJImTcw2s
	 6KPpf/YSp2wWDu9CHryM3f/IFgB67ol0kSaH07GJsalEzr5fYC0xXamrY5snyc4Kupw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvUN6TGu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57234606A338;
	Sun, 13 Dec 2026 14:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvUN6TGu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E45F1F01573;
	Sun, 13 Dec 2026 14:25:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797171909;
	bh=fw98ZiOF6ddNgQjgpCQvzJsCBEtdIGJ78O67zw6qYK0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KvUN6TGuTMkBZPjVN3ULKrFrJdYOUG4CwzYIk5YJDYB6h2t4tsWz4Kyk/nvr4lTrx
	 PZtTRXWlwlzcwu5HUy8SyVS1gYPYKRc6UgSMbtPvQ4cHfPzJ/nqyrETUi5QpM3Ak8V
	 4Nye/lwSTetWd96U8JiLpDetPNz4slOn4N760HpI3Stf1s33//YKUFBPatPK3pUTZz
	 yUIvQEbHgqnz0Y5+TpqcUquH5eJEWGDMsu1OHUqerEpKfJGfsGXZEgM0NjpkYFtqQW
	 kYZEJe0UuXnjMhrhkAt4PCe94eS2Y4YWk/ll1tBdegQmPMrh4V2jT1ZBFigHmwpVCa
	 y2IwnFsLaeSLg==
Date: Sun, 13 Dec 2026 14:25:00 +0000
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
Message-ID: <20261213142500.GB4353@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
 <179692712516.176092.5077743597174008568.b4-review@b4>
 <20261211090029.GG49569@kernel.org>
 <80926393-bd1e-4ec8-9989-ba9ab1411099@sirena.org.uk>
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
In-Reply-To: <80926393-bd1e-4ec8-9989-ba9ab1411099@sirena.org.uk>

On Fri, 11 Dec 2026, Mark Brown wrote:

> On Fri, Dec 11, 2026 at 09:00:29AM +0000, Lee Jones wrote:
> 
> > Sorry Mark, but I very much disagree with this.  I just complained at a
> > contributor for doing exactly this.  Sending 10s of individual patches
> > would be all kinds of chaotic.
> 
> Not on my end, I'm working with the series as a unit here and "whatever
> Lee sent today" isn't really a useful unit, nor is most of the series
> at all relevant to most of the people you've CCed here.
> 
> > If you prefer applying patches individually, please apply the ones you
> > like and I'll respin the ones with suggestions.  Then patches can be
> > grouped and applied as a set if applicable, and no one gets unnecessary
> > "no functional change" / [RESEND]s.
> 
> This causes annoyances due to special casing which for this sort of
> minor stuff is at least as annoying as having to read everything again,
> and like I say look at the CC list.

FTR, I think it's odd and I definitely don't want people submitting like
this to me.

However, since this is your preference, I will do this for your
subsystems going forward.

-- 
Lee Jones
