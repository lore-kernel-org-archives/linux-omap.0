Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361929;
	b=EkR7eXwJzk1ZCH6zwl0x2vkmD31t1I6jM+mo4npML0TGEqdwPMcy+fjpjCWuWUTclF7Z
	 yllKtFM20IQnhCHvIHqP05n4Lmmk9gi1Bjh3Lcx+22V0PwFIqfNuTG7hEbb8HcriBH1MW
	 QiLshQcO1opNtEGjvslwESFszawqbGO+rYnEpcmBt+ZggIBjNW1d1ei8UF53hPEG91doh
	 +gmnun7zFEQGTyxIbY4e1lia6+fhOknlqB8xk+LAXkoQBr6BowSAFBbSNNfCYC0nBG7Bz
	 d7egA+4jnrbJRYzDg8hkpGGPdTyZT+tfJPIzEu1yqf23+Nf5LaTbP5Nw1Gqqr+2jpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=HLdRzH1OxAt55qIeJSjWf7KFrgA69rmdt0h1fuSUhcc=;
	b=4FoUghsHcU3QsPIg2TGytQHmtC94J/K1OTNCR010Bi1r3s7YJrTLJD83K5vzswZQjSCV
	 O9wLyKgodv9a3y8wlQZdsN/71b/eCs6vfsRUzlyhDmeOYH4bmc8LZcda5faUdO6vWqAG3
	 NAt/QSk82qXkMpAVTUgu0lGO6vpbNhaPXuZtpDASQ8kPGyilLxmqXApW+OdvGIHeAIp4o
	 qv4hIcTk17nrmND28nKpj+uM43FRZ6+Ty0uO4hrkVDln1EWy2ZW1CTNzglzgn2rU+1IbL
	 oYSueMS/NxiHaDkmSsohlXoBl1vaO4b2Y6UZGJricGAsTfUnO5lggC4HcQa6Y2/DBHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hYcKMeZz;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6218606A31D
	for <linux-omap@vger.kernel.org>; Tue, 15 Dec 2026 19:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6218606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hYcKMeZz
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1d18fbb98so8817645ad.3
        for <linux-omap@vger.kernel.org>; Tue, 15 Dec 2026 11:12:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797361928; x=1797966728; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HLdRzH1OxAt55qIeJSjWf7KFrgA69rmdt0h1fuSUhcc=;
        b=hYcKMeZzNiakimvS9O4eH2ywCG1uMYMhnNNPnbM5XAGp3wQzPJS6TkjTrLo0kDITUq
         pHbBMDUcvwBFYwORM6hRtZ5x/kDnx9GMEm5/Sm1OybqKBfNgdIuu5wbrcclwdM3gIuNb
         IyeirEsWS3WaLFv41PviWJr3EFebnTieTA75FBiL8Dey1nnjK6zT+phRTIL0Ath3HiWS
         2AbUIfXRD+Mqubs6OcsEorlApwiLxxaorH5ebJDBQG08een2JlOWgJCX+BVfmx4g3Xc7
         0hqUGUYb8NZYLzIlHaAKSgEqKxiGrITxK6U2zquFDZDY7gegQZKIyL1QDX6ZT7WQCOgH
         JcaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361928; x=1797966728;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HLdRzH1OxAt55qIeJSjWf7KFrgA69rmdt0h1fuSUhcc=;
        b=Zr69DovnGEOxUOFK/2Ax9jDrRwt3S/xMYA0fLKQv7PayVMlfgMnm/0KNK/xzudokz9
         1RPZEAd+hiuwLJb3rVBhFgSyMuSLJ9jZNdCb21wrilz/LGPxn1m9IK2X8816QyxQmTHw
         t9tPXZT9WxQ7/oZhZQatcQGAFJPRrLUVj01rUgaiaqHOxa/ETTnupfokQFqRnGg6Yc8Z
         mCP0SQMio9KptYfMKTOdAn1H3fbLGyXP4I1ialU9vfL6S1jj3fUiCTwLEmKzblpK+K9O
         3MWsUgUa7q5PBCKN7ZKN6f/aCYP54GudHHddbiU6PA0/XSwPvPuxrQKc2NpbM8fghWfJ
         O/tw==
X-Forwarded-Encrypted: i=1; AL+hErEyNg4mcw7vOudSab4mjbUtByr3prUmS5WHTZUDFrvfc0TEyY6+gB8leb4oWBZQAt/o6d0jI78aG3IX@vger.kernel.org
X-Gm-Message-State: AB4q+uFvCAGdGhPOfu7fm70WltEjyzWjkSjeJYsALCo7h2xjKT7BE+YC
	ttSHcJ+aJPpT5xsGFuPN+IIVgnHHAW03ihwCIin3YLeorJfz8FzjifVwO2j4PCgZiPs=
X-Gm-Gg: AZFdTZd1btf0F2juS4pacFtDprOsYPayyxIq3gzXFGtvXpxRrSKINdIdPyQj7fUqSzs
	oADiWwwFqZFPEE5uW71agHZXUutUkXTcViziAzsF46ipgCqF4tvrO0UYzrU5hAlXxFFCaPaAEwq
	t1Dr72simkpedZZ3R0Qh92F935dctnumE/mlVQ1vW63+LEDKvjS8QNtISraHOR4DeZfiSvXwOGf
	G6BLEbTojjzCdO6+/0BdKK22QUt1ou1vlbYQ4FQE4yONah8izZf46kKYVUq19KybLieh93gc8ja
	sbt3F+CcQrg8xVGCSvY3lOWUP1qUQ3wZjkoWpypGj5xfGJRyEis9zSehgZHcki8RzM6hN+Xz+CN
	HDynIGEzTRCiBoEFvapKZHx6OumOlGVR+IVlTOiAGzxs3zzBpQXd9RciYQU/7egurJUrAabTLqV
	RfFw4AORKlz6rSzYAc0y20CEk+LvekT82RNuaJHkWxO3NC7FZ3S7kDJa9Aq61f3ghkqLxCB2zU4
	uXA4izy4UNsDt4Eb6etsLtmgIU/dpE0kIAveqaxytaaPR+6Aq5TPuGtSmYyhRxxp+8vvUiQwVTt
	6HNxRO4wHf3TMiOZNUQ73U3l/6MsySyc6Z6zhECf8kcYz0I=
X-Received: by 2002:a17:902:ea0f:b0:2f1:7129:3222 with SMTP id d9443c01a7336-2f51f3545fcmr2439425ad.62.1797361928192;
        Tue, 15 Dec 2026 11:12:08 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f509cfc028sm26561235ad.74.2026.12.15.11.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:12:07 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>,
	Tony Lindgren <tony@atomide.com>,
	linux-omap@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Roger Quadros <rogerq@kernel.org>,
	Diogo Ivo <diogo.ivo@bootlin.com>
Subject: Re: [PATCH] bus: ti-sysc: Express the deferred init idle delay in
 milliseconds
In-Reply-To: <20261207193452.2234511-1-alexander.sverdlin@siemens.com>
References: <20261207193452.2234511-1-alexander.sverdlin@siemens.com>
Date: Tue, 15 Dec 2026 11:12:07 -0800
Message-ID: <7hik0ul5o8.fsf@baylibre.com>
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

On Mon, 07 Dec 2026, "A. Sverdlin" <alexander.sverdlin@siemens.com> wrote:
> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>
> Modules tagged ti,no-reset-on-init, ti,no-idle-on-init or ti,no-idle
> (and the stdout-path UART, which gets the first two quirks implicitly)
> keep their init-time runtime PM reference until a delayed work drops it.
> Since commit 76f0f772e469 ("bus: ti-sysc: Improve handling for
> no-reset-on-init and no-idle-on-init") the delay has been passed as a
> raw 3000, which is in jiffies.
>
> ARM leaves the "Timer frequency" choice without a default, so it falls
> to HZ_100, and neither omap2plus_defconfig nor multi_v7_defconfig has
> ever set CONFIG_HZ. The effective delay has thus been 30 s for in-tree
> configurations. With a different HZ it varies, down to 3 s at HZ=1000.
>
> The delay only postpones pm_runtime_put(), so for most modules it is a
> power matter. It is user visible for the watchdog, though: the WDT
> module_disable quirk stops a bootloader-started watchdog when the
> module idles, so for a watchdog not reset on init and not claimed by
> omap_wdt this delay is how long the bootloader timeout keeps running.
>
> Keep the established 30 s and make it independent of HZ.

Boot tested on top of omap/for-next (v7.4-rc1-34-g7f8780639fd8), booting
to a buildroot (armel) initramfs on:

  - TI AM335x BeagleBone Black
  - TI AM437x GP EVM
  - TI AM5728 BeagleBoard-X15
  - TI OMAP3 BeagleBoard xM
  - TI OMAP4 PandaBoard-ES

Tested-by: Kevin Hilman (TI) <khilman@baylibre.com>
