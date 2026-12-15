Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361872;
	b=W2uqlcdzuXUp/XOV4hQXBz8pDt/nCvJYUklXsPnUhA2OEzuAYrKl8ehOEpNejePU6r4Y
	 InjlUMp5DMPBsfWsZbBYoO9Ue9Hq35iQDR2fwyjgKs6wY2rp2ktMTqitPFvMAAJcnsLNC
	 8u7METTlrj+6HNsiaEwcvWkIrYJD+b3mDyR2AMrWFuJ8DlWFCtR4kDe2ix00ozNxaxAyp
	 sE6KcIXDz3eumGFi22BDOpTIiLla3Av3mBaMQmpz2m8+HDouq1hDjJeUkTHkiniEhZhhY
	 5kQ/9Zd+QbwupgGl6qXLc9tenF2/82MEd0uLDWWLnfgmwpWBMVt39HcNaFhFDKFBuNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=lrY9wtegiMLWWhmaYnssWDSRzClG09N3WYpKl7wARwo=;
	b=ThsF/WHqLk4cc76FT+LQPgW1wesdTzGIU6X0XzSbQcr1E6hy9yEDF/o8I5Kx6YtG7XxR
	 73LgQi/2ompuUhiK/IS1Rfl1DhiOIbz6w562Kaep1uriRMqsQRakdJVZRoO19Ag2gwn9I
	 uiSTxV7FjY9PoRTsVodn/ZZ/dHAXUzROwpo5Zyfcr0sixBYnGgmAVfi/Ig8R13cERgFEG
	 xZ9xUtRUMRYPxVDbLVKrgVjNkR3XJIlIkyRu59GANkaeVsF4qxrN0BiR4AEw4LQB0UVfl
	 UWKU5j4hBj9H+D9D/osLNlLcx23ChT+UEAgiVytVYylBYBGiPPWu8yJNsGLsojRMbxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A8ftpMUs;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92520606A31F
	for <linux-omap@vger.kernel.org>; Tue, 15 Dec 2026 19:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92520606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A8ftpMUs
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e8f515955eso807995b3a.1
        for <linux-omap@vger.kernel.org>; Tue, 15 Dec 2026 11:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797361871; x=1797966671; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lrY9wtegiMLWWhmaYnssWDSRzClG09N3WYpKl7wARwo=;
        b=A8ftpMUscN1+Q7LYuljiWoMPOZOESxx2Jg/vwQWZIE0KsGObYsYfVOcG8Twj8YFx9K
         lkLN3NCqB46WSlRPru+SvLkgU6CjZApGPzcYE2zJbqVQM0LhSNFh4Owkv6X17jp7Sndf
         d+Dlwyz4qhJ6xR57mZQ/np089oeqgpcb6RPVoE7K0wKNYqrIPlG6M1IoR8WcDE3ScDS8
         OH3OsgOB2jStUUbIxVmr0HbPmHy9x7ZCPiEWKMUB68G65ER8FCXI0ZeBz3CvREgZdZC5
         9zuDgAkam4hvQMnc9C2Kt1SQwPcuimuUwzgNfxfM4gH1y2xhd2wDYoWSvFWc/vXNM3UP
         wbQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361871; x=1797966671;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lrY9wtegiMLWWhmaYnssWDSRzClG09N3WYpKl7wARwo=;
        b=CGEoTk11fi7Awfqg/EBfiIowKkg3+I+Xw56qU5+WkpOF9bqZLCLrk7ZPyulgqOjJC9
         +OVIqzkXnA22qDDD608PASr1opnWbSNZzA9p/Ng29PWs868B4PvWD0b+c69pZnNQrdb4
         byEtVZKDbuUiTozVdgMymSXFaw1tx8T3QZIDo4FJCFJW+JyDragjJoP/kNV8J2CYagzh
         Tv9L1nYKOVah/sDJSDR/9wZaLzMjGxMNQ1Q+WewCWXtd8hkR0xMXv/sy3kLRvwZDuaXo
         0Y0y4pyRlPzykJmcnY9ZG8O2wIhKtm4dXQpY6hdCC/0F6LN0I2o9qhykl+wtNktjOMMo
         4JNw==
X-Gm-Message-State: AB4q+uFrstDipuC/RLHNF6SarD3K2k485seuVeryPwq0ULSH8iCLyaUM
	o98wJ6uaMllpmBVgJHoxiDTxfbFaB6HA1T0Rx2fqPMXV+PpUNsvqngmBZ9Bs3vdC99g=
X-Gm-Gg: AZFdTZcKNA2n+p3Yu5f8T6OfNXYn8dAM4QGGvBKNCBcHFK5BbL6UgiikZSrlXOuled7
	8aZko6iRILY7SX3m8ePakSTvsrbYwBimL+j9nc3n2EXQEiY91iUYtlemxt6QOvoQk9TC1yJWx40
	iKHbTeIHiT2T4ImmOIz1MMPBlY8VmNqzo7iOBpYi1UjdGwHyC11oKEc8CNLvyvoAphXJ3fchy9+
	lFHdYUQY6AuHHxBqF0MGl4FW02HcIcFlLsmrvaxnKRzA78tJMZ/oqB/ZJsB2OD4RcRcoCY7Zf8v
	LjnQ5/PWimOhs+pptv8dE9kxxoIPBnVXm9oo1Eb51XbQkcY5R6aabiZNcXvCtPdHhS/kMyzmmsF
	4JyvYq2QH8PKJAvyw9ar3HAtWBEHMzMlMg1SOz80JZ7WOxZH73pUQlhA9zBD40yttgi4+4G2RRS
	0C4SVGXcOtATsyo8A2yA65lvGjHNNg+PKLchN2V74fV3kYpwm1gyqgHXNqIN7g6cthutV/CCQGI
	lt00LlhaqaCAlIEdKB1A/Dg2EGmVhLGs7pMwyA4LzxE7aMCQF52tV8qEAnLRundU1ykjltOtAmw
	S8L1aqx3j9ltHQPgNLvbkZ1lKoo20dqt1+W4Kx5cT9yRm18=
X-Received: by 2002:a05:6a00:4511:b0:8e7:9bd8:5b2a with SMTP id d2e1a72fcca58-8f08c546f11mr30608b3a.12.1797361870937;
        Tue, 15 Dec 2026 11:11:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8ef79703654sm3011335b3a.19.2026.12.15.11.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:11:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Yaohan Li <shunsheng1218@gmail.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>
Cc: linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: ti-sysc: remove device from restored_modules on
 remove
In-Reply-To: <20261207070130.2593802-1-shunsheng1218@gmail.com>
References: <20261207070130.2593802-1-shunsheng1218@gmail.com>
Date: Tue, 15 Dec 2026 11:11:09 -0800
Message-ID: <7hjylal5pu.fsf@baylibre.com>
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

On Sun, 06 Dec 2026, Yaohan Li <shunsheng1218@gmail.com> wrote:
> For devices with SYSC_QUIRK_REINIT_ON_CTX_LOST, sysc_probe() allocates a
> struct sysc_module pointing to the devm-allocated ddata and adds it to
> sysc_soc->restored_modules, which sysc_reinit_modules() walks on
> CPU_CLUSTER_PM_EXIT.  sysc_remove() never unlinks or frees this entry,
> leaking the node and leaving a dangling ddata pointer once the device is
> unbound.
>
> Since sysc_context_notifier() runs under cpu_pm_notify() RCU read lock,
> convert sysc_soc->restored_modules to RCU list helpers and call a new
> sysc_del_restored() at the start of sysc_remove(), waiting for
> synchronize_rcu() before freeing the entry and tearing down the device.

Boot tested on top of omap/for-next (v7.4-rc1-34-g7f8780639fd8),
(omap2plus_defconfig and multi_v7_defconfig), booting to a buildroot
(armel) initramfs on:

  - TI AM335x BeagleBone Black
  - TI AM437x GP EVM
  - TI AM5728 BeagleBoard-X15
  - TI OMAP3 BeagleBoard xM
  - TI OMAP4 PandaBoard-ES

Tested-by: Kevin Hilman (TI) <khilman@baylibre.com>
