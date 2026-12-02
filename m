Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254031;
	b=K+hFXZXm9JzCN9JdpMb/ei6qHOcwA+hBowSITOO1+I/KTatmu4uhX4HopW3ntGMNCK/B
	 Q5Xt88aLaBMFhCGJ2wsk0yCyzY9p/RXf3OPqfLmMpzkKsIktA77S5lqF3YyUWjOueuCsh
	 aBewZxYO2ldXxc+jlmSMxML9gbF5qb2Q6FAnQmauW/ajFPlIokfkK5cDLoENQPettz85Y
	 aTkR+lSjrVTcNObdU9/th4Nk760tvRxtseYyQaqs5fa6tHyGh5M3Lx+nzNWM2XGhFZCp4
	 D+9gWxYQsEDMweNVQUJp50tKz7iuU+3wys7u3JogmlZqR6caQEBdve+STOY36BiAP6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=YegjZqH7bWPXHypW+67uEeurq5m15wvRc5NBdIdaTmA=;
	b=U0WMT4Nx7Wddi6m+23juewRmuDeG7a/r5/jCv/fFotVA6ONu9OdaQRgpPIp9dhKSb9H+
	 XwqA6vola2l01hx5F3e3Adq/xuQgzlxYbEOBitk6i/5EzzmJekyOCay4w++lV8irylZ5z
	 bF/ggnlOxenCRSbOPK1wr0jLHBMsxahFY2vOe/DxemFzNMT2DLPHrmp1RuZTygxsxyNP2
	 rdTunVjKq0tm1Ymam8va9i31U6Z27ox+FZXT7r6uEO8BN5cy/d8WdzRo2UTmnQCXB5C/u
	 y2EXeW+0PsT8VwY9mxUUHCyYxPEytzGcsI3rSLYEecoYAtcMZX6uHPx4RqStRFzt7Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fim8bd+R;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D26B606A32C
	for <linux-omap@vger.kernel.org>; Wed,  2 Dec 2026 23:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D26B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fim8bd+R
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04e3bf46dso102517075ad.2
        for <linux-omap@vger.kernel.org>; Wed, 02 Dec 2026 15:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796254031; x=1796858831; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YegjZqH7bWPXHypW+67uEeurq5m15wvRc5NBdIdaTmA=;
        b=fim8bd+RQd0kWDBYPzTzTAyEYEFvxD3xDaJBcBIx2PZKGQMx5DBENFtJWZ6G9CPuKJ
         rLTKMRL/Gq1zr6BplyoIOsHe9V/jvfVl+wR7hrksys4GPUoWf5hUndz9Yrz7XXVCm1Or
         1Vt8GcY7rJ5Oqx9QJ0trYibQLyFWda0cIe986HzAZvMKJtr1w/rF+PGe8SXEN12U1D7g
         FWJ6b9MH/zCvEEJBmNIURHe+Oc9GFVlfxmgB4HWsS9ZpZ3+SIz1RyfMEYEAyR+JbAr6x
         hgIiPqr0KyNEpuxZUaXZB3cMq2tB+QOFnfv3fV9YqPKejvDtRmS/XJ7BR4K6/BDr74fn
         q2ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254031; x=1796858831;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YegjZqH7bWPXHypW+67uEeurq5m15wvRc5NBdIdaTmA=;
        b=1M172TCNtksEFtT8Lr6bTxyCYbw6LnPAoc9ualDG6ape8Mh3AViPHD6GIr/rJeSanN
         3wwkrnpiqH1ICVZvKsoc1QTKf8X8Zd6UfjMNpT7xzqf5OCU/6VnzaVWL3e8brdc29FVt
         9Oc4RKnlXkPippRsxdLRXJtDYjZ2pdgg/saNwMQuXeVgTuob3XlfIM7VMRXGUrHSmirv
         G+PTL8GGJ84sXdDiGEBHOKJjyKuHHmZa0lhRvfYGv+joHofEpua0amAxciKzLDXiox71
         6Sz0Wk9It+1Xh5XxQGpVtKw54L4mj+YRl0bL7PaczJBmmipoc9/gcHMSfpLUwSvHECxF
         BTYg==
X-Forwarded-Encrypted: i=1; AL+hErE2R/I1V9tK25NjEJ8v2hE3wdLUpZDlkpkvLCstvYQWGwBb/MfPtP8yR5oc4hom9hsYFaNRAu9ZuMZM@vger.kernel.org
X-Gm-Message-State: APuU4Z9KFnMwjLUIb9dsCuVshWX50I45e3Ct52TbmlFC2MGZuRxLtUsv
	DW9w6wfkstARqsQIwV0u6Z2aGEk/uCyjXsazmm5/YvmMw+QfgXQOgzmtX7y+yqgDvPg=
X-Gm-Gg: AZFdTZd8ajZDiD6t3XWdUKx+OEN+310GjRy6LvlfwoJC+SDnoQx9UCQaYisJoChtmlS
	pFGn4THQLrlws7kdVS+61XhfLptAhbA1ulBOTnO1IFzLV4Rc3H9mz7Y7qeU6TmXL2Gj59nJy2JH
	HfM200EztYJ91C/ve54hR+01YZq4KLGXytSyS5s0Z8L9y8VseZW9sq5g8dfyM2XzB2TkYS6DfjV
	wc9WsGJpk8gE2RRpS3n3YSUstVeFXr6R+AiYNEXAnTz3NrhOIanrGb68fab8XrWAKfQuBFpDqK3
	rtc+Wsz3xdek4q9lbSohRyPk3lppuiTiyd06suArqwxJkB2nmSYQP4rBQwtr9qUPI65HCaDat3y
	8S2jAlNT0I+mu+KRDOQh5gEB91C8swtbkpqEni+9l8RdPiDXFrx10MkOmi4JYOnOodmn4gTZ+rL
	SrU4FZCJKqvtuWyKWjAhdJ3iLEJgbjeumR8iSbVZ8nTdBPzBkuTLiscsbwqAo4XFsb2Iek8WErk
	90H4aswH+hYVwJe1fBQV+BprP5grwuamevd0bbQwNFTRCfKjd06oMTPrs3HBgdN5F3766DPKNQO
	2iZRD/eNUvb5n7vgc1VLXijiFg==
X-Received: by 2002:a17:903:19cb:b0:2e9:6333:fbb8 with SMTP id d9443c01a7336-2f03f1cf443mr458686155ad.12.1796254030628;
        Wed, 02 Dec 2026 15:27:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f03f0dbe86sm209206835ad.32.2026.12.02.15.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:27:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andreas Kemnade <andreas@kemnade.info>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, Tony Lindgren
 <tony@atomide.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi Shyti
 <andi.shyti@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, Paul Walmsley
 <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>
Cc: Sicelo <absicsz@gmail.com>, linux-omap@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Andreas Kemnade
 <andreas@kemnade.info>
Subject: Re: [PATCH v2 0/3] ARM: OMAP2+: Convert OMAP3 I2C to ti-sysc
In-Reply-To: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
Date: Wed, 02 Dec 2026 15:27:09 -0800
Message-ID: <7hecbznu0i.fsf@baylibre.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Andreas Kemnade <andreas@kemnade.info> writes:

> During suspend on OMAP3, I2C suspend oopses. This is a longer standing issue,
> in the past I mostly tested runtime suspendidle behaviour on that platform
> (including uart autosuspend). A change in the I2C driver fixes some corner
> cases in pm for ti-sysc based systems, but breaks systems using the deprecated
> ti,hwmods property. 
> To avoid that maintainance overhead, convert the i2c definition
> First fix the I2C quirk needed for these older chips. OMAP2 stuff
> is not touched due to its planned removal.
> After OMAP2 is removed, arch/arm/mach-omap2/i2c.c can be removed, too.
> I may try to check again if there is some safe fix in omap_device.c
> but changing things there has a very high chance of unexpected side
> effects.
>
> Handling the commits:
> In the past (e.g. around commit
> 42a79edd4a3dc1bb8e89fd2849f9e8e1e1c13977 for converting musb to ti-sys)
> these changes were handled through a separate branch to keep them in
> order.
> Here is a hard requirement of the order. Patch 3 can most easily wait
> but having patch 2 after patch 1 is a hard requirement. As the
> affected devices get their devicetree updated with the kernel,
> that should not hurt too much.

I've queued patch 1 for v7.5, the other two I've queued for v7.6.

Kevin

