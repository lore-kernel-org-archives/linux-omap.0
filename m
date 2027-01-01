Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790303;
	b=nQFtQ7j8ZGrBUyoryg00B7vp+KAGxH+1chekH+QWFu4KSIEidLLAKmBkyPr3si60TNLd
	 j5Auv3iysX2r/W9SDZ2Z290wQIvATC8naKBRcSx6tWBaPXD2DuXpSasV96wVbAXXDUh2/
	 6sSM4uhYIi/NDeFnWMlAnyuImj4WJKQ7jSW0BqRSYyFt4FwhAECAbr7B6tDbd/TKHh0PQ
	 nYBke2ph7mvbQOspxA9fpUDOD6ScaGOffnY5tXRLp2NY0GLWOJ+UW/vX6OLyWxwaQw+7Z
	 ITHMqCagi/xtN4SLsQp9bX0rx98UomW9s31zqgutohuFr1HYxuQA57mRSrVIjAuGa6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DXicSdA6Jee0weQnAYRsDj3XQ2IvbxyxVYdDHb5PNrM=;
	b=URP3mSerf2H/4UfBxfytXeSyJF6eAfjxGNGcMjd74fidclVAa7LskTjYJSe5AWUrpT0T
	 Rs1AQNM31BCvVAbUfnFh5ad6e6R8nXZ5UrJ73x8IcMWN1DDUjzalJ0tnXyJPJ1IPQEnD9
	 FVEaksLlDkUaNGUj9cheZ8vvW7OWKTrjd1174wUXgy2y3/3u5ZFF8ejMGtoN5yHwQmyht
	 1mOxKDA738Vg5aQimE6ed/dtYIs39Faljo3sEqXcWB4aTraryhnePDgnPK0MQIHYfH/Rk
	 An1FWC/2UoRYgCoGwQknJQX/t1G02cdYCJrpF1Nqz6167FTBidrRZkjzcfDidWBJrig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iu6ACGn4;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1AA606A684
	for <linux-omap@vger.kernel.org>; Fri,  1 Jan 2027 07:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1AA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iu6ACGn4
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3c3c5694da5so64543441fa.1
        for <linux-omap@vger.kernel.org>; Thu, 31 Dec 2026 23:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790302; x=1799395102; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DXicSdA6Jee0weQnAYRsDj3XQ2IvbxyxVYdDHb5PNrM=;
        b=Iu6ACGn4Cj+sI2wr5KbLsZVrvSdzmvsCdXRrs5mSYqmFHHcariigbU+NrgUFdCHSxy
         tol+PR1S8Pgm5flY69SfYI0r0noFVgu0pBvF7ZvYWOnh4m3duVG730Of0XAif7seWe4p
         27feVUwOnsbqcOG3TigDKMwXBE9xubv8ueb/y5rDvFaHMTVQqNofL+asO2tXO/JGuRa0
         NsYocg1G/X8qLZPKpyd6ezqhIqY/x0/gWX6eyfy67+K6IbdV/ki2Eaii725Q7SeKM25+
         /D2MO1hBKFAtD+NKbNzS42RNapeJcx+LfEm9RNe2ZjDM6lpLul2gVwsxEpROdJil70mv
         SlOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790302; x=1799395102;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DXicSdA6Jee0weQnAYRsDj3XQ2IvbxyxVYdDHb5PNrM=;
        b=XiQKr0ltXTksuaeCJx/VuCfw0CQVOEPKv4aphkCP3FDPYp9Qr/Ip4uGUHNsmlHjFPr
         PTenoSc40nVnyxtiFukoP5CVt6is+8l+TogBN5SBIr0Wush1Rdc9GmMBjnCkY9NLJx3P
         U5DDjXNoyKT6ACR1WHwyfB1D0Qn1OecTU2I7juwoxRSswQsA+P5Si4fSOHZE9qlsEhcV
         aZNhqX+GGOA+qc8SJnr4yGai3+p0H+FqxzPP/SRn9yvQNg6Koyuz6sCq7NZqOyK8RtCP
         Eyjr+kq3BU/z/ll2fjNsX6HkRoUbxo+6WLbqJqF+RUCqhdNmrUcPU0jC2V1Hilen2v5N
         lLSQ==
X-Forwarded-Encrypted: i=1; AL+hErEr5W+mMeW/sb+9dRGw/PptleoZblnl0Q7rJ2V4Dz7WjVAElafnZE+JcoKBlW/NTe2CA5C76zq1ekeP@vger.kernel.org
X-Gm-Message-State: AB4q+uHDfYMhlhY5C9PbXWPsxH7KiYvJqmv2Y32ZO17zXL9kvjGj2Uaw
	GNFzHfPAb027kcdOyyIkO3kOpEhSuvavXbbKHFJHo4wZJ5d4MiDnIcH88hBE1mOloPML3A==
X-Gm-Gg: AZFdTZexshLaEO6WjCeCrLc030fmCRDSOijwmAlwF3RvbXM0O7iFLcyNPsWqoaiR44j
	ZqWOOiO7/RxxQ6H22j94XlyaUpHaaSvFZoTeHwacCkhBy8mU3JrIW5ncrsQT0ytH3riKWi4XWMN
	5iXYnHGDLw79E+9ZuC2PonNDe67ZvoDYQtdLmftZJJuMIqwtIC/VPuldyZvCnO0ubTLUSyorILC
	VTDRizK/Lko40KP4i/4VL5cCoD65aLYHDb9scwgH7/GJgEL4ogVmO+zLeU3i5iFVwz9NvfPq0tP
	FCtVAe+LKr6vxKvgIVwHigvTffHl8XKQ+jmmMvKfL1tethOJ/9QBJnBzQZiB/lelQATueIpbhAi
	uJpJBVZBFv8BZvIddm3piPqZI6TcV87JxMiF6GZQ+dlni3zAfoNfTl3BLXtmSeRZ1ddqVaNiCwL
	nOmYTNGrHSTGJDdYA3Bk5K67DT7+oaNYSipSmlL0r1usvDgpMvCaoPPclqUmxKI2w6i3+9bi6Te
	leqfALyWLTGyipGoAztjO/M/H4hOPSvrPy+3j+a24J+hwDSc+2MP6ZTqqBiglrJZVl4MpGx1qYX
	r8APPuwnSYRJH0fqUmUHB0IowDkXpzKvEXLcyq56T4iVTZrF8tLJN+2zxdY+iH5zuPgatdc/
X-Received: by 2002:a05:651c:a0c2:20b0:3b0:3707:1035 with SMTP id 38308e7fff4ca-3c254233829mr43244751fa.19.1798790301606;
        Thu, 31 Dec 2026 23:58:21 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.58.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:58:21 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	Eduardo Valentin <edubezval@gmail.com>,
	Keerthy <j-keerthy@ti.com>,
	linux-pm@vger.kernel.org,
	linux-omap@vger.kernel.org
Subject: [PATCH] thermal: ti-soc-thermal: Fail probe when TSHUT IRQ setup fails
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.226-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ti_bandgap_tshut_init() logs a failed TSHUT IRQ request but returns
success, leaving an OMAP4460 bandgap sensor without its shutdown
interrupt. A failed GPIO-to-IRQ mapping is also passed to request_irq()
instead of being returned to probe.

Return either error through the existing probe failure path. The
OMAP4460 PandaBoard-ES supplies the TSHUT GPIO and enables this path.

AI helped review and draft the changes. QEMU/KUnit exercised the helper
with an IRQ-core collision and a synthetic mapping error.

Fixes: 8feaf0ce1a04 ("staging: OMAP4+: thermal: introduce bandgap temperature sensor")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM32 omap2plus_defconfig object and PandaBoard-ES DTB;
QEMU/KUnit IRQ-core collision and synthetic GPIO mapping. No OMAP4 board
test.

diff --git a/drivers/thermal/ti-soc-thermal/ti-bandgap.c b/drivers/thermal/ti-soc-thermal/ti-bandgap.c
index 13b00bcc7472..3872d8c54e6b 100644
--- a/drivers/thermal/ti-soc-thermal/ti-bandgap.c
+++ b/drivers/thermal/ti-soc-thermal/ti-bandgap.c
@@ -759,15 +759,20 @@ int ti_bandgap_get_trend(struct ti_bandgap *bgp, int id, int *trend)
 static int ti_bandgap_tshut_init(struct ti_bandgap *bgp,
 				 struct platform_device *pdev)
 {
-	int status;
+	int irq, status;
 
-	status = request_irq(gpiod_to_irq(bgp->tshut_gpiod),
+	irq = gpiod_to_irq(bgp->tshut_gpiod);
+	if (irq < 0)
+		return dev_err_probe(bgp->dev, irq,
+				     "failed to map TSHUT GPIO to IRQ\n");
+
+	status = request_irq(irq,
 			     ti_bandgap_tshut_irq_handler,
 			     IRQF_TRIGGER_RISING, "tshut", NULL);
 	if (status)
 		dev_err(bgp->dev, "request irq failed for TSHUT");
 
-	return 0;
+	return status;
 }
 
 /**

