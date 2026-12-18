Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617281;
	b=r3udqsb7eGRhZiVMKtlzGi0OpbIu35FLsaKRZN79xenyL8/aJMHnS2ICmRMz8Yd13PDM
	 VTpIKj81ZTMe+n+L2wvWpux8/JGgsuyFe5QiUKK1RB85psEAs8Ct6p2eRU5l0d+exfVQO
	 cWfU4uSw/6bJA1iu3NzmQ2dFLs9Nkjtj7YEUZbz2OJN0HX5fTKkjrg/PoFl70stApGRy7
	 YOssqkLqevEMtmT0nJKeGf0XRaMx0V91N9EndtK9yEaJLcLK6E1eTsHM4/unBP3l8CYKG
	 QQpozjYDhTEAzSZktkSHMX2tVU8JU/twhdAulmGqZ5Kcax1qdEbMNtThkvLyL/c4wzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=warqSowadwnGE6qCdWEKd04+5X2YVxMPIUa+w9lD6rA=;
	b=2N6W+IE+HKDROuQQ/YkWxc4MUexhpijJGkzbPgDMmvWNJQagxD40uVtZ/BgA7rUwLG0S
	 DceJS1kiPUOOu5vp2AdeTOVKMKrw7cVNzZvAfSyA1KRTY2XL9Yir6PzTJ7lZJ/mT2PEyQ
	 BW2oPdnKCHN7cmHiFfUHVoa0taxuzu0A0TBaMqNg9f6P5zCw+DtnSCSCjLqtmmpPJjoTU
	 nzDnIV2GGEIaxfHlN6wPxp7lOuH/s++BixInRv9CnbVyR+N+KzTbOmVqMlKR7jP2HKxGE
	 Xbh6r0bGNZl+NPfndFSm2zZMQHLu2V6y6rZD8CTB6r82rBxFyiyQrmgSr7wm8QW+q5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="aC/psXOf";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D56606A32D
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 18:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D56606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aC/psXOf
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04e3bf46dso15654785ad.2
        for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 10:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797617280; x=1798222080; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=warqSowadwnGE6qCdWEKd04+5X2YVxMPIUa+w9lD6rA=;
        b=aC/psXOfUV2FrorQzEJ/XqyW2ybWK6+yEpq6u9JHTVn9fSl+eOTSLK33ZBFWMYV4KL
         W0i+hFpNwGKAyjYixcJTUcVe8FpVShrKl+oLDrXtJTlvFlbValK6SodWDu1Zm2eg5mrb
         eqUXqmjWFgjNZrxHfXF3aHjOX6r3CkjTmhhIi1dQ7bSQbluk0U0vUwzRfS0Vwyzhl+Ns
         ef5OEwNfTGh9Fo+JC1w//PjgMtY3Ik03BRr7WOuw+anHA7xRQpNoYAw12a2URR7mRbNe
         nv9QMBlyyqYNwpbk69X9rxjGKTMSRTsPMqlw+tuyUq+hzQ90xtjauI0azRvxqZ8PuY1k
         0iFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617280; x=1798222080;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=warqSowadwnGE6qCdWEKd04+5X2YVxMPIUa+w9lD6rA=;
        b=OhoJA9aUYJ4HUT8R1EHOdX7hbxjicopjm77F9MizsysEeSNCr24njp47HZTJS0ld96
         rsb1QId9tbgAcJpr2sRVlidbzEnHtcfxKo/GlhVShhSj7DdJhigiiGU4pf8/XDQUI9rS
         fxdmJ2dCheC6jbNgNmfnGEqKNDWCopGGhM3oP01PLp+fhLjEa9bgSsLCbUPED85f7OoD
         kt0EK/q02bV7xXkn2NrPQG2uw+QdtdpmLEtkT5VVsP7hYwjWz015dZEUL1BnZGLQW9M8
         cxy5lugPH0WtyIn36DPdnsgLxoMmAfRvzRqjfZfXHZ/jd8FEmuMjIpxlc7l5xFX/1aQd
         dk6g==
X-Forwarded-Encrypted: i=1; AL+hErHGKCZdfIAmAac+nApUCAqg1lWvEFfc0pJsoaK1ritwXf7ytjofgVPfW5Nn5XMNqxwy+YIiHeEquCft@vger.kernel.org
X-Gm-Message-State: AB4q+uFlh679B2UhGGUwQattxr2UhH0JQvuXHXGHBKHs8os+zs5HL+AE
	vBCHF++ENUZQaYCQ7EGW2kjmbEN5zRYJSFDkP/4VXfdi/CpoUtCtKMUy7varqaXbJfA=
X-Gm-Gg: AZFdTZdypYmPrlbQvMrDNE4SZtE0wgH0kdG2eYv7krVAiSjlEkGGjq7p9Gr201T6lDM
	wXLmrWYI8FFiCKN9/qHteQaHZA5OtC8gtR6Uk0qzNyoIytw94xSFwwQUxafDXbIs/55Wb5WqQ8P
	qdJGWc4fvEIeKcTXRz4tRSBaaQN79pCABbbDfuJpQYXk9weuQoBFKLecFVGHVh/B6V3+xvgCaxB
	+FS7i6asi28u/I1IbLPzqHequTPAD8DOjsF5BBSyrRKliD7PsHxcOdhUIuofQcu5qfXO+eShc2P
	MCeJQGpyOIg/LgwNtsMc8bfkAKZoMi6l/Pa8NAkzY8Dr3aFD9qJ0A/1PPbTDzHa+qYZSBTgxy+c
	RJ0JnbK5EOcGNRWQ2bVG21oFVs6DzZKOocX8rY3auzvJPwDAyIvLtjCLFE12cfINm2fybANslWG
	XEbkt/8NwCrYAlL8XeCYSQ7FYYsOLQnzOhvC8+C6Js+A0N/1v3+Zo9QTkDqP1H+IHoddGysbmQB
	B7wZJZ/fbSngeioC786K6Lqrn8OJu1sAyGNGNdfbjtwHX+NkkBW9oD2gcfp1SVk2nIaNyp+1maF
	LbecM7LztmTFoJWQaAez4IghiunQ9PLnI1L+5DhoSnjVYWY=
X-Received: by 2002:a17:902:f64b:b0:2ef:f0cc:17ce with SMTP id d9443c01a7336-2f548b6e5a2mr64579865ad.11.1797617280181;
        Fri, 18 Dec 2026 10:08:00 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509ba0d91sm104056585ad.53.2026.12.18.10.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:07:59 -0800 (PST)
From: Kevin Hilman (TI) <khilman@baylibre.com>
To: Nishanth Menon <nm@ti.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Santosh Shilimkar <ssantosh@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: ti: pm33xx: Fix nvmem reference leak on every suspend
In-Reply-To: <20261217204730.iw4clkc47tqdfdox@unsent>
References: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
	<7h1p7flut4.fsf@baylibre.com> <20261217204730.iw4clkc47tqdfdox@unsent>
Date: Fri, 18 Dec 2026 10:07:59 -0800
Message-ID: <7h8q1mjwcg.fsf@baylibre.com>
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

On Thu, 17 Dec 2026, Nishanth Menon <nm@ti.com> wrote:
> On 08:45-20261217, Kevin Hilman wrote:
>> @Nishanth.  This file touches pm33xx.c which is under drivers/soc and
>> maintained by you, but is really about the legacy devices.  Should I
>> update MAINTAINERS to add this file (and wkup_m3) in this dir to be
>> under the OMAP2+ entry?
>
> Kevin,
>
> that will be a good idea.

Thanks, MAINTAINERS patches sent:

https://lore.kernel.org/r/20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com

An Acked-by there would be appreciated.  With that, I can take this patch
via the OMAP tree of the soc maintainers don't queue it up.

Kevin
