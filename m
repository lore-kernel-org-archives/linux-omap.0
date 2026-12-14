Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259285;
	b=blC9MrZaEtL4sUrK0vizqp6+jzvC/K3xYF2x87B9jYOTYdqnmRXZDafqfWI+56d5Qt/1
	 oFQGVAOYACmCG3L0ld4q1mtBPJJi8Iu9Hsky2Kh89bROZKBfygDriQzNL2ILXWWp+cNcb
	 GjXdDNueU+G4uQMNgzxfH/yzxs5ziWNxFLYohLL6ZvhhNvjiBS8XW7RGptmKuQzNezc6R
	 YEkndypa2eEwnl6Owmb/IY39e/G6Frxyis+TPtvE/Ly1m3BP9dSwO+u3mcP5x02Nd1NZo
	 58YexvCTscCvcbLdvmo3a9oRieJvrUstiE2sRERLB3DcDH6MmHGaClbIynM5ZD5Wq0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dpEVR71i0SzQg2t1NFKxE+p3yY7EspwK72HYjBee/g0=;
	b=i6LUZ5cnKHaBC6zpkecehdFn3YUBkovn70emIilwnPZBTcH2REm+BUEonOBQxmQS8qHS
	 c9nL+vX2lpchgM1Hqe3+2fnT+r1jq9oFFp2gUspoFmSZacJ2df3NpiWyKvdO7UwNFYGZJ
	 6D3K8d51utGeWoYujakSJjre0TR7K1DsmN17j5Mly9rZi+eydE7QyP7/qtemspuCLlaAi
	 HlwD2wsayJbH29XTJlYYKRZ8iiTwg3Tfb4gHa5hUK6MlA8QsiGWKegaML8BC3t+/xteHw
	 a2UBFv9MclSol7j+EHZmD2y+WZuv2h1s3N8TVvKkVZGPmbu0yO+b3tPUDydmysg+11A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CNy+gC6s;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C96606A327
	for <linux-omap@vger.kernel.org>; Mon, 14 Dec 2026 14:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C96606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CNy+gC6s
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e47347279so2121556f8f.1
        for <linux-omap@vger.kernel.org>; Mon, 14 Dec 2026 06:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259283; x=1797864083; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpEVR71i0SzQg2t1NFKxE+p3yY7EspwK72HYjBee/g0=;
        b=CNy+gC6s70zlv5UwU5ji62L+a6FyTSo46SLtB6shCH2532E8537pL19bQhjGwtMEie
         OeDp+MsuzadJNwXlB++Ho8E37Uo1qJbR5tDGd+8AE54JIbRqspvjIqDYagJ7prem2ejz
         HzFSEIb+23yZVDyub1NBubEs4ojyPh9cSE2YVduz2xVKG8HDdtegGtG5S2wZ41lgAJsv
         d3soggw++E3DnWXDZl8LWtytaa5//LfYpRW1D1Y9dp7it+b5aGqDZxHy36oMVW5eB9Fd
         /jymi/5UZRGdTB8zQC+a4V2eVb+SYL6OsdHAxuMCemUX7UwVeDCgXUEfMwSVru8s/GAn
         /FgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259283; x=1797864083;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dpEVR71i0SzQg2t1NFKxE+p3yY7EspwK72HYjBee/g0=;
        b=sC3T5m47GC5/JEtxY9fm4J81SS7kBAwTv2Wmy25rG3O3z/YWjJE3LR8ee75qS0pVU6
         JJeajcrZJ15+gyYweDze4SJgK88AZw56e9m9KgLXRqT4UA4qr4Hpdxo95qSURrhvkhx6
         ttHn6DLgqB46ZYKKmNTo+r84/Mcuw3A1G7rPELeYyjGeUYs9pBAapNEjuWR1wYYn3v5z
         C+rGCt0yQqBQhW8yftTQFeW35C45CuSzARaTOm0QaQfcoIvgo09E/4BwH6mNRUz5AykL
         xUWFz7fPD9J3SyewOGdKjy/lrNe+Hic/tZ9R/pVbTEGeGbn3kJMJ8w6nmTN25seEbwH4
         2qMg==
X-Forwarded-Encrypted: i=1; AL+hErFdz9rIyBupkPMHYqQJok9UDzH7vxyuF+A8Cg8BaoE0UaZaDvbuxc7jXjwwSC2oXymj5y0ze54AZJ7E@vger.kernel.org
X-Gm-Message-State: AB4q+uEuEp4lYNkLmzg2w655XYfG1Rkv+4BV/ahmr2QOSXcQ+GuEW7Q4
	5ZWxbe1XLM+pQPGbMpDkohgQ8nq+GtEiFOwE2UDPme2i7Yy5t9pH78LJb71Ql2pVK4Ko/Jrulia
	/pirM
X-Gm-Gg: AZFdTZcrZYXETfb1WCUkDTu1V2UdkOop4xg4ap1q7JBV9OFmPll5aesSWc3ht9NF+gY
	n78giXLGqawf+Q5OKpBaOsZDEw0njAVunsN6Z4jP8ZON+opfaFX6NxV557VUGbVTFLVxVBKZLHC
	9bxZUCBDdvpSbOf1PZQbkAX/Gkr5gG3/+G7XkpOGcQujaXbaBOB0Aq9FsLADuuvUKhDT7iE03SX
	hmgs7wgKVROLl980zdeP9uIQ4jaOyi/foI1xj9Qudmhh764BLem8TwgZb/INrUBv2+e0q91zRiE
	2DfIaFHhzPjfWUthTjaL3oxd+YVCIb683tADS+PI5ohOamxg92FxziXhOuPc/2jFhgUJIvT8DeG
	wS7XifcqEbNxfoHwYpSoV4WVU17oBsjs2G+6lzf71P/yS76XQAPt2DUkUMgHdG7Fx826DGnGUUE
	N+njVh50AHcGN527fwNm4gaBgoNWbt05hLrzJMoxH/nkIzJfzYode4XYqXaXyYV21pJyMwnkplI
	SPlorTx9as5IU/1f6ZvONxOK+3hh3NA9hpa95ISYF2Km8D8iF38s9B4a3UuDL6rpVCF2KxHUOeW
	CMMPFedVqR2E0zgYN1aunxuyzh4OdaqQGNGUwbUrfkTsBQ3IRlsUuOZYn8R8JAuE8tTMbjlLyUd
	Ct+VmnWES9Ow6bLDezxDbp5eAS8FzQsbtJ3bU4g==
X-Received: by 2002:a05:6000:1869:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e557100690mr11234922f8f.6.1797259283385;
        Mon, 14 Dec 2026 06:41:23 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:22 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:41:00 +0100
Subject: [PATCH 05/10] dt-bindings: hwmon: ti,lm25066: Add LM5066H1 and
 LM5066H2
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
Message-Id: <20261214-lm5066h-support-v1-5-d8d49ec150d3@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=3906;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=dRE1v9Wh0Ys7wQHM1hk+prmK9Z1SfezxSzLgir1+IRs=;
 b=81r08KAwWqfdI3M9HjaYNbrizEFIFoebk61w4F4zOe6dXsw65VZ30XrzQsvOWJqKxLCXpde96
 EipPieh9/7LByA7yaRPThPCgYvGVYChx47cd8J8zQacpA8xyTOyigxN
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The LM5066H1 and LM5066H2 are hot-swap controllers of the same family,
with a single respectively a dual gate drive. Both are identical from a
PMBus point of view.

They offer eight current limit thresholds instead of the two of the
older parts, spread over the DEVICE_SETUP1 and DEVICE_SETUP2 registers,
so the 'ti,current-range' enumeration can not describe them. Add a
'ti,current-limit-microvolt' property for those, and a
'ti,adc-full-scale-ratio' property for the current sense ADC range,
which selects the conversion coefficients as well.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 .../bindings/hwmon/pmbus/ti,lm25066.yaml           | 53 ++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml b/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
index 30e17bca5614..8b88e0bf2885 100644
--- a/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
+++ b/Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml
@@ -15,7 +15,12 @@ description: |
   controllers or eFuses in various contexts) are PMBus devices that
   offer temperature, current, voltage, and power monitoring.
 
+  The LM5066H1 and LM5066H2 are the single and the dual gate drive
+  variant of the same die. They are otherwise identical from a PMBus
+  point of view.
+
   Datasheet: https://www.ti.com/lit/ds/symlink/lm25066.pdf
+  Datasheet: https://www.ti.com/lit/ds/symlink/lm5066h.pdf
 
 properties:
   compatible:
@@ -25,6 +30,8 @@ properties:
       - ti,lm5064
       - ti,lm5066
       - ti,lm5066i
+      - ti,lm5066h1
+      - ti,lm5066h2
 
   reg:
     maxItems: 1
@@ -67,6 +74,30 @@ properties:
       - low
       - high
 
+  ti,current-limit-microvolt:
+    description: |
+      Current limit threshold voltage across the sense resistor, for chips
+      which offer more than the two settings of 'ti,current-range'. When
+      present, this property overrides the hardware setting of the physical
+      CL pin by configuring the DEVICE_SETUP1 and DEVICE_SETUP2 registers.
+
+      The threshold also selects the conversion coefficients used for the
+      current and power telemetry. The CL pin state can not be read back, so
+      when this property is absent the default state of the CL pin (tied to
+      GND or left open) is assumed, which selects 50 mV on the LM5066Hx.
+    enum: [10000, 12500, 15000, 17500, 20000, 22500, 25000, 50000]
+
+  ti,adc-full-scale-ratio:
+    description: |
+      Ratio between the full scale range of the current sense ADC and the
+      current limit threshold voltage. The wider range trades resolution
+      for the ability to measure currents beyond the current limit. It
+      selects the conversion coefficients used for the current and power
+      telemetry as well.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [1, 2]
+    default: 1
+
 required:
   - compatible
   - reg
@@ -81,6 +112,20 @@ allOf:
     then:
       properties:
         ti,current-range: false
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - ti,lm5066h1
+              - ti,lm5066h2
+    then:
+      properties:
+        ti,current-range: false
+    else:
+      properties:
+        ti,current-limit-microvolt: false
+        ti,adc-full-scale-ratio: false
 
 unevaluatedProperties: false
 
@@ -95,4 +140,12 @@ examples:
             reg = <0x40>;
             shunt-resistor-micro-ohms = <675>;
         };
+
+        pmic@41 {
+            compatible = "ti,lm5066h1";
+            reg = <0x41>;
+            shunt-resistor-micro-ohms = <500>;
+            ti,current-limit-microvolt = <20000>;
+            ti,adc-full-scale-ratio = <2>;
+        };
     };

-- 
2.43.0

