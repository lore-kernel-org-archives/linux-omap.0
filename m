Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164439;
	b=mVskEOvowDPqS/wnnab9s9wMshZw3/0TP+D+unewFOBiJ7F2gfJYCQ/r9dwUuaTZC0+L
	 MA9HPDYbhdJ4riEZQxSsgl0GTLTy99shehBScTozOUT2VRVUdo6/S4y3X6CJ9feZ/35PR
	 qOdH2uZsU6GKuh3rS3u5pFTjh42gZ4IiLo76+UoLiYRIQRWDlUaclyCYPX8430KVnvak6
	 f3QyClMmu7TPGBA+NacY7MFCw24yBHsGKIJDQxfAHdRsj3dd8NAMkKAX3vCCO+6WfBm/i
	 NEfw3rITYOehzUS9pApoNxQa+zgZj3RT6H/zCeox+tVB+g0PVooHm09ppd3x133uQtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164439;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=FqmEN0VZlMMf4QrdGrgfGYnIomg6lfH9KR9BopXN9sE=;
	b=1b4/w8PCYUlIMXE/fs1Rtv9FubmDDSar0mFLU4SOAYhPZmKTyRrLxDGp+eG2gxv/GT3m
	 UTI1oLW2bsLtT+Pe2DlnirWLa67PmIpuFLeH3Q8lHK1iVQi309S4k3qw6lxtL6HReaf1s
	 mDk8kfMtgA7qg/J5I7vhKuWW28BLPgtFxIUyutQn8UfbxI3DrAJBN56MfaARXxzfz5fCS
	 oXu8CyLZGADxKWk8hZYybMJq4cELfK3ULBIelmnOiUwu3qfdUfnZyLnFTggHZGixzm+BP
	 2VJejDBS83QWvryFo6i5G4IOa1Ut9bUc+30OD61TIwM1Sbl2wNd/hfDhgRiyLQ1A0hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215AE606A323
	for <linux-omap@vger.kernel.org>; Tue,  1 Dec 2026 22:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215AE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f11330e550so27128425ad.0
        for <linux-omap@vger.kernel.org>; Tue, 01 Dec 2026 14:33:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164438; x=1796769238;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FqmEN0VZlMMf4QrdGrgfGYnIomg6lfH9KR9BopXN9sE=;
        b=xWxXU+DBPsz/J4ybQosvIQQaWYw1l0TxiGYd+hZGuash+d3ehiAG6Gz9tyMahqsgeG
         i/zeOKxzEad8qoBCl4z7Y/MHTA88FmlzLVo2MVcHFTJF2gjQNqc85T5GkEyPwsAMTJ9/
         L533jBHKpSgQN9QyXOvhiLiYEiVvi1wx5RoFhG2+keT4DA4JASFI3xHuJp9+QXYoR/ts
         obiHOIlV6BKIvkjYZZuEP3DadF1sYv7qbXH+5KwIyKZ67amEWgBhZOBeunaKIHSeCosy
         mKAI5kpjmJrKaHCLzU/oqusSbYAet4PYi/bEV6uLLP/HrmlZKmLi07oI68o93ImpY1qJ
         uTQg==
X-Forwarded-Encrypted: i=1; AL+hErFWqGreY6/5T3w93KXKhg51nI5I3/GirxZzQ2d1EyotO0y2USU5nUzVHgU8KldEGzdoUhRXlo3B9i3t@vger.kernel.org
X-Gm-Message-State: APuU4Z/DEO/hn6G+7FozK8tKXN1kKZMUffd7GLX0HFyAHg56I+ltQ4WW
	klPuiH2Qq5Z45DPOwp0LDGjt6fxgmvX4C2Z3zDnf0BY4u3z9xjdyRntMsTznU3aU
X-Gm-Gg: AZFdTZfzx/KdaPHP0lYoV/biMrmQREUfOsu0XFDtKkJdHb39+oEylW0X6dgpNti2un8
	HDU+dh417xZDE8y77syvrKoVS34DqwesZqZaJQv42o72W+SuJjzENqaRSXvDIvN5oXdau9cCA7b
	fsVuLAg8J0u03C3Sbtf2t8NAazGY4wqqY5IMoNgrcowBGU5jd7J/UrFDpBc7adP4vVaTiXjy3rq
	K+STvlSjVsjIkw103YqJOWnUo/hiY3JJrsyos12jbz4vssQjbl7cDo6dXqZDflbaoaFgkaM3d+t
	t13fa3nlRyN8THsTWTkBcJZS51nMzj9e2r7Y+ahq97epogTm0k3pmqBOtHWt1UgDkR5dRd7M/zJ
	KwUiZ2Hgy+GTB4Pp82ATTGXKFLmbMUv+kkTIqOksnMglLBLaNkHpUleOrETVponRXlhUVO35C2R
	9akQdGXro2tjCeEJoVKkKnqRLht0+JJ7NDMsiHH8vtdP9i/+ir1LbjEEXcc7eBMqtDdU8yz4d0o
	gnwEpL/HV334JteBbEFOchZWS/b+UlQ7g+O4rKPrJkcYVSH1jsq48eq3NIEImVtk+laFNbh0PFQ
	W3KY5XBbPIgGd8aWlKgBtHC543M8LcH59maxJs+IkqshWNtFOZ0h+W7Ltt6rfqGBM57bmfH7Rox
	Ed6gHlNJB3ehgchVgrHN90o6gipBahs+NqXRxFq9PetQ=
X-Received: by 2002:a17:903:1746:b0:2ef:f074:c90 with SMTP id d9443c01a7336-2f03f1c24ebmr397911985ad.44.1796164438287;
        Tue, 01 Dec 2026 14:33:58 -0800 (PST)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com. [74.125.82.171])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f15beedb08sm23658885ad.51.2026.12.01.14.33.57
        for <linux-omap@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 14:33:57 -0800 (PST)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3866a784546so17207635eec.0
        for <linux-omap@vger.kernel.org>; Tue, 01 Dec 2026 14:33:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH/Wz+0Y2myB6KD5MWtRNYAXyo7IsvpmiQu60eMZZoF/TR9fSQELSN1AaDXVme7wrpLfwNWzLGmNZwc@vger.kernel.org
X-Received: by 2002:a05:7300:ce11:b0:385:4608:5679 with SMTP id
 5a478bee46e88-3857141ad51mr39594745eec.40.1796164436883; Tue, 01 Dec 2026
 14:33:56 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev>
 <20261130-omap-mcbsp-tdm-slot-v3-2-f2ab4752fb03@telaak.dev> <abcd4b07-d108-4c9f-ac63-42a5d2b4a544@bitmer.com>
In-Reply-To: <abcd4b07-d108-4c9f-ac63-42a5d2b4a544@bitmer.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Tue, 1 Dec 2026 17:33:45 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ5X9eMj-BwVW52VQRkCY8-KgfVk+mKF03YHC2AHUdUEaw@mail.gmail.com>
X-Gm-Features: Aa3M54o5M8Vg1TovGF5dR42R-VsSMgQ6IUFQQ6JYjxk5ffmqloACNR1sob8wMI4
Message-ID: <CAPY4CJ5X9eMj-BwVW52VQRkCY8-KgfVk+mKF03YHC2AHUdUEaw@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] ASoC: ti: omap-mcbsp: Implement set_tdm_slot
To: Jarkko Nikula <jarkko.nikula@bitmer.com>
Cc: Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jarkko,

On 12/1/26, Jarkko Nikula wrote:
> I think more cleaner would be to store clk_id in
> omap_mcbsp_dai_set_dai_sysclk() as omap1 is already validated there and
> no need to check these register bits here.

OK, in v4 I will store clk_id and check the fclk rate only for
OMAP_MCBSP_SYSCLK_CLKS_FCLK, which drops the OMAP1 test too.

> Is CLKXM | CLKRM test needed? Those should be set when the mcbsp->fmt
> has SND_SOC_DAIFMT_BP_FP?

set_dai_fmt() sets them, but set_dai_sysclk() with
OMAP_MCBSP_SYSCLK_CLKX_EXT or OMAP_MCBSP_SYSCLK_CLKR_EXT clears CLKXM or
CLKRM again to take the reference clock in on that pin. That direction's
bit clock is then the pin's clock rather than the divided SRG output, so
the slots can't size its frame. With clk_id stored, v4 will check for
those two IDs instead of the bits.

Thanks,
Joseph
