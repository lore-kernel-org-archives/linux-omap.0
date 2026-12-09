Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850983;
	b=eLf3bcDn77xCMJwGdf6cAAAj3Fq0bx6ZraABx3u/DdRtE/MAqjVog4PbSrUEn6z1MoW8
	 5+6Aw8GyPOli8POIu8K1NU60GCqosXc3h2iIMWzreyJWfNOwT21d2Vlr82BR/5XZok5H7
	 XYJxv471S/gSZz/0Ctb9qg2TQ66rEXtEq1jkERvqokjP4q5ABtUCmLjND2Qaac146oILV
	 Ht3+H0ArJszQRLzdUOFS80/91Lo5Ylj8yRzYgPo7Luzot9WDhU7butriVwGOkKWoMCjTz
	 dxaTrtY38shQPiNa/7vMALfgDxLmwGJnPj5qsBEWJf3VVE/Nf9dqBbsEkh8qTkyospQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=6yS1NQOPKP0ir4n9nkBwvgOtROgiTcgcltcGvVOC+1o=;
	b=ckZaHxgN9wRBYwslbnQ7GaXmdnwrfG3rBXyogUOzkrqIPow+p8qoVSxwKrqV7AD6CvWE
	 t+g8y7HDvpqt7X/xNMWcRZZLdXyXV5Ws3/RkA6H9+8KbEn7bIoTAyL0Mv0vjlIm8STH/8
	 CrnCS52rZ8E6GCJsj4I4IU8irvZBvZn6dzbCdxNe/knXvJQfmDJ/M71hpA32Fu4JA+jhz
	 57UxlSf7Cmnrq7FXJWWdpO7xAgWV/QGFmvTSlVvnJVstGNDP9yPCJ82Pou05oEkWGo2i0
	 1VZYBluwZ2Ae8nTfESv92OHzLWTPKlNr3ucR7CMffMcJNDgqPNLtxIYjH631efF4UOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=shf42uWW;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13842606A325
	for <linux-omap@vger.kernel.org>; Wed,  9 Dec 2026 21:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13842606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=shf42uWW
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bb5afa736so212701eec.1
        for <linux-omap@vger.kernel.org>; Wed, 09 Dec 2026 13:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850982; x=1797455782; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6yS1NQOPKP0ir4n9nkBwvgOtROgiTcgcltcGvVOC+1o=;
        b=shf42uWWK5ytUpnyOKn+RWroQFRgO+s5/tqkLCx7K+tzwY8KO41kqtzc4gCV+RKiaP
         HiGRzS/a19sz1ilzWWLqBxLUSJBCYnWVVufN2QtSMHSxy1ElGCJbPW2Sar71VlqAga0z
         UrFYFn8VVc3qP/Q4CnzuBKOuwN3u1e8OwWDUMoGT283P0TpYtwfZRV0mpeXl0w7m/uTO
         qzWPHXeWx79Q9++cxHqtIttReG8GNo8KGBXbjjAGvW9egjbiDWPLDWocWYSWaE8DHcfq
         rcwFAVXDuzVJxoRy3XTl4R20CIbYhV2ZO6zAQXFCJW53NzqinpZvtxirLdlCAZ3CT3Jv
         CODQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850982; x=1797455782;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6yS1NQOPKP0ir4n9nkBwvgOtROgiTcgcltcGvVOC+1o=;
        b=mIyZIawEZNwhWPGLljvk8gRmggyzyomtslsl/GkKV+7hO9c/+2yRNpiZbyfRod8wvD
         DXaTwJ2Je4Xf/r6zLsI/4pcPd5JoOKlbyPUB+cbxjKVuAY30iSqID2P6eYdTfqLx6cFs
         LY37MVbEwBqclTEpFKzwLY6J5SKk9kglimpiB4U+a6oS5C077O43vyX+DcjxRZysH3/T
         Nmj7WNhoGtGylnLtyYNRGnEdPcPAWWoievoARC+EDFR7KgoaEkFXox3LBTMRFvnm1FVe
         /jC4Gw0WJpt281l8I+qQMjqLkZ4KosBTLcnxbssdb2L3QQ/BlkvwnUXmLo1nVm36ZjNn
         Blpg==
X-Forwarded-Encrypted: i=1; AL+hErE32b5ZQ3Fey07Y6NmrryiGmXYeeRZIX2srm5urwzzkbeykoFaryqLgGLeva8Z19XmQSzeauxkV9cKJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGOMzvohSirEOTQs8mEI/6lVi+AGd/AYg4siRMtXDhhr2nU2eA2
	Suxg464kF7aTlCSQTGiYy1sFumfHmLUfnXwXfGaBgNoNNKB1iC9BeVxF
X-Gm-Gg: AZFdTZd8lDzn5io9749VrywwI1FgtGZWmB4jo6xZ9/thACLbAf44VH3jhOWsJCMFALu
	Mpu8xBNbpltRgdR+/wD2ExeFA71f9HD/9i8O/EJM8bZIDf81KSI46oVaZJybdlvxDbxptv7J0Xn
	+aNW/LkbA8R4KF27eRnUMKtW5205Q9DIUa964jdnZ6/GixxdipmgxSa+TmuCCN/w4Tig0u09WBv
	kMTgCp1kh79L7J/9RWK+vA6cnl7bVEd3/d2huburecXrmalbw0RoMQITwE/y4sPOxQEq3evUbXS
	F6872U7LOuBoRdazQZpXthWYJxcMc4/iVsXPkdAv8RyABtUeC4hUeOk0u3kgwIf4Z5PktrP5M+2
	KWhsgWn2aiLLHeckPqIs5i95yQJ9lkt5IBHk8PHvERem6kJ0kiwbSW1okDDToXQDF0EADfRHDCM
	blPnPTNYDEMITmHwLmPGSb/RGUT8S3T5ji0gfsO9Zc+bxPdMcaAawvVzTulpntLDP8DznL5hTkY
	+Ivu8OMCg1Pwk1RsNqkyxGn7Sns1xwkwujSZKfORDfCGM/QUaYnViHGvzhTxDJ+8tAzrZMK+6Vp
	8/DZYb0zBUIG9NXNwBN4M5E9em66pnEFtaTSanyRByQ=
X-Received: by 2002:a05:7301:10c2:b0:387:556f:93a6 with SMTP id 5a478bee46e88-389bcc0bee8mr7216369eec.1.1796850981833;
        Wed, 09 Dec 2026 13:16:21 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:21 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:08 +0530
Subject: [PATCH v2 1/8] dt-bindings: vendor-prefixes: add eets and newflow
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
Message-Id: <20261210-ti-omap-dts-fix-v2-1-4b0904c4688b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=1338;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=otuYLJp67kBClJmtJL+uMclcYRU2ubXRlw4CaEDiyOo=;
 b=D2z3ZzwdiWRCom6jDxYf8qc+0G7gNR+++URJmRuDHC/xC7W+0YsY1m4EPKxTwci1r0cG6sO5g
 AcnS7ulN69KA4o5XDdIbmeF4L06FZEi/dL/YubPB8vlifhm/IwFhuJz
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Add vendor prefixes for EETS GmbH ("eets") and Newflow Ltd ("newflow").
Both vendors have boards in tree but neither has a board specific
compatible only a SoC fallback. These prefixes are needed to document
the compatibles for the in-tree AM335x PDU001 and AM335x NanoBone
boards.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f10..447f1424bf9c8 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -505,6 +505,8 @@ patternProperties:
     description: Emtop Embedded Solutions
   "^eeti,.*":
     description: eGalax_eMPIA Technology Inc
+  "^eets,.*":
+    description: EETS GmbH
   "^efinix,.*":
     description: Efinix, Inc.
   "^egnite,.*":
@@ -1198,6 +1200,8 @@ patternProperties:
     description: Shenzhen Netxeon Technology CO., LTD
   "^neweast,.*":
     description: Guangdong Neweast Optoelectronics CO., LTD
+  "^newflow,.*":
+    description: Newflow Ltd
   "^newhaven,.*":
     description: Newhaven Display International
   "^newvision,.*":

-- 
2.56.1

