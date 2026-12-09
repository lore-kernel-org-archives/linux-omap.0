Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831175;
	b=TFoPywp9zal0NSIVoxu595/7s8eMAFgBAE1Q3U4sYzAEH+ivnXLVYFArVCxbiciXmY29
	 ThJ43IY8dgLbXdGQGV4odt90A6Z6LlYlbKWRIBhEqCfbRAIYjsE7SHDy7z5ebW6FgH/BG
	 uAk0lD4oQtQmWTtunsF/jK2OBnr9szQVYBmBJeUPvY3iEyj1EGPaT/sIX6B60e1XwNpFi
	 eSg07i5TWfSQyRg2IKueMX6qd/BLtSnjXodB6GXlYzL5bjY+IROCzFwyqLYFoGJBACFbh
	 LlNPssiohSxuc1PKc/nhpXqXKJWOnWatjN3rm52uhK8vKL7dg/qF3fGQOBA5mNNt0IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N++rMtwa2pTect+4MHXfwBzEKfmxDsBbG10vooU3YLI=;
	b=g6HDpTAN2EsvqUDUDv12ILfBc5iBgmCQtd/dD36Y6254FrkTmBh7kFZ2I1wAC6+8N6Mb
	 SuRrlKc/OrUOKzqUkwmzkqeWOI+iUChhX0mkc2CN19PROzTnfidTaZUwsmnGkkS8xt0zx
	 3cnjqLOABxTwaHi9iueNF2S4PANgG/Y5V8ohIdv/o2WLTufCPhgZWc8bupw8n0xChsKSP
	 w69dUHZQpoLSHDo5LiFWK6QvMV+ZF4Dn5vrlalC5payTYsDFXsXLFxnPztcQQR00byBz2
	 rR1Rxzd++06NQd3yLLBJ8cBBxuhMTRMhii6r50lI0e4M1oBJVfy7+sc4WkclVLWT8dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htwyHCe+;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A2F9606A32D
	for <linux-omap@vger.kernel.org>; Wed,  9 Dec 2026 15:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A2F9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htwyHCe+
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5552e47aaaso135921766b.0
        for <linux-omap@vger.kernel.org>; Wed, 09 Dec 2026 07:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796831173; x=1797435973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N++rMtwa2pTect+4MHXfwBzEKfmxDsBbG10vooU3YLI=;
        b=htwyHCe+2p0kYAbcRaGN8K+5rYo/LKIkzJXakcLWhpYYT3QwuRuZrYbbv1F+v+q6gh
         mwuRNiP3sjuyiJ68QSVUQVLyMkq43Od+sneMxYk4kXtUQrOa97zY0FSXIRhdiILwaAoB
         jCjERI4phU9bqw5apHVzJfccgGLnIXtvf7gIUtDSfRfo0SG1hDY/WttDDw+Ox+4oqnYA
         dPe0VqQYRBzGbPjhFywkxpWQRz9mv9BaEVeKfkd8lFJL+eH5bn96IXUMyDmf3hnBlyZP
         4e/YYRlfFmVa0vcEeSEQf3dPu19if608LfgTE9Cd2SEL4LGcC66NNYLWUUwGWHxYHUTD
         4nEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831173; x=1797435973;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N++rMtwa2pTect+4MHXfwBzEKfmxDsBbG10vooU3YLI=;
        b=Z53+MVsLtyrh/W3WDdLVIogcWUOa9O7mpvjskMAlyl0s+nCQoBtOdhEh9bGA7VWKKX
         cR6K0KyeNSjs94v+UqxXp4KyYBuu32+r+AhpXclI9PNfo+ouKKfoH3Q+hpCoWr8ZDHX5
         cid4E2St7ruF8Hz1SsOsEHzjiN3lNi1BJoJM39tyImgX8FcmgLSlDu0Zbf18KtNVm1pk
         BhySH6L29mNiljmf1shZDs4OODL+elGDeaUY4ochEdK9cLHvMxnVpm89ukyCxYN2HNYO
         tn/baTdsVQHCvVwOnEcsksKZ7O7IlXarp98vE0YR/wddV2t3z8gizvI97TQ5wsBsKwm0
         U2Ww==
X-Forwarded-Encrypted: i=1; AL+hErGukI1GnY2IRlZ5d5IrOdxjYnJx7x84mhDlttGZ7UAb5JZhrRZO1dSvHk5j7ceire4C5/3bU173MwAZ@vger.kernel.org
X-Gm-Message-State: AB4q+uG/7pM/C3Nw9Oxw/r8m3TdtzTc0tK0CGpCAlXLcsVBuhd636rHe
	ifO7G8o23ARVL06UFx2LSC7LHs+xShQ9brWPQFRtEgxDs7dbi01FtH1S
X-Gm-Gg: AZFdTZdfH3cf/R5COww+XGU5OHbnZia1lQCO0EI4ibNmlSDyre7oAqKk2OS0uRW04yp
	P3Zn2z3tCrIFvCvlqmoIvQMX75UqbPIBucGkMPDNjrUtldHv7igk//auaF7xUtmHeq55F50mizX
	LMKI44bMhuEudfapAO2F9Ml5WWTkBIkFWQX4Zy3W2J5WP8y4fqLO+Lsvn2oPzHdUMxaHiodJdQF
	wv5xX50q5BP2DWibE5xHw37oWCpVpkrN+ayGL3P6G/eop6DpHKNqRe2hEpWaYg3BTgrobgZUJ8m
	6+tb6RHYoRSI+C2SUdewC65Dx+eqWnqoLSYB0m2OQ/nX7Q1kIQeR0sf62AuXxCxL85O93aLexPw
	wcGXMTmijeiA7wROoAyjnq0ySyBiLjM8PKhloeCKdFQnrtyCEvWdAhk0+sZ+yeckCnrEAImHkVA
	kiSWrp7cLFxMJzZUVYpwdoTc/RvWEj5tnohBnRg7IVIMiUtMJL8e2GsqaNwxIy2hzdcjcR+nNpp
	9k4F4hF7lNcp4cj3kYK4zQPsLBaqFHHzM1ZnzZE8f1O1+BeiuSuh2ROxTL0TtQnB023QG0Svote
	oNSD3mwc/ZNL3KaEUe4Eyensh6Qgq4ofQqOKuv5ALEoWx8fYVWPCmI20RlyE7xlU/jGa6KqHI5P
	H1FlthCQoN5Y=
X-Received: by 2002:a17:907:9582:b0:c41:e0c0:e6b7 with SMTP id a640c23a62f3a-c55960995famr237618066b.12.1796831173297;
        Wed, 09 Dec 2026 07:46:13 -0800 (PST)
Received: from fedora.tux.internal (85.191.71.118.dynamic.dhcp.aura-net.dk. [85.191.71.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c98646sm88442466b.79.2026.12.09.07.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:46:12 -0800 (PST)
From: Bruno Thomsen <bruno.thomsen@gmail.com>
To: devicetree@vger.kernel.org,
	linux-omap@vger.kernel.org
Cc: Lars Alex Pedersen <lapeddk@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Roger Quadros <rogerq@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Bruno Thomsen <bruno.thomsen@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v3 1/3] dt-bindings: omap: add kamstrup am335x emperor platforms
Date: Wed,  9 Dec 2026 16:45:56 +0100
Message-ID: <20261209154559.19743-1-bruno.thomsen@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the kam,am335x-emperor and kam,am335x-emperor-mini compatible
strings.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>
---
Changes in v3:
- None.

Changes in v2:
- Reorder the series so the binding comes before its user. (Conor)
- Add the kam,am335x-emperor-mini compatible and name the product
  behind each compatible in a trailing comment. Conor's Acked-by was
  given for kam,am335x-emperor alone, kept here since the change is
  additive.
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index f694dcbf2348..041776496a67 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -105,6 +105,8 @@ properties:
         items:
           - enum:
               - compulab,cm-t335
+              - kam,am335x-emperor      # Kamstrup READy Concentrator 1M/2M/2C
+              - kam,am335x-emperor-mini # Kamstrup connectIQ IoT Gateway 500
               - moxa,uc-8100-me-t
               - novatech,am335x-lxm
               - seeed,am335x-bone-green-eco

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

