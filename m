Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211061;
	b=Tdl1YeatjLo0ciHyH352q4vRp7zW2X8dfTGsBmQkdEnVv5GSLQsE6pMbEdWFUNR2XcDH
	 rjsOVcmQGUAkQJ0rHkldcz3rHQxr6StgR4p0DWLp0AmDzh+LfZjv4FQN7SF2QTsXCOX7c
	 uo2QbVgQLx0d/SfkdmXkqwM8w3Ro8uHWu4DL0jOKcj3jbae3sVRWBhcAOmpq/yBuIPKJS
	 t1efBm9gRvjLx6BR4uI7xjjH5vUCIEEH6vVYCTX4egV6eyOXukHCqtK08Ia1k0+fd0ZwG
	 EVwRPjKWbdQ5ADM0gZQCegjOPNFBLma/b04/2OVQvEps84wuYM9iuM3MSYODl0bmUPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211061;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Oe7IJock2CNGeaNpjuti+BHwWSVaY7B9vvzLH2kXYAQ=;
	b=3dv49cww5egCFxc+mS4I51QEyrIgdlsQa64upXsE8U5sTe1IASqw7HsMNrgs4L5ZaPon
	 1WhMz5AhK64MnUkWJhsCrshcr+fXbVAB701rl46UBfiL2D6alD7HF/MxuFyBpzx186dMM
	 4nCfEh92c6fVOYSDvyZCmLLl8WWeh85r50XLk4Na3erMKyd+Z74hef6fKnzCHA3ea1RdY
	 6OAvonrgUbdikqWi9do7NeGtbgI1NuApFf35s6CJItAg+Zm8rWxNpn2zL47CbD7fgCgsA
	 DBB+3oVy6yyJDH6SbFH0L3n+wiXzKlksSM51GFDK7aiBZkyCL3id2G8GiAO22PUTOMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dREJtIKC;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF12606A322
	for <linux-omap@vger.kernel.org>; Wed,  2 Dec 2026 11:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF12606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dREJtIKC
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d4c059b;
	Wed, 2 Dec 2026 19:30:55 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: aaro.koskinen@iki.fi,
	andreas@kemnade.info,
	khilman@baylibre.com,
	rogerq@kernel.org,
	tony@atomide.com,
	lee@kernel.org
Cc: gg@slimlogic.co.uk,
	sameo@linux.intel.com,
	grygorii.strashko@ti.com,
	linux-omap@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH] mfd: twl6030: Fix potential stale IRQ data on removal
Date: Wed,  2 Dec 2026 19:30:55 +0800
Message-ID: <20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa236859cfc03a1kunm353a386a57fc5c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaT0xDVkMYQ0sfQkpLThpOS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=dREJtIKCA3Z8DK6mpLyr7wZToNn9JLEspHuJx+DFUAhqyR2MkmuwFuttwYs5vEyJpX8E1SqgBYWZSZ4OUCKG6q5X5vA7JQkrnhNuIo1hxmxy9k/S2PvivDXJzwYuit/fnglNe54YHdvwhL2oAxt6gwXMHRwIzyc2tsSElJjEulY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Oe7IJock2CNGeaNpjuti+BHwWSVaY7B9vvzLH2kXYAQ=;
	h=date:mime-version:subject:message-id:from;

The TWL6030 IRQ domain remains registered after its managed data is
freed. The parent IRQ is also freed with a different dev_id from the one
used at registration, leaving its handler installed.

Free the parent handler with the matching dev_id, dispose of the child
IRQ mappings, and remove the domain after the children have been removed.

This issue was found by our static analysis tool under development.

Fixes: 0aa8c6853121 ("mfd: twl6030-irq: Create struct twl6030_irq")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/mfd/twl6030-irq.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/drivers/mfd/twl6030-irq.c b/drivers/mfd/twl6030-irq.c
index 502b1542186b..ffe1b5d750e9 100644
--- a/drivers/mfd/twl6030-irq.c
+++ b/drivers/mfd/twl6030-irq.c
@@ -364,18 +364,15 @@ int twl6030_init_irq(struct device *dev, int irq_num)
 
 void twl6030_exit_irq(void)
 {
+	unsigned int i;
+
 	if (twl6030_irq && twl6030_irq->twl_irq) {
 		unregister_pm_notifier(&twl6030_irq->pm_nb);
-		free_irq(twl6030_irq->twl_irq, NULL);
-		/*
-		 * TODO: IRQ domain and allocated nested IRQ descriptors
-		 * should be freed somehow here. Now It can't be done, because
-		 * child devices will not be deleted during removing of
-		 * TWL Core driver and they will still contain allocated
-		 * virt IRQs in their Resources tables.
-		 * The same prevents us from using devm_request_threaded_irq()
-		 * in this module.
-		 */
+		free_irq(twl6030_irq->twl_irq, twl6030_irq);
+		for (i = 0; i < TWL6030_NR_IRQS; i++)
+			irq_dispose_mapping(irq_find_mapping(twl6030_irq->irq_domain, i));
+		irq_domain_remove(twl6030_irq->irq_domain);
+		twl6030_irq = NULL;
 	}
 }
 

base-commit: c787bea172f881c6589d61671840bafee8738488
