Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189464;
	b=T/LTaBJ9cA4FkBAUiiMoE+5arj4SXTz5lYKqxGZ0/69Ilwvl6PI2BuMv6axvNRVvRvpV
	 M0M5Pup4hkTj31ahEpcq4X0m894a9+GXrTPMqUToYZ6AFhBp/dZzZsTCg01JLXr0LlQed
	 apwvfKowkyfygUDRLwl+4ndSbY353JNBPxWmiPTt4XiHR5U8erVAnhqYfWOCumg8TG89Q
	 4LZHAoZ2kf9Z1iRLpahjrO1++iKHcYpMHSdbzJshVzv+t46BTfJaDerL+ytB3qmP4wnrI
	 vFcJcqQf8ZWwKIfri8IVkkNgBEUlCPiqIFiF2Kq85RnfV8en0YiHLA5gqSLHk9VQLXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rICDKqhIv8o1CeF060U3KxkSf4Rfbtpq5vFTFt7j6qE=;
	b=IFhjHRB6rRwTt+eBL/0lrtU3ij/9bFQtlLwg0YxJiXWMIvW0FXpDuTNRcPBTw+gsaNsq
	 RjSuUgXQCTPHsv3/bc/2FjJRMz+exWeFCCDW+5mXu8TO6UN/K/ecsNo3HuswK9T69XPV4
	 3RWSECJXg/ONMigxxn5R/13pbyRHWIexzQP+mp4LZnP2gLZzPUzpgQZ/XhbQWp4xS48B0
	 eOpSXI4Sda1V+TmrxYyC5bT3gYoEvU8upjLgVWulTNFKmPFyrbIHeq4qw9p7huS1jaNQm
	 KpYYSrQ8kZvWgZjwTRMMKsO5C71oPhjVaEVFbDtoL0TBL23SwY1wf57apSUo4TylRUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TedRS8hM;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB883606A327
	for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 19:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB883606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TedRS8hM
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-389c0b3ede3so190564eec.2
        for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 11:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189463; x=1797794263; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rICDKqhIv8o1CeF060U3KxkSf4Rfbtpq5vFTFt7j6qE=;
        b=TedRS8hMQTlBkiw8+kFBMT9sngQIB5R4Vh9OsVhUoO95kMY2OiEK9XYeutzt753B9h
         iBf1NGYDTAKro9wDStKDY5hw6R+DZMNOdjSshpYmt4Ys7JbfAKPSZ7vN7RImS6Q0WkeB
         SYcRSmE4rLr0B/vlFCdJU6S339I1yzSxQNqcjf224Xu2meUXpBQnBwR8kyqiipvIf+PN
         mtHm2LEy9UW0lNgmkaApZvoHXfpO5DUDdRDEp21xWo37wv6IAUStpTKz8KCJEfdaRKvq
         TezVxzw/QbOPAieXNTqATL1vyJ2B4kmP2nYO69ALcCJ0kRYK8Ra7GTSaKd/yNsLIqc60
         v/xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189463; x=1797794263;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rICDKqhIv8o1CeF060U3KxkSf4Rfbtpq5vFTFt7j6qE=;
        b=hvlVo1ZbDbGUs16+5icA2dlyqmJvbuXCpJGZC2iMQh1PuNW1W+xg3hqIWBfGslyjlm
         Dmj1ZEdBVOX7Q8oStYp1U4G4L2D8EbPxrFqZF9GVPd4CLYq6/tBf53EY5TbopV8+ekc4
         nLYkj7e1B+Tlc7zHHectLHhbi0C86gZ1Oduzg03V02jhUEF5PMGbWciOo9LJkCKt2lqN
         8Mp2CUv5DCLxGxIyn/xJoKawE5XRGpmLh4BMF7fCQh/oe8vyRza9sxXmRox4ijhkju2m
         8rhHpnOJk4O0SFOnYi7TnxXO0/yrBp6TKwYTltqktFW0WtCXa1keXPEn/OlOVo8JQ/sS
         bb3w==
X-Forwarded-Encrypted: i=1; AL+hErEet/SpFAq6THqSwSX3s+8SS3XtPcbDfHS9gloiq+jsmVufJgGPfcsRMMC04gu+IUWgxB73FFGnJ2xr@vger.kernel.org
X-Gm-Message-State: AB4q+uHNLonQNdMw/P/ecSzBdweuw83CAQJImPRwaFgnU6qFVF0ddSw/
	yYzbp1eqAC3cAOL4pMDWxneOkGNJLMR1k8vk75FlXaOXRc6MmVPLYvCE
X-Gm-Gg: AZFdTZeGgZ4qz1EzxnlNF9qm1eiqv6hrgf7e+sVnmChISSfjTdIDvj0ISpoTbBcnQf5
	+fX4BrjjBc81tjFUoI6VqEYP4DBBCcRfLEgmB3nGAQ3AU0N20aA40RiUZrmrAlepFrYlZp7Zfsu
	HwQHa6YIWv4B9LBZJwi6jfar0bpV2nXburA2W48E4+hbc6rsUNuScyDDFGLKT7xime3ysac2WQY
	cLVx/MCEBkj2TxfZTl8/N3sC29Dqj+3qXkNWvcAT3aKmmZM7qU7bvoXT04UgSc5pNKoQBGMV7Pz
	GrdnVdFALuYTqo1FDyQWcyvBE47msRm7EUANuF21ZoLnq0cQado8zGqLZOtNoDLS/0Eqdnqiya+
	daQR0EUJ7xqXuOnCjDlKENG72gNQu3lF+AlwVOR1t3ABx7H3NgPCQDLNzX1bbSC5grlyODvaqVc
	d46o9lpDSttUhU/v162TQSQGOsSNPNAiEo8qkCcblZ8u8PuKdt3IxWx6gMDDgckyk1xWB5YE4RZ
	Lpm9Q4DBDtOJycemoiNyQL0meGgGuNeLHigZhcAUwDQvM/Cx2uPkaxo1whHcDjJ29QDcG01hmHy
	xyfcFxcu7mnhg87sYMJDMMBgXEHZiZRlS8sDONbOOg==
X-Received: by 2002:a05:693c:a7d6:10b0:38a:3c9:cd18 with SMTP id 5a478bee46e88-38a03c9d106mr4693981eec.1.1797189462945;
        Sun, 13 Dec 2026 11:17:42 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:42 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:47 +0530
Subject: [PATCH v3 6/9] dt-bindings: arm: omap: fix CompuLab SBC-T3517
 compatible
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
Message-Id: <20261214-ti-omap-dts-fix-v3-6-9d26a909f619@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=1587;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=d1LeYgrjn7SCfYbMlaXxAGzkjmtkWfJPrN+/8ordZVI=;
 b=J1vv2OMHN4tUaSHjy8yS5FWsEY/kuPpTKhJvsBH7HtMIhmCd41azVzUUs2q+RmuWpdQZj0mR7
 IthmnFpy4avDpQ6UYrRHWSVWmmft2tJ9gY6jXwPxbZVLnEERnuZHd7c
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

omap.yaml lists "compulab,omap3-sbc-t3517" as a plain AM35 board, but
omap3-sbc-t3517.dts uses "compulab,omap3-sbc-t3517",
"compulab,omap3-cm-t3517", "ti,am3517", "ti,omap3", so dtbs_check
fails on it.

Drop it from the AM35 list and give it its own entry with the CM-T3517
fallback, like the existing SBC-T335 entry.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index 0a6047f1f85b9..86c68f118c5a8 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -133,7 +133,6 @@ properties:
       - description: TI AM35 SoC based platforms
         items:
           - enum:
-              - compulab,omap3-sbc-t3517 # CompuLab SBC-T3517 with CM-T3517
               - compulab,omap3-cm-t3517
               - teejet,mt_ventoux
               - ti,am3517-craneboard     # TI AM3517 CraneBoard (TMDSEVM3517)
@@ -141,6 +140,14 @@ properties:
           - const: ti,am3517
           - const: ti,omap3
 
+      - description: Compulab board variants based on TI AM35
+        items:
+          - enum:
+              - compulab,omap3-sbc-t3517
+          - const: compulab,omap3-cm-t3517
+          - const: ti,am3517
+          - const: ti,omap3
+
       - description: TI AM33 based platform
         items:
           - enum:

-- 
2.56.1

