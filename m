Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804219;
	b=quTXTEazUiZ/26XNg+EdRcDmJPZjS7X+/wLuhnYjKfwm71WhtiBi6RiwNx7+w+k3ircS
	 tNFWSydb6YWbg7inMczUTtfFmIDS7N2i8rnq8FqDWuUR7ca+FvtUnQruhLXrtHvHL5xC0
	 E4e9hR1ZzMuEuEUsg6OXYermHKVapQK+5ibV7Chr4FmA0ifQtV4ctnUvLrep5iwqB8c+Q
	 afW6YlG35dPxINKdh6ai6ie5V0wWMQyYC3pN2hHjYlj8/puaStaNPf/+tpk6AShtb0xb3
	 ajznXYx54fGRVYCtjztzm7v1JmpB7m2eyv0OAhH3S4rUIINa21qnIr/JUBz266RGR2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804219;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zgzYKaa7NIXEosRadh+fyaICULk80uAXbMO5UmXrUdw=;
	b=ZLP96mHTZ6B+A0OyHfz6up+0KzAKDETuMGcBYoJG4dOqU/EvFiX28Or7CGiQaKTiQxzP
	 /c57ZOgv5MN5Uill3t6MqVAgJblfuyRUwRMFpALyYGC+xEHMZjczBlBCwnl01hX+IpyAa
	 9+/aYM1vsj1f2IUrlEJxE03x2NmV6oYO5nCO+j98umROPwXQ0rMSiQndhVuSOMb2FI/EW
	 pE2lYted1umzYJKUpdMEdXFQMvPWEf3p48JspdoAKbfh0hPOO3XZBP2P4cdQDQa0SlyTo
	 w3u37Kxix2sb2/AVCzB+K7oROIGSubHKAxUU5TpqGWYE4oRSd/NLD3eCK4l1ikc4KTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pbu1FQqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 832EA606A32F;
	Wed,  9 Dec 2026 08:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pbu1FQqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99EC11F00A06;
	Wed,  9 Dec 2026 08:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804219;
	bh=zgzYKaa7NIXEosRadh+fyaICULk80uAXbMO5UmXrUdw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Pbu1FQqwjKIyd1+lFbKWGdEx49U6KTHWjxahT7KeIgXP4BD+LsbDUl8KvhZXSt64U
	 Lbvlf9AX+rgfeE3FLem9xrigj8eLbolOgM51bZNbM+bU3AlIa9gm34ea9Opl9W9oFL
	 johoyj35vwWvm/g7/Yg1w5qUit+ftWCfDEdLP3m8w65cl86Z7bh33xYyi1t6ndoB2N
	 rWrelHuutlk2o3D2yqdWs4xGD/oFUMOnOKB/NjOV5bu9zFU729kzNa5dkUbRhzCnp8
	 zYlWLyvb/XF0nVCqbS5mAX3ZQC7/4fvr3yxcfiwxvHkFvAixOnSSZYqzynCLQ0lzDZ
	 zE3oZG0fFWicA==
Date: Wed, 9 Dec 2026 08:16:52 +0000
From: Lee Jones <lee@kernel.org>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Vignesh R <vigneshr@ti.com>, Aaro Koskinen <aaro.koskinen@iki.fi>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Andi Shyti <andi.shyti@kernel.org>, Imre Deak <imre.deak@nokia.com>,
	Juha Yrjola <juha.yrjola@solidboot.com>,
	Syed Khasim <x0khasim@ti.com>, Nishant Menon <nm@ti.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Shubhrajyoti D <shubhrajyoti@ti.com>, Felipe Balbi <balbi@ti.com>,
	linux-omap@vger.kernel.org, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	"A. Sverdlin" <alexander.sverdlin@siemens.com>
Subject: Re: [PATCH 04/10] i2c: omap: Check buf_len before buffer accesses in
 data transfer helpers
Message-ID: <20261209081652.GD12361@kernel.org>
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-5-lee@kernel.org>
 <20261206203737.7b7c0c1b@kemnade.info>
 <20261207102746.GA12361@kernel.org>
 <20261209003528.2cdcd7b0@kemnade.info>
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
In-Reply-To: <20261209003528.2cdcd7b0@kemnade.info>

On Wed, 09 Dec 2026, Andreas Kemnade wrote:

> On Mon, 7 Dec 2026 10:27:46 +0000
> Lee Jones <lee@kernel.org> wrote:
> 
> > On Sun, 06 Dec 2026, Andreas Kemnade wrote:
> > 
> > > On Thu,  3 Dec 2026 18:31:08 +0000
> > > Lee Jones <lee@kernel.org> wrote:
> > >   
> > > > omap_i2c_receive_data() and omap_i2c_transmit_data() dereference
> > > > omap->buf without checking omap->buf_len.  On controllers with
> > > > OMAP_I2C_FLAG_16BIT_DATA_REG, any odd-length message reads or writes
> > > > one byte past msg->buf and underflows omap->buf_len; FIFO counts
> > > > exceeding omap->buf_len also overflow the message buffer.
> > > > 
> > > > Guard all omap->buf accesses and omap->buf_len decrements against a
> > > > zero remaining length, matching omap_i2c_omap1_isr().
> > > > 
> > > > Fixes: dd74548ddece ("i2c: omap: resize fifos before each message")
> > > > Closes: https://sashiko.dev/#/bug/linux-288ca65a-55c7-4651-8d27-2629e158106e
> > > > Cc: stable@vger.kernel.org
> > > > Signed-off-by: Lee Jones <lee@kernel.org>  
> > > 
> > > I looked again, seems that 
> > > 
> > > https://lore.kernel.org/linux-i2c/20261203080245.572992-3-alexander.sverdlin@siemens.com/
> > > 
> > > also practically fixes a visible problem the problem and touches the same code.  
> > 
> > Are you saying that you'd rather I dropped this patch?
> > 
> > I have no problem doing so - I just want you to be explicit.
> > 
> I did not look at that series earlier, my main intention was just to
> raise awarenes.
> 
> There are some more issues found by Sashiko in that other series. Probably
> that needs more cooking than your series, but fixes more, but can
> be easily rebased.
> 
> So you should not drop your patch, so that this critical thing
> can go in more fast-track.
> 
> if you need to add a v2 anyways, you can add a comment like "reported after a disturbance on the bus."

Not sure I understand this comment.

These are Sashiko findings.  We did not experience any disturbance.

-- 
Lee Jones
