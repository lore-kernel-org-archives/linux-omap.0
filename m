Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813481;
	b=ZneVQGEvEuyoatlUhwGHSQNnJ/wrU3XQqB9lHNPymI4zCK6OWxc5Gc6syGCRa62wsfNn
	 cgoMw9mStViL76LmZCL7RaQIjxoh9yHEWnbprwSYThUKLjEaLVlUDUSC+oDOG5PCm8ljt
	 TaxlRf5/+bd5G/VBCUbCyofDKS43fqfpCPrD0SUD62Hp5sTv7AYwaDQFhlUqjFEjttNhu
	 BSbd3CATjHCvXbXb898OrynUUmrsVt9ivwTRSqAoXmOgVDj+tgoB35hQlHEpf5uIUAXOp
	 eZUD2/sXEc8tMAyDuUpblOcMBL8PQWFy7HYRUBHCR+vbmWcOHr3DNSKiYp2mLA9p0Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813481;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=agqNZY4Ldn9LAkOXaDX6tgy3paGjcs2HV19LakPf4H4=;
	b=WV4ywOKuQ+5NlyHJC5sCX874jBmvFFlQhu2G9Buy8aouWVLp0ZYpZlT1teQ+eQUyYRpO
	 8bF23qfDWyvf4SJjdMZ42geyeghtvLBEX9LUrVR4Bf2IZVquNXO4j8ZFO5KCbX43oQizM
	 88D7dWhhdB5f1ozxR9ywLIHnF6CvsTEhRChU5efXdzY9S8uv9vINq7djfjhAiAACBPole
	 Wt5MAp/dsDpDX6vWqSzpETlpEDUOk9m17yhXEhuBh16jJdbFS1oNQAcuWj3RLlUtqdf1G
	 i7px+cmqFrwKeO7I58a8OG/kfQEonISxUCHyDnfG6RVZvJrjAlbCglG0ZWuM4Pf3IlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKPLkSjc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E4F606A31D;
	Wed,  9 Dec 2026 10:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKPLkSjc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 713281F0092B;
	Wed,  9 Dec 2026 10:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813480;
	bh=agqNZY4Ldn9LAkOXaDX6tgy3paGjcs2HV19LakPf4H4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RKPLkSjc2RHCv3xYhZovLWbaSjXrXo49OIJfiEcATgERZ02vCGpv4RaOXhLnWGe0b
	 oVwbifrXmU/hDfj8cRwb/BPtn4zPJYtZ1HULgD4rU5WKdjbAtIONIB0eumQsQzu+Ne
	 ffVutGjqpUWgmRXMx/QtmsiiA55I2VCG3wO5gK839iKQsJR+oBRoZOt4grtIK4RknH
	 uDVR2VEy2TI+5l7vsKROulUvkWyDk6sSKkWAinPgonNngKa0eSgutU3wf4f/Rdz8Pn
	 mgwqnsdafSaBNwUm/GEJpYjgrE5mB5CVTtZAN2fhhO2pOkD6YiRBrfhzwXhRHEXCop
	 SalMxc5MMUb7w==
Date: Wed, 9 Dec 2026 10:51:16 +0000
From: Lee Jones <lee@kernel.org>
To: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
Cc: "andreas@kemnade.info" <andreas@kemnade.info>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>
Subject: Re: [PATCH 04/10] i2c: omap: Check buf_len before buffer accesses in
 data transfer helpers
Message-ID: <20261209105116.GK12361@kernel.org>
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-5-lee@kernel.org>
 <20261206203737.7b7c0c1b@kemnade.info>
 <20261207102746.GA12361@kernel.org>
 <20261209003528.2cdcd7b0@kemnade.info>
 <20261209081652.GD12361@kernel.org>
 <b2af2e6eac43f2ae487668f8ad75fbed5d0ebee6.camel@siemens.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b2af2e6eac43f2ae487668f8ad75fbed5d0ebee6.camel@siemens.com>

On Wed, 09 Dec 2026, Sverdlin, Alexander wrote:

> Hi Lee,
> 
> On Wed, 2026-12-09 at 08:16 +0000, Lee Jones wrote:
> > > > > > omap_i2c_receive_data() and omap_i2c_transmit_data() dereference
> > > > > > omap->buf without checking omap->buf_len.  On controllers with
> > > > > > OMAP_I2C_FLAG_16BIT_DATA_REG, any odd-length message reads or writes
> > > > > > one byte past msg->buf and underflows omap->buf_len; FIFO counts
> > > > > > exceeding omap->buf_len also overflow the message buffer.
> > > > > > 
> > > > > > Guard all omap->buf accesses and omap->buf_len decrements against a
> > > > > > zero remaining length, matching omap_i2c_omap1_isr().
> > > > > > 
> > > > > > Fixes: dd74548ddece ("i2c: omap: resize fifos before each message")
> > > > > > Closes: https://sashiko.dev/#/bug/linux-288ca65a-55c7-4651-8d27-2629e158106e
> > > > > > Cc: stable@vger.kernel.org
> > > > > > Signed-off-by: Lee Jones <lee@kernel.org>  
> > > > > 
> > > > > I looked again, seems that 
> > > > > 
> > > > > https://lore.kernel.org/linux-i2c/20261203080245.572992-3-alexander.sverdlin@siemens.com/
> > > > > 
> > > > > also practically fixes a visible problem the problem and touches the same code.  
> > > > 
> > > > Are you saying that you'd rather I dropped this patch?
> > > > 
> > > > I have no problem doing so - I just want you to be explicit.
> > > > 
> > > I did not look at that series earlier, my main intention was just to
> > > raise awarenes.
> > > 
> > > There are some more issues found by Sashiko in that other series. Probably
> > > that needs more cooking than your series, but fixes more, but can
> > > be easily rebased.
> > > 
> > > So you should not drop your patch, so that this critical thing
> > > can go in more fast-track.
> > > 
> > > if you need to add a v2 anyways, you can add a comment like "reported after a disturbance on the bus."
> > 
> > Not sure I understand this comment.
> > 
> > These are Sashiko findings.  We did not experience any disturbance.
> 
> I believe, Andreas meant that this issue is not purely-theoretical, we
> can reproduce it in practice (messing with the bus for the test, but
> it all started as something happening in the wild).
> 
> You can consider my patch above as a confirmation or a report that
> the issue happens in practice.

Gotcha.  Thank you both.

-- 
Lee Jones
