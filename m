Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525962;
	b=M+c7x9eSjDO81LSjVW0dciHo8Te4xqxbiPb18wlUJqJSRDq+9DLSR7KwC0XbL6hlIGLH
	 4WLi49WLcatj22ZLTKaiTK7XbPgL1MHYeSP3FD4v/il57ztFj91YBjNL0tI+CY2qKb+zM
	 FhMy+EI+dL12lFOkBSrcyNP6/7q6eG76V1EgQjS2EAbHUx0Nixz8RYXuXOUTdncvovFiK
	 VYKiSiSTF64MtxSl0rzd2o2Gqsr/1EdpZxicI/etjzSW3cy6lO8OxTzBzD1XMNQ0YBjN8
	 J079V7uqbU5rlpA++r93f0nb/cbTvituZ0HAJqQuxgRtwTAE0ydjKhg8VPf3DJ3mHOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=tY7lA3UzCkFOLvqDD/xjkYaL5KphG+BAs9UDEI2a4Ts=;
	b=1dmxOplsKldon/HDbwn//Cinvyfd6z5Up/KTXV/kNzmemCOQgYqI9OQFcQlu6wsdJ3pD
	 N7ReQkPpjuYEGX5Usf8qMceqPTH0QMKEXFflaOqU060a1jBCP8GYK50BEpm0dcTOyw1ay
	 KGWxSjBCdrBn+jzm9ciMONPntnvES8Cj12JfllotpLaX3rwWLJon1ThIXt2zgLj/J1/gC
	 nNsES3e3qfU1chUirqAgy13tWql5yS6yHTzY0Yg6s81Z/WL0xu0t+RF+0yxLGdsDf1CS3
	 opgqugvfWNpX343h2yvl8Uknley+O5w16MnzESCHwH+Hy+ZbaHQTJjBLkrk0LK44R4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MCjzFOLG;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA3D606A323
	for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 16:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA3D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MCjzFOLG
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02f04a426so7270955ad.1
        for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 08:46:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797525961; x=1798130761; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY7lA3UzCkFOLvqDD/xjkYaL5KphG+BAs9UDEI2a4Ts=;
        b=MCjzFOLGJ7hqK8X17o7+kQ3ZBCDbgpu2V64ZSHFDOuTOxs3dt7zr9uHnpLwPrVTVzD
         r24ctdIhzdb0mNiPk9L+rq7LNsz0ZxvTpFK3FYMGZNIW4r5Hs29Vu+uyywNBVn2INV9J
         HrwrVUR20ja5G/Ojj7A0SalkLmJDni+CP7xQbmKDMecvkrKOJ27olTkQ//wBARGs1wqO
         8RhIE78vonObyL+a30P34CPauCrMRdbCIpWPtdY/Y85CGPygqSKsCdnNggRSYG0nn61Q
         ItuQu6GI0tVM4RphM/f+wLqH/Pg6+d1+mZmGyKaJODtMIWoZ31DwheTnN+2udX/1gmsJ
         xqJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525961; x=1798130761;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tY7lA3UzCkFOLvqDD/xjkYaL5KphG+BAs9UDEI2a4Ts=;
        b=p+nDurbVISQn5VctZFxVT+o+5/CUI7EQMpKAt8FJnejog1AzrKW0AU+xa8PcOeRPe2
         xvEYjjpke8DN8AHxiIn86i6VrKKmE/xqfEMMVXIVUtI3NfcLcakH3jO+DToGk9GafSWa
         76OT4DUhT90lNho4XDpmGM+yUKUKPH6Z51WlnVp0jbf6+9fR/vV8FDNZGcHqLaQx1Xka
         b1gZyiGbau7N+1upU/5GHyTKfPF7QvxScQbSiNhpuYvovlO+W38jrtiItCNM3/vzTn0G
         3r8iC2UhPowpkbR4RJwori+C80L7UMw1vMyIeHpGSqmxBc2sNrDXjkLdYWskuccKzgNV
         cZcQ==
X-Forwarded-Encrypted: i=1; AL+hErEvyCOHEJyc43C70f5z21rAW0l1vY68Seoa++M2R4OwdpTV8bPhh66vpXSb2IkC1VK5N30w0eIKEr1B@vger.kernel.org
X-Gm-Message-State: AB4q+uFr+Q0yMNKLyiqKnj3SKig42uGkF2n9EacRDXGPeRTNp+DweRuw
	0r17UchMGcOFsgwWrhtXx1YtdpvoNOozphpq8IJBKW49tx2GbtBgp8NmolNGMP4BmkaeGcdOYzb
	Cta5m
X-Gm-Gg: AZFdTZf7V5KqgszuIeQqDU269UnYgW/ceXxIsq5SuupDXnLLtHyBI+ij5rfZ9B5iG29
	JLJi0Vmczzf09I1HgElplqasl3AbOM7kN6IgGy3uhFHGrtOhHPKj9FY0TvO5cJfG8RbvkfXU2WJ
	SjaeVzCdPtnpphYIJoTuuvutqilI+QA++SVRtg6b8bWSUXwu9hO8tSQqbrZy9M1epey7gu9nzL4
	GrUy2rdpYOIL2/hnbeuAiMhVxohQuEMLo69ETonasRZMGBueQ9ZTWw7C7z2j/9k4IaIoduABH3P
	hnukq8W9IGrFyx8XTl1t1AlcwKLz/nGzubFF/aunE5z0lEwFt0aLXAL0285Ib3V8Cwa95+sROtb
	JmRwMpPRq0U2Ek6fnXWJSKt5oLaBwmFnGUJUI4E8Zun9G9tfuhLOKEwDFK7zseXzXBqw+8YEDkk
	zOSm1bJEF3NGcUOLb6aZyZYs/CayFQbx/UV7jD29cw/XZyzijZxjJK2PMvNvdh/ndRhz4uL3mHb
	Pci4pBXNDD4u6vbujxPQ3JupLp6EmzVlQqpsf+iAe1NnaTsLFtnILEIIHV2BjfplCX5k089FudA
	th+SIf4SjTRuGS7ydlqzkZFCAxQ4nO6s7QnJMis8UTW3MzCG
X-Received: by 2002:a17:903:1b25:b0:2f5:65e5:76f6 with SMTP id d9443c01a7336-2f565e57730mr2310925ad.43.1797525960863;
        Thu, 17 Dec 2026 08:46:00 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f56332eeedsm4487875ad.22.2026.12.17.08.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:46:00 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Yige Jiang <yigejiang86@gmail.com>,
	Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] soc: ti: pm33xx: Fix nvmem reference leak on every suspend
In-Reply-To: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
References: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
Date: Thu, 17 Dec 2026 08:45:59 -0800
Message-ID: <7h1p7flut4.fsf@baylibre.com>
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

On Wed, 16 Dec 2026, Yige Jiang <yigejiang86@gmail.com> wrote:
> am33xx_pm_end() calls devm_nvmem_device_get() on the RTC class device
> (&omap_rtc->dev) on every suspend attempt, am33xx_pm_begin() does the
> same for suspend-to-RAM with off-mode enabled, and am33xx_pm_rtc_setup()
> does it once per probe. Each call takes a reference on the nvmem device
> and on the rtc-omap module and adds a devres entry to the RTC device,
> which pm33xx does not own, and nothing in pm33xx puts them. They are
> only dropped when the RTC device is deleted, so every system suspend,
> which root or a user allowed to suspend can repeat, adds one more set
> until rtc-omap is unbound.
>
> Use nvmem_device_get() instead and put the nvmem device after the last
> access to the scratch registers in each function. A failed lookup takes
> no reference, so the error paths are unchanged.

Reviewed-by: Kevin Hilman (TI) <khilman@baylibre.com>

Tested on top of omap/for-next (v7.4-rc1-34-g7f8780639fd8) on an AM437x
GP EVM and an AM335x ICEv2 (omap2plus_defconfig, wkup_m3 firmware
0x192).  Over five rtcwake suspend/resume cycles,
/sys/module/rtc_omap/refcnt goes up by one per suspend without this
patch, and stays put with it, on both boards.

Tested-by: Kevin Hilman (TI) <khilman@baylibre.com>

@Nishanth.  This file touches pm33xx.c which is under drivers/soc and
maintained by you, but is really about the legacy devices.  Should I
update MAINTAINERS to add this file (and wkup_m3) in this dir to be
under the OMAP2+ entry?

Kevin
