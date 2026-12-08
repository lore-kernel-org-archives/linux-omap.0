Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772948;
	b=dpqGCPCRZpqQpfmTohtsjRcq+uj6vJ+n14L0XD/FUQeZ0zCvdmyrRRSuUdqdQYBKIIJ1
	 g9LkHEfvigcv0imDyrIeCnBhtLbZlu0Q7gRT/1gyWcHOnHMJNrutZkxoxUh5TGn4eV6yQ
	 LxL+dAuhLHC3qytb+7LADTWv7oIr34gyN1NlFpxRxS/MUk16DYNwrZpTrDDnpvnxpC+QY
	 Etz+kFAfl5PrwFhTYz0A8dqVKCq/kChN6oVGm54lFPmoShwRJFx9uW9a65s5pNUjA5Exg
	 XggVr2/aQBiktreICkdnvVeBGbZjXZVEtUKgKMR+yaAfw5J6DeR+amszomrpANHCVqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772948;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nb1GvxDavzTHu5JnMPC6U5P/NImvF4zYseiLCPpJU4k=;
	b=srQaH7f3pLRMUKmZQVgL8lMV+nKjMC/8GXT2unlISIvqBkm7njt2La/TLSxDGrmCufkK
	 jzsz1jqsosb/GvoUU2TgV5Ts5HM1GGqMA9ssxq6m3aJru4yj3UDBF/b69g6b6UifWvRlu
	 jn/phw/PuJlB3uPEf0VNe3mrnZD2eFsjOrfmbQSC+4AdL1+RUa1+CIywZr+XTXupad6b2
	 I2ocj+vgrya3KOJa467H1/rt6HgWg13qK2xRN0hGPLYTRLICl0t/P0AgEvp9PdZYbyjpY
	 jVEc/a0ym7BWC7nlYDlsmY3H8DcPS/+Rzltx5kOkKal1dZfMn/Ao+kWNKhRug2V/JPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=tXGDjuuw;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4474606A31D;
	Tue,  8 Dec 2026 23:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4474606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=tXGDjuuw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=Nb1GvxDavzTHu5JnMPC6U5P/NImvF4zYseiLCPpJU4k=; t=1796772947; x=1797982547; 
	b=tXGDjuuwkgz+ScifAsLtJ24/u1eQuiONgtLpm1n6Jm9/VZh7Yy6KskSFSbEVUl8MFLtuVOL2HZe
	N3YSEw2S6KbjiSngKBlBJSp4V0v5GFaDM8k6ufLIjJecnReVd79S/SuhTs1QB/F6vIPqgaR6q0QBi
	o/5BpF7yJfKz9ikNuRhA2eR69szEuadpQQkP93F4NfGYyso7Fl79yv3xw/YxbGnF6HrWHLNA8hTBy
	6Yvm9rIqqvqK24Hxg0nsR9Kudw7zLLbeZ1fMn9chKpjLEbwknp13mD4YADgvGOR1Ci/8R4hioumOR
	P59WZGYbDp+hZAc0AfzGXNxfaWE15wtbXfEw==;
Date: Wed, 9 Dec 2026 00:35:28 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Lee Jones <lee@kernel.org>
Cc: Vignesh R <vigneshr@ti.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin
 Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, Tony
 Lindgren <tony@atomide.com>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, Andi
 Shyti <andi.shyti@kernel.org>, Imre Deak <imre.deak@nokia.com>, Juha Yrjola
 <juha.yrjola@solidboot.com>, Syed Khasim <x0khasim@ti.com>, Nishant Menon
 <nm@ti.com>, Wolfram Sang <wsa+renesas@sang-engineering.com>, Shubhrajyoti
 D <shubhrajyoti@ti.com>, Felipe Balbi <balbi@ti.com>,
 linux-omap@vger.kernel.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, "A. Sverdlin"
 <alexander.sverdlin@siemens.com>
Subject: Re: [PATCH 04/10] i2c: omap: Check buf_len before buffer accesses
 in data transfer helpers
Message-ID: <20261209003528.2cdcd7b0@kemnade.info>
In-Reply-To: <20261207102746.GA12361@kernel.org>
References: <20261203183214.1939736-1-lee@kernel.org>
	<20261203183214.1939736-5-lee@kernel.org>
	<20261206203737.7b7c0c1b@kemnade.info>
	<20261207102746.GA12361@kernel.org>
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

On Mon, 7 Dec 2026 10:27:46 +0000
Lee Jones <lee@kernel.org> wrote:

> On Sun, 06 Dec 2026, Andreas Kemnade wrote:
> 
> > On Thu,  3 Dec 2026 18:31:08 +0000
> > Lee Jones <lee@kernel.org> wrote:
> >   
> > > omap_i2c_receive_data() and omap_i2c_transmit_data() dereference
> > > omap->buf without checking omap->buf_len.  On controllers with
> > > OMAP_I2C_FLAG_16BIT_DATA_REG, any odd-length message reads or writes
> > > one byte past msg->buf and underflows omap->buf_len; FIFO counts
> > > exceeding omap->buf_len also overflow the message buffer.
> > > 
> > > Guard all omap->buf accesses and omap->buf_len decrements against a
> > > zero remaining length, matching omap_i2c_omap1_isr().
> > > 
> > > Fixes: dd74548ddece ("i2c: omap: resize fifos before each message")
> > > Closes: https://sashiko.dev/#/bug/linux-288ca65a-55c7-4651-8d27-2629e158106e
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Lee Jones <lee@kernel.org>  
> > 
> > I looked again, seems that 
> > 
> > https://lore.kernel.org/linux-i2c/20261203080245.572992-3-alexander.sverdlin@siemens.com/
> > 
> > also practically fixes a visible problem the problem and touches the same code.  
> 
> Are you saying that you'd rather I dropped this patch?
> 
> I have no problem doing so - I just want you to be explicit.
> 
I did not look at that series earlier, my main intention was just to
raise awarenes.

There are some more issues found by Sashiko in that other series. Probably
that needs more cooking than your series, but fixes more, but can
be easily rebased.

So you should not drop your patch, so that this critical thing
can go in more fast-track.

if you need to add a v2 anyways, you can add a comment like "reported after a disturbance on the bus."

I cc'ed Alexander Sverdlin

Regards,
Andreas
