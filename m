Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567002;
	b=i54r6A03vXERRX26sJ7szOjauVXRWUx2w9yJcrRkjzqTMPJzXqTf+vHGOcystFcpIq1A
	 C7A3CFCZ1nZZZGyWltxA2xTCzllcmovxCLM2AeQ8vdzkDZYNd9Nk5yQOV4WqJ85vybl6i
	 WkUCWjEWNj2cN0LjTCmUxFErFTFdfWxuMXWpXQ6jicUBrT3afo1kPt0eJPWMljBgiE9fO
	 eyEf+q56GhQCB9Njlaz4YGHB9hJ+XlUiUjt9oCTwG3XuW3DaSPYKgF9F9roCauAlwMdG7
	 Xpw2CEp+YXKbVdNatTU093tLFp7rBHzGin7KmPUc+28OlLh9DaXJhvI3OqLC6soOtOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MYHfgYVr6ajcWKsPWGxgWrUP7ULAS8SZFdQyXRJK1uw=;
	b=LpMeIWJZbigiiPrZtazP1cwB8mKIeW8ybMeAVEPXOAWum3bnvTaB5BExf0EutuB9q3UQ
	 WhnjT9KZeVUARIhiEDBELfMlUuv3UtPIRDs0FHcxAyS2HdmTzzTUjThnLpmbMj+L7zZcz
	 4hRavAhiGSabnccgUeA0WAUo6cWDle2KUxY5PL+MhRkLttDDIF4RJuLdMs7g2aw0h9HFW
	 WKuxhuatOpQlCDPAywWrRgrw04zrdaGTQZyh51ja0ix+alvju0LOMDrvq6yzfYISQiTYl
	 hCervdan5zHy05yCvZ2xyU2tp0NKHZwO/bLq1geTllNMqahYfg6t6TqHg3n8pQ1qeaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daUqbc2O;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0324606A680
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 04:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0324606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=daUqbc2O
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-58041c193fcso687081b6e.2
        for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 20:10:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797567001; x=1798171801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYHfgYVr6ajcWKsPWGxgWrUP7ULAS8SZFdQyXRJK1uw=;
        b=daUqbc2OPFIk27ISfSGSfMgN5ZB0mgG6ysGEu+pXlMQDW0+OwwlavCA9W62EA9iC8Y
         DizedfGlOqVRhQpf5gS3wo2Nv3hvvSlbTZCUC1xRL86O7ZZr2YDuKC3XMriXUznoBph6
         VBaXJeAIzK14XrqZz+vxnyyf/KJR5err4+FiNH2gUciF+ie10B8Ojmo1D0voW2ZT4oPF
         cM+C4yZqMpAn7GyXaii+pWUsvKEf/Of7wmdiAteFisBtml/ROHupk74WQ+kqJHP3Hgxp
         626STqdl0snVwnSf+LZgVQutz6hDJgCzQdsk/MEgJyTlKzwrG2c57Y/dnKfIUdcH0wAt
         P2aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567001; x=1798171801;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYHfgYVr6ajcWKsPWGxgWrUP7ULAS8SZFdQyXRJK1uw=;
        b=BYU4xIY6HmFVltBBlQPh/qSUqp9E1sKY+Sw/3qG+IUuCB8FcBoGiE9ix2UI2oMYQNx
         DzwBE5YNztsK4zIvNIrAUnTli6jupwT06CD1vOinuoI1hVc9xTdA+PGgiOfG5apUSghE
         iGigDEjm2y7o2HFN5v6AGq9EG4ZR7F19tZ8erWiDWJW3LChLwavhNkoK0od+hL+dK9kl
         XTN8SaHWtnO6PWEdL0jGwjyOJZkEwkDvSwJakJlnweuzwDn9ZHSKdbqfeAe+iwZIjxfR
         VZd2CVFcBy0xFtSzFDuwTDtQq1vwingTbj2gHFF/NyxRpFqfGFfzoJg+mcSzZdgaE7KF
         otDg==
X-Forwarded-Encrypted: i=1; AL+hErESCNcAhQxNN/5Bjk+zV/TmxXpEe+KA8m3dkNRcsGaNN1+x1giGUaNGvALCGu5KuetWDLKb8WIonqkM@vger.kernel.org
X-Gm-Message-State: AB4q+uFyeacQi085bWJgc8krM4MxUHLmYg7XaMknVWaGqtgyU4fFeAGX
	aQpQ4AQ+n8W9zVqn1FVG1EcPGnwM3ut3MYGy/r3u7ESuK8vaZBSWOiay
X-Gm-Gg: AZFdTZetMGOKy6BrZN/dWBfHv0cWR3BbxHAm1FcKOtRh8TpqOj6+N7BwSSdGmLBmPl1
	aG2ysUuHBmtcWE6MbVGTHPq78kXXzbdRKiQd0eRqAUuGjsMiZZsZEV6K+pC86C+u3EKY1OlT9jg
	In0zKG5XFEfcXPRkGPA9yF98FG7WkJTD62u5kAwlig5UlK3TfQmFPi+xAgeOz+PAR5CN3i0qCQd
	EUMEs9+gy4eV110cTi/TIdbKs/v0Kr0H1W9/VM5dZa4NcXV79skjCmfp9wIcENL0lKZRHJuD1SY
	1oNRCEEgHcj0XmoZUU39UQ9gpwhYzOBiqSQyhuRttX3jQX3X+n8zqpwAeFX5nvtkE1MUZjQ/Gu+
	IyD47Whj/JsC4wa+q0HZaBk4ygTqaVCyR1zCvkZP1R1Ch2q6nasu2Xq14mTMRV7aW+S9kF7amm4
	x8fiGjwv1Lhv9UOTu1SI4fTFs7GjexHntgv4AnHl35GAlF4CboKrHcq8ERH9HXihsRV0SUQQMG0
	KqgWOBz9LCknRrvuupE7Pu0hBAkaYqp3L85OFP30j3Yh2El3lKvpzqc79uWwndZTX4THai9r5c0
	OsHbVMQuBLSMZBBgr1dPSA9bWv1AVJojl6IUz4EYu7laHSWMkb2COKs7gXVnEoxJXsJJN27ABnC
	hyZ8ExO7wr8Z9xxZluM+bCc5+ff2FF8uoJVEyMIElSsHYBGJyDZnB/1r7ItiK1n2B/6sXpPMJRZ
	/4Bc8Sd16JlyYX
X-Received: by 2002:a05:6808:2385:b0:580:761b:dd85 with SMTP id 5614622812f47-5826f2a54b8mr3549033b6e.8.1797567000770;
        Thu, 17 Dec 2026 20:10:00 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:59 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 6/7] clk: ti: omap4: Put the clocks used for the DPLL setup
Date: Fri, 18 Dec 2026 04:09:24 +0000
Message-ID: <20261218040941.1617552-7-oss.patchbox@gmail.com>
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

omap4xxx_dt_clk_init() looks up four clocks with clk_get_sys() to set
up the USB and ABE DPLLs, and never puts them. Each lookup allocates a
consumer handle, so every OMAP4 boot leaves four of them behind.

Put each clock once it has been used. dpll_abe_ck is only used if the
reparenting before it worked, so a failed lookup is not caught there;
skip the put for an error pointer, which clk_put() would warn about.

Fixes: 21876ea566fe ("CLK: TI: add omap4 clock init file")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-44xx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/ti/clk-44xx.c b/drivers/clk/ti/clk-44xx.c
index 9b2824ed785b..89f2efeaefb5 100644
--- a/drivers/clk/ti/clk-44xx.c
+++ b/drivers/clk/ti/clk-44xx.c
@@ -808,6 +808,7 @@ int __init omap4xxx_dt_clk_init(void)
 	 */
 	usb_dpll = clk_get_sys(NULL, "dpll_usb_ck");
 	rc = clk_set_rate(usb_dpll, OMAP4_DPLL_USB_DEFFREQ);
+	clk_put(usb_dpll);
 	if (rc)
 		pr_err("%s: failed to configure USB DPLL!\n", __func__);
 
@@ -820,9 +821,13 @@ int __init omap4xxx_dt_clk_init(void)
 	abe_dpll_ref = clk_get_sys(NULL, "abe_dpll_refclk_mux_ck");
 	sys_32k_ck = clk_get_sys(NULL, "sys_32k_ck");
 	rc = clk_set_parent(abe_dpll_ref, sys_32k_ck);
+	clk_put(sys_32k_ck);
+	clk_put(abe_dpll_ref);
 	abe_dpll = clk_get_sys(NULL, "dpll_abe_ck");
 	if (!rc)
 		rc = clk_set_rate(abe_dpll, OMAP4_DPLL_ABE_DEFFREQ);
+	if (!IS_ERR(abe_dpll))
+		clk_put(abe_dpll);
 	if (rc)
 		pr_err("%s: failed to configure ABE DPLL!\n", __func__);
 
-- 
2.56.1

