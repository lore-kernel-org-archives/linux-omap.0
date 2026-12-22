Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929287;
	b=i4/WTPtKsfF9I7+9+lvJrR9mSvIW4AUiAE0LtJtE2h+eVue+3TKh3qttOb06wcS8jeQg
	 4dBnJLNZdwmpDMsMQbFOqRKL9zNUWP6NfGwc6meGFnBA1VzTcJ44WcNkacg9APnH1GS41
	 9ToMwgzvasvSt1ij9UK+U7qoQ6/GrxrK7Y/gw7gHvhs8Y7ZOWc16ENxHVm+1cML7Lni0j
	 lJdDCi0Ea9AvOkY78ZlAQWmT4uBXozGexjoywVpUAPT5uOopK1SvWotx/3EHAucZ9YVZ7
	 ev+KAYGIkzTJGhByeR60NqWxyVHZerXPkdwsfJgtohcF0EffjeFfLit269Ds3dum9Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929287;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xWkgfIHJB8dcIme8Ji/WSKuP3yqI4c+HJaN7XL+ZYXo=;
	b=NDQ8a66nIDQybOvpIxsWcfibhhFWgxsB9yHdAkbY3zL6RTxWxnVvIZuBGcg8fzOMDGwG
	 nXK5P7rpwYQHSOvmJYGSzfMoMkW1szjSm5vX+y/081/Ka7iH3vL2j6Ovnzkb93rYbsFL+
	 a5RcslfqUYAQDhPYv2kw/EYs5bA3hJXtXZJucR847/OIautl5YX+NmPmlcA92iDLHXhvE
	 zaLmazyNqxh7SBuNDIc1FM6pLH9cVoANcyV3XT2SagDt9fhDTqtf3/MCclrgJmI7z1aLn
	 md4RVc5Oexbu4JPCoGl6swg7o1CzddhEBvwe8oXJhjhD4eEyvrgJumXKlf2g3NdcktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=qGBgP3D+;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9BE606A31A;
	Tue, 22 Dec 2026 08:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F9BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=qGBgP3D+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=xWkgfIHJB8dcIme8Ji/WSKuP3yqI4c+HJaN7XL+ZYXo=; t=1797929287; x=1799138887; 
	b=qGBgP3D+Qp+JIiR+yGt+WrMQm2F7CWA4c5j0mHd0cKt+Omn2PLN7vGmaZbw3Nbjy9jYaBBSgu1n
	QqxUr6Ss4hVuD4M1ngf1n3JYzolVoxkdGQcCO7TQDuKTncB2VczQ1FfdVTsvupcmCf+q/8JfSVy0F
	LhnxUzKiCL/GpXKJ99QCRCro/IVyAYBukZtblv5F4qmm0UNe0HZ7GpdYKgCEbWPEL6JOOuq+Kslba
	9XTVVEfd2Td7f8uvVW1NLEh/dpEtxKGDRy5XjS2tijv7lRpoBoycfUA1MOyfRReKLMrbH9OTfSbcP
	pamUbmwMTsqIRhplsMllBeBAy1bqxp7og8bw==;
Date: Tue, 22 Dec 2026 09:47:53 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Andrey Vyetchnost via B4 Relay
 <devnull+andrey.vyetchnost.gmail.com@kernel.org>
Cc: andrey.vyetchnost@gmail.com, Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin
 Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, Tony
 Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-omap@vger.kernel.org, devicetree@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 1/2] ARM: dts: ti: omap: overo: fix polarity of the WiFi
 nReset regulator
Message-ID: <20261222094753.57ece96e@kemnade.info>
In-Reply-To: <20261221-overo-fixes-v1-1-7de627965441@gmail.com>
References: <20261221-overo-fixes-v1-0-7de627965441@gmail.com>
	<20261221-overo-fixes-v1-1-7de627965441@gmail.com>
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

On Mon, 21 Dec 2026 15:41:33 -0700
Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org> wrote:

> From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
> 
> The W3CBW003C WiFi module's nReset line (gpio_16) is dscribed as a
> fixed regulator, used as the vqmmc-supply of mmc2, but without the
> enable-active-high property. A fixed regulator without it is active
> low, so when the MMC core enables vqmmc to power up the card, it drives
> nReset low and holds the module in reset during initialisation:
> 
>   mmc1: Failed to initialize a non-removable card
> 
> Enabling the regulator has to release the module from reset, so the
> line must be driven high. Add enable-active-high, which also matches
> the GPIO_ACTIVE_HIGH flag already in the gpio property. With it, the
> SDIO card is detected, libertas_sdio loads its firmware and wlan0
> comes up.
> 
> Tested on a Gumstix Overo FE (OMAP3530 ES3.1) on a Tobi with
> Linux 6.18.67.
> 
> Fixes: 94647a30124e ("ARM: dts: omap3-overo: Enable WiFi/BT combo")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
> ---
>  arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
> index 2793821b2..dde53b9eb 100644
> --- a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
> +++ b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
> @@ -70,6 +70,7 @@ w3cbw003c_wifi_nreset: regulator-w3cbw003c-wifi-nreset {

so why it is a regulator in the first place? If you want to fix anything about the reset line,
you should use mmc-pwrseq-simple.

And while you are on it, you might check whether whether you want a 
wakeup irq (some extended-interrupts with &omap3_pmx_core)

Regards
Andreas
