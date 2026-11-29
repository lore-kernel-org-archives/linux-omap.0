Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989542;
	b=hWeYoEqUd+VOfbEX2PWA6HG4Gw1gSK+2UtD95QDxpdJyQxSv4f80GBiWXvWfzHQPCbGI
	 +7PyPb8MwdegEQd7HdoAgRgfK3ASF4ipv2WwzbCa1obZ5BunjLHo3Sr0g7RmvnyN4FQ1R
	 CPeVwP/Hkj9aF2Ay6PrGdt1YyxAgqpp2LUDkEYyfw1iAXFUDNeqYD686Ci2++RQwW1C/p
	 2eRTWPfZQ00l/wqCcFvnv+qgSAtrDSs24pPfSeY2x/FH2UCluYwxVmy85Aq+CXjpZx2bA
	 W0jSjhnipOW9ekFi6el0ur4XHhJWwKF7Pg2oDetG5PolNxao9syfENdEH4U8kU5r3RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989542;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=f7Oi2VU29VEOxVu5vVtP0yO9atW8ypM08g5NucaU90g=;
	b=UTP27I35ziquPV6gkn/gg1A5LXcQZTNRFKj8a6O2eq+AE96hyQ5y0HYhP7i3TLQSvLzB
	 uMWGxY9xYSnufwEmYCfJDGgHAZIDO43zLQ/ANER7e2rIRQrpjmj0EO3izorPYnj/y2HN6
	 CZBJkcn9p92j0wPHMY2kbIBwY/en9fZ6VwzPY/ho9A9TpQLaK8tGKrTme2ei23FeYS1bk
	 R+0Vjfhp1ICWik/1kiqe7mK7U5Gd9vseH8reAjgKRdhsIv+Mm2GZeIel8Nh3NBoH/AWYZ
	 Ysy3Nbmp6+2zeVti3KpLjGbQbNzZ9FW0bClSAMkDTtpBDI3MkJDvmRsAxb/sFX4uV1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BC1606A32D
	for <linux-omap@vger.kernel.org>; Sun, 29 Nov 2026 21:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15BC1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cded697ba49so834635a12.1
        for <linux-omap@vger.kernel.org>; Sun, 29 Nov 2026 13:59:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795989541; x=1796594341;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f7Oi2VU29VEOxVu5vVtP0yO9atW8ypM08g5NucaU90g=;
        b=Wc5dnkUdImBdI6//BnhQGUC+PuBK3ifvV3iU6aO+qcJvw2SO5Ce9BQE1A3M++q1hdd
         PwtmQJQVEDe/0LZ24ai7l9gAI102IxYop5BLZ7NgPNpWASPk9nZKX8YCmSU5TCCCC9mE
         YY8dMRjGcAvRu/6Kel6KyKsFbSuKDJJn1yK6CnWqTR0UA7v+0QWJZmlH928gCx63xNP2
         1S5NFbnNO8PeiwwNiSBmtkzfX1MUhmQSjnA4lEPR1JLyNGIVNPcPMyyN5bvs3RitLFjM
         OfI+G7GhYTApzzry3T7xJe5sIx/uomZqvJ6Z+cl1QjXAbNIUZ13vJnwM78/e53nm0P7T
         b6sQ==
X-Forwarded-Encrypted: i=1; AL+hErEYiK2/qarAq/iTm9qQf6Qo7AxaMvWahyFxg71ipWeXZPRw+u2uJTrM42+Cjwz/8GQd7xmiOCLtCsN3@vger.kernel.org
X-Gm-Message-State: APuU4Z/W0jAt/5nxwjw3yi/zTGQATQHpphptIejN/GUEltO6XrGMo69E
	v0vH0tDXyiXW3PVA3NaiO8mGUrC9hKvGWtB3OttUHTwH/afPzK/VMnwQRjclX13p
X-Gm-Gg: AZFdTZdXjG5YSlexmBx6a9L0aadzhU/MFh1RYfqKjleSzYYgL0NH40wqWkV1IEl80fp
	lHdkfK0t5PJ8RGfXV6mY9cP8ak9n08BZJBSkYL99NCPzg+rdiIS/Xx+XOh4RmSVstesmQ63zWHA
	NVB+G1PYvQxadFSyLZGK+Tj0jvu0yhKSLMYzXAKSe3BKH/i20ySK/8xbb1LSVGDHrbHHywpdRL9
	w5fdeWd75PxEz8GyoYRxAAkO1TdyNgS9cabgECSfopWpiqQXQYbrQ3cWTMnlZ+sYwZpn5Foyhv6
	hSStg7yDWibcjk6+kBqy4o/TWNmFYkJrUjh9cA5bpOJ+WDc88bqJAMrZ/ItnNnsuRvDjOeZeBrF
	A4sGEsF3yCs60rbLr346pk1iwBma5IASLoBtkoH1+ibJGCEh5IeVZcecLRpgWt3qc+aAq50EJd3
	EUdCCyXAuA6SNAnvjxV8vLqNezrm42M6bfLjHCYmG0gzOdOITnlKZRuz5oK+H8rnw8DBDuJcyQK
	1L+O7C7LFXPX6k3pGFCugyW/Kj9SgDq82E8dTFzXrm/sAHOnfzfQKr65d8t62KFlTImG1E9cA4s
	B1J3izwmzAtsm/sB4CJj7C09I7PaSi0b6yTHCtx6jhCf1mYcdWu7qWwXapEkj4fceayHtrbdN2X
	1h8FwvbZ38yhhEqmMIk1BmBREUuUJ1mdpCVH4erFpVThA
X-Received: by 2002:a17:90b:4a4f:b0:3ac:8af9:4a6a with SMTP id 98e67ed59e1d1-3b41c93c3b7mr33013993a91.42.1795989541402;
        Sun, 29 Nov 2026 13:59:01 -0800 (PST)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com. [74.125.82.181])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm52303067a91.10.2026.11.29.13.58.59
        for <linux-omap@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 13:59:00 -0800 (PST)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so14380856eec.1
        for <linux-omap@vger.kernel.org>; Sun, 29 Nov 2026 13:58:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGPaZ4u9lVcDW9DuSJDQPiCAL+9QXniU7KE2NcvOsATu9UV6A+DhWBQWBfT5Je3XACYjPZZpVjgJHRp@vger.kernel.org
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id
 5a478bee46e88-3856fb6a672mr35426187eec.14.1795989539346; Sun, 29 Nov 2026
 13:58:59 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-omap-mcbsp-tdm-slot-v2-0-3e3aae215952@telaak.dev>
 <20261123-omap-mcbsp-tdm-slot-v2-2-3e3aae215952@telaak.dev> <ca701bc3-7651-4cde-9694-5d48d540e27b@bitmer.com>
In-Reply-To: <ca701bc3-7651-4cde-9694-5d48d540e27b@bitmer.com>
From: Joseph Telaak <joseph@telaak.dev>
Date: Sun, 29 Nov 2026 16:58:48 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ7X8nnLmQgBN91a05kd6aTZXAxC63pAf2DULemwfGjYrA@mail.gmail.com>
X-Gm-Features: Aa3M54oviliFwPbzX0s9q7PkushjzBH1u-DJ63XdA-LUkFx6BIsdbKQtMtoDgRQ
Message-ID: <CAPY4CJ7X8nnLmQgBN91a05kd6aTZXAxC63pAf2DULemwfGjYrA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] ASoC: ti: omap-mcbsp: Implement set_tdm_slot
To: Jarkko Nikula <jarkko.nikula@bitmer.com>
Cc: Sen Wang <sen@ti.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jarkko,

On 11/29/26 3:04 PM, Jarkko Nikula wrote:
>> + /* Rate and sysclk the slots were configured for */
>> + unsigned int slot_rate;
>> + unsigned int slot_sysclk;
> Is there need for slot_sysclk tracking if omap_mcbsp_dai_set_dai_sysclk()
> would reject changed frequency whenever mcbsp->configured? Now it checks
> the mcbsp->active case.

Good point. I added it because set_dai_sysclk() only refuses a change
while McBSP is running, so the sysclk could still change between the two
directions' hw_params(). Refusing it while configured covers that, so v3
will return -EBUSY there and drop slot_sysclk.

>> +static unsigned int omap_mcbsp_slot_sysclk(struct omap_mcbsp *mcbsp)
>> +{
>> + if (mcbsp->sysclk_fclk && mcbsp->in_freq != clk_get_rate(mcbsp->fclk))
>> + return 0;
>> +
>> + return mcbsp->in_freq;
>> +}
> What is the case when mcbsp->in_freq != clk_get_rate(mcbsp->fclk)? Does
> it mean below omap_mcbsp_dai_set_dai_sysclk() is called with incorrect
> FCLK frequency what SoC is not using? Maybe mcbsp->in_freq !=
> clk_get_rate(mcbsp->fclk) can be validated already there and return
> with -EINVAL?

Yes, that's the case: simple-card's mclk-fs calls set_sysclk(cpu, 0,
rate * mclk-fs) in hw_params, and clk_id 0 is
OMAP_MCBSP_SYSCLK_CLKS_FCLK. McBSP has no MCLK output, so that value is
wrong for it.

v3 will check it in set_dai_sysclk() and drop sysclk_fclk, along with
omap_mcbsp_slot_sysclk(). I'll refuse it only when slots are set: as
clock consumer McBSP ignores the sysclk, and a board using mclk-fs for
its codec would otherwise start failing hw_params.

Thanks for the review,
Joseph
