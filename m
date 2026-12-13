Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189416;
	b=Ewcl5YmdBCw8I09Zff3xYkfo0ZhrnF29kf5dccoUxA/iE6cU6rrOCcmqjgN04Lpzi4+g
	 bUkdnBAo7YUKoonrog3Xtkh8/RkMbGYo+YJVyYD2IIkmiV51fcBp2wxlqedlhDGRNik77
	 P/fVMTY+uYRZFlsx85saTDO1vZxHPVm+aHT3N7pPCrnpLGG1gGIUPikO0EPGXXwyRttp1
	 L6z3TrnQaz7Q0OV4XJoxKxB2D59pcKVQMxbTgTr89zi1zBPmr40heeaL/FBFiv3lcTUBC
	 /76qdNUia1/6L83uJRgaHMJXO8u30Xi/+6l4kB3yje+P0/Q9KYKGZpXNNZcB72m1vJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=jEAKA55l+o7BJN8NPUtI0f+3zkZoN+eMupaVdkFvdk4=;
	b=si2YOhPnnI+4tcs1QloZ78lGX8B5y0I/f/MQSgvrhZsywzW97+9Dp3EK679QJf2ja08h
	 1jmn3465gGu7984BB9wVn+l9ygACqAErXF2qeg+kLhVwtbjlQNg21XFz1oEeR/H3PLXgj
	 ipXitcYfC1AqP513qo9x03xytL/8uLSvBCRdkEez4MoigJ6xVSVAVulxzU5iUzF6ucVQg
	 ZH4rat7Eoj+yVITEgv5B1TgD8L96if3oNbQ8dnmIfxx7/PCyGENGmnVRnF0wG0yPaV7Xl
	 DfwWCd5aIy0n8JDhyiXsLgdOE3oFQHDGEeiS2nNgJ9kNTdNdRPUlLuJ3J1ozB4UvgGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8dEqKlS;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7984B606A329
	for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 19:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7984B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o8dEqKlS
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386b3524415so262575eec.0
        for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 11:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189416; x=1797794216; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jEAKA55l+o7BJN8NPUtI0f+3zkZoN+eMupaVdkFvdk4=;
        b=o8dEqKlS9xMYOiwdLVnrxz58HkvyWwcHiMUjVQ+ALIOYa632RV8aPU51URNUo9erXN
         shpWxj56xQHqDY9Co2EAR1HIp6U7oud/ow5N08vQD/sfgwTbv28a6aoqAVUHDxiJ/sqW
         ln3HyoxLYzbreCW7P/qxwg4P9AUVzGunWRPP9sMlRvrTuA4YHCZwLQ8KVF7PNJWt67ZC
         ySoZ7XnGWPBUJr7dr7aBKUaNxIcWzuMROue9fl7jUWjmVdB7Smz17YpiXdaUYwxtKBB3
         K1Hux9hSERTyucUrmKTUnNDsfs8v5dAPyVa7DxhYw1RKV7egLS6yNy4wVSJka30xej+h
         7/+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189416; x=1797794216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEAKA55l+o7BJN8NPUtI0f+3zkZoN+eMupaVdkFvdk4=;
        b=jXHgy+JMaNevdSVPKWbWMYkV4GSkf6EWrvlpo1nSIq+y/KpWuOhKK0dt0szyAtY3SZ
         42Z9O15C2hxjBfj+8cwhQzqOzaEzEkUtSCRnXCilOmVya2z87gkqkcVA4IdUGDCjq7xS
         htj+VBbLjvksRP187ggVVG7cfii5lydLBqyEc+lwev3IjqzcS9pReV43oi4ZrmLNFyyg
         6ipsNuaEfJVMeIWt2TKzXtlOL7ji8OVCg4KYozMO+yRO26c2ErAFiR94cb2GFFHO64s4
         hUWarzvfOzZP8CsuuN0Cs3uo5mHdYF06WviIQKrYJ6FfP089nH4HCRQJovponVd+w/+I
         MKAw==
X-Forwarded-Encrypted: i=1; AL+hErHCljFhm3g+20ugCW7rq3lujRBWc7iCTglgTJLDCaJ37FeIt5lpqyTOZm+muoq5IsWPpqy37V6V/RTf@vger.kernel.org
X-Gm-Message-State: AB4q+uE5KXZ4MYWFrWZGoXYcueSusC1/2TYkYHT4m32U4o0TLKRuh+um
	VHjGxlL+GPjiMXbQcAR+y/T/YTqqWDLvz/fX6gO1bGe3HMp4jLYgWp/A
X-Gm-Gg: AZFdTZd2JPb30arT4wjlaa7Nf+NX5LV8XpY6TMqEHpzwTShEBRtTHw6eObudxBjsOS1
	BYCCsMXwNxqjwuwBImzGOhsq8JIQg22KSR65/Qy0Aa6i7MYaT1eF5VFWERQU91oR470cQbf9D3+
	esp9olETig14hmsnuJ/FVkFnELxss0THORU/innnxX3x6ImGUuIuPjlzUjeflWUU5Ima1e1aVfs
	4PZreFyIPbGZ8+0t/SeJZg4uTBNU7YvWVLwlRP0G81EyE7jFX2OYhXDGBSg0ZE05SjC1D7GzFts
	t7kFkcuX6vMFAEOB0O28ZKWsRvkSeHj8wk1Y6HHyB2OFm0856vZk4Tittee7CNYYel9OFUUuEfc
	d6Ku87kuCAn23TGq3RLJF+QNODZ8zNzP+FFPM7m7ww74iMX1gyBgwdylFIn9WF82CjSD7ZZI/fq
	PudzIG0Yqu1SqbgF/D4WRUBMv09jKiy8FTdw70/LxCSENvEvDBm9wjxczLtsrhgeZHV2lLfTNST
	CdtgAs5VSW98CKkCB10fbKx51BX3ZN5SVJHg2JQdpNdbwAJ5COd5eOb5XhG9uv1BYN0v4lDWaps
	j2WarG22MxRA9WQz4ZE8/IeKVvViJ/3yslBMUEtaQGgvnoJgpYAUxNOzDLnVosg=
X-Received: by 2002:a05:7301:f02:b0:387:556f:93a6 with SMTP id 5a478bee46e88-389ea6230bdmr10526224eec.1.1797189415573;
        Sun, 13 Dec 2026 11:16:55 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:16:55 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:43 +0530
Subject: [PATCH v3 2/9] dt-bindings: arm: ti: omap: add EETS PDU001 and
 Newflow NanoBone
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
Message-Id: <20261214-ti-omap-dts-fix-v3-2-9d26a909f619@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=1062;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=VAN6vS7MZ0ceMYxwuBjNgzGhJiDUPqgAWw8jmHdyQzI=;
 b=ybahgoFvfMM8Ex2ZFPNyr8moW0JKsg3HZaJZtJryqLddPUKCGTcN0yGCYDQ4TIhv2mkYcpjFh
 TCAJxy+SfYKBrGMkV552Rn6ZIwgS4DHEw1efIhgjhc/euBDTTLJq2fQ
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

am335x-pdu001.dts and am335x-nano.dts are in tree, but their root
compatible only lists the SoC compatible "ti,am33xx", so it does not
identify the board. Document "eets,pdu001" and
"newflow,am335x-nanobone".

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index f694dcbf23486..80fb9c3a95df5 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -105,7 +105,9 @@ properties:
         items:
           - enum:
               - compulab,cm-t335
+              - eets,pdu001
               - moxa,uc-8100-me-t
+              - newflow,am335x-nanobone
               - novatech,am335x-lxm
               - seeed,am335x-bone-green-eco
               - ti,am335x-bone

-- 
2.56.1

