Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354003;
	b=PkVWBLGARl3oGuYti00cblZnuPlmBlYsYyO20nYRjSQFtvcvR/CnzpW60vth6MkWYdCg
	 bjJ8ixiD8fA0gQqz8QR9IOVx52lNd+XVO7NVO0TovoF8/nhgvQprrHXl20IhYK1Prx1ya
	 vEpMchpZ8qBV8LahHFhjtGKEZp8zfMd3ggpjVKD6OFq1bCPHPp/xgWExrKLdldXcjI31D
	 LrEHIxDezXSihtirGCduAJBz8gcX4ykcGhuJlwW2X6SwxmjPo8bdq+bKEGZhT527/svMr
	 RfqvVyU2yn9wKHtSCuc0gsxlSdwtFv4ztjrjR6MYZFL6ZC+BhXnTlf8HV52xbnvYFxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354003;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=P5N0JEP5ejcvC7nFlE0Zn8HSzONrn/YAOlThtpbyJMQ=;
	b=vep+Cakm3s44hElpmHhcxmv5qYmpRoOZn++2Co/IbrXQE65TQ81VchL6ROMQQ1oH2318
	 zwiRUtTyIWxAV/yqZynnlBQ5IzZZ8wind4SUgNjPa04MkNCXOqH124e+tJdQ1eeMJcoSh
	 Q7BkgJ/GyTO5v9MKQL3+GqbCcHdfw/dRpGQ4hKNnt1wqQFXzJuRGBKtjGU4l2hcuRcO5h
	 C9NMv2/DiAKcsPR2gAnI2tgygmok9F+2fp7Y92HGoP7LkOhpeHjTDmGXcvkp2B+366qJD
	 TDv9swDH+lwL91l5uy4ElNsFAW3h6tRmEeXtsYwWuXiOznur3w2U0MO14i1lKDP6MHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3D4606A337
	for <linux-omap@vger.kernel.org>; Fri,  4 Dec 2026 03:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3D4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67dc7eb1442so443942d50.0
        for <linux-omap@vger.kernel.org>; Thu, 03 Dec 2026 19:13:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354001; x=1796958801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P5N0JEP5ejcvC7nFlE0Zn8HSzONrn/YAOlThtpbyJMQ=;
        b=kJ6/RoY6FvPOMOVeldBN1ZvNqnG5cqdds2g4FK9/GyVUtjTWq4OriyMdbAVvjAfSCr
         /jKC+Ao6jId3bGNjWCh7GjeilYeGGnmcmeWZii0Cgc0tw/HXbhoVSd9uLz6hFQQdiObh
         S3jjhNhpLwxA3VeV5Bk8LjQv2FxRnqNl0lhqT7p8j/s/aOzpWYd5WlfjJ0PjCSf4eBhI
         Wg74rxYlZubuE4EQEfBh2QVZ1H7qsxfiZRH5FN2GFJNr0Yi6kIBNoRUwwotT/Kcd94hp
         g6NFyMz6UAZLSPfpdrffXYOnqN3nBOihDo8XfM77V1RXK/bNFjIKZ9joVHrozI7WGKrW
         6B3g==
X-Forwarded-Encrypted: i=1; AL+hErGQwEYc+/tWQNviyg/tN6/foctyvE6NCD9qq9yDzGfUmfNkoXmoHTnKJ80OH78RdIrci+iqJiJ8Zxyl@vger.kernel.org
X-Gm-Message-State: APuU4Z/wyF5RbEzadSQxoyb/cBpmEcHLluSLjYCuHjAV1aKphB8oAfvc
	vnL3m/oQ7nLf+CE8JwgzzF7e4BjcBO8aVh6D/XZtLJhX7aQbJhzeffmQ
X-Gm-Gg: AZFdTZdRfEfM9a9TuDtxV2CkkBrWpZFKqZ/j495VKUIoNnDrrUeSmo5HCYwzc2T5VMb
	C00VEfXKHQ7kgMmuO2XN0VRTBlmGrgHf81f2KSo+dF3AHtCEIBStA94v+rN7bW2czmicHJrscSL
	17T6tteO3XIEKXjrhvSaqqxKdQrwXQPsm45hAnqI1PwoPSb1EoiogKfGP6PYdvdbYYmDZksVECl
	474Qujwilmy74VTCtouVvz7jh9Eb/Q72ddnHXcvmHi6WPb+qM3IqqSdy2HpAvLoUuhfHNyBKjMC
	I2HK1ZMEFLWAhwrpfEHDl+/G9wQ2STnjifDdqFStxiiggP1d+srQO56u1oFzeslcUcuHWeqLuWx
	mYsxUhhxzu/+PAWxN3iJqthohJFC0Id7HZz+0l8ikYblwhM3AWGT1NgonNykkFsVlh/WXDo6Buz
	3sWzwC9fr0D+1g/BqiLG2gM75HOH50O0vyl+rAD8OQR2Ts7PR8BLDn/lpfFtyT/D+DQM9UupxRj
	rN+hgXTvduBibpl+EXpU9Ep6twLzyO1/F0bUT1tgq72GjL2kkkYKjJaNY4UllJwgETe4K2yU4bO
	8nUxSsPhtbHHdogcXlHqPRBey9loqdchnTUsiNHZckzsaEwc7Y3vkveLsrsz7HQZa2gEJQhLW4t
	w4u59mSe/hwQpvN/TsLrQEB2Rwnzkbv0pxFYcf6u//fX/zoobdGv90WUU485WXLyWwZguiiW73f
	MSOasFPP2w85Ygju4nLHubu1oQ2y2bYg==
X-Received: by 2002:a05:690e:144a:b0:67d:a3f0:7d98 with SMTP id 956f58d0204a3-67f7245ba4amr515695d50.81.1796354001043;
        Thu, 03 Dec 2026 19:13:21 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm502685d50.14.2026.12.03.19.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:13:20 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Thu, 03 Dec 2026 22:13:16 -0500
Subject: [PATCH v4 1/2] ASoC: ti: omap-mcbsp: Use all 8 bits of CLKGDV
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
Message-Id: <20261203-omap-mcbsp-tdm-slot-v4-1-08985f4284f9@telaak.dev>
References: <20261203-omap-mcbsp-tdm-slot-v4-0-08985f4284f9@telaak.dev>
In-Reply-To: <20261203-omap-mcbsp-tdm-slot-v4-0-08985f4284f9@telaak.dev>
To: Jarkko Nikula <jarkko.nikula@bitmer.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

CLKGDV is bits 7:0 of SRGR1, as its comment says and as set_clkdiv()
intends with CLKGDV(0xff), but the macro masks the value with 0x7f, so
a divider above 128 is programmed 128 lower.

Mask with 0xff. The only set_clkdiv() user, omap3pandora, divides by 8,
so nothing changes for it; this lets the set_tdm_slot() support that
follows use dividers up to 256.

Acked-by: Jarkko Nikula <jarkko.nikula@bitmer.com>
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 sound/soc/ti/omap-mcbsp-priv.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/ti/omap-mcbsp-priv.h b/sound/soc/ti/omap-mcbsp-priv.h
index da519ea1f303..324c5d7d431d 100644
--- a/sound/soc/ti/omap-mcbsp-priv.h
+++ b/sound/soc/ti/omap-mcbsp-priv.h
@@ -136,7 +136,7 @@ enum {
 #define XPHASE			BIT(15)
 
 /************************* McBSP SRGR1 bit definitions ************************/
-#define CLKGDV(value)		((value) & 0x7f)		/* Bits 0:7 */
+#define CLKGDV(value)		((value) & 0xff)		/* Bits 0:7 */
 #define FWID(value)		(((value) & 0xff) << 8)	/* Bits 8:15 */
 
 /************************* McBSP SRGR2 bit definitions ************************/

-- 
Git-155)

