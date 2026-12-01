Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083264;
	b=ba7i07q5yUxeUygHivQn41hKPMRKGIkl81DXqF+UHgs5jR5Mv1/UCCTsOhHLLzXifIFa
	 VddKM1pF4YhGYUmA1Eh9Z49Qijgz/2nx77rsg+xuRMXMVMmTHeLZdCF+w5X/KRZqfxPKL
	 qQ7amDf0LcHYYIgnzsIXP1UDFOfsCi1VNiQwshvq12nIDDwEqo4SHjW/XgReb5qtVEED2
	 jDZKP5h6HphIyilei5/QxIFnToA11RpUCsNteRUgUSyVqkKaRVLapGZOm2avpHNv47oVs
	 JS2ZC113SBeWJDrKeloZpRgXyedb9e3NLmFKCd8LipPXKw2JnPwKEPcuRf0IIMPYXbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083264;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=xPbuPKw6y3r0+lojgflh79KvfyST/AO1GMgp+DEVD1U=;
	b=EknKWKICuxOt1ZqoxC7yPxs+nt2gsCTnJ/v2niGHSL+TuqYgEBGHQN7CnewBWdSK+Isd
	 IqZ9ATP1vTYPZLiry+f9lBDMZWCKT2njdEs5g6WO0eiZ16CIZ+Z++kqVIss6FuyKKAGc9
	 1xseXF8So8xLL8GJssNb6fy3JAlkHelnsQisH4uDeQpa835ORgMCkQXMLZ27n12Q6ttH8
	 /NAO/YHaOOZAqSoTdV8nsTPEsWNRSf+wwzv4iffwtU6HZ+MD2hoFiNVzrqwEhS+3rKZMO
	 u+StYmNC1mLBH97uyuSr32WUGJQbAvbE1EHYxN5cr65NAK70gwuv30DALC1zD/mrBoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC5A606A325
	for <linux-omap@vger.kernel.org>; Tue,  1 Dec 2026 00:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC5A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b5c0d8a835so17961787b3.2
        for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 16:01:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083263; x=1796688063;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xPbuPKw6y3r0+lojgflh79KvfyST/AO1GMgp+DEVD1U=;
        b=03X864BSwhHdf+YHn4BeZR+rNyo5/Wthv66/TRqyQrlOcn19BDllSPQd7Hr5OuBU+M
         2K9+vWE8EXq3xPLCJtwQGTyUJ/69xti58nvx5u4QLMB3dIAtEN2X3AhiK/+j7mIiYMPW
         vcNKk5ADEcPionRWm8OJ/geOIsmn+KIIH8a0I2M2E+kS4G7JgHjCiBT901z+9m3P4HWn
         6SHOTpFz07fSmJW/8MLIUFmibQkhkXdm6yJZFWlBqI+qTksNF5zoDNxEY5OPFLgwqw9s
         6Rtmygfn+4W8vHr8DMAqYxyvlCr//Siuqx8qM7sMH28GorNA9W2m5T9bBic2DmmEzGTL
         XzDQ==
X-Forwarded-Encrypted: i=1; AL+hErEmHzt36o/7Gd0LsPdp7QBkndOkgF5kL6sj+FbskEWVSGvJFSHc8qg0oV4L8sq6tyGEL1ELEX4rKiX8@vger.kernel.org
X-Gm-Message-State: APuU4Z/DHX3VeGSH3NO+CO5HZgzbnWTpwatKq3uN2hzRajXqil8gRwz+
	WJOzIlBrnK/k7cWsFQrsH8HmEECEB651K/Eg1rE49rCIK7sCGnvky3R5
X-Gm-Gg: AZFdTZcwR3iwnnVM8OCrQENjjIfYiTcLsio88KhdZ5U7J5xBiwlzGxcOIQCGtnBc6Gy
	qyj4jWOCoHCPDj30pWwvJtxWxRqeWURN9YpPrO9F2WtArBaDOJUctkQYGuIsgJNYqFO/P7mdpHv
	bN0ttRSBou2ysSockZxCUaop2nhCn667SF0lUhFMbhLvhePsGpJBy383v6Z8+v9TICC+jvGI+zf
	rAu1D/w85oGH3UmLPyvgtVwXiC/lNpsrk+DPVWWEHSPWXc7XT2rJi/Ef03l2WzT4exzog1etMn3
	5kFmFyrWfng3RUq3qaSJeLFWUTkzMKmTiOZf5s3J+3mbE67HyYi68HT0ecXVFSgCeMnpfAPV27W
	4fCc5JwZwR87441gQyXwcc9vEUvRTtu0/cyemtO2EA2IWxO8KS4pYCYcQXaz+6vA1YtgD4feo86
	ujn+LCVL1XENHJzL63+Qy2BhbQ6a/oBdeWOz2jalZjgs6jgAhYUCOhsTgAWtzKwv7OOpnZlSXWz
	3m1dmh/xvgiTcvsC8IgOVjKUW+qJG8A7A3Vp4ORy0vMSsdtKE+OwI6vIZnW04mUm4QnIfNJRF3V
	kw+ybNS2vHYn+3KW7En8pUEb4deFKNgQ8YMFZoStXlyFHofM/MC/Fv+xxa7wW+q603sovrDHG1d
	Mkqak7erZQiGGPU8rCDHsL67LnPAu1ssrLSe5yQyF1ljxNGrTFvbKH5s3fUFUhO3+48nx61AuGq
	sKoDUbA4hvtJkgpwwSownJTfY=
X-Received: by 2002:a05:690c:6e8e:b0:8b1:7054:a5b6 with SMTP id 00721157ae682-8b5204b5c16mr214585317b3.27.1796083262537;
        Mon, 30 Nov 2026 16:01:02 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bef08sm137743917b3.20.2026.11.30.16.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:01:02 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH v3 0/2] ASoC: ti: omap-mcbsp: TDM slots for generic cards
Date: Mon, 30 Nov 2026 19:00:58 -0500
Message-Id: <20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22Nyw6CMBBFf4V0bQ2d0iKu/A/jYiiDVHmF1kZD+
 HcBY6IJy5Pce87IHA2WHDtGIxsoWGe7dga5i5ipsL0St8XMDGLQQgjFuwZ73pjc9dwXDXd153l
 KpIVMDgA6Z/OzH6i0z9V6vnzYPfIbGb+olkVlne+G15oNYtl9C3qzEASPuTZZmSImCiE7eaoR7
 /uCAlsSAX4kILclMEskSUQCoTIFf5Jpmt5sOFgLDgEAAA==
X-Change-ID: 20261115-omap-mcbsp-tdm-slot-7ee61348226b
To: Jarkko Nikula <jarkko.nikula@bitmer.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

With simple-audio-card or audio-graph-card, McBSP as clock provider runs
its bit clock at the full SRG input, since only a machine driver can set
its divider. Patch 2 adds set_tdm_slot() so these cards can ask for a
frame of slots x slot_width bit clocks; patch 1 lets the divider use all
8 bits of CLKGDV.

The ADV7513 in the test takes S32_LE only with a companion adv7511
patch:
https://lore.kernel.org/r/20261116-adv7511-s32-v1-1-40ae8228db42@telaak.dev

---
Changes in v3:
- Rebased onto asoc for-next 8cb402ec2c74.
- 2/2: dropped slot_sysclk: with slots, set_dai_sysclk() refuses a new
  frequency while a stream is configured, until its hw_free() (Jarkko).
  Only with slots: McBSP stays configured until the last close, and
  omap3pandora sets 256 x rate in each hw_params(), so a rate change on
  one open would fail.
- 2/2: dropped sysclk_fclk: the SRG source comes from the register
  cache, and from CLKS the sysclk must be the fclk rate (Jarkko). The
  check is in hw_params(), not set_dai_sysclk(): simple-audio-card sets
  the sysclk at init, before the format and the slots.
- 2/2: slots apply only when McBSP drives both bit clock pins from the
  SRG, and the fclk check is skipped on OMAP1, where CLKS is the pin.
- 2/2: the DAI's remove() clears the slots, so they don't outlive the
  card that set them.
- Tested again on the same board, including mclk-fs being refused.
- Link to v2: https://patch.msgid.link/20261123-omap-mcbsp-tdm-slot-v2-0-3e3aae215952@telaak.dev

Changes in v2:
- 2/2: hw_params() checks the stream against the slots and the sysclk
  (Mark).
- 2/2: rates are limited at open only for a sysclk set outside a stream,
  as simple-audio-card does at init; a sysclk a card sets in hw_params()
  is checked there (Mark).
- 2/2: both directions share the SRG, so the second is held to the
  first's rate and sysclk until the first's hw_free().
- 2/2: channels are pinned to the active slots, non-empty TX and RX masks
  need the same weight, and unsupported slots are reported.
- 2/2: a sysclk from the internal fclk must be that clock's rate, so
  simple-card's mclk-fs (rate x fs) is refused instead of misprogrammed.
- 2/2: dropped Jarkko's Acked-by since the patch changed.
- 1/2: commit message wording only; keeps Jarkko's Acked-by.
- Not supported: dai-tdm-slot-width-map switching.
- Not tested on hardware: full duplex and a sysclk set in hw_params();
  the test board has playback only.
- Link to v1: https://patch.msgid.link/20261116-omap-mcbsp-tdm-slot-v1-0-6c9f7aa45a29@telaak.dev

---
Joseph Telaak (2):
      ASoC: ti: omap-mcbsp: Use all 8 bits of CLKGDV
      ASoC: ti: omap-mcbsp: Implement set_tdm_slot

 sound/soc/ti/omap-mcbsp-priv.h |  12 +-
 sound/soc/ti/omap-mcbsp.c      | 348 ++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 355 insertions(+), 5 deletions(-)
---
base-commit: 8cb402ec2c746f32b17e1aab14e900e7e45cb025
change-id: 20261115-omap-mcbsp-tdm-slot-7ee61348226b

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

