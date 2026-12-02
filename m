Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254100;
	b=qS1Ew8f6GH1RVDC0Fd0lAwJDG/TqF8OWX2dbc9HpV7jpJt4EO0nwPKRnuA3vM6P5Ol/U
	 KJIDSmxnPlCqCVlwwhqdrjIh0k/PBmoQHLEKD9wdaWpx/fQOuK7Uye74f8WUKGeZOyMnI
	 AmHdYSydiBzlxvjdHaQ7gTeLKqMV4jo1Mx3neeJIpaDuk4s0is5P/KPRfuRYl8lMTC3uF
	 vLez6grGgTpxm+WN3kDnDihJtDvR3U/BoC4upE3vlgAy+qQBCwjlxUKS8gDs6vyp/Sn8U
	 1/LOtbSfGOPibgEkw+/ZpQpR9b5X1L1cvjkt6HZvZRr4Yi7dvs+VVe4Mh5Z/iRyX4ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=BEEoVK8KCFO/2vBVRsqD86ivveCDSEkQIAQOF5R5GCE=;
	b=2AUIpb03a+bVQMpwDqeN1Kdc2DGTGbpAkKaKmzgKoQLxbXjGo5m/6NdxX74KSPIEBSg3
	 jh/GqSeQa0mQIgvWknQRbBY9J44daVidaxLAr6HvEZ37e3lKpoR0OMy8Rf1Qb+BxcXK3t
	 uTj7XVl/lyYON+9SeWBknbs15WArrniqMOT6lWnYbFR9IiLGRHz+2QoNNeBOYjGfAh0Ke
	 5oTpcadJryLq/ZZsgLvyoXa5qxfCivK1cLT2DgyijRH7Qv2vKnQw6f/WG3fURQZrZGpTn
	 AbcBkjHMKDJC0+zsgOt9Ya3jGgDBQC9T959l3PrtCY3LLkstWzJZNOO35qgVQHmLi+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iMUVuXWO;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C0C606A32F
	for <linux-omap@vger.kernel.org>; Wed,  2 Dec 2026 23:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3C0C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iMUVuXWO
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ccca948203aso9463850a12.3
        for <linux-omap@vger.kernel.org>; Wed, 02 Dec 2026 15:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796254099; x=1796858899; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEEoVK8KCFO/2vBVRsqD86ivveCDSEkQIAQOF5R5GCE=;
        b=iMUVuXWOkkqDNXLeFybAtM0Q93Yu6QPXgmDOOTRbWsO5NjmlALg1yj7EKDIGdhq8mz
         dN0aA+9RiWvxHuyCXwIDtoe4CviTtkoSoqRBgSky/hXmwMfIAtApelOGsMsj2GRutbPH
         47DQkITg6mZMnsHdtHY32xVHBZx9ZRV/xznZhEPGePsf2WHbGIoXxcvgt1an5OPdMfte
         NMtzYRPbiN8GP1XmeQ2/9eGzUtTvwOo1FhT1FRAkrAl7FukApLWLfLHMU5Is2V4I4aFF
         YNUpm5V19rJALA15XDdBnmBQ6JfnIyn6yR0096+/gBs3/46nFzQ5V2ECkz0fCOgo/Apq
         +Yvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254099; x=1796858899;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BEEoVK8KCFO/2vBVRsqD86ivveCDSEkQIAQOF5R5GCE=;
        b=dLCfjRi+P+uTgHamfd6eXzOemy1+mRMffJXJNorn5hjPX+bumTxprfSzzNhThtVTrl
         aJWjZUYSe7Ty+NQbtMsRya2gOs99cFDSO/pBsx+D20a4ppgFaK4HEsLC6W45wbwRsnmS
         pc4vQCoPO/vA/RFGnGKe9xuRx22B5aixJtKXU1HUV9AJE3O1Ofc0PdF2ztIIZ+MY8Edt
         xtS5cvafuCs3BKh2Q3yrYwno6xCrwKMwgPQRZ2U0FWh9gZXiX9oM8QLYB/GUbMdJVeUD
         d9XBLeLb85iWgiQZQrVXmdTy27a20PTtK+fj2DBAX165Xft1QbZzjN/y95toMNxBsGwB
         hbqg==
X-Forwarded-Encrypted: i=1; AL+hErFCXOGlPxe7Uz2DWQWQIlmqOpmwMJdZLutN+zVEF0L4y/mH/sW0GdIAVHAXPgdvT7NtdwZ7wsJPbiwb@vger.kernel.org
X-Gm-Message-State: APuU4Z9hPidLpDaZk5NxYkJa53nTF+JHlCBghGOhFLPOLbDrZiwhFBM4
	mydLyGtvDwQMyjJZVJyFfDXS7tQtj3bpOiD1hgnOlTAy8TNUbANM49pl5TsaenHTeX8=
X-Gm-Gg: AZFdTZekFfr5fuKCwK5cnC6VLyE+EkPd0xLHii79Ob9LajGbktMTesQ2Cb6q2hZQPRR
	qTbI4Bxu+4wloSggyQpdZRHEqgdqlaXzKmKWAgZb2KJ9WtakL1ZM+EQjLuahsSY6upNLkb/FUYd
	znXfB0GUOdcsbausdGExFaUvcKas0bNv2/mV7/OA70WrBPcOygGE++UOfAqVMox9sYlIcfjjnL9
	Bvz3+2nZHxy9XZClKFbCz1/7a2N3t+N6w5C20DU3p0z/8IxijI5YlonsOV2Fj9ycmRahesGf+DU
	tXUxMqweIyNinpNAWP7MzLY72Z18aBX7khRvRV5Lxazo5uEcvbDtiLmsYL+wRNSc7GuDh9zZuT9
	m6iEgIHVmrDdxji1ZVoo2fCNzXdfwKB3M04VOa2SrunN39URyM7/LL2R0olVOvO7vABSN9c8yjD
	WwMg0zgnYOelrbbOGe1QEpKk6BrCyK/e6hrFX7gvV70YpCwz1BqzFsrpab7HG9Fm0eqkCAlCKGy
	x0JsvVxmwCzin0oxkQS1ntV7RqXrbMi/N8h17Ki/akbn8QPcr8obksLaPwq5obRklmWYrHeTpJt
	5Z4XM3H9yl22EpX4qiXoHJYlYw==
X-Received: by 2002:a17:90b:3912:b0:3aa:6b5d:9fe4 with SMTP id 98e67ed59e1d1-3b41c8e171emr40851814a91.12.1796254098895;
        Wed, 02 Dec 2026 15:28:18 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c784eab9sm1298145a91.7.2026.12.02.15.28.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:28:17 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andreas Kemnade <andreas@kemnade.info>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, Tony Lindgren
 <tony@atomide.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi Shyti
 <andi.shyti@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, Paul Walmsley
 <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>
Cc: Sicelo <absicsz@gmail.com>, linux-omap@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Andreas Kemnade
 <andreas@kemnade.info>
Subject: Re: [PATCH v2 2/3] ARM: dts: ti/omap: describe omap3 i2c via ti-sysc
In-Reply-To: <20261110-i2c-sysc-v2-2-490cda69e350@kemnade.info>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
 <20261110-i2c-sysc-v2-2-490cda69e350@kemnade.info>
Date: Wed, 02 Dec 2026 15:28:17 -0800
Message-ID: <7hbj73ntym.fsf@baylibre.com>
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

Andreas Kemnade <andreas@kemnade.info> writes:

> ti,hwmods is deprecated, and the power management there is working a bit
> different than the one in the ti-sysc way. So if something is changed
> with pm incfluence, it has to be tested on both. To reduce that maintenance
> work, convert to ti-sysc. Also fixes an actual crash with OMAP3 and
> suspend.  That was caused by a commit enabling i2c access in later phases
> of suspend until the noirq phase. But that causes some state expectation
> mismatch between omap_device.c code and the i2c code leading to the
> following:
>
> Unhandled fault: external abort on non-linefetch (0x1028) at 0xfa060004
> [...]
> PC is at omap_i2c_runtime_suspend+0x1c/0xd8
> [...]
> Call trace:
> omap_i2c_runtime_suspend from _od_suspend_noirq+0x44/0xe0
> _od_suspend_noirq from dpm_run_callback+0x4c/0x1f0
> dpm_run_callback from device_suspend_noirq+0x208/0x594
> device_suspend_noirq from dpm_suspend_noirq+0x1c8/0x3a4
> dpm_suspend_noirq from suspend_devices_and_enter+0x10c/0x840
> suspend_devices_and_enter from pm_suspend+0x25c/0x3fc
> pm_suspend from state_store+0x114/0x130
>
> Fixes: 7da7fd7e66ac9 ("i2c: omap: wakeup the controller during suspend() callback")
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>

I've queued this for v7.6 (after the driver change is merged), but I've
dropped the Fixes: tag locally.  If I keep fixes, it might get
auto-backported to stable, but the driver is not tagged so would not get
backported.

Kevin
