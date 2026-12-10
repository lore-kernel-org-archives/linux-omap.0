Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908085;
	b=WoqjmPuJ0N+p6MAkF0RHpUPczjIsuRRkQkU7Zg/hM4PMIKWM1yGbJRGJMfLV9cjDWFyS
	 paJ57wlKhxnVzplPCDc01d+kdR91k94jsjz6nMjojtrC19rKhEJl1qP5+hhG+hZf5IpOl
	 VU0nAH0dzwQgs5CDM/KHHDUEQNf+M2I7ERvHfiRxES0utbZfI3nURl6/kzz8vgusFjBnI
	 AEDqYJ2dIdCJ4zVGYk848TyxM3MQCcwMOUOKq4Uz9mJBxki/G9qs/4IDzAKcvOIP2pKQH
	 ErJSyTkIpQqxFz99f3cpVl/X+YuwXfdAJ7W+cBUEEZoEwnpB1JoKwGNgPphgbB/dOuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908085;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=6phDQeYkTcRs6r5VDEHvuj1wzhOMxDSL/vtQ+HacJVU=;
	b=owN5IRkUKoiA72mHvxQ3Zaf1+IQ/D2pNLw/R7MFaJs4VGrfKDoMsPS47YKqSoCx6+AM6
	 bsNesg7+VuTdvdrY3sl2udaAxvpQjlJcYPt904gfJsCTde93jy8i4kD8nTrY5fPeEFcPT
	 6kiAuZFtnRbhS8pA1D4Mlj6cYJgmjIj2GHbaSA8DHhvDg6283UZavamDfQ27VdFpPhqIr
	 znDJNEw8bw//oJUN4O/dE24Y6CimkI8EKpGcg6SQJKNfIHqiYKcaK6dzx4ykbjb/CStnC
	 euYLuLAKP84C+w+x3Euk2GSA7+pbF6/YQsttcxRqqQyH7hZeQm2JJPVlbPPMuHNkT+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=EhWBMXjv;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2567606A33F
	for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 13:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2567606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=EhWBMXjv
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707720703;
	Thu, 10 Dec 2026 21:07:59 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: aaro.koskinen@iki.fi,
	andreas@kemnade.info,
	khilman@baylibre.com,
	rogerq@kernel.org,
	tony@atomide.com,
	lee@kernel.org
Cc: sameo@linux.intel.com,
	grygorii.strashko@ti.com,
	linux-omap@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2] mfd: twl6030: Fix potential stale IRQ data on removal
Date: Thu, 10 Dec 2026 21:07:57 +0800
Message-ID: <20261210130758.209367-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2601157ae03a1kunm34bd40c79472b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGE1MVhhLQx4ZGR8fGEsYSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=EhWBMXjvaBmwwpvnaGnteXjMeYzyCnL01Wl0bBhCq+5A034lmJYn26llaOEit2nrHvWfIL9l5m/QM02t9t04WQ0apnu1bivHlx0Z7QF9dUl6DaoAehcptwwKMYkcLsx0b3up2MIwC+CPFgtTGbKqp3719UyyG7PYT/lifzrthnM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=6phDQeYkTcRs6r5VDEHvuj1wzhOMxDSL/vtQ+HacJVU=;
	h=date:mime-version:subject:message-id:from;

The TWL6030 IRQ domain remains registered after its managed data is
freed. The parent IRQ is also freed with a different dev_id from the one
used at registration, leaving its handler installed.

Since commit c7a29ed399bb ("mfd: twl-core: Clear twl_priv pointer on
teardown and probe failure"), twl_remove() removes both the OF and MFD
children before calling twl6030_exit_irq(). The comment about live
children no longer applies.

Free the parent handler with the matching dev_id, dispose of the child
IRQ mappings, and remove the domain after the children have been removed.

This issue was found by our static analysis tool under development.

Fixes: 0aa8c6853121 ("mfd: twl6030-irq: Create struct twl6030_irq")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
  - Explain why the children are gone before IRQ teardown.
  - Declare the loop variable in the for statement.
  - Link to v1: https://lore.kernel.org/r/20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn

 drivers/mfd/twl6030-irq.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/mfd/twl6030-irq.c b/drivers/mfd/twl6030-irq.c
index b3e9fbeb5acb..c95f3066d00e 100644
--- a/drivers/mfd/twl6030-irq.c
+++ b/drivers/mfd/twl6030-irq.c
@@ -366,16 +366,11 @@ void twl6030_exit_irq(void)
 {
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
+		for (int i = 0; i < TWL6030_NR_IRQS; i++)
+			irq_dispose_mapping(irq_find_mapping(twl6030_irq->irq_domain, i));
+		irq_domain_remove(twl6030_irq->irq_domain);
+		twl6030_irq = NULL;
 	}
 }
 

base-commit: 19c6e65d6dacf69c1cbc2abaa7c653c0228603c0
