Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189474;
	b=G7Gp4FJx4mP37FOuc1sxSPKEI6rXvJ8KYRZBMunzuEovFVrH2jPuNDpfiez6kvWdFL/T
	 6qETfxeUJQHirxxQ8aL/91T4Jmue0PxaWmcLCkkhOlHUms8yoLAi4HNDMbcl7X7AIgMGF
	 rOl8zB3J24s5uGnuKeRHdjuxEQrVa2yuG+xQCKBBdrpxiFF4d3NOythB8fGbL18Ht35Tc
	 pjYpxtDRtyZC8YpZcxFPSC+MHTUSWF7YLWauh5I+5tlcogWIY9gORO1zsEyTNDtqqtVQM
	 TjJ6hKLQOoqWQ1VVkWqx0ZgVbzJ0xrwIGHsys24Eka1mSD3XZphfB3sidODTPs9Vw8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7SX2aTY8JYrG8xLBotg9MbuRVdWgI5/gmOg+v2eXOcI=;
	b=kgXRm0Ed/MdtJU/Bb8zZe+AFmR1ozatfcQElan0NWD9JNqWOLZblqjKfU64CqLH3nbO/
	 hOa8q3Z78V3E/5p3E8eJa55Rp+FtT8wRbaPeO4P0V3SJOx151YIJW3TSTP5KsAJvgMvLy
	 iWjee991zbMqzbBgri6ce9dyWXZ4Wtcw3qrCamYlxl85I7kxW6rJGIrc863buVzSKW9QG
	 O9WYfiW+zC57Ypc3Qe5Ey/Je9c/BfI9WZrDvjHghQYDQVC3pLRA2eHFvXJrEe6u5doLHZ
	 26ZVOYaEqfviL5oc8cVnE+Nu1G4N5wopNeAzCtC5hiCYl73+L86ayH7kJLop0n8zdwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3K7mOBD;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC65606A32C
	for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 19:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC65606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d3K7mOBD
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386b921f2a5so235299eec.1
        for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 11:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189473; x=1797794273; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7SX2aTY8JYrG8xLBotg9MbuRVdWgI5/gmOg+v2eXOcI=;
        b=d3K7mOBDRi8RcqwOP9prR5S9mYpBR09SnZ77NCIDUaXdKrfS6uLAP3b4bAFSaO50FO
         Cxx+C5WWJeazlnEoRMrZ+x0BXf+OaCyIxnWgkAkTfPh04bEk1soBPGOuFFPYlUdLLoVc
         HjvExVqezbdf3+Ce5b3uzNXUpiqAyvqcM2cljWh8UVrDNQaGCHvbhl1jWQ8vIbf02otZ
         JCozvNtcOXCbcCQ3OqPY5N6bzjS82FctvfpWaRv9uznKrslUTUolgU1eC1jFgED6yNUa
         egYc+MdEu0SFOc28QWo2wuSx7dRgrCROUE5LraLsW61tyqcQdm+tAi8Dr+AAkosiWbvw
         wBgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189473; x=1797794273;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7SX2aTY8JYrG8xLBotg9MbuRVdWgI5/gmOg+v2eXOcI=;
        b=AO1dHFrgKj5gJqBXDUPaJ4f9+76PEqHAk0d1WIA+VeXgqbPpo7sl+JoI1TA06n7vIi
         3gPXVCaYfCbKO2Z+iZ7eyOF+4GTmaCeXVqYStALVL/kAGI2hbTMoqc5wVseBO6DUa+QV
         qytihzNHpU9qapGCIq4SQVlUJMcQxX7NXxBryiQ6pMbgB/chQ/9GuwjYON/gTSY+vPfu
         beejiR8Tc9tkS0dLeA3t+bnzIPKGv2Q/v140B0Jpes7oha6G9vfx3lHlb7SNnHDbipYo
         FdveWm6mxfNkgNRiiy8xo4riVaV4fK4PDe7HKWM2UAOuhAZwQDx0/HFBCYdew0cqtYRO
         C+nw==
X-Forwarded-Encrypted: i=1; AL+hErGnwE5axrTniK/MeHZt/ZpKn3+QJThzImyTJ2Z301Z9RWo7O90wSCJPreBTmviaRiP9LklDISyR61wM@vger.kernel.org
X-Gm-Message-State: AB4q+uETesiE8kkhKPfmIwnahLwMpWLfclVfN8k6QHk+CYjokl4XlW6m
	2sKP+j5RQCJZRKSoitTImrydFyO+7a8AwdQ3zlHPWOZ/UTa7hSXQWOip
X-Gm-Gg: AZFdTZc3jwDM+ag3/14m/MrF2YXdzGs/ZOP/OAWNYqOrYxBFt82PkDxyMgeWxHJNhoq
	Pc7z5oatoFXtTPnTHlus/AshwLrT33LeQJwTVnWL4tWH6qa2poNiTOSAFdAKh+dP5notr8YtUSI
	Nd1S8PKpmphcoqJwN2p55WEmHoeK0p9twuwHBiW+hrWP+iani0VWzqSUHkgIk6BENIyQ7D8eTeH
	6r36nobewD6wPchjzxaseHUr97TxV/9b+k/k/GFCTzIXEwzozdPRHpmYleQl/f22ERrV/o6PH9U
	O8FPN2yQqK/Rl2v7MWd5LkaomnsamRVaEumhsu4ssgHB+mfzA46drcrQI+nesndMK4HWgJHwCu5
	FLoQQvbN+YhQ+fcM6Zi8ed+Y28qS4wZZ+yA4H7zkrrbksIQIrVzHIjTPEMGWFjDcF+bad3g6F7u
	d8zOBif2O4Fgyblh1eXOSy+unPe1FTogt2kFyr3PEMbCGZvVoqtWQBHQa1Ins7fVEcgWrs1JjvM
	x6Cs2cZhsapQGPYl1K3oVv4rpqp8xBIZpMd1iFQUMK1fkf+QbzmVJHXxrUeRKlA+CTUyrqfgWJO
	ziHZdS5FGgeNbTgdH4oM4Lz6E3j0XX/gULSnxXYkaA==
X-Received: by 2002:a05:693c:8210:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-389f483b28fmr8444949eec.2.1797189473004;
        Sun, 13 Dec 2026 11:17:53 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:52 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:48 +0530
Subject: [PATCH v3 7/9] ARM: dts: ti: omap: am335x: add board compatibles
 for nano and pdu001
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
Message-Id: <20261214-ti-omap-dts-fix-v3-7-9d26a909f619@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=1387;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=jW7sr5jj3bhRcZ4V1MpuvV9adrhmBatk5n3S4PSQJ8A=;
 b=JI3gABtxgPcTrzyYhMsaxkcgkWe26+e2jRrUysFvtIGPkIoJLqel1jZuM8ulthLTd0g3AL07S
 SOqEOPeO9cOACuGTHOAot5WPiVMGIq2LcoHG7VTkAZiYIASxn/Qxa3J
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

am335x-nano.dts (Newflow NanoBone) and am335x-pdu001.dts (EETS PDU001)
only list the SoC compatible "ti,am33xx", so the root compatible does
not identify the board. Add board specific "newflow,am335x-nanobone" for
the Newflow NanoBone and "eets,pdu001" for the EETS PDU001 keeping
"ti,am33xx" fallback.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/am335x-nano.dts   | 2 +-
 arch/arm/boot/dts/ti/omap/am335x-pdu001.dts | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/ti/omap/am335x-nano.dts b/arch/arm/boot/dts/ti/omap/am335x-nano.dts
index d51cdd6e1ab40..40e60e0abaa87 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-nano.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-nano.dts
@@ -8,7 +8,7 @@
 
 / {
 	model = "Newflow AM335x NanoBone";
-	compatible = "ti,am33xx";
+	compatible = "newflow,am335x-nanobone", "ti,am33xx";
 
 	cpus {
 		cpu@0 {
diff --git a/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts b/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
index 9f611debc2090..c36e1b7922c9c 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
@@ -18,7 +18,7 @@
 
 / {
 	model = "EETS,PDU001";
-	compatible = "ti,am33xx";
+	compatible = "eets,pdu001", "ti,am33xx";
 
 	chosen {
 		stdout-path = "serial3:115200n8";

-- 
2.56.1

