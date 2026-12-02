Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796253867;
	b=klyC7y7XTHWpmslo1zRRLUj8CS355xswFxWx6Ey2kQyldB/muO3RjXLGB8UgUZL6VmnC
	 R82JwSjjO6HnOjx4HqYnd+iiPBtF6+fCGXj2TCYidCZ4MXg1kBY41FFy7mVisHzi4SY7d
	 DQv+8OHzBN5yIpquYIyy9v790yczwsjFk5qXea3b81E4lHTB29eXvoFwoxauoWLnXAilS
	 JSnwe9zvzZ5rFGrERUWPETfPIQEjETckXFECax2UsFWQLa0oJ0MyaGVQU4Ma33Cxz4BeY
	 29JYDVAUVPS4Toz8H1ePIvgsTMomqOi3chP0T2BMA1tmDHMEbUZ0+2mNMoSjAcImUNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=kNr2mPSCQfeUHbUI6A1b6Bq2UUlTIfVmnE/xWCchA4o=;
	b=Dx/nmlM7IHWJQW8/vr9DNbkxv3MgXjCsdlGMIdDNhM150Ndt2InrcHib9fwFcOpESFYU
	 54j0AAHSwB1/2PphRDbGI+wUFygKMwc/OCrNb7yDd4uTEzVTXSQEut27MB0QyKFYONR1H
	 BHgEU2MSZSGm5U8xXObtncs/bwlRQXJUgvXlJj+5wQe5pB46/yJOjCNNVe5QyPKIxfMmc
	 HPGAp5OKS/aUcQ+EgXUgntCG4ehwloTG8XN7prl1s4VFqJoADswBCMlr7aSwvJoQgVKW5
	 pPmRRvC8liDueVFH3wId42PXAq9qaB26hTf8P/xBh4RpU3Aq3KJf3AhsLlVRAjK9tLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BkEtaV8m;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA9E606A32D
	for <linux-omap@vger.kernel.org>; Wed,  2 Dec 2026 23:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA9E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BkEtaV8m
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0458cc9easo106129715ad.3
        for <linux-omap@vger.kernel.org>; Wed, 02 Dec 2026 15:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796253866; x=1796858666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNr2mPSCQfeUHbUI6A1b6Bq2UUlTIfVmnE/xWCchA4o=;
        b=BkEtaV8mnGN7Nsa8Pkhb72SUxki0RhrBdOB1NGi8Canu5uV7t+FQXaJpa9cMCYk6EB
         SqQwcgJdBEZ0idVRwUjJ4YEghewXxLBiseQ3c5o2kUbBH3pkqnwCmu7snwW+CBDGLkhL
         cKjhiHvDyKs3sTpetjZb6IBcVnbnq/u5b7FrReebNp7+48FYNN1WP3bL/HwG2GRWGRiP
         bFhsXSXqXwfnh9OaxCALb3mzkBT0dJcttOJAtE7OYxfYj84Ux+ZZjD1wQ01SkAfOkBHS
         v7onh6u+mZmYKmDeSyZzNwGtrYSKxE2UmRIDNoxAzWmmI5oC35aBf0xgcby1uxG8H/gn
         CkOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796253866; x=1796858666;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNr2mPSCQfeUHbUI6A1b6Bq2UUlTIfVmnE/xWCchA4o=;
        b=GmcsKCKcSkoMh43K4kHKXctXbFpaoFfB1LeJ40VtwszJutugnHOu21hcgs0quPzerw
         WY3jMPSD29p0I/1DYdXojvNuSsykChy22grZkauH6bpvyVHvBpDbnpsv1DXgZ53RFjZe
         LEOj7vI9c3uyDK/uJA1fs3cn7fga36FBnBjxU+FO0xxpNqhvmk+XeUfWrrVD01hcRU9O
         6gKQ+y51Xc+9c1VDgJ1le3JPhpn9zvZtizB5M92VdOkvXakozz6iLZ/u9tMqYn6XMADl
         WGykMWu6k+vglPijaJWvL7glJb+mNuH2uhOZPiN+2S9cfu4TLsL83iVaE9e31tC/y/kW
         lVaw==
X-Forwarded-Encrypted: i=1; AL+hErHKNP+vKK2RDCdBf4230i2KZ2O35lhcb5oOsWgGaCcX5Y2Xl0I1FVkBK/t0dVc+S2sbTbTTW0cVbG5v@vger.kernel.org
X-Gm-Message-State: APuU4Z/Bj0VSDJTFNg4UmuovtBv/sXXXsDF1La/o157PyodLV6T6zuBb
	naUaePWmpxfjERS/ZvY8KFEYg+b++Nl1f4grMrsMW1MTIBo0Zt5qca8oJmtvKt0MET4=
X-Gm-Gg: AZFdTZd0+DatuFD4HifmKEN/xcdmpOylq2WGrcbat/usu17phmiUNtbCBy4aqrvX2l1
	5BEuWySi+TbGfgTIUe52kW/5nl2hRcYKxRY2/tBHAvaDKNY2oDAS55gDwWLKtuh0k1VgxsOz+Fd
	HXmL2NxmEP5au7cJomavgoUMnb4GmslpOuCWoqay5s3vNU3FEsiOt+s8TB96LM0RSh01vjHQ9tj
	yrrO0jPrYRq25PCD/UFDrHARlcS/QVsZiNBHdj9D/8bMqrIYaoZ3LFHUY75KQAXnZ8XhDb7BZ3u
	OQ6Xcb8rsnPNK0Rbpan39HH2efGbF4g5O3oq2mQpCgYZT/lvIxEAdmyRU18uQVT+u9gs7v2KLXn
	EBrY2gs8KgxjaUcI5MmLGg35H4EWDg8Z9ZHbEzuJ6aCI25ToY+NYxJJrMZMd7XC7Zb9g/g20T7N
	8trsWX0auBIyMLM02Eqocg/xCJLy3g5ezEWEQHaGoir07GigKgaYuh0m85en3o6X0c9O1dfjSoE
	Ed9Cr74oh1Q2fPnzX+5zgXBjRQDrZYAfpcIkH3mTUK9qUPSLyRDLW+HQ5eySjx4mRlSJj4gwMvV
	W0ZUClVGqzEFqKgPN44pHXMDSw==
X-Received: by 2002:a17:90a:ec88:b0:3b3:b0f4:1bed with SMTP id 98e67ed59e1d1-3b41c8d4855mr39816587a91.19.1796253866069;
        Wed, 02 Dec 2026 15:24:26 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c78561fesm1294394a91.8.2026.12.02.15.24.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:24:25 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Paul Walmsley <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>, 
 Andreas Kemnade <andreas@kemnade.info>
Cc: Sicelo <absicsz@gmail.com>, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
Subject: Re: (subset) [PATCH v2 0/3] ARM: OMAP2+: Convert OMAP3 I2C to
 ti-sysc
Message-Id: <179625386502.703815.14219477543642588260.b4-ty@b4>
Date: Wed, 02 Dec 2026 15:24:25 -0800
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


On Tue, 10 Nov 2026 21:56:02 +0100, Andreas Kemnade wrote:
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
> [...]

Applied, thanks!

[2/3] ARM: dts: ti/omap: describe omap3 i2c via ti-sysc
      commit: efcd493d813c3eefa7a769382b3406b658636a89
[3/3] ARM: OMAP2+: remove i2c from OMAP3 hwmods list
      (no commit info)

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

