Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189487;
	b=gXtfsuZ6+9/CUpcHF5JseCe+RJ8IW5BApUY9SAXsBR3cdUxIvIv7YRJAw+2tS1fOcXOO
	 hadGmt4eGRwFdQ6O8opBtY3wuBvdYx7ln1cNag2D7OljIYa5/PVdFwAh4R8tMMKtkuecB
	 NLDEmCtMC16WGJ5Gq1ChVdfbtGlMZcJvWKfQ0vZpzlCeEecAiqcMv1X8hA7RqG8ef3KQe
	 wxJ1kNLXdXaUQgqisfL3BYe10lCdGjkyTya+6+33e/DQvDNeV3pgDQ96kA6R83tWh8wKf
	 ATKhf56XmVyDOjZtFKI4TMzYS34RmJZSuvsxwCM7xdMKDE7mZcC6r+vCTnkzOoerJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
	b=kPKT6viFdVduorKmA3nP4k2O7zCSPz3T5Y26/bWyKBfpKPaPW4s/cYOCsVxpZdsC7pZb
	 C2Nl71rKC6p76ZNEw7irTOu76vzU7WCDALL3g3XP79xUfsxBg+nyyYohTGh2AmphR8fHv
	 xrgLUF3r3OQby5N/Y59jwc4rtiuGteh7jIMWaQqX1jzGl/71bNnpRL+i7Fc4ePyFrTOfM
	 ufAMt99qxwqiTaTkZUqjY9RdkMXfF2uKsMIY56wAd6AbH7V2ZM8KmvS7FdycGVunDZHh7
	 Bu1YC2xln0pgL7xtT7+gjixg0ZmhBTs3WasIDJuhR09/FwhO6q01jhXx1CXysnw35Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VA8bSSrL;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369C7606A327
	for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 19:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369C7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VA8bSSrL
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bb5afa736so359903eec.1
        for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 11:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189485; x=1797794285; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
        b=VA8bSSrLW+wMhVrjOPqN4fGwaPUr5PPj+aQdiFoL7Ki2PzykhxvMWajWZ6wxgbgc9W
         Kwmqw8KtH53d8LbcEpmG2eiXMDg79u0PLDFGmAQmmdDBs6mjEte7l94HoZC+aMTMU1v6
         NYqIq5LiDZzk3Wdt3JHf63FFmVAu3DEyEE+7WpSiW9vgc4tKFqgplzLQR6UcDkOclJTl
         SXLeqR2mp+Wl7lwTY6wJt/N3gFXEMC7uSbZoBo/TxqMXYNsWVAVlcPt1kS+9srknW8GA
         Qz1DIovS6WaAE2RNLybQUQMJvDob3e1BOxJu5DYBrWLKPAnQKPbpL8q84wIIvci1j36L
         4ixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189485; x=1797794285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
        b=hNU2of4nXztu6Ji4LPrjQIR8OZagk4MOSPHroDAYGxSe9LVBP/HGrhPdd2+6oJBw3l
         a9d2F1YQY7cKgs0tp9j/tMZE/yJQWrVHbmf6fV2hcGqDHk9R6XKST3M2zfZLdKIOXR2x
         f2DzwnaP2TB4VxQvzrs5KmJnIV1a75W2sbGgoMcBs8mEBYx/qSf2etw/8k1nCGsacROX
         LF6cqWI/yO2sEsClEtrk9Mv6kXpe81V6KbYnw3BEvDfbv5zI6dJ9ayKEuigf6ErQh3nX
         H56auXBMgrP9iman6Xt+nQ3wpWUWP3bKxPUGag0vcgJuXjFkUR7kyqtw54DZQQDPgRyR
         PJsA==
X-Forwarded-Encrypted: i=1; AL+hErHRfuC9yvrq7mbg4WYmEGYBC+pSUGA7oD8Bght8LEplrwN9FN2MZ8Kkdlc3OGPcdsgb7QHg6RS2Nt0H@vger.kernel.org
X-Gm-Message-State: AB4q+uHPPV7zLhMC6dX+b57vCXybd5YpyFPRHUNgUkSskSDqeXBRz2Iz
	q3N7DrH+LeQYLXRJnT6b60Rk7jY21UNRE4ABSJV93XvEaIGbAuXNk4VI
X-Gm-Gg: AZFdTZfpQ0RxnyN7NfxEWSFn78G35M2UIOPS1BZRzVO+WHdKRc/j9iutxHiJ6VvQ+2x
	uegYKBSKGdQjw4hV4sLEKOq1j+m6kowS/Z0gOKxbY0wG7FJS0jCVLd5OAMDiXJ08SZJsgVwnlwn
	5qMMDwPHKsqz8X4s/dEp/AqGFMxWMnKha74H1tmrvl3EoVEJ70ZGRmLJmce4xTBw+k+K4jbDKlK
	sS04yuZ/2dlfSfU4973vOBTcjkGduwYL4PnY2Kz55UxGCUOIwzQ/HuuvO3tRnwlWrutvpKR7+ij
	fhQWLXeiOKzqdH5WcFV0yKtfPbqUqFDWtkST4xqeKb1R+ysfGw0r+v4djp0LbQZjDUe93rJV6ZQ
	jdFD2K+ea5WmuGSgjiI3BPrirvDM8p0sid2T9YotkOCONhIF9ju6u/YVowqqcGLoO53KKqO4Npd
	zsZY1U8+Aa9ICfpPN6OhUiop0HvI/pfXfhGrlL0EUbj7C4Wz82LA5/IffFFs2/QrkVRYKC8RrPX
	C/Z9+MUTt0mSSVMLQ/gjIjqWdp8y2sJNmh2lWvqdLMaFDHIRhbDxeA46pSjHDTOOPBNtWj4+nGC
	q0Owug+spD9YOBd4FQNdyCiLtK0Q3nZak6HVJizkdA==
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr10411614eec.0.1797189485325;
        Sun, 13 Dec 2026 11:18:05 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:18:04 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:49 +0530
Subject: [PATCH v3 8/9] ARM: dts: ti: omap: omap4-panda-es: drop redundant
 fallback compatibles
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
Message-Id: <20261214-ti-omap-dts-fix-v3-8-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=897;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=SmNs409/H7+v1efIkeAHUNJ+HwrPcpf9Bgf7WKxy1H4=;
 b=p+SCJ1c5jMfh+6QWgtzw81HQqRUUBQAjWlN1z+nID42fr+RA1gxOTqKGnEGNc1Kz4H6u/tGYY
 4dfKVpkJNsHBq4EYcb7mLR+S693n6vR9u00IMNNx5fGQDz0FOPtw+gT
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

PandaBoard-ES uses the OMAP4460 SoC rather than OMAP4430, and no driver
matches "ti,omap4-panda". Drop both redundant strings to match omap.yaml
binding.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap4-panda-es.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts b/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
index 70c609811d119..2c7de0bb02d55 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
+++ b/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
@@ -9,7 +9,7 @@
 
 / {
 	model = "TI OMAP4 PandaBoard-ES";
-	compatible = "ti,omap4-panda-es", "ti,omap4-panda", "ti,omap4460", "ti,omap4430", "ti,omap4";
+	compatible = "ti,omap4-panda-es", "ti,omap4460", "ti,omap4";
 };
 
 /* Audio routing is different between PandaBoard4430 and PandaBoardES */

-- 
2.56.1

