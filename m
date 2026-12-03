Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256484;
	b=tb62DE5EgEpPKD55Wb+hh46SvQC0kCRa0nWcFkaafkULq/3tsVDXhVrv864BXsrtx5oo
	 0Dq9gj2Dkr5AmtB5zf+BFQczctuUVcXHYGVmRW9GXVBqP7Am6vjqN0lQ5+BCuJbZ8pYUx
	 nHkN9fRRkeZpO+9OzyCkVsO4IrKtn1vwznfK+Z86FA7SoygJfLZWF51h+bxoLPB/s+q8x
	 7JbFKAO2dNyVYIPLT1FutEZzHP+9X4u+aiMobJ8qTshlCjAiktkSMFNSU2EodQuW8CSfW
	 b56rotWIHzFzfnxtiFvurMMudcxia/TMhRpr5fav9WQ5TW6n5/cch9WKb+noyjbemFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=RNsELIjYrV98/8swDu+qMtmmARC6uZxsquVbrVdbgwY=;
	b=1GNJDWqIzQysabRnen+iO2WggmNaUw0lgKWZDdtpkDWHiJH98UDLq0c1mOFSgROWI8rl
	 cZGWv8rihc+MNd4h3SRFA3SkSdcsiMNMnHsAnxonx7F4vyDhuFwU2P65n0QlIB8n3uAJE
	 1Bh9rfYv82CUdm/4+PPjkUVvsBlg5Uz26ow4N0Vo2p38AfM7yHzatch9sN13Jx9dj44ss
	 LFsd4pSPYh1H7AmA4tc8iBkMNMsoNx2cIOcCjMPVHArNgdA58H1l7QZB0NIRvYQ1w19rS
	 lU7GmL/ahf37NRQNnv4OXlVix/KHPt46E7HENvOaTlXh3zbCAzxGctwo4GW7nzQMwiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="A/LuapmI";
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA86F606A32C
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 00:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA86F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A/LuapmI
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b600fae14dso5383228b3a.2
        for <linux-omap@vger.kernel.org>; Wed, 02 Dec 2026 16:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796256483; x=1796861283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RNsELIjYrV98/8swDu+qMtmmARC6uZxsquVbrVdbgwY=;
        b=A/LuapmIiW+xujxCm9hSuw7bE9LJaecmf1/z2oZwbBvxSLjDyYSKTdde5TbzaWAOvZ
         5r9/sDh5tKUtlBI4eBqx7+xzagg+Iu8SpQzlmBeyvkth4ZCGfOAHxt8qcDdDCEOJeX5U
         SveucrnBMaZf8ZndDl/4iaS/C6HeSUOO3xcwx3cAJExRdnfsIsBVQoyM4yfrEI0Wb2v7
         HPDgxYXSF55h4AD7Oyrnq6aSZgYbnlNEVvHCeEcZ5esBCMioAGeVQn/25K7uOFn6hcl2
         gejkKElkspyEd9PNkVLU0FiX62YDtdzQndrQkCZuMg6qVxvLw7KTORlfcpIVAv7oYQ6S
         9dwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256483; x=1796861283;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNsELIjYrV98/8swDu+qMtmmARC6uZxsquVbrVdbgwY=;
        b=krRQ5AQtQ5WymxLbvpBrD9zQbuLRGXKUyv/hqq8D2SZP6czhWgIbD+udbyRHOTJjCT
         frf8yA10dwnKj41pAPE4xea/j8wT7y+m0MV1GaUUkB+gK/KGvqfLDjPZp77rCkg87tWK
         x4NhjpL43+A0RmbyGFpS0HOiMdNbuc2zpvBsDG81UU5pfWx6d3hJhEc8YQPRrJGGl5l/
         pG6PDwfn9uLNDrrk9Yi7SyhKr5B9HFFxAMleqWTltD3FXAxs7ZQnsnSD3yEcaWDhGynH
         1iFDVe/ZkFqVnnVtColV16Jp6cpcNgXmP2AH6zfWLVkB7XvqcEdrmhwm4vIpAWlZOJtW
         +LLQ==
X-Forwarded-Encrypted: i=1; AL+hErGgSxohqsAN07oDSYO6gFH4eeJJP4+JvXRs20yKzVPNuSXhSTtKXgHO5HNiQHE36lRlbmEMQiTUQ7Np@vger.kernel.org
X-Gm-Message-State: APuU4Z8B1xGL8OgHPBR/givNzdDReLJK/LdLdzQpclD0dQ1X+ORQs88r
	VDDDY4KEZ1XEBU6NOvDEkXpmlxZNcAm8VhIAb1dHqlu9MDAePOyrVx3JUbo3MtJEh40=
X-Gm-Gg: AZFdTZeATU3FOK9Gu0TDylsXzHUFQ9keiZYvBtT5U3b/VGpR4DADlVO0m5yEEs98vJz
	QWgSmvdI+vIaF9C17sTiGwMzxpdzIqVgSLG8ajOV/g37aNbDxVK/QcxKKs7y/n1kkxF/sudN+Uv
	+HNuS38BtF840JssD1icP6aNKjJYFIf+kw/xzphsfhncluaSDDz4Dny+IVclBza70ms2Lp1hhyk
	FU1ZBzN6Iqj9MoWyldDsorzfHlqlq0foLeuC+SAAoutKvhwPbwhbLJ2NInvykgaMAD/cJXZ8A42
	zpz9imIyCDYtWoOQlWy3lqpjhNhqkX2KTO4HuPhfK+FlZ1N6BhKyP+cfZ/nM/iVQpDCM5D1y6wW
	9vV7gs/8C164d9NOWFV5ME0f1KaK6h5Q6vJzEXRYXmMGyPxLyAo8xIpoyoJjj9M9rsuL0HZGQru
	cUKYMK79dlR0ywgyw9lkX/IWaxdw1n0v7J8C9J/yIj/d4aQ/WseDQq8Q2+ArX1Bw6ZPA7+MC67M
	gNCHH/qG5m9ZjrDjey7Qjp7/kzrI8xCiGSbSHRdfmesDXIsZydzc/JS+5zcSx+zy1HU0gceGpMh
	5o9aJV5eOfanO5XjSk7XuPCtyQ==
X-Received: by 2002:a05:6a00:14cc:b0:8a0:681a:8f4a with SMTP id d2e1a72fcca58-8c87d8070b0mr40151727b3a.56.1796256482924;
        Wed, 02 Dec 2026 16:08:02 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8c872e45756sm22816059b3a.27.2026.12.02.16.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:08:02 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>, 
 Russell King <linux@armlinux.org.uk>, 
 Kevin Hilman <khilman@deeprootsystems.com>, 
 "G, Manjunath Kondaiah" <manjugk@ti.com>, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261126101947.28547-2-fourier.thomas@gmail.com>
References: <20261126101947.28547-2-fourier.thomas@gmail.com>
Subject: Re: [PATCH] ARM: omap1: Fix request_irq() leak
Message-Id: <179625648195.815688.11970076953705188740.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:08:01 -0800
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


On Thu, 26 Nov 2026 11:19:44 +0100, Thomas Fourier wrote:
> omap_system_dma_probe() requests one IRQ per channel with request_irq().
> If an error occurs afterwards, probe returns without freeing the
> requested IRQs. As dma_chan is allocated with devm_kcalloc, it is freed
> if probe() fails. If one of the allocated IRQ is called, it dereferences
> dma_chan causing a use after free.
> 
> Use devm_request_irq() to make cleanup automatic.
> 
> [...]

Applied, thanks!

[1/1] ARM: omap1: Fix request_irq() leak
      commit: 7c518e39a057d558f2525b34592445e43ccb711d

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

