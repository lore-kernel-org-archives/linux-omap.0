Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256486;
	b=LcEYfgS5D+7CPRc7xnYhuPPSk+Mlm/ogct1ZPg9TaLExNzY0Snec37jqK1Q8lM2w0jL0
	 BJujGcXKB/2XDyaQXt7wNSy9UThNuWnUKmxMrjTcIahecV+qMfuAhfQhmp5Sse6pAv+sN
	 +XA0ejuuYk16FbGWbyvKa778xAfLVQv11rN9xuPcfQoF4e2WVbCEuRmsATjyicpMHtTLJ
	 cJZpzD0u8LSrYlBdH13PauJ48NI7SUt2kPl5fGwsphYcllFZtuczWLhXCgmGTm/ZHrnxO
	 QNvD8uP2Lv3zK0p8ZRIm8e/lcKPo0gDYpE6Z+Paas2MeEf3kM5WN/akiUdfXhgq5iZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=BIC6bqSvoNOJwCfPLJrTF0ZrwyMWgRjYTTPmmNGQvQ8=;
	b=Udb3TzUHiQXge1Av1DAh42pNBVp0zVni8XX8cffTAi47i4LzV6y9sF/T2ZA2emWYXJ3P
	 fv+KKNZK8M6FyADu/OGy4UgFa2VEGtlJAbUv8NAD4QjiGnUydHkRI2CgxXdRfvsgAL0Co
	 WomU/voEP7eoTWjYkzF+nr7HLAkS5+pZ98aCL+vm7CrF4XOQUoTRrM7GU/QkMHPEFir4t
	 AI9Nb83wDX1/VCFN16c4jnbuihPsLckLNpmPvlYMzWFeQl0IJQHuxXVOP1kw4H6VI8Kcc
	 J1h3zWQ1bGtcR/6xZx9KLVK262A7/jxveWxanWgQb8qlLmHMmHYV97g35bZp6uAweNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kw56YNAa;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051EF606A685
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 00:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 051EF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kw56YNAa
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so3566653a12.2
        for <linux-omap@vger.kernel.org>; Wed, 02 Dec 2026 16:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796256485; x=1796861285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BIC6bqSvoNOJwCfPLJrTF0ZrwyMWgRjYTTPmmNGQvQ8=;
        b=kw56YNAatVLbuSiUvKq8zV6z2XLOB4/xTO3yc0d3mlLoyDbNLOEVtxZFgJi/mxqlLa
         zh28muUh+SmPI+wETZOSC6p1BG0G8U6PJH85aLXCDj9Vu4gKokTAOHNqxlGdxgerf8Yi
         0swbJB9H498/Kh9pZrVVLWE0IvKC8HkcCNd7sPLBYLtRReo0LeNP4BY4TiR2ITPYqkF6
         1tWQuII9Gy5t1BR43t032MIUC6G829MT8gdopPvGuwRmGmUcsmO+eAv6wHF5IhnX84C6
         qwMDijtt03wNgKRETXRA4SnI9R55PPhjnkegnshLTri6nk2ubSI6CsAUg4zTcCKiVWl5
         4uqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256485; x=1796861285;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIC6bqSvoNOJwCfPLJrTF0ZrwyMWgRjYTTPmmNGQvQ8=;
        b=rZkP/pKcRSgX/5gQLzp1Z/iyBDQgYZSYIxENGc13GTpqs1lgYzD6t3BOchSw8rp0gp
         fo9IqcE9Z86oDe341zrcJy9fdAYxebJinwiGJoFuCYOAVAx/553HF6omvGu60yQnoaqI
         2FvcIVQ70JZcofDnpBF8tEiRF+PrAn1Isp2xehuxeSvY+0Uw1KB2hT9jnWpP3RJWj6eU
         AkHvsUAMg80kMZHXMzhAJCeJ35cJNgBLkZ3UEZLf7aCP05ZpilXYAQRRf7WPbRCdhUkS
         W8VRaz+IoaZGNOMmOy6nI3/l6oMjz0owhLU5jBdIManMlRrvI46hryDiJwzu6jVus2z0
         nJuQ==
X-Forwarded-Encrypted: i=1; AL+hErEDt7NKjtWiF4p7MWenFq3poGwigiyXOoWpVVdMJ363qzQTb30Y3EaqBhiHgHy6R2RM8cXeiC+bZL2K@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZUYIm0G58i15pKUyUckd6irLTodQVBXPKrZqFQHZru9WqIt6X
	8ACq7dLmgA6gUFxX09nLzEJuuhQgSJBHS2HbypFefmd1mKbnAyqVFgNINp1CCRNvx70=
X-Gm-Gg: AZFdTZenN6bYXtJQFhEbULxXyXudm1EUH9oxk3X6GJRg+Q27s78np9z/zd7iWDjbQUs
	RGGsV+NkNZLq+LUeNjV0NqXjrZhRoOeiq5bnGMTo8uN7CWLg7fUzR8NC0z6pyOWCb1LhaJAf0Lt
	RP+vD+OMkJbO7gWWhcOgxiW8iET/yI+4hnOrIKiUmA/oZo6xdfVYLAba2iZlrw0s0KHom26V3q3
	bEtrN3wnU+ySxdUQmkvgk8fitKSz17OX0o5hUUVJNZvhU0jYrrH7znrqFf7x2IT7suXApnzuhl3
	d6FIcevrRLDer+LB+HUS8x+yPSZvZCViIpN37I6ng4JReUIlqn/LOLq/7on3eNCvYZ/9WvTP4CU
	DLrhG0gqiq4fHxbHubht4J2q3ly2EyDDAiCVcddiqKRxp34hfr7np4O2KfI63BJmlps/BtoFEDj
	7n2XIse5DonyoPVZLzb3tDHafTNDekwZJ4mU8bjjfZbTD9FOU4io0LoiTe3SqT4m6nNOfiEtTmJ
	6gRVHqMRsWcL166axFColt4rqd0rKCzmYK7U9MJd+ZxeqgGM+9guZEGVHfEkugFhtnFWusxOAH5
	tzHgFhVtSkPl2r80pGU8S510Tw==
X-Received: by 2002:a17:90b:2f8f:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b41c98a389mr37799707a91.12.1796256485191;
        Wed, 02 Dec 2026 16:08:05 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b44b73b2b3sm32384763a91.2.2026.12.02.16.08.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:08:04 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: aaro.koskinen@iki.fi, Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: andreas@kemnade.info, rogerq@kernel.org, tony@atomide.com, 
 linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261112071651.154465-1-zhujun2@cmss.chinamobile.com>
References: <20261112071651.154465-1-zhujun2@cmss.chinamobile.com>
Subject: Re: [PATCH] bus: ti-sysc: Put the OCP node after checking
 compatibility
Message-Id: <179625648414.815688.2678028855003127672.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:08:04 -0800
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


On Thu, 12 Nov 2026 15:16:51 +0800, Zhu Jun wrote:
> sysc_init_static_data() looks up the /ocp node to warn about an old
> device tree, but does not release the lookup reference. The node is
> not retained in the driver state.
> 
> Put the node after the compatibility check.
> 
> 
> [...]

Applied, thanks!

[1/1] bus: ti-sysc: Put the OCP node after checking compatibility
      commit: 05a26935e38d2d99ea228d3542bec793d2a106cc

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

