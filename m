Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566989;
	b=bHJrnOjYdF3PBH9hz3GPbJFpqqZWvczseH1A1jyS4jbuSBLrm42eR+h5HvSFM3QuTVu1
	 30KIQ/nh4E2VALhIcMLR26d8uMQVW2yQb52jXaxKfBUtVF/90J+NtyTh4ndz5F5sg/v6i
	 OHhWPJ/uuYgWvNgr21pBJMPZpmh06RuSlsW7kudkN2bF+UUJl1eoCE8BmttvOc6yPbmAU
	 byfROP7ZwgGbz//5CA+tJpHT0bwZRNYZKxUdG6y7UBIHnrNxtOXdVJ/+L/q95PlofsXRZ
	 0DNfA45Vua4zUteyHy0kQ+BiWxAdYeoflFGC9X6toKWBMzodg7LWeIpGr/zyBSNGBaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7vFMXQJwPdSFrZqBfUNDhQtNEHbt7+r15W/FemrD1Jk=;
	b=cCtdQv9WmXFLufJ7lE0P6+JFWZ1r7q8ypSw4NdJLnQ0iudE7tAEVUNqFBIcQxrCkFlHP
	 oiHxM8M/dgl7lLDdsHILYapcfmXVNsIM3EWhmtcnlOkWZsbe/C1ldYIab5ZTlxCHO/6YI
	 CaOj0fYE9ybCzgUWLQPOESTNUfzHeSzVT6oWtowpI4/s0h6bRGSETVTtf0Zqnph2qz1fx
	 V1pxmbB0X8gZh3s2Puc06gaLnFApK+wduDOq53Zd4WF2l8K3ialqLOXgLd3qwhRX+n+IE
	 lbd7uu6EBptoontgjsqgNk+BsPMTgikoKRNuzzXUA5PfXzIPD7Qf8J8KNJCTjT8GxrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0d/ZyEsK";
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CACF606A33F
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 04:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CACF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0d/ZyEsK
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-57e4bd7fb1eso652444b6e.0
        for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 20:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566988; x=1798171788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vFMXQJwPdSFrZqBfUNDhQtNEHbt7+r15W/FemrD1Jk=;
        b=0d/ZyEsKxw/FcwtiiVHnZosO0G1y8jP2tZMkA8fQnyoAUyNay8SdtNNyfjeP909BgT
         pj470WzIeCNzLz/J6wwZLiZYIxfLSUbr+1JPAIcW13nBE1RfYixh9MaQ1oy9eOrd+Q9f
         Yx8Oc37rdIbYnUWT3zeBVpm0dq1PavHJHWwvDh6t/gjBmMFE8qZDgpMMVAhZND3Ac7xq
         Mz4K/cyFkqd9b2WQ8z30OQ94dBdbVdufN0pK3+O9dQCPnHHnrcNwlO22b+IYTTSiEmxR
         KuT46toH2O5wpko8bn4OSh1PONxIvpWdrWdJEYD1V2Btaed25oiXE9XV7N4nENwvxiXh
         lX1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566988; x=1798171788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vFMXQJwPdSFrZqBfUNDhQtNEHbt7+r15W/FemrD1Jk=;
        b=EEH162QkscyLlYnVoqgSODeL3WmFn454iXTXp+zwl2MY/oh99q7Fgy57KX8dDaHFZE
         0iHPmXfZArN8Hc1wWtwRrFYqTq4sL2wd5B9xSmY1I4kUZgpQiIObaHc9lmfZ4N8MfSve
         fVwo1g1M/u1vb6wwURtUljnsUdGHxBI+uxM5eXWniAIucECNn3OnTdcC7UNbrWOVhBMk
         CXlcMnwrWsX95WIg1Gg88/luo0w+aFvMUmwFcoGbXvIiLvUQ6SZ7AKjElgYW61ALsB+o
         wa+c+Wdth+NShAE55w4RF4CoWeipZMhvWGi33DdL8jtDkIesyBb2aZrCi19IBCkveGlO
         Xlag==
X-Forwarded-Encrypted: i=1; AL+hErGs6PqEyg/WIMqi9OrCOaAIsqfHO2u4rVYcnx8s0fzQbXbfxIwtWYI9ozsHhnmKLGOI6QydIzroh+WG@vger.kernel.org
X-Gm-Message-State: AB4q+uHf7OyxPOjh5hBBNSkzFBsp1EK7Thk8j7CTs2iclKNMwgoGbhoe
	xWtxJKd1jcN7BwHOSHL76qttvbGJw4+AZZN5lTtC5VyVc0GjZVaQT2PO
X-Gm-Gg: AZFdTZfgHvOfal6Z/lKCYcoxrYShfu5ZaXLeQa4PzW4IAC1tnlZcIwxxxRSOrxxMGp0
	RcPX4I3yZbXCfECmpSWYhbgnY0QEwvcuYsIov642cJIOqrKu0QbRimsDpD4f0yqwtUifX0RYS2Z
	zzTJSlFyMD+Y0YoDurxTbli3urKx9dC/1mjwnJj4S/d5Oz4Ca4wMgxmLMF8Onj9wpdABzaG2MsG
	JFbY+t/91wvgE8xUbUqd/B3MjenE2hHJOHKhjoAefxKy6G/uyVtJw5FN5DQ5EFSEhAq24EWVL5v
	cD/B1f4b6ayFqs5D8sHlb5fdsPbZkz3REd7I1LDaRnCp6vfZpfgtA8ouXD5jPnGfR06YYXFXwQY
	zeE7RoQBA2iPlUmV3lLdof0xr3NVK+zuBcN6ZkLEKeGC9J/KWZw+EtQKlqgZlJLB+QkrO8wSjqb
	Z09UK27GoGgYAYU6MiXpUHJAh2hFuSZG9BRMblxa2wv/ytF2Y0+GwMbPjg32rXQdmgmVaAIhmhy
	3YyUeotywW+dlgEO4hZEAArvc86tqtlIP7BGqclS6KzVq1HpPHphxHS0FE8AaIZsDzGGssYfjOL
	tZz8Q+w8hd0Q+XhAoXO7t93DahBBKArpn4OtfvRjOA142gjY047oD4YjvYB1ANOoQUAQGR9ViG4
	F0Oy0M2W+Mjhv5/DKZZXvUEBoxzRWQqxnFBEoDKOfLa598R43WmCxdpWqxoJRvnK+p8obEBb446
	nijTcdDTtmjSpJ
X-Received: by 2002:a05:6808:16a7:b0:581:d85:61e7 with SMTP id 5614622812f47-58272665fd9mr2969924b6e.60.1797566988040;
        Thu, 17 Dec 2026 20:09:48 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:47 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 1/7] clk: ti: omap2: Put the clocks used for the boot rate message
Date: Fri, 18 Dec 2026 04:09:19 +0000
Message-ID: <20261218040941.1617552-2-oss.patchbox@gmail.com>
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

omap2xxx_dt_clk_init() looks up sys_ck (twice), dpll_ck and mpu_ck with
clk_get_sys() only to print their rates, and never puts them. Each
lookup allocates a consumer handle, so every OMAP2 boot leaves four of
them behind, still listed as consumers in debugfs clk_summary.

Look each clock up once and put it after the rates are printed.

Fixes: be67c3bf382c ("CLK: TI: OMAP2: add clock init support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-2xxx.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/ti/clk-2xxx.c b/drivers/clk/ti/clk-2xxx.c
index 363c4fdbe01f..6a07a5082d91 100644
--- a/drivers/clk/ti/clk-2xxx.c
+++ b/drivers/clk/ti/clk-2xxx.c
@@ -216,6 +216,8 @@ enum {
 
 static int __init omap2xxx_dt_clk_init(int soc_type)
 {
+	struct clk *sys_ck, *dpll_ck, *mpu_ck;
+
 	ti_dt_clocks_register(omap2xxx_clks);
 
 	if (soc_type == OMAP2_SOC_OMAP2420)
@@ -230,11 +232,19 @@ static int __init omap2xxx_dt_clk_init(int soc_type)
 	omap2_clk_enable_init_clocks(enable_init_clks,
 				     ARRAY_SIZE(enable_init_clks));
 
+	sys_ck = clk_get_sys(NULL, "sys_ck");
+	dpll_ck = clk_get_sys(NULL, "dpll_ck");
+	mpu_ck = clk_get_sys(NULL, "mpu_ck");
+
 	pr_info("Clocking rate (Crystal/DPLL/MPU): %ld.%01ld/%ld/%ld MHz\n",
-		(clk_get_rate(clk_get_sys(NULL, "sys_ck")) / 1000000),
-		(clk_get_rate(clk_get_sys(NULL, "sys_ck")) / 100000) % 10,
-		(clk_get_rate(clk_get_sys(NULL, "dpll_ck")) / 1000000),
-		(clk_get_rate(clk_get_sys(NULL, "mpu_ck")) / 1000000));
+		(clk_get_rate(sys_ck) / 1000000),
+		(clk_get_rate(sys_ck) / 100000) % 10,
+		(clk_get_rate(dpll_ck) / 1000000),
+		(clk_get_rate(mpu_ck) / 1000000));
+
+	clk_put(mpu_ck);
+	clk_put(dpll_ck);
+	clk_put(sys_ck);
 
 	return 0;
 }
-- 
2.56.1

