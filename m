Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537235;
	b=MdSFaX/V92iLnkhY3ayLir1k9A5unJjsGbnfe9MqFv4z9xWgKIyghIqSCMtUTbJw1WVM
	 zXVnX9iDZtinXvEkGnmRrkAdf7MCCdHH5oFhjE7Ie3X0830kSrN+NpFSXzirxCkC2W32l
	 5br/SJvjT2jPkYkXnKTPNlihs+FNAjSVJST2+5Fx+QMIP7aWVxd8oebc/UyA5zOgMpq7z
	 Xova8ZDjr6vLjDYNdVZlfDEnfhK8uiInWNZsx3IwVPpedaZI3tqdkfiO8vnEgeFVWexOS
	 Xd+EDrRd0vQpTb5p5Uucan2GVYnz1/IroWGUgaNVXgy5ptQxOmmAWXGHhoA3xf7q6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537235;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZKF/5D3C6HskpwVY2qD9BTzVmsY78A/uT06sfKaUFjQ=;
	b=OVkG2QbMLthPOUfC4/zpC57KEhbx9aPrFqEN1Bs2zv7bohM8R+WlBuWcLzhH0rugk5pe
	 PfoX2W0eMkQbp0iWF/T7MIpf9a3qVSQPUJ3nN19sNjSYocvw+oavK88p+1kDH4iuk8kgq
	 /nFkKNLCFrnuFaol0I58ba1iDA25ss2NawtRhDf8Z+tVgagceZPE3IBKnD1OVawghVlNS
	 zHRMJ8udNyfE6LmZdLB9OIvZ1MbJppyIiUEB/HDx6/koOtx8pzes2vK+K1VIA1tRnLqE9
	 eMmc0FB9k6sdO+40FqFuVdR9UntGG6dado0KwTT382khwimdlZNEnBEz1FaMkz/jIMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=5VjSuUz6;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FE6606A31F;
	Tue, 29 Dec 2026 09:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=5VjSuUz6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=ZKF/5D3C6HskpwVY2qD9BTzVmsY78A/uT06sfKaUFjQ=; t=1798537234; x=1799746834; 
	b=5VjSuUz66cFvbd1wogpmudrN5B2BqErg+YHwDrP5yXLXg9UQKBXhBgcnvhtlLT+k1pn6drBFqfx
	hwWdb2vvO9f4YcuBdwTA7eSmiVrx0jmutrSW04szH/VWgVPYhWnIrLYdKQqBzeLKx4yiqcPsJywSr
	7lH6PGmuEc7fUgVdcJQqV6qAGVUc1C7Pmsv42sB5XonIuRZAu6I7EvgBuZpcew8cP9b/TbBMd69iL
	mR/F5YJPehRtziGCcVlB/yUalP6uKKfca5Gc2+7VOLgs+SrGZWCgIH0bd91TWws1doYuV5Dr7uwqN
	uQW6zu3AC7FbliYeS7jx/OMMhb/Jbi3Ai9JQ==;
Date: Tue, 29 Dec 2026 10:40:13 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang
 <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann
 <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, Laurent Pinchart
 <Laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli
 <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, Roger Quadros
 <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, hns@goldelico.com,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 01/11] dt-bindings: display: panel: Add panel for
 Epson Moverio BT-200
Message-ID: <20261229104013.1f715b7b@kemnade.info>
In-Reply-To: <20261229-hairy-blue-seagull-af8556@quoll>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
	<20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
	<20261229-hairy-blue-seagull-af8556@quoll>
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

On Tue, 29 Dec 2026 09:23:38 +0100
Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On Mon, Dec 28, 2026 at 12:09:54PM +0100, Andreas Kemnade wrote:
> > The Epson Moverio BT200 has two DPI panels with SPI control
> > input in its glasses. The chip is unknown and not feasible to
> > non-destructively find out more, so just add a more generic
> > compatible.
> > 
> > Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> > ---
> >  .../bindings/display/panel/epson,panel-bt200.yaml  | 52 ++++++++++++++++++++++
> >  1 file changed, 52 insertions(+)
> >   
> 
> Feedback from Sashiko looks reasonable and I do not see it being
> responded to. Dropping from DT Patchwork.
> 
What do you expect? A new patch series within hours? A mail "I will change it"
within hours? I will send mails if I think something is questionable. and
include changes done in the cover letter?
No feedback from Sashiko for the first RFC series.

Regards,
Andreas
