Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567000;
	b=mkpbHCaNPDK69+etv+0a+Ep4pOKJHavShwhu5VfX+Mh85SCbV1oY6uuHflFRYrEeh6WQ
	 oLoe/v/F95NxANmCJN56MIYuCi6RP0T2a9J6yWFwYKb1VSs+yx/zr1261kkjxox4I4yiu
	 Wn/RyzXn1zwLxSS3yYaaoYvVenohJgrpXuM9O1IT639w0LcUKSjAgtI9gfhEa+2QjPVEn
	 F/Rbu6w2eUPSSmGu8vCgV4jJZXaMw+bCb3Luw9g9ZT2xnJgmE1cGFFVxgg7qppUmFr/GS
	 wtL8syaXillqKPkJTaHriXY9JuISwHV+kSQT6NkuCzTZ5ht1T0zcgP7UZxurVn5elqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RDVPk+A2Pt8jQyLhcDX4WOtkFs826ZXgbDEUbh4yTT8=;
	b=b/Dxw1Tzhd/r7+b1OKNk9ozKeHJxQ1C3S1a7XUcyZE3pXSbxh2AbSvH6J/0j+pr/iK1X
	 +Vr4Vbhc0lE+2Bjr5yE7spyRJ93CjtkR/ph1RbQQ8FupNEWh6SCFCw/ZKOC96IjgrKTYy
	 w9/jgr9zgoAKTotKj5EHpllOmluGEHY+2R74JLE7JbA10smao2edThSjNfVjaoDiB7MDd
	 Z0HlNGbgKgrV6o+gyV6iJWbcxyWOXTHCoaD9HSYgNA6WL9ppzvBmtVbduM6CFPMn6pn6I
	 uekxyOh+ccC4wZJGQexylhohlNsRxeSEghvm+OYTp2o5gNvk/Jx5/fGBSQxlcvEMsxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEeAjn+q;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2D8606A33B
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 04:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB2D8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pEeAjn+q
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-571888655f1so539816b6e.0
        for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 20:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566999; x=1798171799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDVPk+A2Pt8jQyLhcDX4WOtkFs826ZXgbDEUbh4yTT8=;
        b=pEeAjn+qkid5qfGLaqYQF9Z2dDInQIeI5KiPuQmBcNhodT3HqqJJw0Uf593TioGWhv
         0S/3Gk7iZsEPXLWUwo4GpnHYgqkCpXyapD43bUUbplYKGlvQpLks1yvPHs6I7/9C+LxF
         kdftlRT0m+ESeds5W1z4zklMv2NUH51Mq5YTp1HDSxkdfPvPxxIyoDIdQYmOeTzKgGCq
         +ncSPKXh2NbU+ru1q9hgkRpD4yb0wpomOWRAQ33FCZAxvc0KUnvR7oXmyfWmSCa2ZDHS
         4ic4G6hSr/RIRVGVAb+2H39Xg7Fw4sKfPe47QtLLapdOrtACsqiAxQJtYNS6qexEKRY0
         1l2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566999; x=1798171799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDVPk+A2Pt8jQyLhcDX4WOtkFs826ZXgbDEUbh4yTT8=;
        b=X8SM7xKpraWz+HN+mEODt8cgQLwkDIFJskgKLF6cG0KMY/lVT1zIZZ2BPPCwcqvno1
         ymVLU8xvZw7ktbKrzwS/K+MZ1Tk9Ijs4GGz/w326EkqT6sKw8n1IpX83lOA40PTiYF41
         wbyLO+tCVUyjsM3EKuxc9HRHAKxz+ZuclOsHf2Z5vT+5Kf3Of8zmYSG5bFlnEmpUP9aZ
         EQPrFUPCDVNkuDJ85lMfD6AYptq+/NGqlK2waJlscOthedHYS7z1hk2yW+uuXQe7UDEo
         CHSSrUEjo5G2NW0toLgMLJGGB9uA4vuKJfUIcBImyTaWVMiM+gJmTczN/Y2zn16u1J1+
         n6kg==
X-Forwarded-Encrypted: i=1; AL+hErEWQeYDvSPHoNtcXJgCp3aAMl6VJwBbajulPpqf1yG2VDGZtiPiUXHJosPnR+o0YHOUQAS+dL/lwZCX@vger.kernel.org
X-Gm-Message-State: AB4q+uGUEgWOKJlPljeXD0RgFUaJrx3+CG4OrnTTUFveiIDAGUrIQqU2
	7jggspHCoffnLYOYafTZsDMWsTmH1RsHtw/Ordpw+JgWDxnIz1aZC+gf
X-Gm-Gg: AZFdTZeoj6G+t4SpetTHQT+L7hBs+poqBGxlpJDh+ly+Mg5Tx8D2W2X91RM9q/yQtCo
	fEm5G67PxA+nEV05piC91CgHrykmzQN3fyVwOUDNXVViAIXUdzv6PfUJioPNZAPrpNLfYpe8UBn
	Sew+ai47YFnshsu7pEhs3z4Kcil2jWSZaJCReMG0ukbW1RrkhVfGikN3twjm+t+C0UxETIQTEZ5
	c7Uv8pft9mg5f3ltBs4MW+6c2c38nLbFfnv6/agmV/U6TEf1kAX4GeX3Jh9p4A6EsEkxNWQYPfH
	MR9Imju73Ht+y+hcE62/pGxa5MogMG9kcqwZWPRrq9Clj76k2zymZ6hwftYohK/+Zk29+n1DuMV
	LlzQlnbhQhZ2FQ+RQCuM5MuKYp1DpF7V4+3yZcgv6IqYovJtRCA8RvkLft1yTIdPr46jzrs0bwD
	OBrsq9F/OdZgEDuQ2W2fSnm3rs1O0K3W7LkvcWb9JqY7zYjXP5V4EMAM5M7h19mOLBbF/7Z6LDX
	yMd3gY5sM/Ksn9LEQL2NuZFLnmgUqwJM3EUbyzHG8iVRjpFYIUMWc46LgqzBcnpiWT9AdbQP8YP
	zzbXCduKiU8tQNaa5wGccZV6kO+agFPwQp90FMSTfOCP4tRAc3gDbJz1/NyUS70s46rARXCRwii
	vuUM2g069KDyyO/J1wFPegxYWDieHwaILAJaF8d3UMN4CkOkXCxFyWyrkJKs4Su4W9HTJYWPiAx
	v8uDilCpnDj8fd
X-Received: by 2002:a05:6809:117:20b0:583:4345:a13f with SMTP id 5614622812f47-5834345a2acmr1593760b6e.32.1797566998731;
        Thu, 17 Dec 2026 20:09:58 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:57 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 5/7] clk: ti: am43xx: Put the clocks used to reparent the CPTS clock
Date: Fri, 18 Dec 2026 04:09:23 +0000
Message-ID: <20261218040941.1617552-6-oss.patchbox@gmail.com>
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

am43xx_dt_clk_init() looks up cpsw_cpts_rft_clk and dpll_core_m5_ck with
clk_get_sys() to reparent the CPTS reference clock, and never puts them.
Each lookup allocates a consumer handle, so every AM43xx boot leaves two
of them behind. Put both clocks once the parent has been set.

Fixes: f9786f419d58 ("ARM: AM43xx: clk: Change the cpts ref clock source to dpll_core_m5 clk")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-43xx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/ti/clk-43xx.c b/drivers/clk/ti/clk-43xx.c
index 35af3079c002..4b431be454a7 100644
--- a/drivers/clk/ti/clk-43xx.c
+++ b/drivers/clk/ti/clk-43xx.c
@@ -296,6 +296,8 @@ int __init am43xx_dt_clk_init(void)
 	clk1 = clk_get_sys(NULL, "cpsw_cpts_rft_clk");
 	clk2 = clk_get_sys(NULL, "dpll_core_m5_ck");
 	clk_set_parent(clk1, clk2);
+	clk_put(clk2);
+	clk_put(clk1);
 
 	return 0;
 }
-- 
2.56.1

