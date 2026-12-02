Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209400;
	b=atvvQZZxYAdnuIqpL2Ra/FyA5RjILk/dMOdWyWPpsNthq+k0JuhVllbm5YJyTfCJX2vA
	 a+TMFMWICf7Rn3cfevFJ2vKjJBr8MY+2YAWlldyksBJC4G1IQHYKawHml2Acn9E38eN3+
	 3r9jjd+YUlYoCgCDHFOGX/Z0+kffng2l8Loh1HNujPVqckUrnFgn/Y319Bv9sXZEnLDnG
	 wUnhMNndFTRs8AcgjWJAFhf/xTXSo9Hzn8lXvvCk/XOqEe4Kh2S6V4Kzobs7I/iRXaBs1
	 kUNwW4uMkaMpd4ktVvN4TNVjcqh5tBq3v8EwtTuwx1zLs+feMe/VmcSy5Qldv3SOyWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0LC/j2lGOGRmTmckAu4Trd/cFPBtOtT6tP8+W/allS8=;
	b=qOzh24tgKWfaSxIlO22yK/W4hFXYnWfD2jJxlUqcHXDRKBchLna9Ctrk0d5pklE9dgFU
	 aXVL0DRR/lGsqW6Oe7BQMgSbLT3ds3Z6PMJiN/hzwlt9tpWaEPF4yIS35CdXpKN4kCReG
	 YtOq67Sse+7trxg31/wjUVwOzPAN9RD33ZWZ7ssanj4LvSFYelPUgyhl7dHoOwhdSu9Y5
	 jvysBo/YlxoV7X5aJ41Mk2a6jMPjOV/cOal12mRH1uNf8/8qDaKm7W4zE/f8WK7cQclTE
	 /UuCTZAfOhsieMev57ZVU9b72SbnJSrdpMIa+MAMjCKClDgtRHTJmW8hB2VvjrvaGIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YL2enJrw;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2929A606A695
	for <linux-omap@vger.kernel.org>; Wed,  2 Dec 2026 11:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2929A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YL2enJrw
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so134966385e9.0
        for <linux-omap@vger.kernel.org>; Wed, 02 Dec 2026 03:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209398; x=1796814198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0LC/j2lGOGRmTmckAu4Trd/cFPBtOtT6tP8+W/allS8=;
        b=YL2enJrw3M3Jq3CTQhBs7bmZamt8c8L9m7qNKFLnVMG/r9ALxB0ZMWF/PwFzZwdTB8
         pynigAWm5EmvnwlWHu7+IgWUrsqO6X3kgaDuDR3ml9w4U2g8Y6ZXGtdr1pUpkfgjRhFc
         nfJFqrcC7s7xvNnwLFCAuej0/jdD/Mo4n0UqhnXOjpQTOCyJKFqqjqs8jYHBAq0OoJtj
         7PUQ92zqqTRhC+0iYP6t/e+RmU7ZZguvczKJ065Hvd1i1OsFMppoa1hd5be/9HjAa9cR
         h+7Y+odv+49i0Mx2VMer9GkX2LBdh4E8NjRj/vwOXbepVU0M7SSvajzhsqNXS5xdIrX0
         z7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209398; x=1796814198;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0LC/j2lGOGRmTmckAu4Trd/cFPBtOtT6tP8+W/allS8=;
        b=mj9CKSVmYAYBxt9CETX36RXpOeUx9jSEDxG2NlYJ3FeZ1rBCy6cn49RZFIR/neDFKl
         Ih62IUhD8BGFJZz7Gc170GU8/68/9TPsiiEoZDKOn+5Fb/o4UYN6BfdMGiPPxwESel/U
         iBP2SXr/HCYivtX1AYNs5IYbbdeEw+d4XXfy1tWabmIonNQhXIA9GpXUEhfe0TEQgiAa
         z4IsIp9dQGYIlAVc6FPHQNmukJw5/ZVdhcyBukb01XkD60hWks84pltfGgqhe0YIaEAb
         SSyPTe06YvxGHjuTyOcZLl+aIHhRX71laILJvuHp5XLJcEoQMgkQgwt+27fDk5K0fqUg
         Weyg==
X-Forwarded-Encrypted: i=1; AL+hErGRfQ/Yw2qDXSpAImQQj85r+foL9+wnUPCKN5KUV5wsCzz8xAkbMlXvPyYDd9TdAbnjxvEGyfKQnxuG@vger.kernel.org
X-Gm-Message-State: APuU4Z9Zq/GVZ7rjtLc+OdgAtxYlW0n4MsP443jd3M406oG/oUIy4l6u
	pmzgmRXBnPEggZrLya9kLJiqGE1UTknpPR0zZsAkMDzq6Xuyd33mMDm5p3Lbj5RBgq4=
X-Gm-Gg: AZFdTZdsOvBHxV6wiXj7mGbXiuD5xx76txgmIaXP6roIowzg+GLGcG3PWSifhQR8+48
	4090DoBRtF7pAdzQ18pzRia9e6bnDfeR/jufj1/fmH7ujfoNm9sctismfiy8WXu0PQ09QVFxl9K
	R4yLktFMeWFHaYD+kNXnCuTYATrkYxAayGPOpcCQ5B8dY95ycvf/WFXkhr5qmW1N37pbpxVrmHD
	uf0kDjljnYOBg5RNI79l+aVqCkeOfrJRiXPn5+Rm+X2Vsd6ObypQMXMu3iVrSe6srtFcg0NEh3H
	MQXn5pdwazFQYZ4b2q8rDfYieCdH/4QJLmscxp/y4xEcyZjL86sZWwiLLcceZcI96heXBCfvV9Q
	N0omyzsjvNPRhCPA/SU98p76gPXr0dOgCUdmpAXEVeeGJbt7cozcQMv7hZsHv8tmYZT6yMUAI3N
	7hxMmZAMT4q+6279Mv4EkILQw5TIwAe5p7o/2yoIMIOwDerYRA5s0WqN3Msuw83/2/sGUyVa3IL
	YmNp133v9Uclw7hSW9JpGdNtq9vBHJwnDkHVQPG24lQzn5G0hQcw1xqj7JJZ8953Dnu+zCr13cX
	LS73HHZcJSqRtMZrAqJ0g6ToDsZF5KoH941aXmt+684kMaMRNt1quDf9AGwNbNXWccBl2YaTZdy
	6zPEzpw==
X-Received: by 2002:a05:600c:e549:10b0:4bb:a60a:fc8 with SMTP id 5b1f17b1804b1-4bba60a11d2mr303884845e9.35.1796209397736;
        Wed, 02 Dec 2026 03:03:17 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:ee3:3401:1397:4c5f:e4a1:9cb6? ([2a0a:ef40:ee3:3401:1397:4c5f:e4a1:9cb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm774948435e9.1.2026.12.02.03.03.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:03:17 -0800 (PST)
Message-ID: <662dd13c-1e75-4b2a-b80d-bb112560078f@linaro.org>
Date: Wed, 2 Dec 2026 11:03:16 +0000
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
Subject: Re: [PATCH v3 8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
To: "Kevin Hilman (TI)" <khilman@baylibre.com>,
 Ettore Chimenti <ettore.chimenti@linaro.org>
Cc: Andreas Kemnade <andreas@kemnade.info>,
 Christopher Obbard <chris.obbard@oss.qualcomm.com>,
 Roger Quadros <rogerq@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 linux-omap@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
 <20261102-patch-ektor5-dm8168-dts-v3-8-9bd6d1d128f2@linaro.org>
 <20261201171619.4193809.khilman-81486b70ebc0@baylibre.com>
Content-Language: en-GB
From: Andrew Goodbody <andrew.goodbody@linaro.org>
In-Reply-To: <20261201171619.4193809.khilman-81486b70ebc0@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/12/2026 01:16, Kevin Hilman (TI) wrote:
> Ettore Chimenti <ettore.chimenti@linaro.org> writes:
> 
>> From: Andrew Goodbody <andrew.goodbody@linaro.org>
>>
>> The SD card lines use external pullups and so the internal pullups need
>> to be disabled so that they do not cause contention on the lines.
>> This bug was revealed by correcting the effective bit mask of
>> the pinctrl device. Use the correct macro for DM8168.
>>
>> Also fix typo in comment SD_DAT2->SD_DAT3.
>>
>> Fixes: 86800ffe84055 ("ARM: dts: omap: dm816x: Correct pinctrl register")
> 
> This commit id doesn't exist upstream; it was probably from a local
> tree. The commit with this title is:
> 
>    158ecce9c32a ("ARM: dts: omap: dm816x: Correct pinctrl register")
> 
> which was merged for v7.1. I've applied the series with the Fixes: tag
> updated to point there. Could you confirm that's the commit you meant?
> 
> Kevin

Yes, that is correct. My apologies, I must have taken the the hash from 
my working tree.

Andrew
