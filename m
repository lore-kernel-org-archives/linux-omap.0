Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731695;
	b=fyp3kGEfLfgJm2blOag3ReKAJ1YO7gFBT5L9RdsfBNTOQUk6dpAeUuDxgPlo2ijyIr7H
	 AJEL5THwJnbOLguOaAnlVZo5SlIv2AU+Y4L1Gj1eGnSII8BN49rpZDjbIEnVjPhi8NrfC
	 Ilc5ZWnxedg2zQBDMxGvWYMap+7Hi3m/4V/XO6aFlCBFYapf3nXsNVrWy1Ty0C/sc7T/R
	 U0gZgPuUkYIUfAVgBLp9lYeks8P6ZE1Ofog+ujXUZNdn3M0waW+aSKyLbqZx44tmmFBzU
	 fOP3UfN4s1zAKr9U2vuCxxw30m4FHuB/RxICa/p+4Aei7qPQoFMrOdlKvHiGAYj2RNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731695;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=k2c1mL9l7nRRrjIgRnQeGBaIG70UyLBqCpnOz27hsJE=;
	b=VbgwjLOdm9Ub1g8NktFo1wGZAQzc5C6F0aUL2i7rnlEU3GqbPvsFgh4REzC1+TLUjsUd
	 DdOQucpSDv61nuGUHdtqnWbLzXKsI3fx47mhrGO5RpHN8MDZ/cZoq1zW7aVtri7Sc3Jxy
	 hifSqYc09CWxLbAENCC2why8+Ni1+6BwA9gmCXfrvlphhenbazasZS+P5evA//gZoPSj6
	 K/ARsUmrjvij99z40TlpzbMVnajtKHXQcHSf6O2WetYU2y8vEH/9VhobcGBH229UW1Xer
	 ZZ7VF3VOEHEezJnUwLM++gljuGHxe24K7517RQGOyyAGm77MHESjM1wV1ouuKaabveA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=yTiqJHM4;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B013606A31F;
	Thu, 31 Dec 2026 15:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B013606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=yTiqJHM4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=k2c1mL9l7nRRrjIgRnQeGBaIG70UyLBqCpnOz27hsJE=; t=1798731694; x=1799941294; 
	b=yTiqJHM4NC44EeNvaUBwjP7ZH7frzR2XDgJHtoh0m+YXHag1w//ev/wL65KYKzsyNb4T4HrMXs/
	pdn8PR6nyILpKmidkDTb+WEr4tpDL4PWmlB+Dec+t5I75uAioLUoajctUD0DgWO5w+aoF9RpMgg9e
	9UpUns3FM0c8MYcGHylEmcJgNOeqQzXtDpAQfW6YjPf0cEP0MsRWHF1Ei3n8JsuwIgZGUt59g6O8N
	MEmWoCCNzte6KSKqp56m/t+mCkkCZZoKYlcJ8v4jHGO4TIbnbzNLzAS+TP9hDiEZGxJslGvDeEnd7
	tEIDIneF+/ZgcJLVRiPNLZ98e2sv09lcnVbg==;
Date: Thu, 31 Dec 2026 16:41:06 +0100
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
Message-ID: <20261231164106.3834a9ca@kemnade.info>
In-Reply-To: <39d05f3b-1954-4a32-beda-38bf04841e67@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
	<20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
	<20261229-hairy-blue-seagull-af8556@quoll>
	<20261229104013.1f715b7b@kemnade.info>
	<39d05f3b-1954-4a32-beda-38bf04841e67@kernel.org>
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

On Tue, 29 Dec 2026 14:01:00 +0100
Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On 29/12/2026 10:40, Andreas Kemnade wrote:
> > On Tue, 29 Dec 2026 09:23:38 +0100
> > Krzysztof Kozlowski <krzk@kernel.org> wrote:
> >   
> >> On Mon, Dec 28, 2026 at 12:09:54PM +0100, Andreas Kemnade wrote:  
> >>> The Epson Moverio BT200 has two DPI panels with SPI control
> >>> input in its glasses. The chip is unknown and not feasible to
> >>> non-destructively find out more, so just add a more generic
> >>> compatible.
> >>>
> >>> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> >>> ---
> >>>  .../bindings/display/panel/epson,panel-bt200.yaml  | 52 ++++++++++++++++++++++
> >>>  1 file changed, 52 insertions(+)
> >>>     
> >>
> >> Feedback from Sashiko looks reasonable and I do not see it being
> >> responded to. Dropping from DT Patchwork.
> >>  
> > What do you expect? A new patch series within hours? A mail "I will change it"
> > within hours? I will send mails if I think something is questionable. and
> > include changes done in the cover letter?  
> 
> Sorry, it was just a template answer, of which indeed the "do not see
> ... " is not applicable. Goal was just to let you know the status in DT
> patchwork.
> 
Looking at MAINTAINERS, I see you are not only DT Maintainer, but also
for reset-gpio: So regarding shared gpio usage here, my plan was to defer
that problem (drop patch 9( and after
https://lore.kernel.org/lkml/eb0dd38d-b3b4-4131-bf40-7045c8b447c2@gmail.com/
is in, make reset-gpio use gpiolb of quirks (not needed for my usecase but
for backwards compatible with broken DT, see
4d6d0a4639a335df10598e6a4373299bc3f167c0) and convert the bridge driver to
use a reset controller rather than direct GPIO to avoid any side effects
of enabling HAVE_SHARED_GPIOS. Do you agree with that idea?

Regards,
Andreas
