Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567004;
	b=rtWOr6LXT0Y3fuq9LcxvI/L1psh26nSdxOAIWYZa3CM4pp+tE0jQlj8/qrxP/QslXeq1
	 k+PBqpbmdIiIyCaXaNJJBvl4dFcUoJY0qOniQSm7wXNAskkBcjXoL+2uodapqA3ld5DyX
	 n38oNQMWDp96jv6ImZT6Zggqbwj3ZZcZL0Wpoy6Opn7HMEXSaiH2K6tOhdJCrbvQzYFM5
	 xEUhoyGfUXGlofAggyYwktElCSiF1D5tFDW1d7KGFtgyeEt9SjAvvGfuCXpl0KbNGETx1
	 l1EjPzq3Cq1pCF8wN18anXQ8FdOay0e9A2CfMuPAKDFwWCvjtePJicHzcmMFZiNDX8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iiO1rEQDbnG0vl0gThsw3uiyGGbBXTtydxUdAJhJbHE=;
	b=Nvt3Nmq8MO8WweYAr4pKdudphM2XL2kGac5Y/2JMRwIEFoXoqNVNITA3mnvdKkl1EsJ2
	 PAB1Dgp9GiqaDwS1hho/ba6rH/UudHV2wpPCer/19stKNKTolB1RoUqbg4b7GG4tPxgfV
	 3SyiVeSYSvawWIBL49bZiPaKxQ+1eO/wIyH87JX2DYZa1BZfglNuBsKu/juzrx82/aM0W
	 Kj4cAl1qpilMWLqKmZoiprYc/i6u7jY/VmmsssDlF2wGLK4+Ah6A4JQbINta891zVh0mM
	 du5eAd28n6RGwIbQt9UlXnlLBfrfnQWF1H9pOXSffiV58xM/kPf7h4e14iJkXVSSqRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+wEfelU;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB70B606A680
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 04:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB70B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+wEfelU
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86103aaac12so84821a34.0
        for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 20:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797567003; x=1798171803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iiO1rEQDbnG0vl0gThsw3uiyGGbBXTtydxUdAJhJbHE=;
        b=e+wEfelUo4LdwLPOHs7yFLGwoJTO/7f8zaphVaNbZkLXRm7KInOA2OBT+jFky4fJuy
         0uFty/mvV8+uyeXnI/gjcBcz9Gq2miOgJPd5Y/bJch5v3NEwEDBeQe+LqTc2IcFoXXJt
         YuHznghBpnTqxJHpCJVEr11UuPdNeWkI1+wEbbVOfmpxQ15yZkfMWEOH2HSHdc/g3CNu
         TwV71IUhAVghWZu+/4v7pS28euOLRytHpxvKLFLA0ViDUQw8/dnfn3vtGbpwSrbUV2Xk
         LztQoFemZyJVY7KbdW5yb4uhjRDe/IAF3O90/VBgf1UN70SBVODUohepzcORQWkZdTsw
         +paw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567003; x=1798171803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iiO1rEQDbnG0vl0gThsw3uiyGGbBXTtydxUdAJhJbHE=;
        b=FxfPrY7nJIa7n6GOBDCj1IdwuVGMD/A0ooUhziNK6qFoMjvTSCy9trJ4JVQ/3EXfnB
         PcOtkdd+8VIQU0QL2s3EdqCtNlHQOX7Vw+LbOvR2MAw06oR5zM8CFm18dj/XruK6txEV
         xIyQZd7zSJipKiS+GHSPa4S+EHA788xQFv4sUDYZoE/z0OwW59icaN2KAUnzCKvjGZ5H
         c7OgzWEjI2EeY/ZfL508xMZhupx6COquE1CbbReMCWZ5s9G8RbYdNaGz20BsLf5ibFNc
         1OvKhYL1QNf3TZm2NXMTlck0VFlf5qFFvhdZxesw3WYHb2VCqiyXxCfXcNhp5X3J+mqx
         2hTg==
X-Forwarded-Encrypted: i=1; AL+hErE1C1h97iCYxnls8KITwYdIFJm17va0qydH9iCrG0LIh/9iV1g29P0Mf71FK0xteOQYsZPnBZb0wFh9@vger.kernel.org
X-Gm-Message-State: AB4q+uFHmdO//K/0L4yPYwy32n47gAjgQKIgop6f9gMXxOZ3w3Cxg2O4
	ewfAYL6az6wbAbJCvIuLejUWAyTZ7uLFV47K+BRAkkCuTY/z2xzVmc0HfdcsIg==
X-Gm-Gg: AZFdTZehhk0glBvKYjwqhba/fdEkkdFu87y7fTpkd7yI4reyxKBoA3uGD97+I58R1ud
	Qd7QLTl5wRwOmTFynIBzoCXKdr5EjIi+jLPMkCuqG3uNLEH6LmfQG8+7b3FMWcUEx/w8SIa9Gg4
	N61M+xody7T8tklgcbsRF7NLgFhnpdBKpHi7VsUM+IeK7Em3uUV/B62al64iCrmOcUDoxdEm8nH
	YbZ3njBNy7nsGaNnN7fiCcwQ/rUPx7G5L3NYu/CuNtR8OoYfBwe/kr1rfNCGV3LD4JGmyG2wc5B
	seSS75kyrKCIiKWi6QD8X9temWri2PS2numaDH86dWrRQClYraviPicMr/i9EzAM8HQBEWZQKXz
	xxn/NezF1ZRIqqXBDVwfYQtpqLe8VE0zRhiZ6O4vHoImBZTiL3Dj+rfY7UIYFLaXlaR7Ab24XHo
	vNUc5wkj5OQRrW21UjpEuaH7ZR2tjCL2M7NA73vJrFDgraX6DJvqLc/T1ltQSjg1CBLvVSYE+JW
	LfwsMpb0NuXxwOIQ8Wcbqtkxb/nUFzgiTHxbhLRbw4cHHCZ0JmzmvjceZ2cc6hnKU21/LuqcWh1
	4aoHJW2avJzJ01c93PQCKLp3oJMKz+xGFLlZxqoAp6+er0or3aBBzeDB+s0SjqX458Ykgu/dUwh
	vIwZGgmXWMlvrpffUDyPYIdSt3RJ4uNMTs1ByYumeHJJCvO9dvxMyIBf+txDrj8+9bzApnWiv9l
	w223KTEUO7oXV3
X-Received: by 2002:a05:6808:150e:b0:580:4b20:2642 with SMTP id 5614622812f47-582539807fbmr3503177b6e.46.1797567002934;
        Thu, 17 Dec 2026 20:10:02 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:10:02 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 7/7] clk: ti: omap5: Put the clocks used for the DPLL setup
Date: Fri, 18 Dec 2026 04:09:25 +0000
Message-ID: <20261218040941.1617552-8-oss.patchbox@gmail.com>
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

omap5xxx_dt_clk_init() looks up seven clocks with clk_get_sys() to set
up the ABE and USB DPLLs, and never puts them. Each lookup allocates a
consumer handle, so every OMAP5 boot leaves seven of them behind.

Put each clock once it has been used. Three of them are only used if
the step before worked, so a failed lookup is not caught there; skip
the put for an error pointer, which clk_put() would warn about.

Fixes: 52b14728dd89 ("CLK: TI: add omap5 clock init file")
Fixes: 62125a46cd71 ("CLK: TI: omap5: Initialize USB_DPLL at boot")
Fixes: 81c7e03acbcb ("CLK: TI: clk-54xx: Set the rate for dpll_abe_m2x2_ck")
Fixes: 66cc7af38149 ("clk: ti: omap5: Fix reboot DPLL lock failure when using ABE TIMERs")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Changes in v2:
- Skip the put for the three clocks that may hold an error pointer.
- Link to v1: https://lore.kernel.org/all/20261215165546.3025356-1-oss.patchbox@gmail.com/

 drivers/clk/ti/clk-54xx.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/clk/ti/clk-54xx.c b/drivers/clk/ti/clk-54xx.c
index 74dfd5823f83..6f4b0d4a1282 100644
--- a/drivers/clk/ti/clk-54xx.c
+++ b/drivers/clk/ti/clk-54xx.c
@@ -622,6 +622,7 @@ int __init omap5xxx_dt_clk_init(void)
 	abe_dpll_ref = clk_get_sys(NULL, "abe_dpll_clk_mux");
 	sys_32k_ck = clk_get_sys(NULL, "sys_32k_ck");
 	rc = clk_set_parent(abe_dpll_ref, sys_32k_ck);
+	clk_put(abe_dpll_ref);
 
 	/*
 	 * This must also be set to sys_32k_ck to match or
@@ -631,26 +632,35 @@ int __init omap5xxx_dt_clk_init(void)
 	abe_dpll_byp = clk_get_sys(NULL, "abe_dpll_bypass_clk_mux");
 	if (!rc)
 		rc = clk_set_parent(abe_dpll_byp, sys_32k_ck);
+	if (!IS_ERR(abe_dpll_byp))
+		clk_put(abe_dpll_byp);
+	clk_put(sys_32k_ck);
 
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ);
+	if (!IS_ERR(abe_dpll))
+		clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE DPLL!\n", __func__);
 
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_m2x2_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP5_DPLL_ABE_DEFFREQ * 2);
+	if (!IS_ERR(abe_dpll))
+		clk_put(abe_dpll);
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
 
-- 
2.56.1

