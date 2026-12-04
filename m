Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354001;
	b=j+8iCPVfmkxEer8KOc/TeQ+7Nxm/YeC7ElxG+qyK1XP6BNmW55VV9aq7/URRv03Q348W
	 muj/uxDjVDWm8/V/sngDqKGrUi5nWgUf0+FdspW30EujYOf4ewa3jSkyvylFIDGN3TrqT
	 pCWlSXtq6Af9eQ7RQWWQwyibREwoHvVkCqEaRlG5XDCUY/NgKziyNLZr6I62oJAq6FAKG
	 7VVNsitkYvowbdMaR/SgFV3dMuP/5segp1GMaHfmhhoZYYIghu11hGigpRC28OsjTEraL
	 molRgXX48mwcvAb5EAm2kkedrJ8bHRAJyuBMUyN8kjpKWsJVDfE6DmI4gxS5H2e442Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354001;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=97LY6S9Ky8lmPIzSIuRdJUZW5O58a0h5dPkW68AUrhs=;
	b=EqckmrAIG9Stfz+g5Kcg/mlaC0V+Vn+AN64KuSfNz/5o5bsnRAnyIAQCFCMZSOiwRpYe
	 vK57vdR3RZJOWm75TwUva8fdGmeSYBS9ZAV9wLEIBmnd9yewKFkj4FwXzf1cPqXhZc6RM
	 flnUooAUYOmkX1Wrab6P/bmuV9WbXAYxHDfM56xw3Qz/4rIqkYCSA5ialxWqrqTPvO2VD
	 VaGeFTpfl0ynkPW5c6x0VorWipFJVoYencKNtV/Z9mwaEa2lxxraP5iJQyKyxiXwHPdWm
	 VnnSdBfqvigUl88FYN7/qT7VrlqJra7DSe8Io3JKXx3PnSBKLikjNj3K8N30OXSMoFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2713606A322
	for <linux-omap@vger.kernel.org>; Fri,  4 Dec 2026 03:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2713606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67da62357acso559367d50.0
        for <linux-omap@vger.kernel.org>; Thu, 03 Dec 2026 19:13:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354000; x=1796958800;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=97LY6S9Ky8lmPIzSIuRdJUZW5O58a0h5dPkW68AUrhs=;
        b=ZVtXNNsL1CwWooA6FQWqRUzRrkDfS+KQp83AVfdBMVj4UJ3Ni0U9yJOQCBZ9d99kP5
         TunLcHwm3d2oCVCmjU7H0BMwcJ1sZGrneu0Ulveawo3rWfbiFqtXjm9+8SrltX8ldKHM
         fxp8XTAbtEpjzZX3ipEYyavsmd+9rG3/qj/Kxadx7AD2VdpdZTBilrV0EfGOKUp8x6/p
         VJuoeYYjjxTIJZ9uVNEwXB6682NdRY53WDtAyXmFwoPu+An8x2LOFXhT82k1Ee9DLz97
         9zBwCZqTdtqPkNeh6vmVkqXYgwsU6jwlvjSmFGg0nhvC9IFJwEp4jH1t74INdB+SRvzU
         oaFw==
X-Forwarded-Encrypted: i=1; AL+hErGijnzdL4gcDLG9y1dZNTgbHeup+5vYja5hHgac3hSxV07ke3rxJkjEUZz3G3m83Z9Dz4ms7f0xPZNq@vger.kernel.org
X-Gm-Message-State: APuU4Z/0Ae0YcYLmR8ZIS2E5xHBUQIpx7uhboxT2jfaS+WNn0IFhtY04
	9zc3HdTzP31vh0NMk0J57NTofd6Ltr+8U5NmZKB8p6VS01m6gM6XbREn
X-Gm-Gg: AZFdTZdNvnxRs/TkwpKMOb/KyaJffl2YNP7cfDN9pQGyERCGLZP8yW+cXPOmHhHsZX4
	VWjyyP/EaL7N17AEzDfZ80b6RGFixW3+/xz33a9ruI6hSVvHG7dT+Wz4DXjgYoIcSdx1QnywRHK
	kVBEF6D/I9kJyZ01mA32YYmVJlryog7jGpEg7WZHBMM6FggBk7e6ZdyzVtm9RfzT3qg9pgQpaPH
	0+47/FTjw/RVFEc8dCBiOaiYOfTdBM15Ms5J1lLAaP10mWcM1StTyA6aAJFkTmqk1qUOtUxUwFJ
	zQrTgD+6p8GUeEqvRu1hGQkZ2JwP8IcPlI4XUTuQm9OLyrFaqTgdkTEVhTCNJgVisHRf6ijW/Ea
	eN/uePt+aIAvfZBJARBGjVuI5A1IyTi1WjFr1zW4HIUTzC3Y+9zGfTDWm2G/7WF14mHzVqb+UTl
	/nWK9etaXnMdhS9cgJ0LAM4Fpz67uJ5W7UzK7Au74Q3ar99L8LpnvIiBFBZpmx0o90ykw6lioXy
	fq90KYzxJgf7BJA+OOd9Skqc3qF7MdDrYAqo357sCiBG+/lHaJYjoc2v0IpYFogyoIMutiaA9EP
	YggtozxSxA/J9jxIscWrWrzBbpDFEcqfBHXkHh8pneHVJLsnfsLfnnb2n2tOiIEMWhmM3zK3+Hf
	KJwcT4USKEkaXfHOP0FGU4BZ3Pk8H8JeDSCef28BAqQrK79vtmZBBBvFPNGvZF6E1+9OMBzUK3K
	7vD2Wt1rBOs9wyaCT8D1VuDhQ=
X-Received: by 2002:a05:690e:118f:b0:67d:a798:40b9 with SMTP id 956f58d0204a3-67f7242ce80mr419794d50.16.1796354000011;
        Thu, 03 Dec 2026 19:13:20 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm502685d50.14.2026.12.03.19.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:13:19 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH v4 0/2] ASoC: ti: omap-mcbsp: TDM slots for generic cards
Date: Thu, 03 Dec 2026 22:13:15 -0500
Message-Id: <20261203-omap-mcbsp-tdm-slot-v4-0-08985f4284f9@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23NTQ6CMBCG4auYrq2hU1rElfcwLqYwaFV+QmujI
 dzdgjHRyPJLZp53YI56S47tVgPrKVhn2yaOdL1ixRmbE3Fbxs0gAS2EULytseN1YVzHfVlzd2s
 9z4i0kOkWQBsWP7ueKvuY1cPxvd3dXKjwEzVdnK3zbf+cs0FMd5+CXiwEwROui7zKEFOFkO893
 RCvm5ICmxIBvhCQywhERJJEJBAqV/CHyC9EJsuIjEgFaNJMQWUS+YOM4/gCqjct+VMBAAA=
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
Changes in v4:
- 2/2: the SRG source comes from the clk_id set_dai_sysclk() stored,
  not the register cache (Jarkko). Only OMAP_MCBSP_SYSCLK_CLKS_FCLK is
  checked against the fclk rate, which set_dai_sysclk() already refuses
  on OMAP1, and slots are off with a reference clock on CLKX or CLKR.
- Tested again on the same board, including mclk-fs being refused.
- Link to v3: https://patch.msgid.link/20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev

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

 sound/soc/ti/omap-mcbsp-priv.h |  14 +-
 sound/soc/ti/omap-mcbsp.c      | 351 ++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 360 insertions(+), 5 deletions(-)
---
base-commit: 92c8b08bb15f44e23aa616700a380293a3eb0c35
change-id: 20261115-omap-mcbsp-tdm-slot-7ee61348226b

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

