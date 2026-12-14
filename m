Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259280;
	b=coxtd3L4yuEcRrI91Vi3c7vahLBHCCrik8r2SL5t+CWPc3kRFCdyeGrFszA4GqGP7LTM
	 MGH+5O4bQRXJqlyhx8Bg32lXNNnFotAhwc3bhtNZ4B2amsWZ7XbaQ4r9JD0Iz2JJeREgY
	 0s2CPPhXxqPeK//4CYJlc4E4OWV3KA3rMfHk3x+J0V7XP1A792Rm6379jjyRsaub4N//+
	 oDRfQsnBnE962oeeiro31xBAggkbGYaCduqRpOgAVgMNFyDs9hqmcTyBPeNKkQkkRu+U+
	 MY9r+Xm8+qCR08dt5KcdWS2uad77mKhAsmzEqV/+hZbAKMEjRnbpBrsnZCk+EztCmtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0+E5lcrHJEe0NuQXFzkXXK9JbiFmuxQt0bCt+kHNpw0=;
	b=E0acAuIeS9iTUmytexQ79aPMnf4ADoKCa4mK+SBoRR2TIva3T4/HPpul1eASJH/W5Q1j
	 F9epcm2sttFPa1eWT5xzDaRIoCAurmx0ZqaOYLK5ZMatnUq9Zej77LPUSzD/nnkaU1OSA
	 EsnLjTQQ4BU9abEemWEH1JUtPfKNXz7jv51YtEt0Sd5TegFsrUq6kAEumbZqDw7yEGryC
	 IdRdYQ0mnx8rpAPzlNGP3SWYtYT55/v09BBxnmkz8pi3BmbHvtbNu1LHiIEXhCu0430Sw
	 FJ8HVVhwbq6bwRpCOfZDrzeO4+aYW1Zwle7xr9Y4pkv2ai4X9aFjd8tE21zQcENH0MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dra8wfc+;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A8F606A339
	for <linux-omap@vger.kernel.org>; Mon, 14 Dec 2026 14:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A8F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dra8wfc+
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso2768114f8f.2
        for <linux-omap@vger.kernel.org>; Mon, 14 Dec 2026 06:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259278; x=1797864078; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0+E5lcrHJEe0NuQXFzkXXK9JbiFmuxQt0bCt+kHNpw0=;
        b=Dra8wfc+MvT6wHU6e7Dm+P7LC7oVPbGfASNeemj7q4J7s9tDfCqcmH9EoUbzjtvUnI
         4DwB2PG0WIR6jwrDOtI8wV9EFyddXt3k3R7I7OgwtPYC9UEkXtRIPU/UhFFL/XMXYZid
         rmQc59b20Wwdh0OZuXgpcdVhDdMLT33bgq1nbqQeHmnmq5u7RO4vtLLmt44XOmi2f03z
         2xVde/ni868bJnzd14tn1fPqut9qTuS7aXwtxWwUeoEKmBfu/FQeMzYKIgcXMYSY5dqd
         dBarZU8rrMT71m4E8HyeSRKZM3UGylvrGkeYSR6s59uBcd09YFNZrwzeoh1XnIvW2I9e
         LmNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259278; x=1797864078;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+E5lcrHJEe0NuQXFzkXXK9JbiFmuxQt0bCt+kHNpw0=;
        b=ehJ/gukn0WmDl8W7C85qL5C/WSg0jABAgstRbJ3vpkDGBi2dtcgjxzELrxPea8BZb+
         I+5GVZG08ETNrMRdUs+8dV2b9Fawo/4XwXvyCre1PTS3OT+b7JbtN1Pia68aKR7Cfw5s
         db5rqrFBBF/f20eH8smvmPHDtOzxf3ODH0dELtItWuA4j279bYcbCvAzU/3HBWhOymkE
         IaDhtSHAuefigiJMxdUILsRd57d1afuxEAQWHpNmzUfGvDRcJaDhRCdefXJImOnuXzFm
         xPToS+2Clci1I6SEVMie/x6voxX3DJLbcL9QrsQH2ZQMgiEOanroT5AVRvhapsMIrw7h
         ebIQ==
X-Forwarded-Encrypted: i=1; AL+hErFpPOuM0Mex5NhLPq7xxBimDPTts63jKg+31ArQNg2OznhJyQMEwUcPWCCqGE14iocuCgzoEI5flgrk@vger.kernel.org
X-Gm-Message-State: AB4q+uEiKNUc+dmSUX+NBlG6heuimxl+4nOYLtWkgtd5eeth1gv2aYim
	tyiltbFSfF5LoZyrI0fwv43lyBaftoXS34koFKrMf8huM0FM6fR8h+HCFXoM1bVN9P4f8xawsNv
	srejw
X-Gm-Gg: AZFdTZeaBtUiWfzMQIcGN84jVh4KqO/f5uRI9bxnz57zVAMKwJJ8vyjz+QD5lf+bCrD
	mwF6tvUWaAm0k5x2/OMlzWdRB6ceoUqonIDVqXUL6OabUedlypKSyWUE+XxhvQP+VkYKfSSSRO5
	IeCCXvgkEXibElFJ8fJCqvy0Rax5pxf4uzEioo4KRFHnfEzg8mzc7E3rzW4Vr+rgOVW2fC9T/eg
	wOFaeA3rorQ35ne21wU3RGUVOtdBI26LwSy1ooQ6I5IoHHBTunAozHmW/dqDB9GI4Q7dXIcKWyY
	PlwzJy8W6waVPw4PhubA8HLnqj4/xiGwX7xmpAuQVg/m+2PFuqOvhXotbBjV5f3+4hh/mWEHjpN
	sb+Fjnw6LVfz9UQoxcHBAiMuFCdgMDYInFPGJW7qSRgBhWJW1ZesXbY932CbLRjnmAafAt3iby3
	SBTlL/PGv5cDbSX89ny686nvJSc0lmJBkPiWGwyWC3iSOYEqdkQXhsYYkwo/7Lh81+wsNUyKZ+s
	jcNEyI4UWeNTw6NsbVFxgSuWh+gofm4IiGhEmKxpvfO0xchEoyx4dxO15gGK6kRQo+RPCpPJJur
	TEsiuVO7WmT3PUR3ERMuCFDqHj5tmKT5fsCYrVK/qZ83L1fhVe6jXea4ZTgDC0G7r3733DIxElp
	iC7bqbFkivtJbCFiw+2lGupWwjKG3iI7tNmFQL/abhcTNWDBUS7KMO2SCQ5w=
X-Received: by 2002:a05:6000:18a4:b0:4e5:3ff8:841d with SMTP id ffacd0b85a97d-4e5593b0d63mr12398392f8f.15.1797259278141;
        Mon, 14 Dec 2026 06:41:18 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:17 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:40:56 +0100
Subject: [PATCH 01/10] dt-bindings: hwmon: ti,lm25066: Describe the CL pin
 fallback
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
Message-Id: <20261214-lm5066h-support-v1-1-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=1873;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=m00AVlkzXUYtG+2HLTeoBLd1UgJopLaFZutPRTVLE+Q=;
 b=mXJTnT+aHobNIwgp9VXiMPC1OMS78mltfaW/zKKIaiy9pMh+3pElpPLSsTqH3071zHRYCjSbY
 +TRC488jqFfAqybJO/5Y3i4ZBBCBS5zEK++3EVKhg239uMB7SZQbsNg
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The current limit setting selects the conversion coefficients used for
the current and power telemetry. When the DEVICE_SETUP register is not
put in charge of the current limit, the CL pin selects it, and that pin
state can not be read back over PMBus.

Document that 'ti,current-range' is what tells a driver which setting is
active in that case, and that the default state of the CL pin is assumed
when the property is absent.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml b/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
index fe42daabaaa8..30e17bca5614 100644
--- a/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
+++ b/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
@@ -53,6 +53,15 @@ properties:
       the DEVICE_SETUP register.
       - "low": maps to 25 mV (LM25066) or 26 mV (LM5064, LM5066, LM5066i)
       - "high": maps to 46 mV (LM25066) or 50 mV (LM5064, LM5066, LM5066i)
+
+      The current limit setting also selects the conversion coefficients
+      used for the current and power telemetry. The CL pin state can not be
+      read back, so when this property is absent the default state of the CL
+      pin is assumed, which is the setting a cleared DEVICE_SETUP current
+      limit bit selects. Note that this is the 25 mV setting on the LM25066
+      and the 50 mV one on the LM5064, LM5066 and LM5066i. Boards which strap
+      CL for the other setting have to describe it with this property,
+      otherwise the reported current and power values are wrong.
     $ref: /schemas/types.yaml#/definitions/string
     enum:
       - low

-- 
2.43.0

