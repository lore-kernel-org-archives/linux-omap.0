Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413153;
	b=aBd/suszzpJp3exL8W9pcm8ae7da16n9hQKKOJ4SBUWwGXLIefsUtk0SCXhnFLIr+XDf
	 mxwNR8mxh/8w6BYSnv7UoVsNrD7nf7glkH7PZ0XJUji48a7snylgL8uvduW5CuAtaiFk1
	 cSLsvr4/dN1wbO+/9vOw+sNK/9V3kQ7SjmH1JUx8tEJXFlogw/w9D/BFcM7xlEsBpxzb1
	 CmQD09vQIuslFqCXDLu8ggmDxF/MrZ16850luU7HQLJ4vvCgR71HXY0sWlgM2kTFSAMca
	 2JEagAcXOxQPgoP/0Yj8yuFkFJTXM9YfR7lZc1+Jtka4W0c9AnYoFEFqL2+h68Uo+TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=7npkZah22f1685h/o0f1dkD7FYtEBiga7MxrdOY+nOU=;
	b=FolowXkE7uKvmMDcsQztxwWe8M1n7ffm1LBubfeqwoEAr/pfOEvXOmXhSCy7Dg0kQvwd
	 oLl8eAZGsrg46PUC/uXunmzpAt95TOriM9T6MBVq749FAfDPMxP+F3gR9xntQDuTr9fuY
	 3ldxsq4xanWxIteqJrfx08FGyHoyQ0W+vcOofZJslo/AOJc6Al/x7V1oWnqiSs30tlETb
	 3pvzgdQpNg6+cAup5KKSZ6/7UCYbcIyEiZITI4BQNWJ2mBuQb3thcTL5XqdteVx4s7TF+
	 lfH+PO84NYnfZ9Gu2UKbjJ28zMpKCccCnnXW/RfMwCcD/bx+IM+/agtPyxO2VnY8sew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PXB+J9t1;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC843606A6A9
	for <linux-omap@vger.kernel.org>; Fri,  4 Dec 2026 19:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC843606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PXB+J9t1
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso826572a91.3
        for <linux-omap@vger.kernel.org>; Fri, 04 Dec 2026 11:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796413152; x=1797017952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7npkZah22f1685h/o0f1dkD7FYtEBiga7MxrdOY+nOU=;
        b=PXB+J9t1xTV1IjLi07f07Q9wEz8/d5uFm0dHzdc4HQxLATPDvYnvDurRQK3l49EfGJ
         a10o3F/zW8KNIWyU4fQ7kv+1o0yuC9x4PlMUo7RMonXWdGTnzZIDyImOqHgXIJ/uSKKh
         SkKAMmxGtfvO9xCgE9q+zzq2hc3NbmlcnG9yIMnX7erD7t41sP9raNLVn54KbQVjUgwl
         Qrdo4I3dTuxJAN/GAMRteykh7yoGb9zFHRYU6SnjogsPIWqCmLSzJ2gIaTo/qumOuaKh
         70ALTOpgEzdX2gngJAXlzo6KeUp4Vt1foYn21NIBkQoGykEpv/PmNblcKE91ZaQeZxUt
         aGig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413152; x=1797017952;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7npkZah22f1685h/o0f1dkD7FYtEBiga7MxrdOY+nOU=;
        b=LrCNVM3Qlm41q17G49VGKsMpx80QqBNabBIJVW2zmauwF8wucRsCzlNHbbXOpsEqjc
         LhmHUa9d6ZqPig7AOR5LaJnJPGXxg1sLlr02jA7sTfRsWKbl7aesNokaqAc2lddaS9AF
         seAcLiXYqhjfBeBxmp3DBjbFJO0mfP0f+5qGRlnNrNwnC8MiMNoSWBo+FB2zkncrJnxq
         x6VwEJJd++Lm1e8GK2SI9lcWDyXrzP/inqXnvaiXrDHZH6imCe0MZGpQ27r8PIcCcJCy
         FEOmUKumA8wsC4SOotFM6Y6GLzuDrxAmlMGxI/SJNGHW7KD2XvJM6hzt0bO8lZixDo3K
         eydg==
X-Forwarded-Encrypted: i=1; AL+hErH0p/Ez15uWuRQTYsF0hDfT4iQL+U2A0WXIY/BYTrXrssBBlD1sKy38TEvK8igaQPRkylUZ/Z5rT5Ql@vger.kernel.org
X-Gm-Message-State: AB4q+uEdSjOVGsCLQ6V92Ma4YO4QV5AJ4FP53diK0cp6TRgleZef/5mE
	Q/Xf2RTXcC56RgLz4SkyWQxbsBBOIsbc3FKqVO15xI1XhUlDJMQyrmXnlEXLvhh8w6izm1UvPev
	oGra9
X-Gm-Gg: AZFdTZeItdMMpqyYbDZT1dm0d6m82jC5to+MiT8iXyir9+eBNvujZ8Q7u23z1IMQHyZ
	fvB+9wuG4Fx9izF/WtHFX2rmUrsKBoCFwBQS2NdUspDXhERzfBMrqBT/dCZtw+M7aMMqVds4AxQ
	Ko1qo8XIE/mEDkRomZUbAmBoCTbOhf0/1xCq1NV4eCx6MuJFQaZcx+EM/pgV2k/IN12l3yVZpS4
	Pbip46ZwuVEDrhZ1m3UkY4WxoMrVAd442v7PWje1NZC7e+k9Y0NXuf+EtATHpN9fVyJIg4dz2dy
	StAxTHowYcHolk+ezhE6pppOeYXYN+/CGlW5bWQZozWoqMLpUnqAPVHZyDJHrkGI276QyatZw8e
	k9Zc5RpFLPJLNYMEP0aZLM4qzWtAJQywQXOaeumHYLxJG8c8t7JymXlAn5nQXNJ4iCA94rwoTAA
	zRMz4Pp/jPn913flWf3nlDxFuDS4HmVBed3d7LmBQTZNZGMgZY2QvvHmG0Yngjg5NUKQEAS6rCa
	u4Y17YMyARL2oPQi5FoU4IsNHCkSLZ8GEVOS7reJcVO33whnEVnXszAH2rGJpIKji6HLCTWK974
	NTVSNqfhpgqqCvBFlAJ43kSpaw==
X-Received: by 2002:a17:90b:520e:b0:3b3:ffa8:6bc5 with SMTP id 98e67ed59e1d1-3b5e064ab95mr2516216a91.60.1796413152053;
        Fri, 04 Dec 2026 11:39:12 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c7d486efsm10860619a91.9.2026.12.04.11.39.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:39:11 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Russell King <linux@armlinux.org.uk>, 
 Pengpeng Hou <hppiscas@163.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-omap@vger.kernel.org
In-Reply-To: <179635159347.74470.16721954824494760766@163.com>
References: <179635159347.74470.16721954824494760766@163.com>
Subject: Re: [PATCH] ARM: OMAP2+: display: use IS_ENABLED(CONFIG_FB_OMAP2)
Message-Id: <179641315124.2481230.2831160320368444690.b4-ty@b4>
Date: Fri, 04 Dec 2026 11:39:11 -0800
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


On Fri, 04 Dec 2026 10:33:13 +0800, Pengpeng Hou wrote:
> OMAP platform setup does not create the display helper devices for a
> modular omapfb driver. The helper registration is built into platform
> code and is needed before the later driver can match.
> 
> Use IS_ENABLED while retaining the checks for a supported, available DSS
> device tree node.
> 
> [...]

Applied, thanks!

[1/1] ARM: OMAP2+: display: use IS_ENABLED(CONFIG_FB_OMAP2)
      commit: 7b5fc58bf4305c7d01cfcf559deeba07614f2696

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

