Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566997;
	b=TNS2Z4J+Rti4WLzcbqQNB3vnj9MTa0VOzUwerPPepRCI6Jht5vdFNIMBJLh+ohZCZXjg
	 DP1AKRJg/sbOMT1Asf6fXlZA7Ti7mD7EVRJ/8Ad2bL4GnRz1Vs2vAC49bKl3CHQufH9uf
	 yNttSWTZFgeMvR5XryM9dpnWOGuFBnbxAUgYJLMPgnACwfgSwrHCejsySWLPUtEi3uhHX
	 CbW20YXBZ1x8+X2kp1+mIzDNRN3HuCnVFs8HmLkL2J56nj5OWLLi9r+8G8JZrUFmf+/gj
	 bkqQLcOZI08Rxl26HGiYVvkSOiJqD34+DSjr1dOGqAG7UixhE1/DjqAsZJ3fivPkHDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mSCTXdy8JgLanw2p3gFihjgxmCwLWrPtqhwGj584GLM=;
	b=bnMQCXMgh9y2pfN5sVV9375CtZmjCTrA5VYynWkUclW2CZLibv+DVO3yubmHLsjnTqZ/
	 DZ2ViJjFna3WHkpz8Ky7IGYEe7Xc4PJiH1n1h41NvuU67Dc4OWMcgnH/h5v6vmCvMuQcD
	 jLvV09cFKNL5jGFZ2yNUbXsaGguSEKd+2Y98NR4WZA22qbJCmaX+c6Ql6l+rB8yPyT3Ur
	 gGt/uO4OWII4wj9FHZUvi3CB1q08UaIkYIU+U7+oUKwyXniLHlIfDSlLsLCrqGnRonSBt
	 TMCjfdH4RugCH25uwrcVGUXf87ADB5xDeTdSRKWkUVmuvFHdjeGNWH3i12KTUro4/Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SenwyUYB;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B9F606A333
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 04:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B9F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SenwyUYB
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4c5d8c7f326so576475b6e.1
        for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 20:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566996; x=1798171796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mSCTXdy8JgLanw2p3gFihjgxmCwLWrPtqhwGj584GLM=;
        b=SenwyUYB9nZBS+YdKGa5+JaG+YTNeGtia6t8aoVR3rj6QG2d16nTFvHeZHtDNNJf1i
         pjsa7wLBZEqeKIuJ+eRlz/Cuzlo2kxYKqa6tZUV/fKeu0I3TU5ZCzgb4XQ/TAPXfwpEL
         m2dk2oMZwQOVwDRjXfRH9wrWz0FF4AiJ6i3IpwjYpLTbBPis86DdBKEnG58CMTA/+tm6
         PyDNXR2eRIMU/vy0FTqOvjVY2nU1U6kb5APXqLhq5N27ypnbg2u3WhuZw5rW093SSsNi
         hZOJp7CCSbN7/MfHO3nS4ewH3QoUuqxaY5ILHZGblh70zzhtwnsg7Egh/s8YcJJiQsU1
         fSJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566996; x=1798171796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSCTXdy8JgLanw2p3gFihjgxmCwLWrPtqhwGj584GLM=;
        b=Pdrd7uN04HW2VnFVZrJ47km0b1jTDIldDYwz9sF4lEmvQH+bSlwZiwdElgt98tpc4H
         UGICyl04YQrg1uXbgJ3LjJH1bmON2wO9a5RtdNDndEYw3s+VLO/X8er+umOwYlk0YSnS
         k6KV3MFN2U73rBDnu9X4jqqPQBO2WPfrxT33eV1mwjRY6HKKbEoUdXPrlciB8+7akPd8
         7DHn3cK15bGfVvTouP2NWL2IL6f220pYTBB153/Erjh3mS/JD/xUaZQBOPzjw0A/s9DR
         w93wceeq/u5a9Ytz4Xe5aKk/9UXgwS1TkHnG92BrO9dFj1VvHMxwuhU7u+xJqKGkKmV+
         IehA==
X-Forwarded-Encrypted: i=1; AL+hErElp6ayG1eonzA5UKkvNt0hCoLp6pHH7srX4UBLNyxxbDKWDW5uxd90ys0st+lqXE2AehK78zLwb8EU@vger.kernel.org
X-Gm-Message-State: AB4q+uHwCB1t3VZBIWQgBIrdf1r2WeUzKK1qSttFGzcE0VUne3wRIQMl
	y8WIiwFKf75U+VVGY66IDDA6ZnrTqxMOgp1bVkspbmXruJvdUdjKnHASlYxwgw==
X-Gm-Gg: AZFdTZcAl9T35FN65fdxzLiM7jhVRpA3VKLoTZ6bWDk1pjAFd1SYoyQ2pH/x5NCFCrV
	snPBkROGk6kYiAOoIj5z7ZrtplA5sHAN0uoKscbqJ6mRrPgOiIQRBcDXys+CslfsKfcx/yq54lb
	Vj0MmWcBOc6k/sjupTvVffDMITOAc+7NSV6C/Krrt/urkkkJS1XYO2oDikcorgayIwatIJorUsJ
	vBJWkJeM5HWwUcUcERvUvNewYuluC4TvOlPAI1RNK8s/nRK9RvNabKnxJl0ka/+kGspzb7+yGuW
	n6mJ1lts51GD56e4AtHksKpnQfdWaFPZa5yVMunwfWYhihoxXFr9cAEqnb0zFipq6dnOgHDiTAb
	6Ra/NExoDQsL3AnKpFF1e5hkaOyEEAgzTIBNoFumwE8rmv/OQa+KmR0r/68X/+KA6Dk022wxtb9
	JPFrmoaABGxlPEfAzs1qZzr3HkpjPt913XShfULCijhaKWAqqH+6tRQwujH8wV5xt2v7dFlIb11
	Rj0Ka1E5MypbyXGf8DDoea13H4TCAFFAsq1jp+IrEjedXdqrmZD2TAgCxWx1c+mzElb8F1S1XOK
	8FSQrK95sBgMY5kAaXUKaoz4PzbzwroDg3nsTX8VG/NnVx56Sb5UjICa0icyozqd5TGxGUv924W
	hajv3xzUORYjXBA6JR4gefqkmc07P6bU9K2MdTFSkiOuzbVvavd1oEsU8ciZ+QhQlhxbS5HBWGg
	d2TSGY6UqDvHSj
X-Received: by 2002:a05:6808:5086:b0:571:76cb:b4d2 with SMTP id 5614622812f47-58272131890mr3023259b6e.38.1797566995981;
        Thu, 17 Dec 2026 20:09:55 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:55 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 4/7] clk: ti: omap3: Put the DPLL5 clocks after locking DPLL5
Date: Fri, 18 Dec 2026 04:09:22 +0000
Message-ID: <20261218040941.1617552-5-oss.patchbox@gmail.com>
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

omap3_clk_lock_dpll5() looks up dpll5_ck and dpll5_m2_ck with clk_get()
to lock DPLL5 at boot, and never puts them. Each lookup allocates a
consumer handle, so every OMAP3 boot (except 3430 ES1) leaves two of
them behind. Put both clocks once they have been disabled again.

Fixes: 035a61c314eb ("clk: Make clk API return per-user struct clk instances")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-3xxx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/ti/clk-3xxx.c b/drivers/clk/ti/clk-3xxx.c
index 4fddec153f53..c4c94cfc199a 100644
--- a/drivers/clk/ti/clk-3xxx.c
+++ b/drivers/clk/ti/clk-3xxx.c
@@ -295,6 +295,9 @@ void __init omap3_clk_lock_dpll5(void)
 
 	clk_disable_unprepare(dpll5_m2_clk);
 	clk_disable_unprepare(dpll5_clk);
+
+	clk_put(dpll5_m2_clk);
+	clk_put(dpll5_clk);
 }
 
 static int __init omap3xxx_dt_clk_init(int soc_type)
-- 
2.56.1

