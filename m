Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256487;
	b=EkXR07AC0RviV9LYUqGTysIxDLl2CX9mxK6vSITI6BHur5kvO6Jx+NVmmafizzDOow+O
	 jfRjWK9oS9qCnoDD7IZA2hA/v7Y/O8ZrhpWMsZ5HZNmXmrqXimzjLp/hitfIqN3EeAqLz
	 th9GjiB5kr/xK9uC22S467KzXRyPsLsE14LQfjcUyDnMdRhlES5srvb69wUG754UZhTwG
	 I1rZpFTZeWDFgDfpkKzyOJ80Rn9NIuQzzSN1wOH6MIZI2+xaKKAvFyZnaiIhzkvFjmsNV
	 v/twASD/qW1p1Rrta3/0oS4wZOf5DKcQSIJyfBAlRriKLiK4FqC4CpYRzP+7pfFafPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=3tBDirwpHaQJNj5+VCjvNrEUoiuvvSv4NNx+ZLJFUnI=;
	b=YN3DK1Z+Ckm6xwIgGnW3MksroXxSkCW8g997X7ERj/IwLRjzwtY9YCfryxot5kjChD4C
	 1NBm0J6Q7fjP34GeqYDIFTa110gA4kaXiZ5xOfaTuMsiMrlft2vdx6/VVEw3HI4qd/IS6
	 /8uzLbyr92pzikPFCdvp6LD6BnjxZ2LUHya7QzcPLHv8j445KUCqjNztySPP7u1CkDz84
	 t1w0n9QnkeExZWXBfJ9f7wNieLyjDRG0LB3E/4mEVeDk8QCgX4/yNs06y59VBLT2O8zOK
	 Ux/1Gky7+0/Z36bVVBWZUnoy/7nvjKHg3kMjhUxWD2crGkpkiTyQoxK6C4Qnst9DjUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eaEkq1Ad;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EC1606A33F
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 00:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EC1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eaEkq1Ad
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f07a960666so107203515ad.1
        for <linux-omap@vger.kernel.org>; Wed, 02 Dec 2026 16:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796256486; x=1796861286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tBDirwpHaQJNj5+VCjvNrEUoiuvvSv4NNx+ZLJFUnI=;
        b=eaEkq1AdQ3JMLthOl7mMxKCPWN9awt5+e9fGkcO1zsVUBsUNVNAzBINx7/BV3B26tN
         mcDoqUQt9UlGuSEet6tpbWSkwwfTqfbOR06mRnMYzHRFYL8EmdhdPL0RN7Jd8ydZCe+v
         7Ay//iuaYL01eTdYgwRF49Ec10uqYITGWXl63kJ/kadIpefZBRjqYTBtP9wIFwmu05Rz
         kQJfN0CD8nhbF1SenwOrEM/vfBBq9E41shaksL0OgvaCIYcNSo01akd0ak6TkpWhislJ
         q9d/gGDfHcx/eOXgezK//Ub6aN7fU2vW0W4T6gbIgETnRI45CVGPQOjRcl+W1LpkgFdZ
         2yxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256486; x=1796861286;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3tBDirwpHaQJNj5+VCjvNrEUoiuvvSv4NNx+ZLJFUnI=;
        b=UMbYf8ERVctkBqcLqy1QW46dQwWTjr/oYJqZLFOfBD5LaQmH/gD9ZgWmCMnNpCrTrc
         jJIkm3MrKkYyMs3m2Y6gfFTQyv9yUtSVErxfOGt4gb5kSNKPEhojBQvRjWnqrNJ9Ju/V
         MDKgSYJunDKJ7U+0LlzG6mALnYXwnFgi7i4XuGYYpUGseXGf+c26YCfr7LNMALU2SvKt
         HZaDZLwPNFZjui74vPzVcSeF+gQi1WkNeFlWRuQO4YCn2husxVifBjkwUAyWFbLxX8Aw
         N9WcqupizRl9l8/ci+cS+bWUhc64MAA537ZhLIQWEJBlW1ob0OLzc9AUWb8MUrs5R881
         kS+g==
X-Forwarded-Encrypted: i=1; AL+hErE/tEi0KBKy0IyPDBoyz6RpYRbKPcnpt9i+nK+gIoAs+l5tkUXP2rZMkx9TeTu3t7fAsstGyMzASUCM@vger.kernel.org
X-Gm-Message-State: APuU4Z+aEsC97d1Uq14LYFb326nBSm2w1oD39oEwrMR2MRdMn3jo6GTQ
	bNRQsYglyQGCyvBuhrXvQUPCfU6bo+TnqGlZGWrFYwTDEFfA3w6C5fkE+5EB4hmQ3oI=
X-Gm-Gg: AZFdTZecDis9uhLYFJP0D9RNhI+l4Hz2MZKjAuG6XfgaiRhxCzXTcuBwTfrwTZOAV7e
	rNSPs54WYAwlS2G+VM7e8arBLH1Kx+RM2x1GOVCxiJZY/PAa5ZfdlAJJ7yKXFc9Z8kzzEkiEEUU
	/VJUiloUWh4mEkxvu3NP6ulJNHTJ6JTEDUjRqQtLmjowdk0CHhHI9EJ6Ei32JSXniocJZSLM+Kc
	0or4IvZwOwZXeWp56/rxw1DEivr8OoVvhVQ/1ftmDPir6Cm1FntZ7T0GYNDXkoyO6fPidvFnUxW
	czRQHilcKWbUS4idEsBY25uKB4JDlLT7H9k8FjXdpki17ChpSG9+XPA95SrI250BBkpfzFxMEhV
	QfutuKX/DWuefQYA0V/goBFPmeOkEoXxg8DWI9WLkvf8IPVrQ14r8/FwNWqjgDQehZ5cNqp5h60
	xjuNKMcbsKsV8N5BhccFCwhb1X5hZqjk5gmSpmWY2mW35JKA212VjUXSIzpX+faQOtatqv1sjot
	fHqacXp48cX70wt4upnSD/tRzrgQ9K1YpTIbA0ll3uuj4vm4pAEXv7p2Adriou3kYHMTet8HbCq
	q/P+vZ4bcBnRNR8nn4q1rrQGTQ==
X-Received: by 2002:a17:902:da83:b0:2ef:e5b9:5841 with SMTP id d9443c01a7336-2f050c1d8cemr449303935ad.35.1796256486254;
        Wed, 02 Dec 2026 16:08:06 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f03ee844acsm215110485ad.2.2026.12.02.16.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:08:05 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Santosh Shilimkar <santosh.shilimkar@ti.com>, 
 Sricharan R <r.sricharan@ti.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 goledhruva@gmail.com, m-chawdhry@ti.com, daniel.baluta@gmail.com, 
 simona.toaca@nxp.com, linux-omap@vger.kernel.org
In-Reply-To: <20261113-ti-l3-noc-v4-0-5084dcf4ffb4@gmail.com>
References: <20261113-ti-l3-noc-v4-0-5084dcf4ffb4@gmail.com>
Subject: Re: [PATCH v4 0/3] dt-bindings: bus: omap-l3: Convert to DT schema
Message-Id: <179625648538.815688.5717637829390443719.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:08:05 -0800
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


On Fri, 13 Nov 2026 00:24:01 +0530, Bhargav Joshi wrote:
> This series converts the TI OMAP L3 binding from text to DT schema.
> 
> The text binding grouped OMAP3 (SMX IP) and OMAP4+ (Arteris NoC IP)
> together. split into two schemas because OMAP3 (SMX) and OMAP4+ (Arteris
> NoC) are different hardware IPs.
> 
> - patch 1 adds a missing unit address to the ABB regulator node in the
>   OMAP36xx devicetree to fix a validation warning.
> - patch 2 converts OMAP3 L3 SMX interconnect.
> - patch 3 converts the OMAP4+ L3 NoC interconnect.
> 
> [...]

Applied, thanks!

[1/3] ARM: dts: omap36xx: Add unit address to ABB regulator node
      commit: 07eccee40ff78350759b809ab2f61116f389398f
[2/3] dt-bindings: bus: ti,omap3-l3-smx: Convert to DT schema
      commit: 0115d68cc6bb8d5e2bbb78b298c874c1a2921c69
[3/3] dt-bindings: bus: ti,omap-l3-noc: Convert to DT schema
      commit: ab8bfe5aeed8130f0e6e3f63d3456622b9e7e1e1

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

