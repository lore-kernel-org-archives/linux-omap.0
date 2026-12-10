Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900974;
	b=qLfmWg5D6cL7do02Pd8NGHoj9+cdqHuA966/SvuE+utHAWZEnC2OF98PN4mBkDgdxLFX
	 cc0X5MMZHvFbL6J+SUbD1KreS8ai8ImJ3efEs7SxHGAlPsDQsM71o1BI/MHf5aT0eq7tJ
	 GYdsj0H3GRLVgyeHphE7mSxdg/Xpc6jGI3njdTDojDqFi6fY8LIO6qUaiZK66TF+/g0mS
	 xQgT65AjLZjkzyHBzxTrhDoW6LcJSlykqsWHI62NbMV4fDMBYMqvivkk0cBP1L3dELO9u
	 JwZhkgAoQcyri4XaIEbHcye7VRaSc3VIHkAUe5LzXGULys+DYgw0fq1fobXMdA51nRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900974;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=xjYSDQZ70OQUn2/U4CaFE7+R+KGtCqq6FU8H+ghpIgE=;
	b=TPaAoU8wTz89731tc+o7SCcORGZ5YSfJwbzfOWvtOSL4h8bNVsUZ3WrlbiC3rcl6ioVC
	 AS3Z5mJ4DLFzIdtsKuVg1rjpnuliRE0C5AECUeDcInzkpwnKnKB0T9NaZllGkEHxdsoLD
	 mPQaRnKHY8LtoI+/k9W4egCOHHIi3uqCUTke7bXmWa1ZrbPb0/XkY40Z4vZTetQ/5J+Ct
	 9/4k21wYY3494MYu1xIy+FSrweOJphrxOsTJJmdl9EwLi0hgCcfdw6p0OgMa5Bl1r/61+
	 JXHdnJy5Gtru8GsVbQulBwi1jVJKcL1LWvOPaNeKhy4WUhI9F0hU2blBQ8h4dscqqtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=j0iRE6MK;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B4D606A339;
	Thu, 10 Dec 2026 11:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B4D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=j0iRE6MK
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jlVMn5YNcz5B7RY;
	Thu, 10 Dec 2026 19:09:25 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796900965;
	bh=X/1u4WvkyQu5YyUzrWN5BzYMnwDrcT4J7OnC1wSBMA8=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=j0iRE6MKOoUpo2UeAS6Z4O5qF1w2C+Ws+6Rgz1aXeIxkhtHgj0yi9kKUOgHVO/avQ
	 scAA1BhWPcwzEkeFHzQ86JFBo2ES3KgF3bOPb8LLwYu9g2CTx08zFPprYV6EsQMCv8
	 Z4jcl2L9d7xvwr6nDQa8WlYScQKIK/uhuobp+YfJ/CT29+D6hAGww4MHvQqsaWxDhC
	 ZVuvDA9KVZ0SWs1gGCxq6KqjN6jmyQJhrXUL6MhRSlpPrwkqoUx3Dd7AUPQc+oU7AN
	 x89a9uPxTaxHOsTYK07URVh+x8h5mRbACCIRXY1upHQThF28XG111grBUl6QKWdrhQ
	 m3fPvOepA5oRw==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BAB9JkO037985;
	Thu, 10 Dec 2026 19:09:19 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 19:09:21 +0800 (CST)
X-Zmail-TransId: 2af96b1a8861a62-e689b
X-Mailer: Zmail v1.0
Message-ID: <20261210190921930Nnh1FVHqi5DMR_dS88kZy@zte.com.cn>
In-Reply-To: <20261210190917080--DFrRQ4TMHC4y8RAiusa@zte.com.cn>
References: 20261210190917080--DFrRQ4TMHC4y8RAiusa@zte.com.cn
Date: Thu, 10 Dec 2026 19:09:21 +0800 (CST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <lee@kernel.org>, <mfd@lists.linux.dev>
Cc: <tony@atomide.com>, <linux-omap@vger.kernel.org>,
        <support.opensource@diasemi.com>, <patches@opensource.cirrus.com>,
        <ckeepax@opensource.cirrus.com>, <alexander.sverdlin@siemens.com>,
        <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYzIDIvM10gbWZkOiBhcml6b25hOiBGcmVlIG9ubHkgcmVnaXN0ZXJlZCBkaWFnbm9zdGljIElSUXM=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BAB9JkO037985
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 10 Dec 2026 19:09:25 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A8865.001/4jlVMn5YNcz5B7RY

From: Shao Mingyin <shao.mingyin@zte.com.cn>

arizona_dev_init() requests three diagnostic IRQs before adding MFD
children. If adding the children fails after any of those requests
succeed, the probe error path tears down the IRQ mappings while the
diagnostic IRQ actions are still registered.

Record which requests succeed and free those IRQs before IRQ teardown
on probe failure and on removal. Diagnostic IRQs remain optional, and
a failed request never leads to a call to free its action.

Fixes: 3cc729869475 ("mfd: arizona: Core driver")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
---
Changes in v3:
- Separate the struct definition from the array declaration (Lee).
- Declare the loop variables inside the for() statements (Lee).

Previous version: https://lore.kernel.org/all/20261127121738923LHjBUaCxdDRPGTYPDZBDV@zte.com.cn/

Build-tested on Linux-next next-20261204 with GCC 8.4.1 for x86_64.

 drivers/mfd/arizona-core.c       | 48 ++++++++++++++++++++++++++++++++--------
 include/linux/mfd/arizona/core.h |  1 +
 2 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/drivers/mfd/arizona-core.c b/drivers/mfd/arizona-core.c
index 91975536d14d..57ed6acb2e61 100644
--- a/drivers/mfd/arizona-core.c
+++ b/drivers/mfd/arizona-core.c
@@ -231,6 +231,42 @@ static irqreturn_t arizona_overclocked(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+struct arizona_info_irq {
+	int irq;
+	char *name;
+	irq_handler_t handler;
+};
+
+static const struct arizona_info_irq arizona_info_irqs[] = {
+	{ ARIZONA_IRQ_CLKGEN_ERR, "CLKGEN error", arizona_clkgen_err },
+	{ ARIZONA_IRQ_OVERCLOCKED, "Overclocked", arizona_overclocked },
+	{ ARIZONA_IRQ_UNDERCLOCKED, "Underclocked", arizona_underclocked },
+};
+
+static void arizona_request_info_irqs(struct arizona *arizona)
+{
+	int ret;
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(arizona_info_irqs); i++) {
+		ret = arizona_request_irq(arizona, arizona_info_irqs[i].irq,
+					  arizona_info_irqs[i].name,
+					  arizona_info_irqs[i].handler,
+					  arizona);
+		if (!ret)
+			arizona->info_irq_mask |= BIT(i);
+	}
+}
+
+static void arizona_free_info_irqs(struct arizona *arizona)
+{
+	for (int i = ARRAY_SIZE(arizona_info_irqs) - 1; i >= 0; i--)
+		if (arizona->info_irq_mask & BIT(i))
+			arizona_free_irq(arizona, arizona_info_irqs[i].irq,
+					 arizona);
+
+	arizona->info_irq_mask = 0;
+}
+
 #define ARIZONA_REG_POLL_DELAY_US 7500
 
 static inline bool arizona_poll_reg_delay(ktime_t timeout)
@@ -1355,12 +1391,7 @@ int arizona_dev_init(struct arizona *arizona)
 	pm_runtime_set_autosuspend_delay(arizona->dev, 100);
 	pm_runtime_use_autosuspend(arizona->dev);
 
-	arizona_request_irq(arizona, ARIZONA_IRQ_CLKGEN_ERR, "CLKGEN error",
-			    arizona_clkgen_err, arizona);
-	arizona_request_irq(arizona, ARIZONA_IRQ_OVERCLOCKED, "Overclocked",
-			    arizona_overclocked, arizona);
-	arizona_request_irq(arizona, ARIZONA_IRQ_UNDERCLOCKED, "Underclocked",
-			    arizona_underclocked, arizona);
+	arizona_request_info_irqs(arizona);
 
 	ret = mfd_add_devices(arizona->dev, PLATFORM_DEVID_NONE,
 			      subdevs, n_subdevs, NULL, 0, NULL);
@@ -1373,6 +1404,7 @@ int arizona_dev_init(struct arizona *arizona)
 	return 0;
 
 err_irq:
+	arizona_free_info_irqs(arizona);
 	arizona_irq_exit(arizona);
 err_pm:
 	pm_runtime_disable(arizona->dev);
@@ -1417,9 +1449,7 @@ int arizona_dev_exit(struct arizona *arizona)
 	}
 
 	mfd_remove_devices(arizona->dev);
-	arizona_free_irq(arizona, ARIZONA_IRQ_UNDERCLOCKED, arizona);
-	arizona_free_irq(arizona, ARIZONA_IRQ_OVERCLOCKED, arizona);
-	arizona_free_irq(arizona, ARIZONA_IRQ_CLKGEN_ERR, arizona);
+	arizona_free_info_irqs(arizona);
 	arizona_irq_exit(arizona);
 	arizona_enable_reset(arizona);
 
diff --git a/include/linux/mfd/arizona/core.h b/include/linux/mfd/arizona/core.h
index 6d6f96b2b29f..3a9881a1c0c9 100644
--- a/include/linux/mfd/arizona/core.h
+++ b/include/linux/mfd/arizona/core.h
@@ -136,6 +136,7 @@ struct arizona {
 	struct irq_domain *virq;
 	struct regmap_irq_chip_data *aod_irq_chip;
 	struct regmap_irq_chip_data *irq_chip;
+	unsigned int info_irq_mask;
 
 	bool hpdet_clamp;
 	unsigned int hp_ena;

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.27.0
