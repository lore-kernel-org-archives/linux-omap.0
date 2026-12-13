Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189392;
	b=WCyHymuk8jlLLM1Dr1I0VtjCfsfYi+pCkWdExodvgpLRrIa7RQN/jqAZ4cx1lMZrHMh6
	 f7c5z/Smy7BroEltEIGLalcgyNM9KNEo/bp1RmHXgEjhZOyLRfZ/2GeXZTGrsg08iAnym
	 y+jh53o5XVg0gPJPL7LT4CnpepqijPuHZ8r5GK4jzD5qxe01WfO1y1J4EMgU+arYUalNY
	 spEo9a5bpE6LF0Bh3kfvXOiPBE5fLSOfR4GJBafLOXxpA71b8CxMy+aSRfmBVPvOTekp0
	 UtPDVHXMXCB6CRG6hDVUYrCPd5WkSHKzb7Nm+VcFgkjz2xfdi94+aeNO5fgQV+TK7mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lEtQ3/b2w76hOoeNOaLD0rYpH3sbFprvh0j2/c66JVU=;
	b=M8PqBIbDkLwQRpTypCuUXvXnYhFefEa7QgX/4iRw4xgFMgTxaOyNd72kAR5zb/Q5A1rb
	 T/3WJMVbaEujO+hU2Vk3QbTAncTDxbBMm4QbG/jvcvaKzVLY2kTOtXIkDdvkyTz7lI4PC
	 b88t9X8qNGplYEd+U2bo7cUd90iseL8yCRzB5eNjyYBLkFIVyRAYnmlMfYVF87uVMp1P1
	 73ufH9gQyTUP369jVo4nIQE/W6XG1RlQ/CDJA3mkaloVxgr3RUnFvmJlTvbiywd1XZnvD
	 0cWwgKtgqvGmf4EbWLmWUs7pMTfVgAke1uuEBXpdH2iQJwKTiC+pC/qs2TnvIQEm/fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOozJt+8;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A84E606A32D
	for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 19:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A84E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOozJt+8
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387504e3f72so130401eec.2
        for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 11:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797189390; x=1797794190; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lEtQ3/b2w76hOoeNOaLD0rYpH3sbFprvh0j2/c66JVU=;
        b=DOozJt+845gNb3OgjvH6dsj+8+DrNp7K7PiqXiXm3r8Nmk0oDevK3mkP+uW1oupHAx
         WhSs5MgjEqNDTHAyUFoLnttXxhtHo/WupL0i+c5ZKnyFLqwF8V9b01sPB7xOpT6xqPYR
         5Pbd6DvzMzOuWvr+r2+PWbr7oEcJsLc6nsp4ej/u6FXko7EsOhTRTOFRDSo2YpmsnddM
         R0PmwhVL1vNZVouVERFNU6+k5iNbWojlaIx6RcLFI+8iXTWorkpLjXoCvH+8GESs/b+c
         2HxbYuwoVUFwumq/WA/fZ9hRk9fP/0EIxfEisUprY7OfgvUqLkjdBL+2QVvEGormrjar
         eltA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797189390; x=1797794190;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lEtQ3/b2w76hOoeNOaLD0rYpH3sbFprvh0j2/c66JVU=;
        b=OFZJkTqGBHb+431omfjycx6xj5D/d/8CjeN39euElDLh+iNNo066CsdXMXXwt/0o1A
         0rguGShTlpnKpJ+lhOSyGIhXQR+CRfiIc7Ef8vZMmTd5HmQQhW3OaKaBxTajRtgZue7N
         SvphMQ5rw4wq2T2eSQnDYsab4Tr+MA/qtlvVM99b9ZIo6+g8ekgbUh9Em1cLORe/e6xm
         ehiBwJAM/nfpZpkvcNvkLQaiUlMd5sxNxP4D3EwJVt1cb3G7g/CvvKbJY3rDST9Lfseo
         /srK+HO2BElRI7kxruZ/YVpwYZ4FuwBwNlwpPxvsyJ7a6WGcmAYTTfMbGkzYYc7w0YfY
         VUhA==
X-Forwarded-Encrypted: i=1; AL+hErH3qLTie+jnBNn+v8rq3d+ce/nmHFthjm5rn3c2rzNvRdQjqTsnQpWEpq2tpN1gyNBsiKSQU/nnMRfU@vger.kernel.org
X-Gm-Message-State: AB4q+uEeSYuAjgdjCWpIUCMvuqimOYNoXxfbBT6PpwV/RZIpCsMM38Pc
	z9SjCOCgcZsInKYAPf9tcE+2pRjH+1IL5BLaPEWo7sPXoTsrBxAVzoA1
X-Gm-Gg: AZFdTZcX/v1QmjcdN5CQCWcMtoVmTn9iK37O+QS3jFo3IBIeB4prDef1EKNoUOpyTHZ
	lF5xqM24MGCbj9j5Tmye/PRyjO6TVackhB6R7Z96Jh5ZDoFLtuwpEqihatbN9iQqdqoo4kTlN48
	r22M4C+eBDAo389NfjI0ZIQQ1MS87sh/irk7+ZVtVfEnSVzCeag3Yz1crk//5jznxq+5GqMoAtM
	Ob9uFurLmqYtKkVUuYGDd7CutLHOsl7+n360U1lmHPz6z2QPcBOVB4pNlQfcrdALE6bI7VgS/3w
	ii2n61B+2Ym6xuy9iEEeTmnjSik/Ts6OfKUr12yXWs/hxjG6IKngFLNl2LlD45an/Sb8Ie+7SC8
	pOwruAg62PWc2t7gZHDo+Fkli1sgxCoQFMGu6cfsi4xWMJfMdzuHXnsbty9ok6cIrk2dW4B9IGS
	N07T70ikhdPPHz0GxZq3pYVSJ73S3ErvEtzVf8+4vsUPVQJVhmJMrTB0hDD/5uTNg1P3AFaYJ5F
	fQL80UB0RB9I5FtVeenwNmT9wPo49RBJEB0ino+ZhHH8ZvceatU4InnkyCW88Lzt5SyjDnZNCIo
	wS91OuqjRrjXR6cUhoGqsccUhfL3WY86fy87Uzeqjsbec235RfEy6JtL9MJ7r+8E
X-Received: by 2002:a05:7301:4281:b0:389:9ecb:135c with SMTP id 5a478bee46e88-389f4550378mr7647774eec.0.1797189390205;
        Sun, 13 Dec 2026 11:16:30 -0800 (PST)
Received: from [10.192.232.252] ([2409:40c2:5047:a832:160b:ae75:f668:e740])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm22589134eec.28.2026.12.13.11.16.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 11:16:29 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Subject: [PATCH v3 0/9] ARM: dts: ti: omap: fix dtbs_check warnings for
 omap binding
Date: Mon, 14 Dec 2026 00:45:41 +0530
Message-Id: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQqDMBBFryJZd0pmDGK66j1KF9FEHaimJBJax
 Ls3SqEFl+/De38R0QV2UVyKRQSXOLKfMpSnQrSDmXoHbDMLklQhSg0zgx/NE+wcoeMXmKo0Fp0
 tSdciW8/g8rwXb/fMA8fZh/d+kHBbvy3EQyshSEAtiSx2nWrUtR8NP86tH8XWSvTzCeXRp+yrR
 mqpWlXVdfPvr+v6AYOUvbTuAAAA
X-Change-ID: 20261109-ti-omap-dts-fix-a63ad1ed3298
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797189380; l=3077;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=VFTvBHAlsUSIoySuMn/TInhzhSoyYU+FjpVgRCpcTZk=;
 b=/hjdeamffSNE9pU3pJMcTnrkkX2Qnvr8IW7d275W2kneLEuadoYaqwKoHFjXE1JOHaG0ysLIH
 jx3Tqx8PawCAhGQTwdE56B0lbJUxRmaq6jyFIdQkjGQgjCKbVVjGkMz
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

Several existing in-tree boards and SoM variants were never added to
omap.yaml.

Patches 3-6 document the missing compatibles to omap.yaml.
Patches 8-9 remove redundant fallback compatibles from
omap4-panda-es.dts and OMAP3430 devicetrees.

am335x-nano.dts and am335x-pdu001.dts only specify the SoC compatible
"ti,am33xx", causing dtbs_check warnings. Add board specific
"newflow,am335x-nanobone" for the Newflow NanoBone and "eets,pdu001" for
the EETS PDU001.
Patch 1 adds vendor prefixes "eets" and "newflow".
Patch 2 add new compatible "eets,pdu001" and "newflow,am335x-nanobone"
in omap binding.
Patch 7 add board-specific compatibles to am335x-nano.dts and am335x-pdu001.dts.

---
Changes in v3:
- Split the CompuLab SBC-T3517 AM35 change with its explanation.
- Link to v2: https://patch.msgid.link/20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com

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
Bhargav Joshi (9):
      dt-bindings: vendor-prefixes: add eets and newflow
      dt-bindings: arm: ti: omap: add EETS PDU001 and Newflow NanoBone
      dt-bindings: arm: omap: document missing AM33xx boards and SoMs
      dt-bindings: arm: omap: document BeagleBone family board compatibles
      dt-bindings: arm: omap: document missing OMAP3, AM35, and OMAP5 boards
      dt-bindings: arm: omap: fix CompuLab SBC-T3517 compatible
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

