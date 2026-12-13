Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189428;
	b=0gN4DBD8o61qAxDDoa6ARpG8D/pUeZNYdpuenhh98z5P2RoG1wY8SlBGsOZsbQ/p+rtZ
	 HJqq6Bl9jl5zZaU8d1fWxrf+pnkvzkTXqIFbImOPNze/rHTcjcpCsI89jkVECUX+jlEWe
	 7HXBmGsBt2QpoSmP4TLF2BuhTvFMdmjYxDDy5RkYnBa+2ZZQKP5o4efiSU3zox79yVhph
	 UM2dA4FL/JCNqDeEzptUFvWcYxx6QKJnD8nBDuvi5GK8uSQimV68HDhY2TR6PWRdu/LBH
	 UoScp7wFLt+UBXCG02OcOoaLRhF/7RwD2hpBqmNrou93YRv1KTz0C/ac/wgOSEptufA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UeRRdKQkXrAfNbMal9HvF/HfWqVpK8yomvuYlBWMEAk=;
	b=5Ch7+2HQF1qKAOP1AFV+CiCES0R1RnvGSzaItNrv3xMsjBuGcsNZ47nlXVpct8H9lUbO
	 FFPARxqQ/4ygwW1EsvWN0C7atF/eOOb8Hrqtft8kG51mrMyPxqe2GEBFwmQjuN++QQfOo
	 DNH/nwGdXlusfd0BQteCWQtbxe4aDw8ttjynuGf2xkvbUPfIsLlaO+n9jCeqGsmIOUm0a
	 CEYqmLbcCd931xH3ibAKbbgt975e6Jif53fQBYz6rDQj7vRZBFO33Gz1aDKg+kZFP6082
	 R0myO/dPOV92+AMRbfYJ2ELF84yX7wuG58/zV8afMt5OyDRR+FzldEDIUhV0RJxycCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTMRZvGq;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66790606A33E
	for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 19:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66790606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTMRZvGq
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387504e3f72so130442eec.2
        for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 11:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189426; x=1797794226; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeRRdKQkXrAfNbMal9HvF/HfWqVpK8yomvuYlBWMEAk=;
        b=lTMRZvGqe/pEBlZPaKPTmhRbWbwZSv1gI2eTfGC4h93D0Zf/ZO3OGMOkQcnnyzuXxL
         ruBiVr0bwFn4SUIbLb9G7Z+EdVWg0/syYQiIrEIkQ4yDqV2iCNPqJzohyiOi/eof7iSm
         139rPNfgO40WcENnVQs8zBZPXBIfDQrqYFdKBFelbjUkV2XH1Z5PjkQz/h2thcmP0xfO
         4OGPIZtt1ezE/GoDQDNvYaTnBsBmwNfeakSEvmPgvsJAn5T12/dDnNDfH0uzlE5HIY2Y
         WygHoRXkWUP3qYRHXn/FAOslYiPObvwTFqOtIs65KQRI+VJoqGSBBhieUrW9w6LhUEbr
         pj8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189426; x=1797794226;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UeRRdKQkXrAfNbMal9HvF/HfWqVpK8yomvuYlBWMEAk=;
        b=jg+oVHJ+ZURP3LGGPr2h9kfkMSup607Yx/MwaA8wXykXVDphRjKsyfF2R81iXzjj3x
         nnxl5mbHD/1VQtgwHYYcabZj13l/AJQPM/i/rscC1F2hXn8Tgj4Kblx7HgxTVzkw1nKd
         oswyP4BIi4qesoyxaJOnivI1nnrckCmWzKifMEr7TezdIaHhLtt9agP23IP9zZpCRvb3
         07KVV+//v+n0C5NiscVfeyW3iiV1HANE2MjQPb6KwKE/cSRDv2SCSJpfjUncmfsFOBhc
         oCsqpuGTtPM7o/CQQMHKuUHpp9tgpj+MwrNavV8qEqqVxwgaFW7gzZ6mLXQjwWmH7sKf
         PuYA==
X-Forwarded-Encrypted: i=1; AL+hErEKF9PzxM/S1LRoWPTrkOnn9La5DivE67uEDmvKJRFHgCalSbiuaHSUXUgoxqH/x79JnAfJhKhkfKvZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFnhDFWQcK7dT83Rs8rJvOJTUHzHOGW02zb1TAa7vt8H312n3dx
	PaT8mM+gUKP6ZWl+5+4vzZONEylLFJIzJiPLBy8eZvSc/CrjlRhph3U4
X-Gm-Gg: AZFdTZf6zmG8MVwnuQ3Ev0a1Vheu+Hef29lLn4tfZoY1Tgfv7uH8TQhzQscZba9exLN
	VN+h8JqohSjhZ0a+lBNabv6XHjt7whXiRdnjUQvlsEflbAcnrPv+7PnRZ0Ots6LZh4J4aM7Zg/m
	V+uZWj73/KMt7WC9eCCA57/ldf2GdwIabcA1Debi3MqrXKtWmIHUb+lurYCbVEHQmo06SvYzhn6
	PeCRWSr/OP05LP4XIYhBLsI+mqGK/k79m2OcPrbot89oQ4dM/YP/PSfB/aJg9xGW8TmyXBTvdUA
	QqTBNzPSIV+9mB5wnJRebXbPkIMKPgpJ0FevL5dFUCtRdPvQH1PW/g1TRdVMkY02RhAoOfRscgm
	D4XLyFxCEktcMgJ1S1AyFP1oEEswW+jUbaeZY0nMYiUhjrkbOOkHcHTsyLtCNW2tmHbEGm9KrUV
	WozJRtC0Pejsp3F3N1OgM+3TMWZrTcFlKmy2H+huRoMnxjlmON4zjKfB25CU/HUdpIGyzP5+iTL
	8XC8muVfDkZ4NkrgCpgHMUxK6dZsfIq5OQcmsdeM8J6k6AxxPP3+bqRPjP+Ar9++5VfCR5U0GKp
	/1X9qM57Q+/hI50jbo4UmdVVr2UXfftPjRrzy9zvTQ==
X-Received: by 2002:a05:7301:4281:b0:389:9ecb:135c with SMTP id 5a478bee46e88-389f4550378mr7649307eec.0.1797189426348;
        Sun, 13 Dec 2026 11:17:06 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.16.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:05 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:44 +0530
Subject: [PATCH v3 3/9] dt-bindings: arm: omap: document missing AM33xx
 boards and SoMs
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
Message-Id: <20261214-ti-omap-dts-fix-v3-3-9d26a909f619@gmail.com>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
In-Reply-To: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=2268;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=gVmeb+HkgAakCJCksaynQNPhFlJbb9BuA5pJMNXn8Dg=;
 b=rEcNDGROStE7lI830p0stcIT+G72yT6oz118jHTHyzlRGjS45Hz+p24VZ1KiBvEjtWg5y07US
 it/IhEANsIbCtDZ+9j+9CweiTdA4ljIaQuG6irlY7GqvTvBFGeUDOjl
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several AM33xx devicetrees trigger dtbs_check warnings because their
compatibles are missing from omap.yaml.

Document the missing AM33xx compatibles (Bosch Guardian, Gumstix Pepper,
Moxa UC-2101, TCL SL50, BeagleBone Blue, AM335x EVM-SK, and VScom
OnRISC), and for boards based on the MYiR MYC-AM335X and Grinn ChiliSOM
modules.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index 80fb9c3a95df5..c97eb4953ed25 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -104,15 +104,22 @@ properties:
       - description: TI AM33 based platform
         items:
           - enum:
+              - bosch,am335x-guardian
               - compulab,cm-t335
               - eets,pdu001
+              - gumstix,am335x-pepper
+              - moxa,uc-2101
               - moxa,uc-8100-me-t
               - newflow,am335x-nanobone
               - novatech,am335x-lxm
               - seeed,am335x-bone-green-eco
+              - tcl,am335x-sl50
               - ti,am335x-bone
+              - ti,am335x-bone-blue
               - ti,am335x-evm
+              - ti,am335x-evmsk
               - ti,am3359-icev2
+              - vscom,onrisc
           - const: ti,am33xx
 
       - description: Compulab board variants based on TI AM33
@@ -138,6 +145,20 @@ properties:
           - const: tq,tqma3359
           - const: ti,am33xx
 
+      - description: MYiR MYC-AM335X SoM based boards
+        items:
+          - enum:
+              - myir,myd-am335x
+          - const: myir,myc-am335x
+          - const: ti,am33xx
+
+      - description: Grinn ChiliSOM based boards
+        items:
+          - enum:
+              - grinn,am335x-chiliboard
+          - const: grinn,am335x-chilisom
+          - const: ti,am33xx
+
       - description: TI OMAP4430 SoC based platforms
         items:
           - enum:

-- 
2.56.1

