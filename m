Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537982;
	b=HZQi4g4SWCyJm/VaNxdq22M+cXIpJQPRaTW1TwBEuqsic60GR9zo0WIVtY2uRxoeLT38
	 gU428m79l8QIItY5To26sEs5SZHcUQSdH+b9YsFnY13eIHldtUV1PWbysQwYyWLP/dm9g
	 oE+cJCscrpMCBLDap52Gg6Dl/5ZBAuc1fkmEDIUGLlJWO2FT97Pd94zVc9Zl4wfKdfU8c
	 sdfI2idqcohaqRoITmmmK0iIrpyOCrDk6oMRFJHJji7ysSZanvSmMNQxoqEhLbPUVAqnN
	 4rbI8O++e1CjUKre6hbC91RIxLff+JTUE3YjPw5Rp6ydaC36MRn90apRF8FzUe/4oow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537982;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=ctQ8wrBOqcpNw3S2u3DSFqKzJtPWYFGv3ZQT1rJ5tBo=;
	b=UfmiywaQjnxE6Wh3n7zgN1C/lFiUJI60i61hACyLUHSafc3UzBybc8p/y7HNrwghpE6j
	 ZhKvCczRwKoKVA5vR0YUN3zvWd77um0JO2Sp47ngXf7ahu2kBNn7FAXe8GlamexbI8Om0
	 d55trwfKu9Pfyah8oC3qxP9cDGccgfum3FTbkyPzWRKjn3o9Y2fkYFF0/lJltmpIvtoyY
	 gQT+E3B3ilcFA11S3O2Ui4vUgmnH0Oy9ODCwzjH49AKz550JioTodWLbDuss+kzyRhCXR
	 qzx5Xueaqcw+gI5sOUhyZyyjjwf7KcD1NG6FuzhU7tm8UJBHGhFCVAZZhcKc7cgcb4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x3OUliMh;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A21606A31F;
	Tue, 29 Dec 2026 09:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x3OUliMh
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5E2771A1C90;
	Tue, 29 Dec 2026 09:53:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1F23760772;
	Tue, 29 Dec 2026 09:53:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1E39D11550051;
	Tue, 29 Dec 2026 10:52:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798537978; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ctQ8wrBOqcpNw3S2u3DSFqKzJtPWYFGv3ZQT1rJ5tBo=;
	b=x3OUliMhtAz4Dy2LRynKOj45vX65j91/cNM+U2uQxWpifFKWpnZ8P2tZ5eDg33x2BDmJZM
	IvJY8cgPQOAoHJeDYXwbg4mbyhCI+TpEve0NLz14MLokHzM3ejzWtmaqMdmNJD3VeADztP
	Z/XJdep+ziPCV0zS2MyfY+GWZm4Urz6SdiAkni/fdHTWKgC+rbnBn9fXF1dT1BOWNvvNiE
	sCjsG+2JMxHd0RNlcND5sbfcT2YAI05U3z6q1L5b4Teuss1RC7EW5hF/HoOBnncxwjF0Np
	Zwm6Kcd/c8hmWMG4TKMY6xnk+rqXnxvWqAnszgJt5crVth/T7UTaTBYjGA3RiQ==
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 10:52:52 +0100
Message-Id: <DNX4I2G0CH0S.306U92TPTH7CD@bootlin.com>
Subject: Re: [PATCH] drm/bridge: tda998x: Fix CEC calibration with lazy IRQ
 disable
Cc: "Laurent Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Hans Verkuil"
 <hverkuil@kernel.org>, "Linus Walleij" <linusw@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <linux-gpio@vger.kernel.org>,
 <linux-omap@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
To: "Nhat Tran" <nhat.tranminhk2@gmail.com>, "Russell King"
 <linux@armlinux.org.uk>, "Andrzej Hajda" <andrzej.hajda@intel.com>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Robert Foss" <rfoss@kernel.org>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261120150004.64033-1-nhat.tranminhk2@gmail.com>
In-Reply-To: <20261120150004.64033-1-nhat.tranminhk2@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Fri Nov 20, 2026 at 4:00 PM CET, Nhat Tran wrote:
> The CEC oscillator calibration pulses the TDA998x interrupt line low for
> 10ms through the "nxp,calib" GPIO. Before driving the line,
> tda998x_cec_calibration() calls disable_irq() so that gpiolib allows the
> GPIO, which is also used as an interrupt, to be switched to an output.
>
> gpiolib only allows that once the interrupt is actually disabled at the
> GPIO controller. Since commit a8173820f441 ("gpio: gpiolib: Allow GPIO
> IRQs to lazy disable"), disable_irq() is lazy on GPIO controllers that
> do not implement .irq_disable, such as gpio-omap: the line is not masked
> and gpiolib still considers the interrupt enabled. The direction change
> is refused and the calibration pulse is never generated. On a
> BeagleBone Black this happens on every boot:
>
>   tda998x 0-0070: found TDA19988
>   gpio-537 (nxp,calib): gpiod_direction_output_nonotify: tried to set a G=
PIO tied to an IRQ as output
>   tda9950 0-0034: TDA9950 CEC interface, hardware version 3.3
>
> Set IRQ_DISABLE_UNLAZY for the duration of the calibration so that
> disable_irq() masks the line immediately, and clear it again once the
> interrupt has been re-enabled.
>
> Tested on a BeagleBone Black without an HDMI sink connected: the error
> is gone, the GPIO is back to an input used as an interrupt afterwards,
> no spurious interrupts are raised, and rebinding tda9950 repeatedly
> reruns the calibration cleanly. CEC communication with a sink was not
> tested.
>
> Fixes: a8173820f441 ("gpio: gpiolib: Allow GPIO IRQs to lazy disable")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nhat Tran <nhat.tranminhk2@gmail.com>

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
