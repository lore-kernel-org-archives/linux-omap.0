Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174274;
	b=PYq2LqBS5WubYdpHgBr8gPSL3rOya0BgwvCs/ZluXfEOmh1Mvu6GeHae5d5xLe1oJ5jh
	 nx1iur2pZBM4wxm6r7F/2ILu18tTMR4qPWNMsKOAmBaXOIMOb4EhZcO6l3JMp5AJZLiZ8
	 ePz77gugr+UynfqpMlXS8Hbr1YPb4e4CCBkqAJ+nxmMYQtpvafejbMbSsE415U2Mdkj6u
	 WLJjwsWvoqykWyk/WOl+y0O4R4FS5VqYFlGHyK9ImulyPU8M7mpERnk/8JPy9hTqiwAIh
	 I34bEBitNXCIa7HC51KsV6SpNs7iyaL8E29dhemXfrutgTrXcQbsMAo0zYncz6UNEdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=IEfg43uDqFqpoDQDLAgU4EdY1sBu+lUvAK3CgSOCoOA=;
	b=MrLmUxhKN7u2EikqByMx2EpjZefTzs1pVant7o5nF+/gKHvbWdU+tuuc6VTjD00I4rBE
	 fgNVRs8lzl9PYRxl25tym3Pkkc/kTKW1dJzQy8q3WsxZeCnLXNdWoKycROpWOZ+bknJZ3
	 hdOAelKi6SCC36tssMR8kQ7iZeVC5o9/yR4u/6hP0G8jzYlW1/NzMS/ChwB4Dh00hk5v3
	 RVl6fxe8lumEKEX7VUYJYGwH55XovpctnJSMfDFnahAAm/EAqiSCmHMGjXisBoxXixc7v
	 Dmiqhy0k0L6s6r24JHh9Lh3Bd5eoOuiCJLZ/ZyU+4AG9RjlBZgya+ODtEXLb8SzCuow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d0QNzRiW;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71452606A322
	for <linux-omap@vger.kernel.org>; Wed,  2 Dec 2026 01:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71452606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d0QNzRiW
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdb684859cbso7207269a12.1
        for <linux-omap@vger.kernel.org>; Tue, 01 Dec 2026 17:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796174274; x=1796779074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IEfg43uDqFqpoDQDLAgU4EdY1sBu+lUvAK3CgSOCoOA=;
        b=d0QNzRiWRf8ZHwvLqMpykGLdoYTu8nxZ/+d9/h39qzcusohV9TSjNjk5WGgjPK3YVF
         2uFyBKCWEyN5sds6RQAExj5xsdlIPQykBW0nn71wqS54kS2Z02HRixnOif9VTcQkzTwa
         nAqJEO0yWkgnz2R7SvwkJvPXxsRuB6oxAWAE6OcMUpUbmH43sU4GALH6RV5GuRieDaoI
         8j64BRuHvaIO5wXbiRYwew6oUW3L0NYP3O565uP6uDpnCxrjLa4p2YzgXu2R+IsiwJCz
         Gy2VrGFbK4Df94gbFFjoAUgXwmuOGvWBKDHsqadHIBhJQ08FHKHwegwwZokypbjZl37V
         hecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174274; x=1796779074;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IEfg43uDqFqpoDQDLAgU4EdY1sBu+lUvAK3CgSOCoOA=;
        b=0RqoPNEvOhH7E84NSEMUpGAwiY1h8+Xx2VDHXfPkww3GO8dQZSY3z7Y70jaUu3f3mo
         1LmEbV+PtQ5UA+roKHtp4rulQYZIHcLOEk7M5cFAJYG1loFRQL2KG+T+mex3xiZlCrX3
         sfcccYyw7i+1AWEjxxQBNOKvJed+CPxgNSWc8hTwDQ7X0kdlJTPTYzqy3IcnEcv1Uz2d
         N1Y5tsVquZ6cTqs5sFLzGGA8cjZmo5f87d78OtPuEE7HCq8TA4D4OFmxN1QGq9feS0pC
         bHBckvFhaB6faYk09Q2Pgh+N86F2rtqEShDZNxcQZO2yFOe5WwF8tHmChslSCVws87Hx
         Th8g==
X-Gm-Message-State: APuU4Z8Dh3mmVl2K9tjx/mqSCQYc1gQJuFXYfQT4bY4P/zyfIxRfIHOx
	+JLpSqxnBOyM31JOrIwPaezL92WkyihqkysZLMturkIuahT7UK0otnNuzoXvgfAon9I=
X-Gm-Gg: AZFdTZfbqn/4P/iUCRd0Pa1z8MtXcafcI2PPEDZ2Bkn1WAgG8O7WwVhWyiMnRo91Ulo
	xOXmGky7WGQpOPU4dl5owoMxTNzr5h3EAFYGfMAb6u+maHci+Bwt1MOCXN6EOE/yRxZzxAPmSHf
	tZX1TVlBgJrjKAtkOTiY08orK8bF1qwBbkdCFTnlCKeQiVQ9+vCbW9JTnfiF5iD9YXTSuM90/dM
	/K4o/+KnPBD5gZzWKc6fHCRnrX0UPkf5cSHddtwFs29zL3XsmY5pxglS2w6x15MwkAf9bxHEVMj
	UB9w2pN3umEp/lZGDB3DRic31CHJA2XgzLFpyVHntq+eM4xX0DG9dgpHI24G3xQ7Eivuh9deYwe
	wZYQyPrv8+zsdTpIYF2q9VMwT/G+S9AwQlqwAExzbbowN+qJF8QVLqnwptH5ewjT88p5sixb/Oa
	OgHe2KK7GDQzMjaf/8L5rFkC1ruFMosy56LL6CWP1EYFZUZsicBW6KyKJU4nBU/NLIYZTGUu2mJ
	Ue6mZgxRAg8haN1yqYrw4+xgv+9VXKrIov3mZTI4xmNPZIiw5qBDu9iCzSH1IQeT5PNPNDnbFse
	vZDRA8KXGvpH2jowpEZXt5TY0YxxBG4GqVvPQHxHgMtIB9s=
X-Received: by 2002:a17:90b:1649:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b41cb50c4fmr40056809a91.64.1796174273445;
        Tue, 01 Dec 2026 17:17:53 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b40578dca0sm63189207a91.2.2026.12.01.17.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:17:52 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>, 
 Andrew Goodbody <andrew.goodbody@linaro.org>, 
 Paul Walmsley <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>, 
 Rouven Czerwinski <rouven.czerwinski@linaro.org>, 
 Ettore Chimenti <ettore.chimenti@linaro.org>
Cc: linux-omap@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>
In-Reply-To: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
Subject: Re: [PATCH v3 0/9] ARM: dts: omap: dm816x: fixes and peripheral
 updates for DM8168 SoC
Message-Id: <179617427255.4194226.12120671775670671430.b4-ty@b4>
Date: Tue, 01 Dec 2026 17:17:52 -0800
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


On Mon, 02 Nov 2026 20:52:46 +0100, Ettore Chimenti wrote:
> This patch series collects several fixes and peripheral enhancements for TI
> DM816x SoCs and the DM8168-EVM board:
> 
> - Pinctrl: add correct pullup/down enable defines for DM816X SoCs, which
>   they appear to be inverted respect to OMAP2/3.
> - SD: explicit pullup disable in DM8168-EVM SD card pinmuxing.
> - Storage (MMC): Update MMC node settings, dropped mmc1 hwmod.
> - USB: Update MUSB node, enable multipoint mode, dropped usb-otg hwmod.
> 
> [...]

Applied, thanks!

[1/9] ARM: dts: omap: dm816x: Add specific pinctrl config defines
      commit: 91bb0a92239fae81352fcda21af4b5b6ecaa07b0
[2/9] ARM: dts: omap: dm816x: use dedicated SoC pinctrl
      commit: 8f8dd3ae72ebcb9411e720fb98b5f3e1f30219f8
[3/9] ARM: dts: omap: dm816x: Fix pinctrl range
      commit: 039631bb1d1871fac8312f78e6f5a58a82e740b5
[4/9] ARM: dts: omap: dm816x: refactor and align MMC node
      commit: d71b088dc1d3d5cff0c80a3f1a6f4b02040f0713
[5/9] ARM: OMAP2+: ti816x: Remove mmc1 hwmod
      commit: b427c226ca1cef4805df5c8c6ccc72739b292840
[6/9] ARM: dts: omap: dm816x: Update USB node
      commit: 569296291bdc0e984de8f235cdf6058687f7b17c
[7/9] ARM: OMAP2+: ti816x: Remove hwmod code for USB
      commit: cbd26c6a4ee2605a3ffbde95d250792f11a05def
[8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
      commit: 339bbf47e050412f82fe9e024c8f0d6d65903aa1
[9/9] ARM: dts: omap: dm8168-evm: enable MUSB multipoint support
      commit: 15b20a6e0c673491d68bc6425f58ced2bd6c5059

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

