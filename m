Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566992;
	b=uJGwwWS3Dfs8DXViJI4cB+plz7F7VDn9loqTMcdNn2s6f4diCTLfvgR0k9gzX+C44V4w
	 0ekVq34Aezm7sl0aYDrbEEPrjGBmKvNBRLg/jfKgCCVDCHpH648agyZwMoss504ctdsOI
	 ewBeGurtGP4MCFj0vEE4F/cNovXw2JvqBzgzQHzl9uFUOp6lWOe9wu1HtcFmOqJsHWkN1
	 F3+kS6O95wFlHEiLLecVhuPx8+OCnwqVnd0DWr2a1BEPGZkzjquzUCaNBrkdNmfZrw5iY
	 E10Jkh5FjBLz7YOxf3ox7sbpk+dWjGeo2m08uN7d26VIRBHUJ8x9yfI+LEf2y1eOSkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f4k5JZPcCv+JT3i1/J0Ipev2l3vNr8L95Wy9FIw0jP8=;
	b=BTz+3jikArV1oV6tzDzuAohEK9el3RQN7AMXz1mBKNBt987J/QdU7Tkc+LUm9N5tnB4s
	 mXT5KYJIugEc7XLQZNQfKrDbOEa8OUEs5gCZAyqp+Yb6RDKD+u0TTxDORKPkCnP8kp49z
	 Od6Z84ov04e8GOb0SAyLifd/YONamlNkYn5H9/i/+9tFR4nppkPvToJJWZ9e+IcMLjNE7
	 TS5KTS8bkPi+chJo0GQ48fRDk4dD3Lmn7yDmYILFoBuNDsmZ4rKAL+UYrj+qXPNvvJcL2
	 LsaEgbbtVc/17bMZd4vVLfq5f+ai4tZ2eQrse5dzfhqbI2RUjqUQuoLgUTGzYtSNVcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T25E7jw4;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BF7606A32E
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 04:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6BF7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T25E7jw4
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4af173320f9so963139b6e.2
        for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 20:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566991; x=1798171791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f4k5JZPcCv+JT3i1/J0Ipev2l3vNr8L95Wy9FIw0jP8=;
        b=T25E7jw453B6gdT9NDFv7jHAuNT8cGugehoLZ8oKC60Oi3Da5TyGOB8ZvmRKy/Y5kh
         LVXi792MAdFzSYXfeStw+yDM7SIhP3lu9AOUQg02tgHhxWloUNeCfBef5MM2uoZoO6uh
         i7MSZoyERWvTbRAxcyYKhr+W5GktinErO8U2a+R0lKs5q3tn4tEcQ7iwwzKUtwO0AXLm
         eocFlBaisBy/FH6Y4Jp5Y/Ui/M4nf/mn4qRwRhCMAyRNUzasjSxdB5WDMJ3IHA1vkVvN
         ROWgysIA6atuPTyrHQyAMzBi63st/NT0+04yGcl2+nL5+tYMEE4wY9V0AOglW0OkT0k4
         cM5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566991; x=1798171791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f4k5JZPcCv+JT3i1/J0Ipev2l3vNr8L95Wy9FIw0jP8=;
        b=MI5EsQzts9ift5M/8bM91unG6+Xb0DH0oPBDqgyQB/roLxw5hQsCkTSmRhfW50KbKk
         +T7IRqA4FMcMqs063Pmo7mQTIjFBmJoUwh7tKno6vKrKXZycWbNnoY2mO73Nqdq+e7gC
         ep0SgiTzcrACeiZcn2Cz6CguIt0mCGyvUo/qHBPOHQK6nzKwxTQD6hV1+HGsW1o3yVV+
         yg26k4e4HKKrzrYo8bL+poKkZ9X2RM71DyDxBLaJ9ckh41IKV4bt2SMmF7LE0y7QadUB
         U5Xjb56XZaE4BP1cXCoClH02XcGRZKgVsoGBRfHRA8uWvATJRVbAS68bQY742ryo0LFw
         0euw==
X-Forwarded-Encrypted: i=1; AL+hErG9GYUxiRCsb12moOxGQ0kBVhTzIBmE65G/4orZvQoN+S/lR0JLZTHjwcyIqyKjxAlwDfXHR5WrxS2q@vger.kernel.org
X-Gm-Message-State: AB4q+uE033lMzP2j0LZpldPRyQgjjS9n8ok3qs+/dPnC0LDyT8F3WpQM
	GjxGecCG2escP2kNMqTkUPyJB+tsLSHYOATP9C289MXChQmKVoMkwuJo
X-Gm-Gg: AZFdTZeZNypQlawDoPbwqG7msG2oVeFUWAqbyA6z6UZ7XSyN396y4vVFR5oPU9vSE1O
	4iXVRGfMg/0aMAbIofwxKdCetMwk6c7NA01zBaEv/qlCaVeICEKUYQ/J3ps7sdLo1o36X7vKPoj
	ykG56P7ZHqj0KatDe6FpQAZ0s8j+H9l/x5hECsu7dsPZ6XHSz/wPBUrClRzLYSuecJQwCTAPIA8
	ZxkMf1uawDJ/JvFiPIHm2atj9MrIs4m2/LNg+ZPr6Mb7+PnMHZxXJl355b0udt44sNztHkl/3DU
	GCODDnUhc1F/G3WbqZI2k5q22gAqhzu/9rWI1HWRIUqi89bevuYSHiwCSnHOqDS/vaksX6dqE9i
	LQevoCRpmUAnNuiINnBkORpaiby2eNQutx2KRsbnEdszhvGLXoynnJLS2N/IbG5CXBgDBBLYX2d
	JSCrtkMTrJN/cZ6eHQELE5MWjnyoKaao3zK3zU5GhYCNWTZHjK0e4OhUtAkCkbSq3tuMFPDwUYD
	blQvEg7Ib8K9DSGO8G32YVQHPLd2TkPgNKBNua64MHlLMaJyOvSF9ttZ1yHkyw1DH9TwJGxpLDI
	GQw36xPOltT3d9ltMhaek9x1vTNTe6PMFcmv0sKmCnGfYqVSXIZYhD33usBynRuIPYfs1MSrweK
	mGP7yRc0OVP2/oe7R14U/6HTPFhbHznq38fv1q34JbKHh29U4l1uAOUOt4hYfdrL6sCQNOnDJRV
	zRGq3CHmnnos6C
X-Received: by 2002:a05:6808:2204:b0:4bb:ac05:9ebf with SMTP id 5614622812f47-5827266c07bmr3095695b6e.14.1797566990685;
        Thu, 17 Dec 2026 20:09:50 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:49 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 2/7] clk: ti: am33xx: Put the clocks used to fix up timer and WDT parents
Date: Fri, 18 Dec 2026 04:09:20 +0000
Message-ID: <20261218040941.1617552-3-oss.patchbox@gmail.com>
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

am33xx_dt_clk_init() looks up five clocks with clk_get_sys() to move
timer3, timer6 and WDT1 to other parents, and never puts them. Each
lookup allocates a consumer handle, so every AM33xx boot leaves five of
them behind, still listed as consumers in debugfs clk_summary.

Put each clock once it has been used.

Fixes: 45622e2162b6 ("CLK: TI: add am33xx clock init file")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clk/ti/clk-33xx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/ti/clk-33xx.c b/drivers/clk/ti/clk-33xx.c
index 9269e6a0db6a..9a8e4de0c683 100644
--- a/drivers/clk/ti/clk-33xx.c
+++ b/drivers/clk/ti/clk-33xx.c
@@ -294,9 +294,12 @@ int __init am33xx_dt_clk_init(void)
 	clk1 = clk_get_sys(NULL, "sys_clkin_ck");
 	clk2 = clk_get_sys(NULL, "timer3_fck");
 	clk_set_parent(clk2, clk1);
+	clk_put(clk2);
 
 	clk2 = clk_get_sys(NULL, "timer6_fck");
 	clk_set_parent(clk2, clk1);
+	clk_put(clk2);
+	clk_put(clk1);
 	/*
 	 * The On-Chip 32K RC Osc clock is not an accurate clock-source as per
 	 * the design/spec, so as a result, for example, timer which supposed
@@ -307,6 +310,8 @@ int __init am33xx_dt_clk_init(void)
 	clk1 = clk_get_sys(NULL, "wdt1_fck");
 	clk2 = clk_get_sys(NULL, "clkdiv32k_ick");
 	clk_set_parent(clk1, clk2);
+	clk_put(clk2);
+	clk_put(clk1);
 
 	return 0;
 }
-- 
2.56.1

