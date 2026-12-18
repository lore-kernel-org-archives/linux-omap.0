Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566994;
	b=Ilgsj6gDsV33hSTCLHpQ+X/qnmOjV/lfRS+l5Jvn/Zz8cJQkMSbG8WlwIRZN51AQHITO
	 iswe4HGBI1VMczzHpnayK8MhOym3FEbEZqHzSlrhBtt0hAHZn/YRkXCWZ9374EFeQIupg
	 YrmWxXO4okoe/8rX55JD4iGqkCeKWJFnRABpDPiwqUikXsmkNWK6ScNvPlBtdbpo9yQWZ
	 4qbLLrM458R6wbPSEHuSkrDh/++87up/+56MjAkmn1o/fW9b7PRFeylazlrOnpev6Vt89
	 ytw4U5RglWgM7FL/qZTLxJ2fdzri1GUYV1BMYzQS0n6aaE+W6vn4twSWHG2yXY2lncQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zrvCRI6LW6HTfNdcb6Wyu4mNQT7kHPvTBsdpkqFs1Rg=;
	b=bXpsbF9Ci0HwrmgPAehgxYhL7AMkKZfMqNyRkUPc0pvPxz85CWU1ykVf/UTmBW44tmi/
	 BsZXXwlYTpl7VFRoVj2XVJMCEJRyldMFgZ1hwsLo8ETVNOn2XCwhaCr5wVUxdFyDyDMEy
	 ELzcyMj5wuwZ4G+4w05ZJ4Cr/VoeSVuNWR6u+g/y62It4psvAmYtl6Ycptx9sMGsshFGZ
	 3ESc5p1eg/ZJJ5ioz44SXmBDPLYvYjF/fuRFwPoPdz838tRu8IaRjD2pgXS5JJiAF+B1j
	 +vK6afIgAMouP9giqlCZmQ2jHv6aUTf1AK+Vcy23uoI9GZfXl7bIsBRmncXB89ONr+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UlXvQjQC;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561D5606A338
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 04:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 561D5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UlXvQjQC
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-57e468d51b1so678285b6e.3
        for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 20:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566993; x=1798171793; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrvCRI6LW6HTfNdcb6Wyu4mNQT7kHPvTBsdpkqFs1Rg=;
        b=UlXvQjQCHCw4wIRQrupi6ZEyM/YFIfVzzChY3stjVgtx+MNe7AHvgE2zbxuV1N4pzr
         xINraBbycn8Wq6ylFdW0nfLwTs3xIUXsZuHL09rPX3ci2MgqY93O3CvcrZKn/ri6OT9T
         aklAMM9pWSFD6J0pA2p6RqFNtZ1DuJLt7sud4/z5VEyjT+An4KDwNCd4XM23u+1sWdJG
         65QlPL8IQMu5tEdtoTxojrxOCrkgrdj8Rpn2fMEc9L7cjtrENDnGhtd8TQnwiJfWocZf
         kqmnG5QihRPDI8vdtMfj3Vase4vJdUZUn6oqcisbPETyZXkO1bMZdxWEJEoMY99bR8mw
         fcdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566993; x=1798171793;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrvCRI6LW6HTfNdcb6Wyu4mNQT7kHPvTBsdpkqFs1Rg=;
        b=QwdDBaOKimXklWBn8k926Gl46VKTBo/sap+PLFLbvE1wEQonZaB8Npxl+uzmnoTBm9
         ZEeJJtCW35WcUeEesgBztzod61uybCNxyM/MEuSzOf31vcZy12ccmWJCaFPdUecPBghL
         euOUxAIhTr/7ITWK9/X+jLA+NonXmAVyI1BlIoLW0EcGyxa36+k4fk8RRGsNi4I+JEi5
         dVojS3yYiB/pchVmec9fMMR92iYl4nhz17buVySEhqaPjAPpoVEwsdXITN4p5NVTkX2o
         5wYjaPbUGMZ8ogGEAZE6HGQ/TVW9vb1i9CbDxcLiZJ8MHE2hZZ0SNoSPTEOUFofy7r2H
         g7dw==
X-Forwarded-Encrypted: i=1; AL+hErGBv4fi/XGltScSR7lBgRXQeN2mQxFTbNcKTHN3wYoLTfJwPP1c8xeNV6zmUNkKhe6ZcEHt08aAgzdP@vger.kernel.org
X-Gm-Message-State: AB4q+uEYou7sCR4nP6DbMHxyNshl0qNhyZLB1ywirVlY4zGLP35Bz8M1
	VohWDcdsBxfsHgAhE0AkNni6Mru6KG8u5XuCvpXD91I4CMg0DA1nBGRe
X-Gm-Gg: AZFdTZdx5S5xCHTd25RhfGq759QOj/Zu3NzLZoWJHAhZStd2fEqZP+xrS/gT7hznSyr
	9B3b1f+tz3NAAHcjfh1kbQpqX+y+OBhChitWa0qcY07A1uBQFeJQSEb6Pa+CibIvqkUmVz4kcoy
	jtFqBZsnntZpg76RsJFjNVF3t4fr9460SYlCtICT0Szy0ZoH2qX9bjls6B8O1bH0xrmGkQE2neD
	ryK1B90eHATYSQEeMM24HL+vCGs2k1gNJi1pr9sA3KZKnVRPbGt+egsUVp+OBpcj3MVcqGP/Twh
	D0yVksfSK/9VZaDhgXWqt1B+sGhB3+NPOOAA7GHD05GQVQpPYzJsZh7JBbCN5uuOVdwBLEP8KeX
	VSfMpUf4FT0gD5gUXELB61ku4oQF7Np+h/WLEFPxPr9drLHJtlQGLmomuJAsADIdAyxSWPzcVa7
	TKX/oPlJ1bKgVcf9QQ82IeGl2DGgNVb+MhF4aCdEYYlGotmtpi/rWiEJsm7JdIK73fS9CgfPsAu
	9CFfYXI7200ShZp+plpOgLJdrFNvKU5HF5+Kt3AAWO2i4x6Qsf75d3H9ZxVIr4A2LqIdXg3+L9B
	8/n0+v63xZ+PUatd1sZrBKdHYgKVrKiOOtdo+J/EV6Dbxqen7goX/usV7I3rRKa9D2YosjrjB+T
	+voQyyHZowqZVx32XqjGfL5yTTPMP8IsYrmU9lf8CfM6hOsio1gRemIZcn4dfy95nAZ5bFj2DXd
	joo1NzehidIJdA
X-Received: by 2002:a05:6808:5086:b0:4d6:90f3:74b2 with SMTP id 5614622812f47-5827223adaemr2759915b6e.50.1797566993310;
        Thu, 17 Dec 2026 20:09:53 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:52 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 3/7] clk: ti: omap3: Put the clocks used for the boot rate message
Date: Fri, 18 Dec 2026 04:09:21 +0000
Message-ID: <20261218040941.1617552-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218040941.1617552-1-oss.patchbox@gmail.com>
References: <20261218040941.1617552-1-oss.patchbox@gmail.com>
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

omap3xxx_dt_clk_init() looks up osc_sys_ck (twice), core_ck and arm_fck
with clk_get_sys() only to print their rates, and never puts them. Each
lookup allocates a consumer handle, so every OMAP3 boot leaves four of
them behind, still listed as consumers in debugfs clk_summary.

Look each clock up once and put it after the rates are printed.

Fixes: aafd900cab87 ("CLK: TI: add omap3 clock init file")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-3xxx.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/ti/clk-3xxx.c b/drivers/clk/ti/clk-3xxx.c
index ae943ea63c6c..4fddec153f53 100644
--- a/drivers/clk/ti/clk-3xxx.c
+++ b/drivers/clk/ti/clk-3xxx.c
@@ -299,6 +299,8 @@ void __init omap3_clk_lock_dpll5(void)
 
 static int __init omap3xxx_dt_clk_init(int soc_type)
 {
+	struct clk *osc_sys_ck, *core_ck, *arm_fck;
+
 	if (soc_type == OMAP3_SOC_AM35XX || soc_type == OMAP3_SOC_OMAP3630 ||
 	    soc_type == OMAP3_SOC_OMAP3430_ES1 ||
 	    soc_type == OMAP3_SOC_OMAP3430_ES2_PLUS)
@@ -325,11 +327,19 @@ static int __init omap3xxx_dt_clk_init(int soc_type)
 	omap2_clk_enable_init_clocks(enable_init_clks,
 				     ARRAY_SIZE(enable_init_clks));
 
+	osc_sys_ck = clk_get_sys(NULL, "osc_sys_ck");
+	core_ck = clk_get_sys(NULL, "core_ck");
+	arm_fck = clk_get_sys(NULL, "arm_fck");
+
 	pr_info("Clocking rate (Crystal/Core/MPU): %ld.%01ld/%ld/%ld MHz\n",
-		(clk_get_rate(clk_get_sys(NULL, "osc_sys_ck")) / 1000000),
-		(clk_get_rate(clk_get_sys(NULL, "osc_sys_ck")) / 100000) % 10,
-		(clk_get_rate(clk_get_sys(NULL, "core_ck")) / 1000000),
-		(clk_get_rate(clk_get_sys(NULL, "arm_fck")) / 1000000));
+		(clk_get_rate(osc_sys_ck) / 1000000),
+		(clk_get_rate(osc_sys_ck) / 100000) % 10,
+		(clk_get_rate(core_ck) / 1000000),
+		(clk_get_rate(arm_fck) / 1000000));
+
+	clk_put(arm_fck);
+	clk_put(core_ck);
+	clk_put(osc_sys_ck);
 
 	if (soc_type != OMAP3_SOC_OMAP3430_ES1)
 		omap3_clk_lock_dpll5();
-- 
2.56.1

