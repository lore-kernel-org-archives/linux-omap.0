Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850971;
	b=Cpg9TnIrOyAqEGvyZouLO+8mcqvbh6HodxS5657HW5F2LfxIsdE19DkGw15vJahseZh/
	 ZB1Tb5/Q5VzOdOxyTUep9VaXQ/DG/iQOkU6mydOnfOdmkVxLZ6fkHcQ+aMerArmeHyDGA
	 NxNskuMph9jBpSPRnB1EMaZljWKCwQbd4U8oQA2AUjhp9l7t4kDl0U9+m5KgfAG1VLYGG
	 xx/Tw+1obF/IRLT80NFY7ouUJROu9Gl4Y0VYV/hgb8rkKMIuKZMWObG0NpUyx3++/8IA0
	 26PUi0pm+CKdMIvo3ziB23Avl2L8aG4av0fWm6cLI5DX9POKrJ3mQu3HfQq1jMq5sNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tXnyWU/Li88RLL0V7Go7+vTBLxDwJfp+3gw538Lfo7M=;
	b=k3V9wyGmGeROzlLEjvHac4fVpkEX31IgcCRVyqAllEj8no04yvXINQifrSO7TVUf1FGt
	 w9srcn7ZdaMDGF5Cceuhq465eq38ZBHRPzTktDkkV/hvaMSdDfHGOe+/douw0QXUaOBQE
	 kcT+OSh/Y+8doabP78Oh42f0B/6G/2YmBlDw4T//GJO2ZMyPO6Pl9fane7NmeFpmnnAkz
	 7dgOdz8HTlEx9IfbUKmE0h32ATZSGNHPfiyY7V/5rf1vf/SWdbugOrpHven4fH43p63v6
	 zs2qxLHH7LbCwTcTKDDGrX9rxXh3K6KrvhNL1qDMHcezJOVmSeWicoCohO4U7pgFiwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nn4D5Vrj;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F44E606A32E
	for <linux-omap@vger.kernel.org>; Wed,  9 Dec 2026 21:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F44E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nn4D5Vrj
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387504e3f72so145104eec.2
        for <linux-omap@vger.kernel.org>; Wed, 09 Dec 2026 13:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850970; x=1797455770; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tXnyWU/Li88RLL0V7Go7+vTBLxDwJfp+3gw538Lfo7M=;
        b=Nn4D5VrjUgG3QmB6nkdDtKkTqYjICtVA5n8DSruyXHu3uVA6m2Dvl+b75xB7AM/4Np
         qv7qpA7t2tdemIFzEw1RYSV03yXrbXfcU+AktOAzMSxUjTdOGXOGpdcbk5wCM+20ULTG
         EnVdf29ueZGMpOK29waoXFKAvutoR/WY+uIE1BSG/rWA5Z2QcurLYtIarKFlKvEoH/5/
         8wiIXD/AZ34tfzvOjYw1PYxfbPDXwoJ6tHY2Qo6qECXdw557bZPbjNBKB3sGqG0bCa8e
         g91jvfWMK+L4pm3Gk6ObHKIwEIOkpS1uVCqqxEj1CxPe+iHj3La+yRpskQ0feFjiih7/
         qUEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850970; x=1797455770;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tXnyWU/Li88RLL0V7Go7+vTBLxDwJfp+3gw538Lfo7M=;
        b=MLouYqKeXQjIsl8q/Ihdc8VWcCeyQqHLBkkPXNhNW3bVRQ2DsqI05mrFHj1Aot3zkI
         haw8U0/OINfFqMaoOny3fKAYv0n6Dp9yKxQPZ+uCqznbp4bFlNJh82P4i7Moi9ZzKRVB
         yNW8OnAvTHltLhjy7uJ4x6B6yLI3obG+Hb6wZrPMs/JWC/gjjkqKPh76w7bZdfWGqXS0
         1xV7L2fpyGPMsd7xiGWaz1mdQcwb4h5i3Xae0oCzt05IyvGccpCotd9nOLHvtvK+33ZL
         j6aklEBrnG5awxvdyVf6saBn5OWieTJtgv7fucGQFSr0Kmuy1OLXG30XTiVfFXyb3GKh
         3YWw==
X-Forwarded-Encrypted: i=1; AL+hErHrpvCGb/OrAKVtB46xChxmFeaSJQ0pJxHSHuvvI+yBkpgy8btoRO/S+9uSFuYoMxQYNnw+E4dC3x9X@vger.kernel.org
X-Gm-Message-State: AB4q+uGoE6jZ1AOTP3lmHMzp4+rP/oPwlaFJWWQOULGkkUYyr1TPDZm/
	QAR1r07NpeoU0tnoxEv+3sFGn1X5/P3t9QIgqbVh9/oQptlBub6oGa6M
X-Gm-Gg: AZFdTZcgLDY6E659CsbFOYnniV3tWpXWCPPZ/MZgmLenawJW67zb8iIDvOKXG3W1ndi
	pkFCjH/12GyGTnlsod5PnfznIYe/wQeDmFBNptPjkpmYxRK9Fdtl/lITyuAUA7Jv02WTsMQqQDV
	hdMatSos0hU4OKWkYvVnvrzfFd7FZmQCdo0wWyVB3jT9phl6LnnAz+ORfD6iAZcL3dvW+onE2qu
	nA7EMRocUmuKn2tEGdWcoTIAC/fAAoyzoC5oVnn+WKJae7ow2MKc5K9pAworeDbcLXNxxVyzS3h
	rycvnaC+iscdTjeG4R4ODws7RY+NnRkZmfAUpc4fZTCQohM9JlROeZub6ONMtN+T6D91DhB5Xvf
	6QXV3f4xU9mmo/RH2mlLq45d+buI/5CigRTo18Q2KxZiFUy6cdt64kvYrNZY25Y0mWWKsFBJ1lj
	cAB7o2rv75Qj3PwcHu3JVxXti4jY/7oxUVWv/7cku+7t5hDL/o/yrQDs5qS4XQnr/4pVH1s0x/7
	eApMHZleDtKVahajpQUIiFIU3nCpTWdJAkMr+lEA9VpeURfy+eX1N0UNRbxaw5Mtf4xgRjTcLnI
	Wh62Izd384OgjIkgIW5SiFAQ6hTTaaY7jEElKa4ALg==
X-Received: by 2002:a05:7301:c00f:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-389c3b9d136mr3724977eec.2.1796850969948;
        Wed, 09 Dec 2026 13:16:09 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:09 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Subject: [PATCH v2 0/8] ARM: dts: ti: omap: fix dtbs_check warnings for
 omap binding
Date: Thu, 10 Dec 2026 02:45:07 +0530
Message-Id: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQrCMBBFr1Jm7UgmLcW48h7SRWySdsA2JQlBK
 bm7sbhz+R7893eINrCNcG12CDZzZL9WkKcGxlmvk0U2lUEK2RMJhYnRL3pDkyI6fqHuW23Imla
 qC9TVFmzVR/E+VJ45Jh/ex0Gmr/21iP5amVAgKSGlIee6R3ebFs3P8+gXGEopH5aVBDeuAAAA
X-Change-ID: 20261109-ti-omap-dts-fix-a63ad1ed3298
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=2837;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=tlisH8xlVTtaUYFs7UiFRlFeR6/0Tn0tQNLmbdEbQGE=;
 b=czIqa7dTgz39mP1VadPGbfEW/R4gvCm5AY80V3gviPHn4/KU1QRhOc0VzNu7qhgE4NJyPPkO6
 YuNXvhdDKcGDC5Ebi1Zwlq4+iH+yRXMvcaZ8nUCHsw2iGoJpH7+GWIC
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several existing in-tree boards and SoM variants were never added to
omap.yaml.

Patches 3-5 document the missing compatibles to omap.yaml.
Patches 7-8 remove redundant fallback compatibles from
omap4-panda-es.dts and OMAP3430 devicetrees.

am335x-nano.dts and am335x-pdu001.dts only specify the SoC compatible
"ti,am33xx", causing dtbs_check warnings. Add board specific
"newflow,am335x-nanobone" for the Newflow NanoBone and "eets,pdu001" for
the EETS PDU001.
Patch 1 adds vendor prefixes "eets" and "newflow".
Patch 2 add new compatible "eets,pdu001" and "newflow,am335x-nanobone"
in omap binding.
Patches 6 add board-specific compatibles to am335x-nano.dts and am335x-pdu001.dts.

---
Changes in v2:
- Add "eets,pdu001" and "newflow,am335x-nanobone" compatibles in
  separate patch with corrected commit msg.
- Link to v1: https://lore.kernel.org/r/20261111-ti-omap-dts-fix-v1-0-19022d1ff4b4@gmail.com

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Aaro Koskinen <aaro.koskinen@iki.fi>
To: Andreas Kemnade <andreas@kemnade.info>
To: Kevin Hilman <khilman@baylibre.com>
To: Roger Quadros <rogerq@kernel.org>
To: Tony Lindgren <tony@atomide.com>
To: Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-omap@vger.kernel.org

---
Bhargav Joshi (8):
      dt-bindings: vendor-prefixes: add eets and newflow
      dt-bindings: arm: ti: omap: add EETS PDU001 and Newflow NanoBone
      dt-bindings: arm: omap: document missing AM33xx boards and SoMs
      dt-bindings: arm: omap: document BeagleBone family board compatibles
      dt-bindings: arm: omap: document missing OMAP3, AM35, and OMAP5 boards
      ARM: dts: ti: omap: am335x: add board compatibles for nano and pdu001
      ARM: dts: ti: omap: omap4-panda-es: drop redundant fallback compatibles
      ARM: dts: ti: omap: omap3: drop redundant ti,omap34xx compatible

 Documentation/devicetree/bindings/arm/ti/omap.yaml | 107 ++++++++++++++++++++-
 .../devicetree/bindings/vendor-prefixes.yaml       |   4 +
 arch/arm/boot/dts/ti/omap/am335x-nano.dts          |   2 +-
 arch/arm/boot/dts/ti/omap/am335x-pdu001.dts        |   2 +-
 arch/arm/boot/dts/ti/omap/omap3-cm-t3530.dts       |   2 +-
 arch/arm/boot/dts/ti/omap/omap3-ha-lcd.dts         |   3 +-
 arch/arm/boot/dts/ti/omap/omap3-ha.dts             |   3 +-
 arch/arm/boot/dts/ti/omap/omap3-sbc-t3530.dts      |   3 +-
 arch/arm/boot/dts/ti/omap/omap3-thunder.dts        |   3 +-
 arch/arm/boot/dts/ti/omap/omap4-panda-es.dts       |   2 +-
 10 files changed, 122 insertions(+), 9 deletions(-)
---
base-commit: 65f4ccf74634be22d5e57d7159d667845e354c42
change-id: 20261109-ti-omap-dts-fix-a63ad1ed3298

Best regards,
--  
Bhargav

