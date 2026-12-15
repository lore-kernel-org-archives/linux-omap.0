Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353752;
	b=CCqkXEQbWPM5Ec7UntCclJG9jE22XZBB5KGLKGx6pmNIgo0Cqu/+BoVUTGE0L664yOMu
	 QIPiwqDyI2alS5ifqHOI2V4PRGOVGaySmsAGp2Z6jlea8KrNEOM8cIKYGUfeQ1l+YNqhp
	 7b/+TNutmguB5Iw5bXDKPTMlH6a1/cs3ZQzxgUcLia8806M4uEx/tafOHpGr+OQHObV9w
	 xXM6BVYDhZWGTvhI6R+NX/Kfde1MRbef4xL2bAdMexX56GH1ns2Q5tYEnNE3slwkRyKnQ
	 GO3NB/oxGFkzpoy4YJsvTcRU3Z6mn1RJEoIoacEHL2NHnyngOTacfOZxZDcyu5J/MNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5dmZJMOgXJq8hb7b5qnRD3l37GPGqiuwQJp2FnvQcP0=;
	b=Cx6vWsVgcziphxHHpqIHkJBVi9rzGNWSmTzmzymLBGdnIX8e7Q6vxlxVhjPtzCASoZVR
	 52oXQDT5vRa5K54J7MO8MPc5TBoMdqzBq0RJMnunPqduRgxys5kTwT77BwS40KyfOVnuX
	 fpcs+Dl3nJhC/CcfD1SoCOq22LGxxGl+FFAER3YzqqATkIuKVVkETTDTPYa6q9GVFV0DH
	 wSRNkjYfzmnpLwuQCZ6k2Kl+yugHDNcL1udRd/94fHk/+IUfog6UUsC/zXPuj8QOMtkV8
	 s9mWbYp8+DT/bHMY54zGhW+/9YVB0V8Z57R6hti6gTUiUMbefe3k9KGzmOUzcrEFR+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIsdf6LG;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2722606A31F
	for <linux-omap@vger.kernel.org>; Tue, 15 Dec 2026 16:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2722606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIsdf6LG
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-57f16997391so521906b6e.1
        for <linux-omap@vger.kernel.org>; Tue, 15 Dec 2026 08:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353751; x=1797958551; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5dmZJMOgXJq8hb7b5qnRD3l37GPGqiuwQJp2FnvQcP0=;
        b=SIsdf6LGV8i7fMKhG8jo/Fzvwcr/lFdxnmNKQB3NnoHHOZ+WaWS6sWc4rO6Rcahqmo
         OSU7D/sYyqAE8pr3xxo8QPgZZD6N2aaUO3Kh8GcoETSTdAM+3fRpotDRbDGu7mDcROcw
         F3OCh4kLo+HlHLFerF+LqmQaWwNVd9qI+XBLRpv/4c7aw5DnQ0zDFz3vW6oWNchQLi5G
         0SbqXkUhvo/LmoORCqMd3+SaRYAKkTTYb1s6/276WdxdZ+/fGMRw7qwFt9jVzAcmpMOP
         Uoz6gqs9d6+9vLGQzxG2juS1QXOxUZ6ArK9ywxZniJRSaN9NrlimBqyxhOcrMxS1BlwV
         kXdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353751; x=1797958551;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dmZJMOgXJq8hb7b5qnRD3l37GPGqiuwQJp2FnvQcP0=;
        b=C8oo9nOppzyh+LYREvLAlil5AmerUCm8MjhDdylydNdTpu7Rhs8sZGEHE+HKeXsHPy
         r8kwpqYT6TYnMNyFIpxrMeuxdxipzIAeMP1OoyO7yDMhhVwthG+WUpV25r0mwL7tJDdk
         9tnO8wVwV9EVvzdhWG+oPwUdU7Z8Waf/YJ3Kvd/C1DrxN9aUqu0fJ+Z0XVA4IQKfjI06
         sKH2txoTJ1QDQ0WBZRY26XF5VA1KWPpWpbqTAybIB6lkLFVMtNelDjXuqMDRyC6iu/2e
         8aJbnKtKdM45Fl9/MsQbZ5hFTs0FD2316y0ZwVe9rVhUX8HU2GD6QTCawWSMVHFHVhn3
         OZmA==
X-Forwarded-Encrypted: i=1; AL+hErEVEI2WO6gBind460DH6c6Aj+jcqone7WIVXCjWuYhFHjeu9tvHW4ZI4wwUTfNPXs1/38eDjFiljysD@vger.kernel.org
X-Gm-Message-State: APuU4Z/Qn3GyaKktDstjZabGaRDjOEnfzqNg4ywMrGnsf7EzB1kQ6i7m
	hUVwhpJZPT7HvTNho55fGxMGTiG2JF/iwwA59v5Awhi1z8cW7IQMh2Pz
X-Gm-Gg: AZFdTZdLRDouEUPUC5k1scbL/84/75YwrqSlZNaeUi13xbOhy4RgeiqNP7WetWPvHBg
	aYoIkmUkuK7S4NJ/GVarbk/zdVWzFB5WRWDzu5l5+a9nuqZIyiYlcSyj4L+H1eUwCecKSKgJkyy
	AC/d89NzmwkiP2Gx7JPeig5CASXmj+wn6mgG7PNQQgHxVO+UOqYa6l6fcYgWnmC/TKLq6Yk52MS
	XGWMG2tup/F9YO3XwmA4ZCXTaw0gbVHhiCcmIJHglDARAnmfgbvqjP/ZMJIoQYSsxEDzOYO9iq+
	WfdL4zlTP+g9k06uJgjZxYFCyo5+5YNb/UIkl3BVfLkk4dgOWfT1WWagej+3Tx/ZX9eD5bfVdbJ
	SunwNZkiJgzw0JaJmOqmrNeFqJ1ucPzxKIb2fajXd8UFEjp1kwM1M5YmpE+TJU/lhE864Q2CZQi
	RXMWyPQeBtr0ONGzINwc+iYuJZLnyewuO/TD/+8kUx5lVVE5dbC2Ud3rc8qBZJfY1w3YeGQCmez
	ZRJlu6CjEVcuLI2ETU1fUpfj0T2igVebv1p9BKx1IaGm5gmFba8078V6xiGljAMyw2mQS2TDGew
	IpsxAYDWLDfDf9qQakGOF+aooKJzVG4Ufvy/rZWQbV+le7zZ7PLm3bprK2vG8TMDnyAm1NSM7E1
	exrto5HTzZDQzPP+dsL52WojQGoGCwl52xz556TOpuerSP4+VWTl/4CkLBzpgYCm2OL/RIDvVZe
	b/qFGgRyNt1YITngqnNF7MVheAaaQi2Vk3eA==
X-Received: by 2002:a05:6808:c1b4:b0:57f:86d1:6b35 with SMTP id 5614622812f47-581e574e882mr131579b6e.15.1797353750810;
        Tue, 15 Dec 2026 08:55:50 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043cf5f1bsm1656786b6e.3.2026.12.15.08.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:55:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Tero Kristo <kristo@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] clk: ti: omap5: Put the clocks used for the DPLL setup
Date: Tue, 15 Dec 2026 16:55:35 +0000
Message-ID: <20261215165546.3025356-1-oss.patchbox@gmail.com>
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

omap5xxx_dt_clk_init() looks up seven clocks with clk_get_sys() to set
up the ABE and USB DPLLs, and never puts them. Each lookup allocates a
consumer handle, so every OMAP5 boot leaves seven of them behind, still
listed as consumers of these clocks in debugfs clk_summary.

Put each clock once it has been used.

Fixes: 52b14728dd89 ("CLK: TI: add omap5 clock init file")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run this reproduction test.

Tested on clk-fixes 65cf6d500df2 (multi_v7_defconfig with KASAN, QEMU
"virt" with a Cortex-A15). QEMU has no OMAP5, so a test-only initcall
called omap5xxx_dt_clk_init() on "virt", with fixed-clock stand-ins in
the DT for the seven clocks it looks up, set up so that every
clk_set_parent() and clk_set_rate() in it succeeds. Before the patch,
debugfs clk_summary listed one extra "deviceless" consumer on each of
the seven clocks, with the clock's own name as connection id. With the
patch those seven entries are gone, the rates are unchanged, and there
is no WARN or KASAN report. A W=1 build of the file shows no warnings.
Not tested on OMAP5 hardware.

 drivers/clk/ti/clk-54xx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/ti/clk-54xx.c b/drivers/clk/ti/clk-54xx.c
index 74dfd5823f83..06e884d31b5b 100644
--- a/drivers/clk/ti/clk-54xx.c
+++ b/drivers/clk/ti/clk-54xx.c
@@ -622,6 +622,7 @@ int __init omap5xxx_dt_clk_init(void)
 	abe_dpll_ref = clk_get_sys(NULL, "abe_dpll_clk_mux");
 	sys_32k_ck = clk_get_sys(NULL, "sys_32k_ck");
 	rc = clk_set_parent(abe_dpll_ref, sys_32k_ck);
+	clk_put(abe_dpll_ref);
 
 	/*
 	 * This must also be set to sys_32k_ck to match or
@@ -631,26 +632,32 @@ int __init omap5xxx_dt_clk_init(void)
 	abe_dpll_byp = clk_get_sys(NULL, "abe_dpll_bypass_clk_mux");
 	if (!rc)
 		rc = clk_set_parent(abe_dpll_byp, sys_32k_ck);
+	clk_put(abe_dpll_byp);
+	clk_put(sys_32k_ck);
 
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ);
+	clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE DPLL!\n", __func__);
 
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_m2x2_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ * 2);
+	clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE m2x2 DPLL!\n", __func__);
 
 	usb_dpll = clk_get_sys(NULL, "dpll_usb_ck");
 	rc = clk_set_rate(usb_dpll, OMAP5_DPLL_USB_DEFFREQ);
+	clk_put(usb_dpll);
 	if (rc)
 		pr_err("%s: failed to configure USB DPLL!\n", __func__);
 
 	usb_dpll = clk_get_sys(NULL, "dpll_usb_m2_ck");
 	rc = clk_set_rate(usb_dpll, OMAP5_DPLL_USB_DEFFREQ/2);
+	clk_put(usb_dpll);
 	if (rc)
 		pr_err("%s: failed to set USB_DPLL M2 OUT\n", __func__);
 

base-commit: 65cf6d500df204cd5bb487773b26c9221d73a247
-- 
2.56.1

