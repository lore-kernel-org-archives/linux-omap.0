Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225962;
	b=tgvcJyfiaG2EFU8MbGX7AE16jsu9RSjoHHux1X7yoNzeBcwjUb/WculUrbEVK8dBWJ73
	 XpRebsPPdwGyy4FTRdTh3VNVYsENOBHw0nL5HOIUk4JUQgY4CC8/nakdqv7eWDBajqQ77
	 A7ECwheFiJq316R/Zn9Qc6v2pwIKUzbR3a/otb27/5ciPIvhsK2UPUgaKm7IXV9xr3RVY
	 Qzm5izKit8r2Tt+JYJcprDYA38RtwkHUDoHpYgUB3XfexvPoNoC1UX6ftykENxJSt706O
	 Mnjw5PzhxEqcy9k/EFGkbCeGoMIKfDbJIIgUT37koVRql5QBFHCVxVEwo9owdRptT6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=VejugpyDqxrzxPXA7gwWHlsvaeD3f2j6gtnT0B4JSAI=;
	b=DDXQ1EvFRnhhez1yR6GBTtRq8Qqa8nGNJLZWyjX8vqvm5BelUQrns2DKLjFioR3CcME0
	 9PyO0wNIVqavZtMkeOE8k9oPPjb4/GktPyQZEAoF3vc2ThDextoaTNSGXsqsLfAarOQgX
	 mRj8LkJJIDkPpmDizWAx8eQ7ZlXykbODJAZt9+3AeOoYP47IXZRVTDYRGDMrDc//uwobp
	 OAEe1vZ5aH8EYURDxm+6RmH5T0PXDiZGzV8ilFg6gDKDCK5gmbVR2JSby4mQYS8t7U/ls
	 lB5jBI4sVxawPyUUm7l1OvXqgWFL8vDN9+z9lKwnBZ79nDMWc575t2c1FJ104+8gMoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="pdfOac/M";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4D6606A322
	for <linux-omap@vger.kernel.org>; Wed,  2 Dec 2026 15:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB4D6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pdfOac/M
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2680469b3a.3
        for <linux-omap@vger.kernel.org>; Wed, 02 Dec 2026 07:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796225961; x=1796830761; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VejugpyDqxrzxPXA7gwWHlsvaeD3f2j6gtnT0B4JSAI=;
        b=pdfOac/MOjA9hCO/Uqx7gRZq02/IB9jJXCqFKv1dmzU2Mum3fbN9g7Ia3ntFzpDe0k
         CYgJFSax6j89NX/2h6mm+0kNrQFPNyhw1M9cIPJkbJMdTFa9Dm+GI3Qe6vL4r7QZc8le
         rXoIO+w/3Q7jHTszjblMljZYst54Gd8iAid1ShO1+NjCLVI2rkLmDdUx5y4aGuZX9Ofm
         PMjBC/wfp8pVA9GQNHpdGNLPvSeAYNiGOhH/pah6wKBzNMA87YYVjWIe5adhKXfUInAe
         Y7QUVo1I2nhV46MBb9TaA+SL/Vgwr2i42zfi7Nh5HIzSEgV6Mh1mo84MUUV5XNInhAs4
         kieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225961; x=1796830761;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VejugpyDqxrzxPXA7gwWHlsvaeD3f2j6gtnT0B4JSAI=;
        b=XAnVgwtKnBE5eM9oFhW6jMDE7qsPAE3VLO6YWLM5vGklFtuRJN+NTstF0ttR+9qrGk
         NJ9mNQquLDx1bo95Vnj2SlpNQdNmTP8YV4gO3V5hj8UH3pdz5l6b/KmjcRqP22AxFQ2j
         YirQZVKJWfDUc3EPOSlrIEi6dQpDzEFwLocz+Zbq2/3V+Pxl392sAodIu9bQEEUsmNB4
         OkmSeDWTI7vCUvnkct+fyU+NMSSfsg0VrXtifsia7BqwLcJgZk8HPI0Zk0fMjeKAK41x
         9QRRiuzlbHlcg2IdCbBr27KLFbUyF5gMzw38//VWiL9uDPIm2lG0NZU1BlYCtOlcMLy/
         mOnw==
X-Forwarded-Encrypted: i=1; AL+hErF+jYbdFT8rjyFRWQqzLbo1lIDO4Su9CDMWqvsv9QOcvver8euip6ongDOP8HzKwSOABoApC4EcIUwj@vger.kernel.org
X-Gm-Message-State: APuU4Z+Wiq27L0k4fTZkx/ERSEMd1L4URAaGjY4OJ0ebp8D2MehoJShO
	BDUDSPxTxPVJ3DqlrV639/5nAN4/myqrIgqJDWIOZULMw5+mEMf7y1AhBNLvYLgk1A5eK8t+LXt
	dJ0Au
X-Gm-Gg: AZFdTZdmbtgS8et5KqvK8PMwAVOMejXly6I5WZAVfI6cSpwkZUgBLwOmiokfIbGtcEl
	2nMcoZ+l+GG1ohsp3W94QMpjWMRV/3k07PljLDVDCa1blfc/Il5bNhlZvx55d3GfBEJy0MAKlW5
	eAj5PK5ocmqCrOMRHVmHAzFNiLWwcn/q2aSkC3gnIxxBtmC3FmyU7Jo0KfceNz4WXKVqmM9urOB
	KWLSB9XSPeeDx5byDiPV/DjjdgvvSX4HBPGJP8LvIPg/iaLu6f4rlT3rCzXpxW0R/xAxsP+3hqE
	m68YiW2L+BOULWYY2DE4/ZsIPKEdIUbLi82EO/YihKY+fnxSU4Cl+8eH7Me3KzWEJW48LsJ3fxW
	oPQpVy9/61SV+Y2U44zGdDBAT1rd8fdB/oGthDUvxWdM+VY6iMOi9TTLDPvOp0t6GqmJxQZnXzB
	f16ZF6kXkXudSfpCy6k+iuauW6S3gx9yLjscbErfFVwul63s1d5uBjY3zrh/VeBdbj1BGpf7ZDx
	mexRKOivBkJLatg5hjhsiUzz0Rt2K3f75Po2SZux3HJNKY7UWYk18GNh49NuSpJSvThvTsDrmTx
	cT3jG+2Eg146uaJZ5RjRppENHes=
X-Received: by 2002:a05:6a20:244f:b0:3e0:c102:33d8 with SMTP id adf61e73a8af0-4014c253b58mr46364770637.56.1796225961088;
        Wed, 02 Dec 2026 07:39:21 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8c87343fe6csm22501802b3a.37.2026.12.02.07.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:39:20 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andrew Goodbody <andrew.goodbody@linaro.org>, Ettore Chimenti
 <ettore.chimenti@linaro.org>
Cc: Andreas Kemnade <andreas@kemnade.info>, Christopher Obbard
 <chris.obbard@oss.qualcomm.com>, Roger Quadros <rogerq@kernel.org>, Aaro
 Koskinen <aaro.koskinen@iki.fi>, linux-omap@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
In-Reply-To: <662dd13c-1e75-4b2a-b80d-bb112560078f@linaro.org>
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
 <20261102-patch-ektor5-dm8168-dts-v3-8-9bd6d1d128f2@linaro.org>
 <20261201171619.4193809.khilman-81486b70ebc0@baylibre.com>
 <662dd13c-1e75-4b2a-b80d-bb112560078f@linaro.org>
Date: Wed, 02 Dec 2026 07:39:19 -0800
Message-ID: <7hpkvjofo8.fsf@baylibre.com>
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

Andrew Goodbody <andrew.goodbody@linaro.org> writes:

> On 02/12/2026 01:16, Kevin Hilman (TI) wrote:
>> Ettore Chimenti <ettore.chimenti@linaro.org> writes:
>> 
>>> From: Andrew Goodbody <andrew.goodbody@linaro.org>
>>>
>>> The SD card lines use external pullups and so the internal pullups need
>>> to be disabled so that they do not cause contention on the lines.
>>> This bug was revealed by correcting the effective bit mask of
>>> the pinctrl device. Use the correct macro for DM8168.
>>>
>>> Also fix typo in comment SD_DAT2->SD_DAT3.
>>>
>>> Fixes: 86800ffe84055 ("ARM: dts: omap: dm816x: Correct pinctrl register")
>> 
>> This commit id doesn't exist upstream; it was probably from a local
>> tree. The commit with this title is:
>> 
>>    158ecce9c32a ("ARM: dts: omap: dm816x: Correct pinctrl register")
>> 
>> which was merged for v7.1. I've applied the series with the Fixes: tag
>> updated to point there. Could you confirm that's the commit you meant?
>> 
>> Kevin
>
> Yes, that is correct. My apologies, I must have taken the the hash from 
> my working tree.

Thanks for confirming.  This series now queued up with that minor fixup.

Kevin

