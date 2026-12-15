Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349278;
	b=0JsHOkaFlS9KTURXvpEPRcMyi2cfNX+BKCukwqtUS7tze9TtfrA0CXZpuWmCUMNHa7QN
	 Te/v/mUVK9Jzm0+nCYktbue4T2AZXhCquXsc7cUVW5BuPp3FE7NKX7fFZ8WAF/FeWdblX
	 OfIovoi+Rd152mxuEXiMWqJFVPl11nlj9OEX7YMmZuACl7Lg0xosU4/mTV1jjpKMaUhv9
	 PZE/w/MG9F0YhwRj0qb8gYm3wKdBj7VzccfEJN0xEaqtcrY9bFoqEhtAcYcqA7Ya2xrej
	 Ca2qW5vsPvyVUk/M+YNqg4jMvB8Ph7KCti/qfBKtxIOvbZl+pP09TVssIZCOhFNDdOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pY5VnnQazcWZSsckxgwTexradk7CjaOtrtn5BO7MEyw=;
	b=tXkkZ3/dlTkoyepSZNDL8vIfbM2WQMOkCYOCfM3xay07y+aCF/8+C3XXnegzpG89fqi7
	 w/8J9NEWouSffVUE5cawwdejfap0hxjiSYzHegS24K1EV5bBV7T4g6ij3VNJFJwsb+mgU
	 KnmITt7h1jM5y6jK2ZdptGaxLWV5VVCQLkfnKo8j5NzmgrlOo+7Y4NMW8cWfBH+Yzy027
	 mqAngy26CI7vj4lRlAkpsCRYabXP21zv3KT5BN8n1AVOHwwP6j9wLiHuZEbEPUv1+5gQM
	 +BDMK0G+8z7W6sKGy8cLnCv1od1W0nT6GeJyYNVp5fBpC77lgei4mGbOFc7ytiUHT9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6ZqSQWu;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006DC606A322
	for <linux-omap@vger.kernel.org>; Tue, 15 Dec 2026 15:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 006DC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6ZqSQWu
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86588998470so585264a34.3
        for <linux-omap@vger.kernel.org>; Tue, 15 Dec 2026 07:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349277; x=1797954077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pY5VnnQazcWZSsckxgwTexradk7CjaOtrtn5BO7MEyw=;
        b=P6ZqSQWu+UYYZFxac1ycEDQqkIPq2RQWgsHiqf/n61U0Cg04D2fHNWyAOdf8OHWj85
         NYFr703VyaJlwP1eGaooPPfOgtIZEBemtR2L3h5CFhKZFOsKWYEcFCqNf/1fE5mlSXJ1
         uvbMinR5tZu3VE3TpXTPkTh/57ebS0xJcT7e9D73hdYmAMZg7/QtLb5yp1CP4kP2YpB1
         RLHSj6J1KjsV31rhRzor4SMAKZnm/N/5C/L4MZU+tqYF0De1AEneTruaAYlMdIlWrhNj
         mlb7L3Fu49ZFz74LppnxXMqtKVJiJ74pAnA0oI6rQhwwH8G93aLKrqx2p7CA/FF+Z3NH
         pcrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349277; x=1797954077;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pY5VnnQazcWZSsckxgwTexradk7CjaOtrtn5BO7MEyw=;
        b=HjKX2+VlV6cPjPFo0qt5esXxD5djic06nUpnnQ4T38REJ3ULa05wFTWhphau3P+EH1
         cnwPm7yr22cyaUiusVmfl63QUq/etSemBoLexYe1dwam2K1DWTnBsAiC7rTLBPnG013y
         GPToQtWViqmzk9MiFYuyZZuE8kJfKSJwFYHgfj+yfHyWuYksGg+2ZQTrXmq/R/Wdw8Di
         +WaPzrMwqHOjFxvRwEcK4CBpmBh0BdILVw5rQR1DTFPXguIeMGW0yKwoGKpDoZYHqTh4
         ss7WxC7+rceqBRgwHk/L4/anRet3JC0SnjWk42pgyXM8M4pyu+GvYPp4jL2ahra1ha6K
         tZfw==
X-Forwarded-Encrypted: i=1; AL+hErG8HovVNb2Lvdo4YFj4mHhVZ1C6nlheHg6NgNuxDJQ0+xZ/cktyAS43u701fLHOcfomTXu+DnptoAC9@vger.kernel.org
X-Gm-Message-State: AB4q+uGqtxlM0uJXaWnotIUGvYQI2dVfg7dOaPkGizW97UantM39tEjP
	lQAO9/VPpTkfE1+th5g1CcT5U3OIzdknuPtdtOfrEMfd+rc9N+SRQ/Xd
X-Gm-Gg: AZFdTZdRmxFfJZp1MCIqJXai62iRIfkPohRVJsy4GewRkq5ycgYYzYOceh1JnPPDtPR
	S+V1nahyFrrVQqvJ6pXlPAcwmqX+ZzOKsequUwZtj+foWWRUF07vj1X7skrQgYDw136uq6FIQrO
	2vJYCWBzABziNR+FNg4F8RFixNXISBXHfhhK9oDY+BNlMrTCOajigjLHfH2FxpzDKiySGlzuaJX
	67Ip8NdjRHbMPv2OHirQBD6wzjcMjjQw7GmEJrHNzEQt308DsXUzegu9wv+UqMXlJZa38uvGM2J
	HckOuPjOUZotPWxSJx3npMi15Q3gnFlctt430mpsMunTTQR0s6gro1PDyNHWmrpJFz2Mx5deuMn
	3uNo3E/0YS+bPTahQTlCTxJQlpbZrN56VJYma5GjQ8d7vYrveD542BVifRB/T6yYyiT7K6GMnUt
	jW3/H6zuLsRJtCUuiJbqI1Qg+TFSAudrlqC1IDUxvplX919P1ymDIYLz+mrPSKOprdjQa6A8Tkf
	FKylod0KbqF2KQunq7uAYFDRQ47BgMKT2S9DbnqB/XcC/L5oYAFLi4GT0tEAkvxYDCuFjLJBZeQ
	5UVTBGuOArkcEaE2Tb56fUbVEKbQp9LniKdct0bY04sRbIfol3zXr1T2HQJyQHmrL/hRPNFOW52
	KfvZXRiic8x2wj2PhagYGDme6Wbp8C2dXMxGRvhkiEC6mBGNCzH4pIvxh35vpB27DPJM39cH61w
	8p8vb6bBY8UfCN
X-Received: by 2002:a05:6830:2305:b0:863:f069:4b86 with SMTP id 46e09a7af769-8657990d49fmr2271039a34.16.1797349276857;
        Tue, 15 Dec 2026 07:41:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614673bsm2272961a34.6.2026.12.15.07.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:41:16 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Tero Kristo <kristo@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] clk: ti: dra7-atl: Disable runtime PM when probe fails
Date: Tue, 15 Dec 2026 15:41:01 +0000
Message-ID: <20261215154113.2974085-1-oss.patchbox@gmail.com>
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

of_dra7_atl_clk_probe() enables runtime PM, but its error path only
drops the usage count, so runtime PM stays enabled after a failed probe.
When the probe is retried after -EPROBE_DEFER from
of_clk_get_from_provider(), pm_runtime_enable() then warns about an
unbalanced enable.

Disable runtime PM on the error path.

Fixes: 9ac33b0ce81f ("CLK: TI: Driver for DRA7 ATL (Audio Tracking Logic)")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run this reproduction test.

Tested on clk-fixes 65cf6d500df2 (multi_v7_defconfig with KASAN, QEMU
"virt" with a Cortex-A15). Two test "ti,dra7-atl" nodes were added to
the DT, with their registers in an unused MMIO area: one whose ATL clock
has no provider, so the probe is deferred and retried, and one that
lists only one of the four clocks (-EINVAL). Before the patch, each
retry printed

  dra7-atl a003a00.atl: Unbalanced pm_runtime_enable!

(three times in one boot), and both devices still read
power/runtime_enabled = "enabled" after the failed probes. With the
patch there is no warning and both read "disabled". A W=1 build of the
file shows no warnings.

 drivers/clk/ti/clk-dra7-atl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/clk/ti/clk-dra7-atl.c b/drivers/clk/ti/clk-dra7-atl.c
index fb41f55d44e7..9762c128958f 100644
--- a/drivers/clk/ti/clk-dra7-atl.c
+++ b/drivers/clk/ti/clk-dra7-atl.c
@@ -283,6 +283,8 @@ static int of_dra7_atl_clk_probe(struct platform_device *pdev)
 
 pm_put:
 	pm_runtime_put_sync(cinfo->dev);
+	if (ret)
+		pm_runtime_disable(cinfo->dev);
 	return ret;
 }
 

base-commit: 65cf6d500df204cd5bb487773b26c9221d73a247
-- 
2.56.1

