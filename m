Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052171;
	b=4b11WhT4/gAR78PZBPerhkUjPkKQmIIHaHiv98SOviyekwXq7TnZ4JNxUKPSSpRLp3dv
	 NibenYSQav1HTGekceN3sU25y4h6HAz+Ip4zSl3BVX9N6VPldwRG1/hHfEAUJmKBV9wai
	 Fa5/rk2N1PwLyKDJcGprsYRsHd2lnZUp+U/zrpEA/EMIrhFGCT8dzAn5iIdx1NfWHly7d
	 Ykvu4yHn6KNNSWRbwvDlh0BU6XnHn8/Luh9s0s4Anok9EM5x3brz7NxAiEgXoXHSx7+4B
	 pMKqm+knNicFaOebMCGh8eSjI0ohe3nW7ZT/xa8B5MVOHWkhYkmNUb4mdSTWLTaEBGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052171;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yvJzMxD029Oy7313RwZVQ9FzVndNXX01cWiYNtU9SG4=;
	b=cYz30uzIqLNoQwAsKFi1IsaUAbiN+DOZNfRhmlm2QKTZcob49/D7uqJdEgmQSJ5JQNFO
	 TwdRfI8nCXUw6t9QuJMf1KDGhj5zjA8viVKIQAqtrp8KjCoC3w0F2n4LnBMCp4VjazBWa
	 Yka5z3n8oMg9dX+Ei+bEkHlYc3/7ftbaq/f0ZnhfNF7epdtc6dQv7rsSrt8veMXAFvyC3
	 HcVjGWRK7fVHvsQJK5T+Bvnwm5Ys09zd7sYkh3c0OC2gWnHakQF4cI708lFP4Izxf35bC
	 TZnwE8p1nOY5BfFZ3f4ykyRQlhIcvEf7VVmWrE0EalLETJ4aSmHc1/DRMDK7l2jr/zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=ORzOhUap;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D557606A31F;
	Wed, 23 Dec 2026 18:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D557606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=ORzOhUap
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=yvJzMxD029Oy7313RwZVQ9FzVndNXX01cWiYNtU9SG4=; t=1798052170; x=1799261770; 
	b=ORzOhUapocfiaN2aEijqtI2djZ3Ru0EeQn2HLC2HpOALqc3MUyvMuHxkhaOh0ugyD4M3Q2ViAmX
	yMnT71+azPomwHsajt+T5LZa/xy7dFNalJUNiel3+cJsmbn3YBMknQrRBm3M/Df7FYStc6l8CldNL
	lbrTG0uUyfkiTAwt94svaaLrTPDq44vYqIJ7ODbYzmot1przdz0ro4vIavCGCTkzhcH9A0Nq8+9Md
	HRNbQtdh9JR5O6StxoecOwLNQ79Xr/jw3t5etLKQaJcz+7QdGf//SPqFZ1rEJrhwLGyFPTVrp+MW5
	WduhhAmg9qBX180bdJCCvxNAmopnU0/VazGA==;
Date: Wed, 23 Dec 2026 19:55:39 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Andrey Vyetchnost via B4 Relay
 <devnull+andrey.vyetchnost.gmail.com@kernel.org>
Cc: andrey.vyetchnost@gmail.com, Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin
 Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, Tony
 Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-omap@vger.kernel.org, devicetree@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] ARM: dts: ti: omap: overo: WiFi nReset and CPU
 supply
Message-ID: <20261223195539.34aa0052@kemnade.info>
In-Reply-To: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com>
References: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com>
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

On Tue, 22 Dec 2026 04:50:02 -0700
Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org> wrote:

> Two device tree fixes for the Gumstix Overo, found while bringing up an
> Overo FE (OMAP3530 ES3.1) on a Tobi with Linux 6.18.
> 
> Patch 1 makes the on-board W3CBW003C WiFi work: its nReset line is
> described as a fixed regulator without enable-active-high, used as the
> vqmmc-supply of mmc2, so powering up the card holds the module in reset
> and it never initialises. It now uses mmc-pwrseq-simple instead.
> 
> Patch 2 adds cpu0-supply, so cpufreq raises VDD1 for 550 and 600 MHz
> instead of running them at the 1.2 V the TWL4030 starts with.
> 
> Both were tested on Linux 6.18.67; they apply unchanged to mainline.
> 
> Changes in v2:
> - Patch 1: describe nReset with mmc-pwrseq-simple instead of adding
>   enable-active-high to the regulator (Andreas Kemnade).
> - Patch 2: unchanged.
> 
Reviewed-by: Andreas Kemnade <andreas@kemnade.info>

BTW: regarding bluetooth see
https://lore.kernel.org/linux-bluetooth/20181110232034.17277-1-andreas@kemnade.info/

That is missing reset handling, but can be an interesting base anyways.

Regards,
Andreas
