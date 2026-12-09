Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846544;
	b=4cNDSN5qdOI2EcXOi97yf2wco4Mtf/E7x5KyrcBQW38uhJ1tHUMb4iNKM0woPyjvna3v
	 s92ulsAQ38b6OSL6eMYCaeOwXWnn6oGzvwi1U3Dkc0HVbmmsaC+DBZA49/me759g59GBf
	 7qlaZG/kp//QvhqfazB1nOdQJGeUe6D+pG6IV5Y4utHVrCveyWC9ysNCzsM0hgoPgLO6O
	 BMjoz/JKA8V0P6aZQApvpyYr0Nl5pvpPBU332GqN+wF7XLGznKEEXQt9g5pdufJ/dazua
	 62mVdDtdGOI9ytv/flwhS+paOwiJj9KvoQjJ4NWEWGKEOpv0mXIJH6qyrUMwAhFXxgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846544;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MYi6vBHooCT1Y9vrpR6iI2Gcw+lrX5ixGUym5asojbI=;
	b=l+7/I6Q2MucxejKfpOpTEWkLa3xkDoEeamJlTesoP7okJVYFxxTwvYdBQ1iDLMeZFbAg
	 LVQD2lPmk+1NESe+hr2g8LmKlR7QYUF3sPKtzP9zllUcDkY+BU/Z+cy6WGM+im1jmJTBW
	 I3vv6xJxqtJUVb1nJn8JoWH1loTYv5BQoI/UdUYjdOU0UVNY8Re/pMihNHvZbFcvJYm1m
	 CSGpSLQM2bzkdz3rTzeSzixnMTi1SfEl6uReZxMTWEKM6ICSmYdIGJc+xbQzpqGViZJhj
	 vk0azfS54pxsduWNlcr2jpxYLHsbhGPdM+ZeoTMOzE2hiMNK/hUOjbYzUaEwbGI2skw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b="SOLYcjt/";
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82B9606A31A;
	Wed,  9 Dec 2026 20:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=SOLYcjt/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=MYi6vBHooCT1Y9vrpR6iI2Gcw+lrX5ixGUym5asojbI=; t=1796846543; x=1798056143; 
	b=SOLYcjt/gYp+8889DmpnTO1zh6uEcrqTzZH+0pDdZYgzZDmtUtk00rekrN7p4p6sbxswl4fAo5P
	3IakpT6WZAvs9BhWXJfrKWU3Iy5Hcx5V56QRI6XKfP1f+AoxboVM0rnbQ6fnj7caQXaFyj4nhN3Aa
	WxVn8s4huCtBoQmO2+SoK00eVJUiuFH+SIZtEvpTG8gnxY/4fln5B8i80nxx1qXw3QmP0Ku1RAEjd
	8jkaCl6iS0PrV3oeuBjo/yIZhgKAhdJiKH3gzpwKVeaezQhoYE+G1umz9NGb3srJBb9ccsh9cIunP
	7/B2yX7fQ8Bw6goI5T866SSIYa04Lzu6DWPQ==;
Date: Wed, 9 Dec 2026 21:01:57 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: "A. Sverdlin" <alexander.sverdlin@siemens.com>,
 linux-i2c@vger.kernel.org, Vignesh R <vigneshr@ti.com>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony
 Lindgren <tony@atomide.com>, Kevin Hilman <khilman@baylibre.com>, Roger
 Quadros <rogerq@kernel.org>, Shubhrajyoti D <shubhrajyoti@ti.com>, Felipe
 Balbi <balbi@ti.com>, Wolfram Sang <wsa@kernel.org>, Alexander Kochetkov
 <al.kochet@gmail.com>, linux-omap@vger.kernel.org, Lukas Stockmann
 <lukas.stockmann@siemens.com>
Subject: Re: [PATCH 0/4] i2c: omap: Fix interrupt storms and overruns after
 bus disturbances
Message-ID: <20261209210157.5a830e99@kemnade.info>
In-Reply-To: <axmwFl7xqDSX1x76@zenone.zhora.eu>
References: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
	<axmwFl7xqDSX1x76@zenone.zhora.eu>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 9 Dec 2026 20:48:15 +0100
Andi Shyti <andi.shyti@kernel.org> wrote:

> Hi Alex,
> 
> > Alexander Sverdlin (4):
> >   i2c: omap: Abort the transfer on persistent wrong-direction status
> >   i2c: omap: Never move more bytes than the message has
> >   i2c: omap: Fail the message on too much work in one IRQ
> >   i2c: omap: Reset the controller after arbitration loss  
> 
> would be nice to have someone from TI/OMAP reviewing these
> patches, but the i2c-omap driver looks almost abandoned.
> 
> I'll hold a little more to see if we find some reviewers.
> 

well, Sashiko found issues, I was just about to add me R-By, but then I
found the Sashiko email.

Regards,
Andreas
