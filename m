Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083265;
	b=c5PASo4X94Ny2e6C+FaiYhAbSQIk/3l8aIOL7c5NpPnimMizWtwft/fBaV/H1MWF47s/
	 8k0vwsWY5jQJr6qgv2VpjTgzzFajwHnHh2PVMVvi7Sf8rkzUKZyuHn84KxrCGWAkdPj2I
	 6TmDErS+eguJ3PuywgY5ZA+D06FMi3GnQI2DIbz7yQlNSgJZ12Usiaj0ydqUdCRgR9he2
	 c8qFRZUxQF21qWYV0fjwphqo/k89j5PAZPxtQ9dc9SVjYKm/+eFaIjb0uJrIRTnHdBg8J
	 AyKs3IJa00sgVDoNFm+9fs3rJw9X8DHjYneew7Qktf30WxiMaEoCkHAtU9wNlLxPnNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083265;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=P5N0JEP5ejcvC7nFlE0Zn8HSzONrn/YAOlThtpbyJMQ=;
	b=2rMk/tVQofwQV7WsqfB54XIttYIwpwZTcBEwUuK0cesNjwoOpJKnTVXFqsdvjq+BMpLF
	 NxI3lwZKbvwx8Xy6/XedBxzCKGcEC0d/bWzdVxIqQcNJbmBWCEp/fbC/KVLEM6etgfvkv
	 yCRUFvRuNhcEpLJH4dzXncs23k6JHZl0RYdU/WPY0jP3d9ABmAWzpzWm6X7qppMHrUr56
	 KqLsU2q1xLYwNCKdVu2Uh0mjwkDtb+ksbXzKPkfY8oPWXced/LTiiK76OBzI838eEoCEA
	 6XwekfSXIiRpWuNvYwzx0YOftSBRM+wo7RQdxCx/RgLcZOCRVoW6xggMT80QjIh855g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA600606A331
	for <linux-omap@vger.kernel.org>; Tue,  1 Dec 2026 00:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA600606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b51871c5c4so76214517b3.1
        for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 16:01:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083264; x=1796688064;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P5N0JEP5ejcvC7nFlE0Zn8HSzONrn/YAOlThtpbyJMQ=;
        b=sodkoOeSIH5mUIGNTbTmkELfzHkrUmb+vq/J+Cl8UodIHyzMbNt4Jb+KKBuhmDKjKO
         H42FcJy8AiKEox3dQIFnjS8j6R6fXmpUOVTW0T85RWHht+ZB9Gxx2/VoE1uylZPJZjCD
         +Hp6c+f/1IyUUr1YzTi4JVyRv/3YGvCqP59k5A6iGURoJEV2NIqLge+eVVpMuReeP6Dz
         Pyu/PwCfISO8XIDgtwU6IZJu50vC0jlpet0y5ORJceTL48YJ05Org279Ve2uBQ9W2GRf
         ps3YZKB6DYrAo8nUyRvH9ZdmFZOdph838UNlehyAs4eh8F4h2Vz4P3/bnG8QB4ZsO1An
         sW4w==
X-Forwarded-Encrypted: i=1; AL+hErE/vKFb83m8pgO88IRM6DJ/Lptwu93SlUC1O2AfK/jQseeLtPqeeA3SXG7ViUd4GqLP++oLjBEdwMk5@vger.kernel.org
X-Gm-Message-State: APuU4Z/6vrw3rhVW9aMqviVk7FzviyIyOJMda4R6e8D44rHjJe43YSJu
	A1ysNrGsJQmLuMTUD3QdyOAuWPfbv5nUeQbMXu2JfcDbj/dPJaGQ5K+n
X-Gm-Gg: AZFdTZeLKPlB1dSz8acR22IsB2VaQZhGmpPoEEGBU5EMBEVhJEMyVCzQLjwAhMCQTWg
	2Cfxe8hLAX7dqxIoKyUflyrMpXo97C+YRYDEe4pMzTgDhiV8+lH+t7V88ucwYRfLLCnq06Qlaub
	qKpbhJa+jarzj28RW+U+ULuecuKiz1oPBiC6JUEls32HLMPedw4fqU4qrxxzfi5/hRc2BOVSPqw
	HC9IO8OltFm2Ck7mdwMemDgFCjFhTRCm8Aa3VsK02JaTshrTkN6iBp/5wOc7JJ75o1uID5bZKch
	M0QqG4yjm01edJxR6Unfr+CIcXVusvVK6dnvJWbcgKnK5qfcsDqOqqF+bGIXRhT75UPlj82/KWC
	Tau4EzkaKQ18VSCSj3PLXjl/HVSa+uT4VrKr4K16+zRA/5z/kSVYNIxqyD08NKGzA+qlV81ycgD
	nr2cID7TY47fpAiJhsg6AIjbQ+rOG2E7nVrftr4vZ7QJXOG19mIBjs6xmOMNwFlnukMn1e6CzUP
	Wf2ytBHXB2HVSO/YkMIZqTgdf2JkDjY/vbXeIgsl9JyBO1pXbafSpo+dwjo8B/Fw+KTYa3ZiJn6
	IVNrVsu8samZg4UXPEv/nYIuJ25ESOUz8+F3hSCtOBoOjDPSG7ypbPN7WaIidXMge7KJTHTdQoi
	RnXMOTzX7d3zfWWZJuVZ+ZnG4B+SmKBi1Uw6TdTD2Q5+WnwOfnw0P5mdaB6NnSeKvsJWO4GtV1q
	qyhgvkmTy0ZmTW01k0IciNcGixkVK/Ag==
X-Received: by 2002:a05:690c:593:b0:8b0:6722:6734 with SMTP id 00721157ae682-8b52051c958mr131110657b3.34.1796083263688;
        Mon, 30 Nov 2026 16:01:03 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bef08sm137743917b3.20.2026.11.30.16.01.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:01:03 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 30 Nov 2026 19:00:59 -0500
Subject: [PATCH v3 1/2] ASoC: ti: omap-mcbsp: Use all 8 bits of CLKGDV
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
Message-Id: <20261130-omap-mcbsp-tdm-slot-v3-1-f2ab4752fb03@telaak.dev>
References: <20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev>
In-Reply-To: <20261130-omap-mcbsp-tdm-slot-v3-0-f2ab4752fb03@telaak.dev>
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

