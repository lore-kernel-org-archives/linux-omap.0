Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189402;
	b=UEpj10IBcN0k0cBWKl1OVvKNOhJCNoa2HbKwnf2Z4TEps5/S5OpsnxAd8QenFd8D+0LA
	 KCtivCJ3TR1S7+/fz4eJsXLcv4H79QpM1byXu1e2Letu/q3HiHoxgqm0Jry4qjXr+7X5k
	 DBdEi/SLqHqsyJwVbZ6ll6uVe7l26wbRtj0rHQVC/yve3fMZK/cbse43plYoN3i6q8zeh
	 DKdisfoHWc2bCQ4mYMFIh4F92cTxeNXxPG3AmYgJavFT39oLEywbvU4iCBTY3ldyAdiQk
	 bJFA3HZ5MCbS82doReQFs12tDbNvwBYv1UQNcO7WMrw1TpJqpV1CA/zuMpl8j08HqgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rYnx+LGpKXitz/MTYM6xowxfzmQbikJHlqvRwGclqsQ=;
	b=2MTgXTqNPG8P5HsMXHMlc51Qmj3rYfF7q6NQ8zDw+N7QWX3c6gf82OiTvdmv6kiKlq5g
	 U+1neNtHNvoLurJ1QX+uZ/g6yVvSDxFFhc3i2DathUgYUpHCT1cij0b/qgby9cRlixa/t
	 duNl4q3NwMjnv9UYlflOkoIXb2gs8n7VdpsQOiRNSC4NQrQQOWHbd2IwOKUNa+64Yv3AH
	 XskFmrRAEU/5IIE01Bt+hHYTa/vbGQ/GnOjC0vfSUaW+GD0vDJGf/Fz2UTm3JwX0hYTPK
	 e9jdLMVmMK58Z8d8gqH+dm3xcZIbzLliA/dc01x78ktvLNVflAUgCgkb/YfJs6a26hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGZts9SG;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4685D606A32D
	for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 19:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4685D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGZts9SG
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33c10faf6easo219471eec.0
        for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 11:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189401; x=1797794201; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYnx+LGpKXitz/MTYM6xowxfzmQbikJHlqvRwGclqsQ=;
        b=kGZts9SG78xAQ8zju14+Xc297Lj7aebmxxhGcYwH1mptBTj/UicHRcqlNKAXQV2+m/
         U0a2JoN5vwxGkpky2+DoB4HPlp2QEpuZ1fdf3LdlLBv0KjYnKrhj53l3qBKL60cirIRk
         KT16ET+5+XHYD6hwdB1bWJ6vDBZp/5suqtcUiBmksym6RdaTq+YIedvb4Pxv8hsZQIt3
         3w0AoE09EAY89kYtZcjENG7HnQ29gUx3byjcDKmDTBFMeWJCabVN+JwfljGbEIschx1D
         5ekvQh+hUMi0kZ6zn/ijZazMmb96k5PG0GlgUhLYN1302L0r6IevxZ3o/owvDfE8AqOJ
         ycFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189401; x=1797794201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rYnx+LGpKXitz/MTYM6xowxfzmQbikJHlqvRwGclqsQ=;
        b=up5eujL60MxkQ6k54fmsYXxkRldu6gGPGx7DpnMR2smYoLdqJ7A1RurRjvgd7PjUbv
         qp0lhgsLcSoMBAdnEF7FLZhiRXJ6knoqkHQKLySPlChTyI9bN2WrmzFAF7Q4f0T3b6uw
         QI4tWQiX/ApJ+EYDzm/p/RCEDaJX/uxcqg0ixPhD8Llxc4PbThuCyRKD+/mVPN5cZmFH
         xcCex2XEzV1p6BERUAUslWpRY0VEIhjgfXuGWFXZ1J30CVOfB09TC0L8VfdkjZezke6c
         u+t/HPQXe5hKsZmg6Cdr8lL+2zuagmPfNWWnOvTvNU/UCfropsY88ZoCYVI+NSwHWaOQ
         IPYA==
X-Forwarded-Encrypted: i=1; AL+hErE9Q80GSk5BJ3Pi/H7nz/ZMtnLkrKmoAK3YcTDdkOTlYOZI/EtBaOuxd0slwp1ctgLuogpAmK7+KPyi@vger.kernel.org
X-Gm-Message-State: AB4q+uFqOXbmqdS8cwguoXGAJ/1EsYL9GFUqSCnQf+gNEBzhpTuUK+Rk
	u3hWpEftbNsd3MyGGj4Zm9THmWLAZy4AtJK8H+7ch765L93FqUHtItzE
X-Gm-Gg: AZFdTZcorLcy3JyTs9I9qCywxyEuhye3xO7Hfa294DkdtI2YueifE6bcpyuOc1gO2ER
	tM5lZIiHTXV7Jenb6eq2V9hf9cEeaJ2N80wDlLUxFfD3CJhvoVgDo1zlHIHpQKzCoZmFR6Js3XR
	Nd4qRwcelsnelRkgHq/vj7W7DRLHHwsWHKDAtF3Tk04Nq/LxsJ0LByKHsNzGae0+Iv9TvdGVXxh
	1jMCOXoJLUhMXg/hG+1PAYG3aZWKXjWLOeXf/iN4TkEo16eD5dpU1eHpGfd+/WotfV3lOj3syK6
	EtbE3BSaMiHJyY0wRdnDMw2e6a+i56d4/sRbc3rHxGwJ8clrXUgSOuDfwhpS1tJtz1K2KcCsjkK
	V37337+evyOItwb3zqu9OtEglSPXtaIWjun0Qz5WXSahGT58k2Jez1+INBhR7G58K518qzaory0
	EcPAvJS1pUsfsMoZBzgazouEotNN0w3satY9VdgA19nTNXoUkKUlbRat/wNui//TkrsNlugz9/X
	IaEsaFDL4TYf/MNEuz406bVgxS4v9tvEZalMfO0WjIFpKiGN4ygEC38eX3DDId+hs4y856cNCx/
	CZTa88FVUlUh2kEt8gYozGqUk/giAEOYEVLC0KoApQ==
X-Received: by 2002:a05:7301:4281:b0:389:9ecb:135c with SMTP id 5a478bee46e88-389f4550378mr7648263eec.0.1797189401181;
        Sun, 13 Dec 2026 11:16:41 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:16:40 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:42 +0530
Subject: [PATCH v3 1/9] dt-bindings: vendor-prefixes: add eets and newflow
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
Message-Id: <20261214-ti-omap-dts-fix-v3-1-9d26a909f619@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=1408;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=rlrWg+G9NmfzwjVkihAcUXloNEFQ9b87PirQCvy7XHA=;
 b=8/csW1KcYXYjtWc+eRJqx3TO9j+l3GSQYUrJBezGNUclpXWEKz1UWE77v55adIi96+AQNzjse
 zJGm/Sg7Xa+DbkG+7OSoaBixLvzR8lItz2dlCxtHxW1pFvQ7iMJW4SS
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Add vendor prefixes for EETS GmbH ("eets") and Newflow Ltd ("newflow").
Both vendors have boards in tree but neither has a board specific
compatible only a SoC fallback. These prefixes are needed to document
the compatibles for the in-tree AM335x PDU001 and AM335x NanoBone
boards.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

