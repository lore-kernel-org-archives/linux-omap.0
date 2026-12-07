Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674391;
	b=YtUGx1XFWteaUC5r73gwzRtYqmqMmNivqO68plNfxzeEPNXrWX8mrj7+IVT2eDDgxs07
	 4fLkCEkkRdt7kaUzxDTNfYjlwnt1TSy7GNZrkmvWclRdvphySSTHOxtNADZzfXx8GtrRD
	 kb4oXXB8mzbjS80OI+Bo4k/IaMwwj2MXTZCOnIRR9eqIBtp4CF9CRYTCrW0X2h3IJi76n
	 YWoQl9FDW06AztMfbrOpysCye3H9dw3UGwos/DF8PkFfJFJgJVptSaGTwLcmbfRHzXSLn
	 W5uRzCCwJlAV4o4zsbQDSM61YDlC1dpE06sY/D/O1Kpy0K+tUh5WqF0xa4HKuaNuQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=gmLtLC2eR2XXUinzN7QVTYzpq86J4cyxZn/nZpmUdpc=;
	b=JMuuxGv4EUsquG1TCK/mNJ8TZK2sBBfeeKZuE1Yg1+KwEk3b4ksTmjwMisvALgRedS99
	 k9NY4/olt8s7jM/611+BkMxYgCVodMn/RhoSEtcJ7kF9mzwnVuOanL9f+LiiJvfpexaDz
	 74Mn1owzcNr87EPi8yE8OKw/Dc+MZUzruCYKdPxezsXCwBY5bEscs+/3RJ/2b/q9z+WY+
	 iGtsL7HHR/SaQjprd+xA58u1AsaInuRuMpItnCiKGk/Ar10XefcE6DjiuA+F1gPiXrDPV
	 9wwj1aF7qtmRsOjBgdnnfhQiPyQfMQ3rLCzbEWSyRrIiXn9PuTulxdtRZ7J89m6Cybw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HN3Dhbp0;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32215606A33A
	for <linux-omap@vger.kernel.org>; Mon,  7 Dec 2026 20:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32215606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HN3Dhbp0
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f03eeda984so21441285ad.2
        for <linux-omap@vger.kernel.org>; Mon, 07 Dec 2026 12:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796674391; x=1797279191; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gmLtLC2eR2XXUinzN7QVTYzpq86J4cyxZn/nZpmUdpc=;
        b=HN3Dhbp08NeIDEp8p0NKdbwowUeEanNZAMKl/VwTJwmNdaz0zpoRjSwhIVjfGmcAA9
         qX7agEUaulHRx1VjUJ+Fkbf0IELCFgNcHKCNf9WCeGs5htmJIocm4Ntz7unRoS5JbJ9/
         QjGStC5dcIAC2IqgJRp6aznhZxXaEDtvwJFeOGQ9XiURt3NX2AlkbYlN9kwfMRjvcydT
         gxNzcRWN/929Jo1ffTBKymReaNrcNbFX7h8iLzpCXpkwSXoI9XSfCwKrBoPn4Z2a0YVm
         llpFpn/UCE6V3g6HSvLk5vWaTaEPEXOHqoch/b6Q5moOwM3mdmJsBqf2r285x5XthlXc
         +0jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674391; x=1797279191;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gmLtLC2eR2XXUinzN7QVTYzpq86J4cyxZn/nZpmUdpc=;
        b=Ob8HwB1YyUOCdxuy5TVTUbvBRiZWR9cwIGg4U8SVoMdun6/77ie0sBl9BBssUmufJn
         uOB7EUrpDTmUyciqgplYCxlcYkAG4wUv0/QOSuPCWiwya0KKEZtODaY5Kf3731/jjtup
         aHVX8Ie+jpyeoz5/2XQjn5NuzXz0E2cNU8vqzb415quf8uoBq700kOcZ0oebSCStvCN7
         q46ZfN2A9eXTydozzT79jwRjRP7I+xQJOrtJnfB3NfriG5egpNpEhnpNFJPohDhkfnag
         DhZr24+7l2w/kGwX7CqXNFxdwSOxUr6gpb7hQoVK+GiZYSyX91jv/aA/oLmI/erjA4L1
         mG1Q==
X-Gm-Message-State: AB4q+uETGg5OGWPojv6++0YS0T9rqDJdxu1rKZaB+Ev1G7GUSRCK5oe2
	KZRcqyDaCHKCmdzWKON+CtJNs2iFJ/ROqpbC402aSwFp31j29C5+5k50GMv3ix9gZ/I=
X-Gm-Gg: AZFdTZfY72RPuRrcNOm5QgXAbVvBTIBv8YxpyR460TsftUmmu+b1LDn0uCxoqX7qEY6
	AEGLs8pSvO+W4zzs2mPDC8yAro1P5ITuEXY+LBu8sqYgLTlxwlls6sH4FsxYiyHOQAl6iL7JLvg
	1Sfar56KF2WY7mWCfHlZYYudzjdP9RP/kfp3vLtWobF/CP+8Si3TrDExqwOnAppWKrzqPt0W+NM
	3WrNrmJ7DFqoYpPo0ENyPGpPBfsJ/KYBuph/zarCNJhYh7JwEw/kWiRqIxN613k4MX2O3E8zkSL
	sKL0P1lcbvkmsXUwgyT6aCPgVsiN7ygjJxhBHdxIlgsqEZ1El1F0qJqzs2Q7DJy5juuJHSUFqfX
	TCbTSS//+AGu91lcAcdKtO8TaZJqkaVk/feOFFiSCoKDYVBCspdwEJQ7FT0zdAJzk4pBpB7Rwq4
	YE2/uMjNDA3BD0yVLur6u9HJtS2LwgxELCs+aepRWoqbPwfTrkYXZsa8KMKVXJ7gqPRRW9Ftbe8
	e5PFhs7AibbRz6Z2J3jWdiyJjcsxekH8voR+6wwDWlCrPeYE0SoLfbq4YDqqO0EVIwD8u6L1b5w
	VxgQ6QKCOR1thizv7d/lH6tMTw==
X-Received: by 2002:a17:903:11c8:b0:2e9:787c:8e68 with SMTP id d9443c01a7336-2f1b9d1509bmr113953705ad.0.1796674390681;
        Mon, 07 Dec 2026 12:13:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f1b78fab9fsm55375985ad.15.2026.12.07.12.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:13:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: soc@lists.linux.dev
Cc: linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] ARM: soc: omap updates for v7.5
Date: Mon, 07 Dec 2026 12:13:09 -0800
Message-ID: <7h1p7sonmy.fsf@baylibre.com>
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git tags/omap-for-v7.5/soc-signed

for you to fetch changes up to 7b5fc58bf4305c7d01cfcf559deeba07614f2696:

  ARM: OMAP2+: display: use IS_ENABLED(CONFIG_FB_OMAP2) (2026-12-04 10:37:50 -0800)

----------------------------------------------------------------
ARM: omap: soc updates for v7.5
- fix reference leaks
- suspend/resume fixes
- misc fixes and cleanups

----------------------------------------------------------------
Andreas Kemnade (4):
      ARM: omap: cpuidle34xx: balance cpu_pm_enter/exit()
      ARM: omap: cpuidle34xx: Constify state info
      ARM: omap: omap_hwmod: do not WARN() on missing nodes for hwmods
      ARM: OMAP2+: fix omap_device with noirq_suspend

Ettore Chimenti (1):
      ARM: OMAP2+: ti81xx: use non-scalable voltage domains

Haoxiang Li (1):
      ARM: OMAP2+: Fix a reference leak bug in omap_hwmod_fix_mpu_rt_idx()

Kevin Hilman (TI) (1):
      ARM: OMAP2+: pm34xx: add NEON wakeup dependency before clockdomain idle

Pengpeng Hou (1):
      ARM: OMAP2+: display: use IS_ENABLED(CONFIG_FB_OMAP2)

Thomas Fourier (1):
      ARM: omap1: Fix request_irq() leak

Yuho Choi (1):
      ARM: OMAP2+: Fix CPCAP node reference leaks

 arch/arm/mach-omap1/omap-dma.c                | 17 +++--------------
 arch/arm/mach-omap2/cpuidle34xx.c             | 11 +++++------
 arch/arm/mach-omap2/display.c                 |  2 +-
 arch/arm/mach-omap2/omap_device.c             |  2 +-
 arch/arm/mach-omap2/omap_hwmod.c              |  7 +++++--
 arch/arm/mach-omap2/omap_twl.c                | 10 ++++++++--
 arch/arm/mach-omap2/pm34xx.c                  | 20 ++++++++++++++------
 arch/arm/mach-omap2/pmic-cpcap.c              | 11 +++++++++--
 arch/arm/mach-omap2/voltagedomains3xxx_data.c |  2 +-
 9 files changed, 47 insertions(+), 35 deletions(-)
