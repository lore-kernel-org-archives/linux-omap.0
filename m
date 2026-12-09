Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851013;
	b=dvtd76g8t5iYoGKTDmTfL7moULHbx+qSd6xJ6v3EAG3xW7Eaex/D34mb2v3n/BYaLz+G
	 stcEJzhpI4ObuVpUrbwfZVlJjqd5TLNmDSRtoPkZ11sr+2ghajor9wZYKnYprn2w+bfjD
	 9/WIqr2yuPKk77C4xLr4208qGgTFiWcedzzYDG+MS+aU6tDMEMQ7lJ3gLgj08b5xSH6Rd
	 KEG24jt71dLSuO3VQS919GsNP+RMoakfFQ+dZ6JxeWpc9pt2MluGOCbkBLi8KZgfs0PPS
	 CpSKiis+6CEgTXOIF9rtSnvt6pLQowknlnRVhV9z5Z2l8NyNmOCQJZ1nfCT2Xfikoiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
	b=BOsr+PbD4jfC4n3bfv4G3qJE817uaMj4S9J8BlRH24E18KQNcLrbghVf+QiHFde33eq9
	 7tpHLc2dJR+x2+BOEFsy+d/NkkOLhN/9EnNLzTAMYgmoK3em6jtVMlc9T4VNfdVgW8dY+
	 nYFrcT1wYJgT8jZPjF27ttzE8N3laYzEv5t8JJuBjHhmO81sU6B/1k5eKWhruE23dU6hw
	 p8nMN2hgyVhkSYjgnGDSs2ycDuxkVmxfs3S4HFtOciwNMHBh6JssJBDhrRphKNVzgtbn1
	 uCq9IOSra7lNdSrc8L3LgM9sbr6ztcGi9avAQ/W5MT/+M2d0ym2oabxFCux9F9y1xTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/72nO4j";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF41D606A325
	for <linux-omap@vger.kernel.org>; Wed,  9 Dec 2026 21:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF41D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/72nO4j
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386a2dc17adso195360eec.0
        for <linux-omap@vger.kernel.org>; Wed, 09 Dec 2026 13:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851012; x=1797455812; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
        b=J/72nO4ju7ER2urrudS9HsMgrXglu9n+4UZ5CQzbq1W3efghkzN1xk3x0IvmONtEHN
         66pLN9Off/Pe5An/xt/CZctb6ofAaL7Wmjun8WVRvfKawRcNspm+fH+ulqko3tj/R401
         ximW87g8WSd8ZZzIVQcpkzceRqAFlvf9PjHCgXFtB38NkOCaeUZ0T2xs7k17Y1Fj2Ndg
         M7Dz5bLDRv+p+0GlJEAgWkj4YdK0BSjVGzMA0tlbpwAODAkw1cK+tGFkH43vR0FuRXlS
         TKkMXA/JSqhxr6vb0YI8c3yMQE9ROzxBZDl/f/zie2cGLSusK0C6yUFk6HGY7GIP4bVX
         pnBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851012; x=1797455812;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
        b=bnYAtMJriHw6jvVvmTVhbU7IVOvbxnQTDF3AxTPEdb755/biy5GV82H6Mw0knZUzDh
         Y+bLzmE6Wj63ly2FfhxIKLElTDxDkMUT4+jJjiS1tyGetVuy84y2Ug17Is5eQ7Ea66oL
         504aFsSDCsr5Eo8als8/ZovmwZ8h1bX69quCx3Ytrsa+WcjaWWzsyObpdeGroSDdDQRT
         W+pGomdhlLwAjUb5uNfOBMh3YCn/W7LTK9mB5qTzX+FvsEMcnDMTQP3l73NcgWBayoWZ
         IKfWbiOpiughckdSWIEFHSoq6o2OgXJXeOw9xK3evIibxJpTZa4GRJGL3J1UyoZ4EiLN
         hjUQ==
X-Forwarded-Encrypted: i=1; AL+hErFaui4l2JMZqOdYuyP7T1qBYjIKVuvoSecECAdlND0uwesZ/7Rgf4XwiZN95IC6g5Nw8npGwkBS0Qpy@vger.kernel.org
X-Gm-Message-State: AB4q+uGU8bvwS/UWSMsKM1itOmprHSFMhG2ZnJd0XIMIJo1tAudsR32N
	ePfdKG3xiT+Z0p4gbszvxuK64SacsJi1Ws3ut2SePdwEuWVQhFBL/DeZ
X-Gm-Gg: AZFdTZfDqGOjg/FilXer4YRmKhpf4vPAecAqZSl4w8U27CZo17+ULdBXR6DOKpEpWYL
	eiYt5aFBiOY7CO0fJ8YRLCoQBbU0u7KLQjxfI7TlzHTjSSNAlYVGsUeHcGB7TZWHXclfasnAzAd
	FqZ3reKuU6O3NpEp4om1O5XPML4GzuWz0Izl99x7vBIi6SIkMtNJ25JOX1iepKTCWKccaz2o2UM
	Ctpg4GBxrakMCAY3pGVGIMdk/+Joo00vT1OpBqvMCgju/WkqyroJ/hm4pyOVAEmXL4GyEZfHneB
	1VaeAcLE0rpaX4pzBqq0WXtBsvDH5T9EQIeh1Ag7oMerWem6ofi5qaz5WkR+IZ+j0hiHKZp/tb4
	A2ZjdpyIA2ptm42xPHwT7JKJiPI4U0xYV1qj0+zwv4DEjNFNH8BGuJlqn/EJn1gZiEuaGOJs5d6
	FrR2Zfv/Epw8ptS6SAFPCo2i2Af1Mq04av9lH4l3zfVRRiAHAaFK8G+pX28JW2w/RI+eYmbdxrR
	kUqpZzRuzmIwuLN5otvwX2KxlhlbwsNiS0cKH7/LC38gYA8F7SqcHipl0Al21GKWNh+Hzvy4ir7
	/TLUc61qc870mZExpXVR+a+jlVvB51kl5YQebcu1CA==
X-Received: by 2002:a05:693c:20c1:10b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389c3bd3cdemr3595807eec.2.1796851011605;
        Wed, 09 Dec 2026 13:16:51 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:51 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:11 +0530
Subject: [PATCH v2 4/8] dt-bindings: arm: omap: document BeagleBone family
 board compatibles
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
Message-Id: <20261210-ti-omap-dts-fix-v2-4-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=2084;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=yDy3qwhUbHNxqRrpYj3KgENvcONodi9TK8Q19eeqH4E=;
 b=iZehHa1UMktk14/MaNcDSLbhgqNc08KYFqDyoYXRpBAaIub3j/V2x+UByXK77k9mjR4gqmJ3/
 k2eTjBQVoI1APFwYMNM6dz5ej+AttIDlBuL9u0mLeBKH1jGcGlH0N14
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several AM335x boards derive from the original BeagleBone or BeagleBone
Black and chain multiple board compatibles before "ti,am33xx", causing
dtbs_check warnings against omap.yaml.

Document BeagleBone family boards (BeagleBone Black, PocketBeagle, Bosch
SHC), BeagleBone Black variants (OSD3358-SM-RED, SanCloud BeagleBone
Enhanced, BeagleBone Black Wireless, BeagleBone Green), and BeagleBone
Green Wireless.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index c97eb4953ed25..e0af554388669 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -159,6 +159,34 @@ properties:
           - const: grinn,am335x-chilisom
           - const: ti,am33xx
 
+      - description: BeagleBone family boards
+        items:
+          - enum:
+              - ti,am335x-bone-black
+              - ti,am335x-pocketbeagle
+              - ti,am335x-shc
+          - const: ti,am335x-bone
+          - const: ti,am33xx
+
+      - description: BeagleBone Black based boards
+        items:
+          - enum:
+              - oct,osd3358-sm-refdesign
+              - sancloud,am335x-boneenhanced
+              - ti,am335x-bone-black-wireless
+              - ti,am335x-bone-green
+          - const: ti,am335x-bone-black
+          - const: ti,am335x-bone
+          - const: ti,am33xx
+
+      - description: BeagleBone Green Wireless
+        items:
+          - const: ti,am335x-bone-green-wireless
+          - const: ti,am335x-bone-green
+          - const: ti,am335x-bone-black
+          - const: ti,am335x-bone
+          - const: ti,am33xx
+
       - description: TI OMAP4430 SoC based platforms
         items:
           - enum:

-- 
2.56.1

