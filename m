Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639273;
	b=XIIX0RVMh9kBDYFINFRCHBPk2FQTkMkLeQmwqC7qut/F/KsYbgF1GhW4KBwZTxDj5rH7
	 K2qnmOYn/v5ZFUFyn81EIFwqvoXh6R98+ii3jRO/AvodLuh9qv6ktHGusDzBvRvF0SW1x
	 EP3/9lm7DX71OLEBkdMifpcgqiNdH5owzEdsE6pLxHbEheTotySZydysxVuL/5ICBAU0z
	 LboEYaeuzUYFYTnVoVWXP/8HGlVx2E99QQWfFAPJ8idKPsSJCxyXeQ+uMLhEguMWUAQZQ
	 c/cUxc20zdvWrp02HBqNSadp6QZ3ZPju0SLLXy1sRopb4EFhedUfWqKctBlUMZpsdDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639273;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xCCxgq6Ehf8XubJBlG4fXQAZDBPg3D+CyYwtTe5C6/Q=;
	b=qy+NAO/GztCdFfvBCSyfAG6F3iDHfSCtUZ4bkZCJNHU//o3r+21EN1USfAhDC0hqXIa5
	 aTDEFMT1kuwcq//pONqA3ihS2sw5WtpQ97M17sjwYOd31tyQJ30g8rsETnwnka7gha43P
	 wQdisQ5KVkGLpEGNxvBnqOuTlJTyxPR2HsLvozRhKCDX/H7xX3VFleHHyFVvLpIgBuiUN
	 VZm2NlxtaVOIXQi5h2ijWZtxUlMrwa9d6611nlb09e6SHYXLgzUxMBGa+XRJ0EsJO2R1M
	 sC8CyzgGO568VW59li6xINTvCFpfGnbiQT2I5c2hzIwK3dSkYOcKhuLbZAgpRFX4C7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwsvKZ9p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59471606A31D;
	Mon,  7 Dec 2026 10:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwsvKZ9p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 406AE1F00936;
	Mon,  7 Dec 2026 10:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639272;
	bh=xCCxgq6Ehf8XubJBlG4fXQAZDBPg3D+CyYwtTe5C6/Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hwsvKZ9pKjLdXdWvqs+Qx+Mgz6hviikCw3tHIYz4fKaUfHV6ucpi4KQlhq3DpBYxN
	 D5XqgtluxiT4VID6u2Ju4VaX40qxI8lt8YKKUgIUWRAMbBimnjN3i15dZfgRvso2sB
	 5v2mp4RLX9ODFnxfFp902klaji2Ho1kju+lbISzHucvHUAykYXdOFT8Mqo+E73POZS
	 /S8BY8aTXk+Flz0VYXZeCEh8OzbPpqvnWwbVYd8FEAB2vnmWDkz60bKTnH24dHqlYe
	 mcHz/dB0mIIlIBuDN+P5KxZ/wE3+3hZV+5Hd/W59UytY9heTGi06Elzsro4gD1IRjA
	 OYztBUI9XAysg==
Date: Mon, 7 Dec 2026 10:27:46 +0000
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
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 04/10] i2c: omap: Check buf_len before buffer accesses in
 data transfer helpers
Message-ID: <20261207102746.GA12361@kernel.org>
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-5-lee@kernel.org>
 <20261206203737.7b7c0c1b@kemnade.info>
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
In-Reply-To: <20261206203737.7b7c0c1b@kemnade.info>

On Sun, 06 Dec 2026, Andreas Kemnade wrote:

> On Thu,  3 Dec 2026 18:31:08 +0000
> Lee Jones <lee@kernel.org> wrote:
> 
> > omap_i2c_receive_data() and omap_i2c_transmit_data() dereference
> > omap->buf without checking omap->buf_len.  On controllers with
> > OMAP_I2C_FLAG_16BIT_DATA_REG, any odd-length message reads or writes
> > one byte past msg->buf and underflows omap->buf_len; FIFO counts
> > exceeding omap->buf_len also overflow the message buffer.
> > 
> > Guard all omap->buf accesses and omap->buf_len decrements against a
> > zero remaining length, matching omap_i2c_omap1_isr().
> > 
> > Fixes: dd74548ddece ("i2c: omap: resize fifos before each message")
> > Closes: https://sashiko.dev/#/bug/linux-288ca65a-55c7-4651-8d27-2629e158106e
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> 
> I looked again, seems that 
> 
> https://lore.kernel.org/linux-i2c/20261203080245.572992-3-alexander.sverdlin@siemens.com/
> 
> also practically fixes a visible problem the problem and touches the same code.

Are you saying that you'd rather I dropped this patch?

I have no problem doing so - I just want you to be explicit.

-- 
Lee Jones
