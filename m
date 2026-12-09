Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851052;
	b=PEGen3Xu+b8W8qxM8+X5qqwmBqnk/wcaX5CsGmtsYEiBTGuzDcV3zAyW+ZkxLHJw0iZz
	 kM37nQSpYwOVSk1q64qYqhdbcnBgPyKxfhmB5w7xZ13P3ZeyZkwXP7k84RUI74kjY7vV7
	 fflofx1eFJESRn04BuLNnKSIEISZF2VL/tgVXI+uar8OGu/xM8Zws6CwRPggS0RPn3Y5U
	 oHoKuwThwAT0KZyACuw161yAwYxVmsAM1s36hrNxjzXkkMuVH5ypGdPzSiqRLMJfTbb3F
	 3iU50w4zh2q7iS2BMa3pAzX2uyAGaAkjuHeOoS9FbWEmCw7jJaeKOUpA17j3NKE7Tew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gsaAFBd3c7pwPnoRLxp6tHydOmsWOR7hhvgMMQXhxbM=;
	b=YtMkIPurIHELElwXTcMYB3G6Ed/RvwnIw6q552ImCu58ip6TbQoUEFcDKUZ4e2sleCZ3
	 ELdeDuhG612SpmWy4Pc8CKyGcMl+DJt+ZsUpGNbc4PzHSYGZ2DbUq2nK/h8juLTzFNxDw
	 M7ovb3xE5xcrwIDm5tWpr4fq2rRX89oLM985KGAUFO9thP68h9KxVdFdl1DY9LRh0rDkv
	 /EXaEIx7F2hPLFyyPw7B9pYnt2q2YhKgYO52TGXoQRbH4Sz3DmhBTrNiY+RX9kkA21mfA
	 ZlSkrlYCPBD2UQPacHz1MXCdgOtVkklweH/cnwRRDM2siMm3jPguy0huou8UFGxyewg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYSMUJjZ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE8A606A33F
	for <linux-omap@vger.kernel.org>; Wed,  9 Dec 2026 21:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE8A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYSMUJjZ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386d822a548so227346eec.0
        for <linux-omap@vger.kernel.org>; Wed, 09 Dec 2026 13:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851050; x=1797455850; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gsaAFBd3c7pwPnoRLxp6tHydOmsWOR7hhvgMMQXhxbM=;
        b=PYSMUJjZWzyu/php+Nf5W7wGqXiFBAzv+PT3+S0a6rnO62XPwXMuIljxEacOBl1gfz
         +aorGJko07H80LOyv6gf4NGlj6CxHdLCGY72rXA+pUi6GMfCUu5kCQ8jJnBjCQ0VFAg8
         HCL68JsKRTNoziSd2S9WAB2GbFD7AS/sY1vFY7vCmrGwgYEzkaYUIksCGFCMSduppwHu
         ZssQpaO23KSKie4r7Z3FkBdkJqbtTDgTceLP23ya5EC3IKBRtOMnBO0QwYizK1i4oskY
         H6QuvFznTr3uYo11ymEeCqc46uQRp9H6xV0/Xo8mQ0mqqO/O0Ljsxf/jAXDGhcZlwJk4
         7xdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851050; x=1797455850;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gsaAFBd3c7pwPnoRLxp6tHydOmsWOR7hhvgMMQXhxbM=;
        b=ePzHd9kGGvinRDhi0suEWnIGWepidUiTSKjf9kuJXOVNhu0jLwewMIvNhSb7gUSbCX
         48+9y7lBN4OUoytDQ+Q2xnQ63d3AEJ2qROw/zA4ieZTBOVZ7XymufiSk6Lz3BnMW6uld
         p/GARU/hPNaEvRkUgQBmoOc8BHzhy/plQXpIE99Y0CnkIYaNfZ3Bsh72lH5li+cPlHTL
         g72jZJUme2J5Rdm961ADjCePOFYjVlneJMVQOj8YxmGr/QD1Td0hzeZO/kpbdZwlreov
         Oa5pDd/NoLkacLm8ecj1yISDzYC62RRHaxZ9Q6v8QLRGTN7II9XSok/5hZbheKD3si+X
         NWkw==
X-Forwarded-Encrypted: i=1; AL+hErFJi/FIgBPFnRzWl3H8ntsJi7IKZuQj5TnIcv/oIzo6Wwr+CsfA3HRdJuZIhO0ZiTDiXJld3n3rRqOJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGoM6avpqZ+JACDoAdsSifeHd2zcDcemOsHAjhhrUPiEK0qf/fx
	eohWenb34GqdQhfYIuSb8XjjbVkZVhvJTic/ckP7ABiVraYwsfUq5cNls+VXXQ==
X-Gm-Gg: AZFdTZfQ/yHBSoJkaA6HRH0sUwE1Z1p9g0XYXwwHofYsIytIsZ024E5vJQ335RimXw2
	WVAsulDP0jXtXYIcM4yJt8a2sXoqhqzdCrMuwVvdG56XRJw07m8Ty6H6yINKwgNFvPfPVlFLcJ2
	xJywMAes9bL7qtbtKhZmqCQERaHz397JtJaM5cOi6+JbLaoodmMSqnSDmVoOjyQCsawhSQSn4F2
	nYM39tYHStkUQC8XoXrWH06EYb3ouW3QsRQ4KMIV7zhwdRmMg45Xd0L4yjVF/Su3SHBZb9T0FE3
	AHGqmUgHsG1WpO8nsXs+uQ8D/wlptZbGNPh5Iqj308MI6JTm4bu3XpE9j/aw33o8y2oxM27HJgR
	+1gzpFSzPUl5pl+hqLBQ63jd+AJUl6ojJr7Bl8k78eCW4QD/lSMuakyCkfoCXUjiTFK66ZtCO2i
	iFzTwtLR14nHkcUMpQjqOysAQw2B5vmrmoRmWyZgagmdt2/8NcNb0xpw7WvkBguDFxbCeIjUcqW
	Yn3XJrW5EwxHbu5c8PEAhxkm4XfeRFR4Ra7Q9yBODfGDA0Mg0N+FroqMuC7OR+Xv+QqKB69h+0p
	BGzC43Hi3msHjvjpfuqvZHBGq0Uj9BXeO/V3MViNv0A=
X-Received: by 2002:a05:693c:41db:10b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-389c33baea1mr3675561eec.0.1796851050336;
        Wed, 09 Dec 2026 13:17:30 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:17:29 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:15 +0530
Subject: [PATCH v2 8/8] ARM: dts: ti: omap: omap3: drop redundant
 ti,omap34xx compatible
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
Message-Id: <20261210-ti-omap-dts-fix-v2-8-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=3535;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=jri6nBzGvo7WR0hrKsV9CTp3NHp+rQpMzDIfCM+mcUU=;
 b=QAAHAX9Sk3wQ73cbUUnisb8IJgEkm0GLH7bVRK2psuOq7MGXEDY5BvfX/gPLsGtsaOJ/2VXkh
 YFRPQxBK8HlC28e0Qe+KUCHg5lryqzW65pUf/NyJ/l1OmgUhc/3ZRvF
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Commit 6ddf6c91e6f8 ("ARM: dts: omap3: bulk convert compatible to be
explicitly ti,omap3430 or ti,omap3630 or ti,am3517") added "ti,omap3430"
to but left "ti,omap34xx" behind. Drop the redundant "ti,omap34xx".

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts  | 2 +-
 arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts    | 3 ++-
 arch/arm/boot/dts/ti/omap/omap3-ha.dts        | 3 ++-
 arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts | 3 ++-
 arch/arm/boot/dts/ti/omap/omap3-thunder.dts   | 3 ++-
 5 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts b/arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts
index 0c6f14963e5ea..0a32ccc84e932 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts
+++ b/arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts
@@ -9,7 +9,7 @@
 
 / {
 	model = "CompuLab CM-T3530";
-	compatible = "compulab,omap3-cm-t3530", "ti,omap3430", "ti,omap34xx", "ti,omap3";
+	compatible = "compulab,omap3-cm-t3530", "ti,omap3430", "ti,omap3";
 
 	/* Regulator to trigger the reset signal of the Wifi module */
 	mmc2_sdio_reset: regulator-mmc2-sdio-reset {
diff --git a/arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts b/arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts
index 94f6b7931e333..e231209be3a15 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts
+++ b/arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts
@@ -8,7 +8,8 @@
 
 / {
 	model = "TI OMAP3 HEAD acoustics LCD-baseboard with TAO3530 SOM";
-	compatible = "headacoustics,omap3-ha-lcd", "technexion,omap3-tao3530", "ti,omap3430", "ti,omap34xx", "ti,omap3";
+	compatible = "headacoustics,omap3-ha-lcd", "technexion,omap3-tao3530",
+		     "ti,omap3430", "ti,omap3";
 };
 
 &omap3_pmx_core {
diff --git a/arch/arm/boot/dts/ti/omap/omap3-ha.dts b/arch/arm/boot/dts/ti/omap/omap3-ha.dts
index 19e471eb3b4e1..d4d883f588eca 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-ha.dts
+++ b/arch/arm/boot/dts/ti/omap/omap3-ha.dts
@@ -8,7 +8,8 @@
 
 / {
 	model = "TI OMAP3 HEAD acoustics baseboard with TAO3530 SOM";
-	compatible = "headacoustics,omap3-ha", "technexion,omap3-tao3530", "ti,omap3430", "ti,omap34xx", "ti,omap3";
+	compatible = "headacoustics,omap3-ha", "technexion,omap3-tao3530",
+		     "ti,omap3430", "ti,omap3";
 };
 
 &omap3_pmx_core {
diff --git a/arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts b/arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts
index 1beefc3194224..c2b4c707cd9e0 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts
+++ b/arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts
@@ -8,7 +8,8 @@
 
 / {
 	model = "CompuLab SBC-T3530 with CM-T3530";
-	compatible = "compulab,omap3-sbc-t3530", "compulab,omap3-cm-t3530", "ti,omap3430", "ti,omap34xx", "ti,omap3";
+	compatible = "compulab,omap3-sbc-t3530", "compulab,omap3-cm-t3530",
+		     "ti,omap3430", "ti,omap3";
 
 	aliases {
 		display0 = &dvi0;
diff --git a/arch/arm/boot/dts/ti/omap/omap3-thunder.dts b/arch/arm/boot/dts/ti/omap/omap3-thunder.dts
index c87956c59b083..a0cd06d4e39ac 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-thunder.dts
+++ b/arch/arm/boot/dts/ti/omap/omap3-thunder.dts
@@ -8,7 +8,8 @@
 
 / {
 	model = "TI OMAP3 Thunder baseboard with TAO3530 SOM";
-	compatible = "technexion,omap3-thunder", "technexion,omap3-tao3530", "ti,omap3430", "ti,omap34xx", "ti,omap3";
+	compatible = "technexion,omap3-thunder", "technexion,omap3-tao3530",
+		     "ti,omap3430", "ti,omap3";
 };
 
 &omap3_pmx_core {

-- 
2.56.1

