Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189439;
	b=BJTwOVTM/x12VOzg7KjO8GeaI/7QRwYinXF8jHWuhJJdt6Iv5tKlmzeNvE+4ZaNFZ0n5
	 FWP4Y0zAMVW7upVhhw8Yg38yPXbwoXgoaVUtE+9E6RwjWLyDRl0rxmykewgX03l7X/cua
	 gD2jc6QneOVq6gZ2JyOpdWNC95QfQRCtaoAOAJLqoozVQ3v+xWfe6QlYtcXs/OydBpIZE
	 Uo0BN+PCgb5r359jbC3N69/vIkhqtqbsXQj0Z+WfNKhNrUr7zhFBtO987OQZ0V+8JtPJJ
	 1euPU6N+sRx5EcJSVwDghJhKh5ixCQ9ykpgyUNzIrlXoI0lXWNenq3mrBcR92buQJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
	b=u0zkz2ske24eRldNH0WxSfrzC0PaPIH6gm7LuRH4Ib944dbJBqm8kp5Ttgz2W7on0FmL
	 OCemF7e1FWawKrOULhxtuRlOxeOWFLIc06JeobuWrl7noDnJL2yOok1yHC56deqxS5PVm
	 2uj86u/e6FD+jQjRHHMnJyeLDmorgqz1Q5SXKyTiKDde3TXEIJxcX6HAxQGzmB9jbuj8K
	 6BUQl6KzSEZOmXiP3ZtM77WhsiyZNPInAfQ/V0g0caQ1u8lJ+jiF1lio9uiW77J9Yojqv
	 0oooWaitx6aWc3JPT+Ynw5NR9+8RlhUm+suwXLhefxdKGYtlhUM5P7uNQVh0OcGYJUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKEG8yuG;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9077606A31D
	for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 19:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9077606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKEG8yuG
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386a2dc17adso278352eec.0
        for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 11:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189438; x=1797794238; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
        b=hKEG8yuGEXesYIz/6WvfsLx0cbFxcjwIT67yLALiXXN0loNH14P1NzpxQkM4p//ANX
         HPRZeb1F07Zc2j8rUtWFhfdZOshdrq/zX6wT6jkyV4MdNpYTZDBZlLreoq+4VY/pfsJw
         Mqpr0hbnbtKc7VwlAkFTyG2zxC+7a6AsRRSuMKu6Nxvub+OtmhHQ1iMTM9uGSNWLVP0z
         UeQJWC6zzGP+i79C5AcZb5P/Etem3TVBYfa8P+BCNoo/Cy1Xq16RPK5NE293/V3zupd/
         0Kw/pNXht1HBNf4akGNzYa1n3/CL7nRLEBPWF+8Y9HzbYRibz78X8eKq7NvSrKoJyA6+
         olgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189438; x=1797794238;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eh643SXwWWxx7lxWxdUIkilLmW+PnxiejVCW92S5H4Q=;
        b=USF7ryWqMZ9p15i/Ku59sEKARIxm9OkQj9DjwJpOCjSaDgfUZjSTTEU7zMnSjHGZaI
         hRDbJ6Gvho/acH9VSqiYH3mg/J7IkoAKz+eXefvwShPBbCPtN1WwEWGb3xMsme0/D/3C
         sxuiyOFVOELdKyPHqykqePyBkCr8MEdIBtFQ4Nd2ruyV5cbvAcxS00A718HnWPTIqzR/
         15Z2mWYwAVBD7s9ENl1fE41SqI6fSBrdg4kKmjLLq4cj8CEmMt8/Vh4cnDzOnCIqpGit
         9YtpytQIsDu0oRHP83lIXpzbFzUDoPVg0/D1W9zHcpTWFFoWy22lhIum4Nc8VLwtRKiz
         xJSg==
X-Forwarded-Encrypted: i=1; AL+hErF7TbfRQbDQL6wcyiACVZW3NGmowrFYGklYD6okWMwEX5xrMlVvTWp8xMUGpgeoRKjJoVHroLgjMcMP@vger.kernel.org
X-Gm-Message-State: AB4q+uEgy7Z3ANiiTiAYNyWiI9i/xJb2kZInmIMs/UV9qAYeGqGce0Gy
	oC3FtEpZtJbJ5/52vkWbEVxGMmU2lSZIF6SZqdEOBdishfAuu+7LDfQV
X-Gm-Gg: AZFdTZdG2XkGD4BcqDykXL1mKWR/tvnJf7g2qzLGLiAYD4hVPBzMLxhCJn566CeCl5k
	guI3TI3bXZc4fZ6CTlHxx472eMCz6ioi/NmBwoEJ9n6sKL3Nc9QQ8QVOHnPtOZOmSHtYbfV957O
	MiDu54nYusNCURUyFYctxBGUv7vwULBJHASenDxjqW4cdB66CfmXeyJlxzWosA1vNw0qiGjM4Jx
	qv3rg8PkjsSZRBDH8wOaLcZC9fGPkIv7ERhjFLrUo4UKJNPeKhuph0DwKugxTS7AVC78tJ7xRUW
	7Cf1/Sl6NIUyQ5El9wUPsAMzMB4ErDPoUfk34GYWN+lAEB5ocA8XNx0QYMnMdtOpCB1u/1mY3Sb
	ltLjVq86FQLuiARHapq25hMdcbRSJ+qVwlbGjYm/XpVGwff1h7obCE1HkR2TTaUVO/1719qh+UL
	N2/r5IS65TdARZr9z9dSF5GRh3ELYYgJfpGpJXv0cPRdtG/UTdNmtDx5RxqNfAFjPNq4+1MSlnw
	Ff4SEz3rmufN7myLsOW3IuxWNtncfuAtA7fwSmfxewcz+91Ux9SuMHNJK5EP4VzRHHz8eghQec/
	7/1ONFXe+UCPFMO6v/zbuXLalYfV/2g7Shjk4Rm9vnTrzYe9xBtCEEflkkdqyyzl
X-Received: by 2002:a05:7300:7aa8:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-389f484d154mr7530568eec.2.1797189437971;
        Sun, 13 Dec 2026 11:17:17 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.17.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:17:17 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Mon, 14 Dec 2026 00:45:45 +0530
Subject: [PATCH v3 4/9] dt-bindings: arm: omap: document BeagleBone family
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
Message-Id: <20261214-ti-omap-dts-fix-v3-4-9d26a909f619@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=2084;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=yDy3qwhUbHNxqRrpYj3KgENvcONodi9TK8Q19eeqH4E=;
 b=J+tssGAwhRIZXq0Vc/zVTVrl3LyCcynb10jx7z9OpvHT482GrEVEyIgd9+/Vozwf/H6V+D9d9
 dDb8lmeF/z2AfxwN96+DF2qRf6uDZDAsZnIf9zb3Zgv4ea3vA7fXMq9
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

