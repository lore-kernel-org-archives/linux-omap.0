Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027790;
	b=DJaZmaMOqnfi+ia9BfMeTgSxOYud78Z0GZJikiZQGs6x/NWPpYYZNZPZ4YDF5y+eqYZr
	 lXMrchP7Uy3n2aNm0Zlxw76n95PcPnTANSp29VeA6t7UZ4g5RIuVoet5GaOgmV2UDze/x
	 0H8TfqaP0D+F7rcnfjnrPbRp//Fr6wHK97qV2ZykRMMLDBItFtBWeWs+0v64zOSycvWiu
	 uS1SoIirv5D7odDnzy8167Bd4dxIsTu+yKfaDgFiYVzmR0RKJQ2eQkVFVzgkyCKN4EiCX
	 RQgAHco9o4RdMvtsifMHS9bjQm2JytfY4eASiMYufDFbBPUpIDE0/+GnTXv27Rt1Xeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027790;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=3P9ZgqYw5WWK0o4YGL0p/92OR0gE4QcgDteYN4dpyLk=;
	b=kMMGdJM/dhaR/tb4cBDtQLljCx1JD7/iU3LVe0leakjTRq6S/G9q7R2Up2aAL4g3Si7H
	 nXoUqKkNMUehEA6wc7eQ7+WXuSpH0SdvYQ/yvetK1OsJ7qIDFq/I/EEL0EdC6nmwlkf35
	 Q1fkP/iUaIdHWtaD8bc5w1DCJdrNX4pW8eWQlPI8pbhg9K9fVPae/P+NcjAqXtiSAGz+m
	 51ogewzG/3e4aT/+GvbFpA00xTnnvdUZpz0KN5JK1Xk1xsOHRNcqaJNs1d2gqFIV23J4C
	 70NW/gFBolsAvm4ps+Aw0FQiQOTcWpUJnx4kiVG+PYraQk2brl3RC1ThtxPmkTRBdlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F05B606A320
	for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 08:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F05B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso5652714137.2
        for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 00:36:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027789; x=1796632589;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3P9ZgqYw5WWK0o4YGL0p/92OR0gE4QcgDteYN4dpyLk=;
        b=G5pfDIZJopyKbYK1YGCbyjRrffeTo88wDdVL3eDkYWCA1XQu70E/1K3R8FGVe6h7ja
         3HioK9JyPUVjHJB5NMUqR9SL1MQAIWKwb0YXe0c+LsFZLnRVDg8EK7vewNEddbCZ9JKR
         nMa19XQVSiXrqRoRPpJwzpt9iiI5le4AFlypbSyrFlSybnneFe3GtG7MOv7Bef7177bm
         Zull07k3BZoWt0STK1A3I6G3YY2G4Kwj7Jok6NTTLwJr2+nDGB6X9CHeaXvpRwqz4Il7
         jxeSBnVk/ZsVHkoATbIOs+zwpk6Mzmp2vCxsJo34N17nMH7vE6rKy1q3p3lX2S7dt0pb
         Q5/w==
X-Forwarded-Encrypted: i=1; AL+hErHqjbQLE2b1eQQK6hgJnarAbEbW/BLcx/0piOL4LFcgvYrHBB4BwwJrkYxjsIx4SVpRPJM9z5ZpcjFy@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lol/BwKBTT+hc6zQ+It0wNBltRaJLd3a0JmPAGvKP6fOPhkH/
	PoyUZQr8WrwF8WSCkkUIRtv+OtAwQbW+/JRHsu4GDCZpXKQtI+5l290k39Jm8aON
X-Gm-Gg: AZFdTZfsMb6uQ7cqsF68rSUX1aKYPH0UfKCS2QMOYpBmg8lI0ykkVxGjSYv5kylFEZ4
	jvhZNr8Oy/Zvco73+WO+QL58HQBAt1P3V+9Z9Cyt5c6j1Jp6se6wC2Bu71oA10ZtFxHgiAceBVK
	oj6X9/g90jM3BGyZP2SMJyVWc9o3AI6Cou9uk693+tTu/Jbh4+GEVpuMW30N1i08Sorxhx4zQZt
	dmQHXn7zVp/ATAhgf1QTHNG+aQzOhFnwjQJkdTN5dlIFiZ3sjebPcnXnaFzmV0baR5jO/m7U3MF
	keDgZLiqe1YJTWelWr2TwZnwABoXW3rQeiYDKyKt4gNj2Ve3em5uj1uNULb+OETlIYdMQcmAK8X
	OS/JK7wnARQiGKPe4UoiAp9AOb21yF5+bc601R2q+uuA2u0aza1Plme63VbqKg1SCF/m8Br/l2W
	W6MC24fjX+mbSQRhNf6bSnAhzxKNT8AO6gi7YM+v1hrip4ZVt2YZ+mMRIOG2fjy4eKt30NtVNle
	7vKLWVyfZJ3E2qrXQEZ2wJ5k5JzgLIoFxl7YnoyTZmt9Fr94860uqhxJ48MGFIjBLo9FYnQT3WJ
	KFAcGqh+WnqowWyyQPjMBV8CS1FrcnrHNYidIdZBvgixUKmDHCA3kmMtH/CGNC2cSQQFgsg=
X-Received: by 2002:a05:6102:441e:b0:7cb:bda3:27ab with SMTP id ada2fe7eead31-7d7393925f5mr19436728137.13.1796027789033;
        Mon, 30 Nov 2026 00:36:29 -0800 (PST)
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com. [209.85.221.173])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e81cee49sm34552040137.8.2026.11.30.00.36.28
        for <linux-omap@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:36:28 -0800 (PST)
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5eac319a6c2so6952666e0c.0
        for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 00:36:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEzISMniwdC/8/R4ktAMqCLUMTWV35pEw9sXOrGSM9ZrKR7xi3ncIuyWV1unQ4BKyuqtPwBZ7pRx0Sl@vger.kernel.org
X-Received: by 2002:a05:6122:4f9a:b0:5ec:b6d7:9c86 with SMTP id
 71dfb90a1353d-5ee8af4a6a9mr20982604e0c.18.1796027788396; Mon, 30 Nov 2026
 00:36:28 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795094688.git.geert+renesas@glider.be> <awyaZluUxJKkStsG@x1g10>
In-Reply-To: <awyaZluUxJKkStsG@x1g10>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 09:36:17 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
X-Gm-Features: Aa3M54ppsbAw07rxi7d6jCOCNz-g8XEpE29N79D0meWC2wdxWntNl2AIVEscFPY
Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
Subject: Re: [PATCH 0/6] clk: Improve consumer field in debugfs clk_summary
To: Brian Masney <masneyb@kernel.org>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, Russell King <linux@armlinux.org.uk>, Paul Walmsley <paul@pwsan.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-clk@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Brian,

On Sun, 29 Nov 2026 at 22:35, Brian Masney <masneyb@kernel.org> wrote:
> On Thu, Nov 19, 2026 at 02:40:33PM +0100, Geert Uytterhoeven wrote:
> > When a driver uses of_clk_get_from_provider() to obtain clocks, the
> > latter show up as "deviceless" in the consumer column of the clk_summary
> > file in debugfs.
> >
> > This patch series aims to improve that, by introducing a new variant
> > dev_clk_get_from_provider() that also takes a consumer device.
> > When callers provide it, the consumer's name will be shown in the
> > clk_summary output.
> >
> > Sample clk_summary change snippet on R-Car H1 Marzen:
> >     - sata 1 1 0 62500000 0 0 50000 Y deviceless    of_clk_get_from_provider
> >     + sata 1 1 0 62500000 0 0 50000 Y fc600000.sata dev_clk_get_from_provider
> >
> > Overview:
> >   - The first patch removes the unused "dev" member from struct clk and
> >     the "dev" parameter from clk_hw_create_clk(): it felt wrong to add
> >     yet another user of clk_hw_create_clk() passing a useless device
> >     pointer,
> >   - The second patch introduces the new dev_clk_get_from_provider()
> >     function,
> >   - Patches 3-6 convert users to the new helper:
> >       - The Renesas clock patch was tested on R-Car H1 and H3, and
> >       should work fine on other Renesas SoCs,
> >       - The Rockchip HDMI patch was only compile-tested, but is probably
> >       fine, too,
> >       - The OMAP2+ patch definitely needs testing,
> >       - The Renesas pmdomain patch depends on work in progress.
> >
> > This series has been tested on R-Car H1, H3, and X5H.
>
> Jerome and I reviewed the core changes on patches 1 and 2. Feel free
> to add those to the Renesas clk tree if you'd like.

I had planned to send a v2 with an "of_"-prefix added to
dev_clk_get_from_provider(), and the OMAP2+ patch dropped.
Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
