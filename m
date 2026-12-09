Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851004;
	b=RyJeFojLGmcmIDIsJ5k2luuMaOQYbQ57iO5rN0eQjSAD84V9j8Ani88g5G78IPVH4kL7
	 NZ131ZYwvkkIqstjOOkXGAbHD0FtzvCu4QLzBNFSdVv0irI08ENMYuhB91PXG5q+919Rn
	 zD6bQtPiUkjzwct0KZzu7xjPwlEfRL41l37bsE4XpUZGG+tjho65lvVknJ4SuE8JVjM+O
	 YjPeAEoHJgw/FX9/uXCgjQqK69xTBIEcVdOonMrKgyxrdSoiWNABcMvDLFJnchh54BIGX
	 958qTykXoSlKJGlWKvpA2U1JPc0chLyaDGPDwMOQlshhfew2oB7+HgIlRGIdKojz4Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9ll0AW8qmwsp9OMUJHNiT//ahA6shUqOj/1fYY6p39Q=;
	b=JS4jJxjD34pE7DZAq/gf+v1mvOQhWo2KHo02Zl0Z6zUM4m7BUxjBHvXjKu5bFPkAC6Hc
	 IVKPRuaKBr19Vu+ibSK6xcp+QDWZ1tvS8AL2Ed+qZa6q6J707327hd5hB0sbNxPHM3v5I
	 SjSIQtekEDAx7tZnHhtzRcRJQzWaoRTSfIigqY78NDe1NZjk4Gk4KNYIcoXxG4eICW8BB
	 /n8drvDgSyXRgc9d7QX6dPdYFSGR+/Bpt/CDVmnP6cWLcFKbt4j5nYJ07IwQNepsagRxu
	 9rVyPSUOX/4pBOdMQxWFSwEmoiOyK+vCr6Xlz4nVRdJVDwdbfWPujsJHr4iy93SYZzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weNtinOc;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB434606A329
	for <linux-omap@vger.kernel.org>; Wed,  9 Dec 2026 21:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB434606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=weNtinOc
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874e580e2cso284254eec.3
        for <linux-omap@vger.kernel.org>; Wed, 09 Dec 2026 13:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851003; x=1797455803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ll0AW8qmwsp9OMUJHNiT//ahA6shUqOj/1fYY6p39Q=;
        b=weNtinOcMDkOABX2bUP4dxRO2ZWlCm9MKp6/gHD6qqXFH0wPewnty7tVA0pPQmG1E9
         GrKqTcyMi1iB03HTFlE51leodiZ/xm4pbGkxtXi7kX2sSalR0ftP7gbEI2r/mvZco2vL
         c3ju2pm+1Jiskt0ZjWdyIGL8hus63mqIpDGsi5+s6PjBKx6LL7uXuEj4xU3rhZTSMe+G
         KGHucF0CuNC8zchORDIgcvp9+l2W+S6pzhXD+xUCnu0WtoEu2z2kHn8a5rleHxl7LtLw
         wRXJLwtZoynwMWp0dF9HOc8mxykVog1XyJLc0kFB7jdLVWuwMezjaxHbnrKiPMuF6BVD
         Z4ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851003; x=1797455803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ll0AW8qmwsp9OMUJHNiT//ahA6shUqOj/1fYY6p39Q=;
        b=w13gwre0eHF93ByB74QRHxg3u9HQZ/80ln+ppu/bU36cQLo39X7Nw7JHDL3wISajI7
         mbereAACQwevtrEyRHcCGt5vASQsO9wCDrIOU5TNS4FCTqzkxaW0h3pbnXesi8icEO//
         S4gMHO3hLwmnTOKwus7nCBzHkK7xgF5MW60HAwHUrXNZCQwVprU2BpkaQr8fkVSMuIRA
         8/HEgwv4KoW0sfdkmuuLLbrqVz/GetGG1rEyyNhf3+wJq3rwFHbBah+cXZwOgB8rOnwh
         66RSQjXvl5GadAUFs4PMY2MZiQ6dEM4WWzU8ErMG/jbkswzqbjgDGJACb2iOzRVXSciI
         5d0w==
X-Forwarded-Encrypted: i=1; AL+hErEuopawKynXUAXdxX4sOvy+7c66WYpD2OKSk1Xy7Z3Bl9HasUWDQxTawd5MFMTpenJbYZwFIMOpTALw@vger.kernel.org
X-Gm-Message-State: APuU4Z8Cg8Le+brQKtZ4USHSI9lwWV7gMwKnKFKjy4d7v3sCr0YHvWm/
	JxoCAcO/vuLcoauqW7pWfqZ+QsBcoMVmf52M0O0ojS3HGS0ZFbpK8ZbC
X-Gm-Gg: AZFdTZfiLQuJlv7qBkNvcyzffqAcwOWDx1iS14eaOXfcpP9meG9qOEMFrR8F3m3IVZM
	FgCJg3VDsajImwsKIPxGyAloxX3oK17ywjZ3oWg7RX1TCX3FtAdAUU+ZoyZ8cGkFKXbUe/QQFnN
	t0esXZnxRD4RGfT/JU2SvWx/qzxjd8vGwKXQHw4BMwGnJmdrc/FVUW9p2CzKjWprsHcTGV6YNjt
	9Q9EzKIPrFPWVe1H6K8NIgfCqYguhdOP4xCuCs+i/LoqpS8hDyUsEDNgbCuKEr7+OxKTj1jImgK
	rO1NV+G/PmXqqPRhZImCYVsx/9grS2vHwpo/7s8nJL2MHlzNASqQ46qL624CtSL12DfcDrCWjof
	U40SCK3AyK1X+UF/pOM3yFnU8A7qTdFkwCkUF4IGuVtochFB2tMK//Jalu+gjfukrTjcWJU0PTd
	HZJ3Ke9nzaHCABF8NxQ5Hm/6WrxaO0aaD1/V8BkcceJXSAlk28njo2ssfEOoR9r73DzraPdhWYU
	cGew78CRd+BPiHreFuAziG2XDlNzDr0i4lvH3jIxa75a59EWWC/UvhOLcw5fre+UYyqZJn4gEF/
	WVCW2x2ACcpaXv906TmSBrnp9JQ4rjKeA+AX+ngRsg==
X-Received: by 2002:a05:7022:b1dc:20b0:1b5:b37f:4934 with SMTP id a92af1059eb24-1b5fe6581f7mr4729137c88.0.1796851002262;
        Wed, 09 Dec 2026 13:16:42 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:41 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:10 +0530
Subject: [PATCH v2 3/8] dt-bindings: arm: omap: document missing AM33xx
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
Message-Id: <20261210-ti-omap-dts-fix-v2-3-4b0904c4688b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=2195;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=3ruLWFkSkCILflg+fD02Mr3r+n03eUUGiZ/z5I3kmG0=;
 b=OVp5BWcoklklxzjIzGZ8NQSgvWA3xHEB05KBERTQW4+NvjFXnVWTQw+w3tDtMU2SaRQDvxXOm
 wEaSoYMYtS7Dk0DHM1sYVhwN8tKq7A2brXqwTNoPaTeGvVT0tC7KrST
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several AM33xx devicetrees trigger dtbs_check warnings because their
compatibles are missing from omap.yaml.

Document the missing AM33xx compatibles (Bosch Guardian, Gumstix Pepper,
Moxa UC-2101, TCL SL50, BeagleBone Blue, AM335x EVM-SK, and VScom
OnRISC), and for boards based on the MYiR MYC-AM335X and Grinn ChiliSOM
modules.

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

