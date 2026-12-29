Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539666;
	b=Bem8Cu8t0OEPcCoOurNYpprzyw4Xl5HRv8+qi0/t5z3nzC9lxePLjSm2XhoKU44GkUYy
	 p1u5QUjRsL30WTsjMUENwUo3Xz/0illma3F3qt417KuwocPxbRb3AbwJnXpE9Hb+fbeVK
	 MxHcCH2UtEOXCgsa3TWklX3HaKD5EfHN90zkUzT97dg2xPgpNwiY9z7L4sev3NGJmmwvp
	 Bf5I1jJ5g8xQsKD3IEH5nQv+JLtzHmQKwTzIjCSDSvl+XoQNTLv2bwb9JvJvrITCiUkFh
	 BlO+eET4n/e7SH2xxlxSeL+ZK1sm2mfqS5Mhh9uHqYA23LGDVVRNbkYgOl45rAmMemA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539666;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=ThmRWOBXOgRixr+ounxONWAl9GXapWWe1ijgLRixLqA=;
	b=Qm8UUWsEbjjs9fHNdwR8VsEGkinMi3FgUGjzqu2Db7DGY1udOrIHTgNsIRXNkfVoy3+m
	 RiryNgQwt/jVMVCcw/fAfeAUWH/2WlfHEdwR5GzHijQKIr+6r3FZXmESn6AFWl3+sh2j1
	 0vre5BQXj/srqih1C9MHdV4g84E0nNaPg+Ick+//02jc0pZ4n3gblHq7G1ZLrCssHfEHg
	 kb4T8yykL+GV4BjcuLpmTOi202MIw7ssGno9sIc1umx0zTgZ37JQFpm/y83rWOsnI0OhF
	 TIb0D+qWU273MtPxmivuin60x8hZ23F6tBvGtHiuwV3BhUDBaDj2D5vsT3SYqYGxB7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y1yzr4PU;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B11F7606A335;
	Tue, 29 Dec 2026 10:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B11F7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y1yzr4PU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1C7A34E41B25;
	Tue, 29 Dec 2026 10:21:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E3AAF60772;
	Tue, 29 Dec 2026 10:21:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9280911550051;
	Tue, 29 Dec 2026 11:20:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798539662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ThmRWOBXOgRixr+ounxONWAl9GXapWWe1ijgLRixLqA=;
	b=y1yzr4PUNAI48jATAIcg8UsnPP+b9ppHyh8UKWaNbZbGNZ9PzkkDV+VNQfb2arKM2wgrFt
	6GvW0bGJ0qR+rVdkD0LJYvvUaAeKujzYu18jL7lPRcsc4/Zn65cKslAXieBPEXDCtQhVWp
	Pw05Hr73de/+mOprllBnniqnlF2mV13XM2hY9SEO/uy2cDa8UQ3TmJT2FaPs4+So/oI3+P
	4oosaXxEzaOfhxaNQ46MtLpJjPZHgjF3zbZnNz9xv6NW04hLNI+NoQuroP1FsEmkmMkgu/
	cLrZTr7Xj3MLZmHv2gNljz4vwuCr73eSfo+0WXCHc1iafrOif19UU3xyQs0T/Q==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Russell King <linux@armlinux.org.uk>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Nhat Tran <nhat.tranminhk2@gmail.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Hans Verkuil <hverkuil@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 dri-devel@lists.freedesktop.org, linux-gpio@vger.kernel.org, 
 linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261120150004.64033-1-nhat.tranminhk2@gmail.com>
References: <20261120150004.64033-1-nhat.tranminhk2@gmail.com>
Subject: Re: [PATCH] drm/bridge: tda998x: Fix CEC calibration with lazy IRQ
 disable
Message-Id: <179853965539.100768.2702961722540189133.b4-ty@b4>
Date: Tue, 29 Dec 2026 11:20:55 +0100
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3


On Fri, 20 Nov 2026 22:00:04 +0700, Nhat Tran wrote:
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
> [...]

Applied, thanks!

[1/1] drm/bridge: tda998x: Fix CEC calibration with lazy IRQ disable
      commit: 02f79240cc07b436ce79e352ccbfdf80eb0396c3

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


