Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.79.152.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604065;
	b=PoNIDAKU5Nd49se3KENCfXrh1s0ateQllWPQDepYWX4s6TAe2Vrql9ZNRtxdT35lNvB4
	 e92WBC1gyPw361ZFx744nTJ5b+jI6zok0OwiorKCZE25KOVFmH3akvozIq9TVAsHMSQfK
	 3mmxd4mk7ltNWnOqpdMM5FCEVkAQrtsypprzKEnYBblewOZDSpOnsmnRuoUYUSGgB1VSp
	 TKJESJE8KBtGew8vd0f1BUhtX7p2XmNA7BEkWAwbIgoXCSqjCRMND8SRzzP22ugLgBdO/
	 HAUwNv+OpZO4yJ2grlkO1rK3kDki4tRx+PV9pc5TkPpn5vGL4LbET0aVaIN2tMZrKyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604065;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CRM114-Version:
	 X-CRM114-CacheID:X-CRM114-Status:X-CRM114-Notice;
	bh=TSsPfXWEmlWRlu0AemqcioRW5go/FrAx/DJJx9PK5Is=;
	b=riyg0NLkUjQn0t+xVrIllPMTe4iLtnLI6k/rwZ6PW1i8zHGvbAs+mx2M4UJfUmFdHDYT
	 g1e0yNIMM7BpoU9/EF7+mbSR/HEDWAwgNkaGi24oicxxJVZc8bS+hlCZqblo6LiDHoIh2
	 kVNkkAPifDEIx5A197bxMQ6BxsE4Egp97vwn5z8XqaHyyYp3oBsNxJ8aOiDmdBUcIaEyL
	 gWRUep2NQI3Pp11hPYAfxV4bT4FM3e7XM81NsHsdpVlGLyEVkcRfhSAEOsCTVB+8RG9rS
	 69h6RH7XOe0hXw0LK1zphwChLyaKC0g5G0/0+wfiY3hymXJrd7iTNw+Ehnw1WMYN9eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mleia.com;
	spf=none smtp.mailfrom=mleia.com;
	dkim=pass header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=fSmEz42C;
	dkim=pass header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=fSmEz42C;
	arc=none smtp.remote-ip=178.79.152.223
Received: from mail.mleia.com (mleia.com [178.79.152.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527FD606A31F;
	Mon,  7 Dec 2026 00:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 527FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mleia.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mleia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=fSmEz42C;
	dkim=pass (2048-bit key) header.d=mleia.com header.i=@mleia.com header.a=rsa-sha256 header.s=mail header.b=fSmEz42C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mleia.com; s=mail;
	t=1796604056; bh=SvRriOFa8aOtVQj4T9dJlWkXyM45PYpMFTNzpdrvXkU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=fSmEz42CtoqSDIcEBV9EMik0sCYDkIhuVUEjX2tY4CnJy9r+SKL6gne7LmVMYSrua
	 mvwhCylRN6gmgmR2qfvG3ZIW73DBItKrMJJC/F8STqs+bwhampPiuJPXvzmP9zuSdO
	 QJPmFh4aKttn4J/t0oSpZlZSosI5+pZad+eyvpmLpmJWHT8UHMVDFwoWEGLoRbACgE
	 k71i17591Wp1RbWpkZBzZZK7hAQ9Giqte5gCGy4xnYBdT95e3UKULL/nBff/y/t4n1
	 XcK2eMprrPYg17sSJTz/R+24TyLLnCuF1JT/J0wb/lNhPjKZ9VzT0SmEUhTMHZrP+a
	 URAdfJADh8OtA==
Received: from mail.mleia.com (localhost [127.0.0.1])
	by mail.mleia.com (Postfix) with ESMTP id A3F54417139;
	Mon,  7 Dec 2026 00:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mleia.com; s=mail;
	t=1796604056; bh=SvRriOFa8aOtVQj4T9dJlWkXyM45PYpMFTNzpdrvXkU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=fSmEz42CtoqSDIcEBV9EMik0sCYDkIhuVUEjX2tY4CnJy9r+SKL6gne7LmVMYSrua
	 mvwhCylRN6gmgmR2qfvG3ZIW73DBItKrMJJC/F8STqs+bwhampPiuJPXvzmP9zuSdO
	 QJPmFh4aKttn4J/t0oSpZlZSosI5+pZad+eyvpmLpmJWHT8UHMVDFwoWEGLoRbACgE
	 k71i17591Wp1RbWpkZBzZZK7hAQ9Giqte5gCGy4xnYBdT95e3UKULL/nBff/y/t4n1
	 XcK2eMprrPYg17sSJTz/R+24TyLLnCuF1JT/J0wb/lNhPjKZ9VzT0SmEUhTMHZrP+a
	 URAdfJADh8OtA==
Message-ID: <bf906087-5aa6-4cef-8f5b-dbd1dafa55a6@mleia.com>
Date: Mon, 7 Dec 2026 02:40:50 +0200
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pinctrl: replace remaining GPLv2 license headers with
 SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
 Kees Cook <kees+treewide@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-gpio@vger.kernel.org, linux-arm-kernel@axis.com,
 linux-omap@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Linus Walleij <linusw@kernel.org>, Jesper Nilsson <jesper.nilsson@axis.com>,
 Lars Persson <lars.persson@axis.com>, Tony Lindgren <tony@atomide.com>,
 Haojian Zhuang <haojian.zhuang@linaro.org>
References: <20261206214944.225180-1-enelsonmoore@gmail.com>
From: Vladimir Zapolskiy <vz@mleia.com>
In-Reply-To: <20261206214944.225180-1-enelsonmoore@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.8.0 (BSD) ) MR-49551924 
X-CRM114-CacheID: sfid-20261207_004056_690104_37F9AAAE 
X-CRM114-Status: UNSURE (   6.75  )
X-CRM114-Notice: Please train this message. 

On 12/6/26 23:49, Ethan Nelson-Moore wrote:
> A few remaining pinctrl drivers contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>   drivers/pinctrl/mvebu/pinctrl-armada-37xx.c | 5 +----
>   drivers/pinctrl/pinctrl-artpec6.c           | 5 +----
>   drivers/pinctrl/pinctrl-lpc18xx.c           | 5 +----

Acked-by: Vladimir Zapolskiy <vz@mleia.com> # NXP LPC18xx

>   drivers/pinctrl/pinctrl-single.c            | 5 +----
>   drivers/pinctrl/ti/pinctrl-ti-iodelay.c     | 5 +----
>   5 files changed, 5 insertions(+), 20 deletions(-)
> 

-- 
Best wishes,
Vladimir
