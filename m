Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067896;
	b=P+sRN8NNcfe2CVqVwwCJvzqpfQcZiMEI3QsP+SAUjeVU4eEbg818OrrBXpKgcjXE6ByF
	 fIsRym4x+s4K/Ljl16D1ER06P9jdt2u3455BXercCf0BV56yj8QxknPjGNldO23MTaxIq
	 UVqU5U8tFg6ntojMP0KtcjrtiELWHV1jW+Kmlt1rXj5SRUZcAYwqXslX6UHwTrIGS083C
	 9vngozfy8c0+ia+532WOQ90dLl8a2tPgmZ24yI3q23sw0b9ZPqDTvb9ktJOb0MGbP9xNd
	 X9KFPWufPHdGPY7pTwjVNPmagv96+Dm9iCJEuKgLLDOdnai2CLOo8068e3huaibPlGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067896;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=FqQlE0EOU/iqFsATKE0kpbOFQ5sSC4gOqxzlld1vP2w=;
	b=V+AeM+4tQqd0/EcOLJDH4Etp2GNRoLDaS7PJPNwDwhHuqB4aj172xXHCYcts+DNpT7HQ
	 wgWd01CJolujk3SkZ325C/bx025pzgR88i2jx9mO260Q64b9XJjOIFsY5xIruI40b7T/C
	 gLlZr6j5g7u/Ppp9ban9MnkvKcd3d804uJhvrssotSe9OxGPFyZeYE6QfFAQO7b6TVjYS
	 YNJDMkTW/U7kwcIQK458wGAM2NPk485s6CjxsbClvpfllIvhbh2PVM15y5s/+ZoDOISo3
	 y3Dixk7N0SAAqJduh0wHIDPcpYkI3bPRvgcZt+1QQi6iurhf9BOZB0tKX2SYVDKu4iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SZ54PNhh;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AF6606A32C;
	Sat, 12 Dec 2026 09:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4AF6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SZ54PNhh
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad99d96;
	Sat, 12 Dec 2026 17:31:30 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Siddharth Vadapalli <s-vadapalli@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-omap@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: davinci_emac: unregister the netdev before DMA teardown
Date: Sat, 12 Dec 2026 17:31:29 +0800
Message-Id: <20261212093129.2754599-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa26997e04503a1kunm9f0d0f2b111344
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSEtCVklNHx9MSkgZGEJCH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=SZ54PNhh39aQKfIIKntGcpKQqRUE5KCq3vymhQ5Pa+ho5u4aH3PRNOz/Sfs80KiXPAh6cu1nuw8QpTGyGi3WEmLWoRdJsImw4J3dXP3Qkcrf6w4yRVrva5jjTuUSSs2GbgOY+2LgzmAZxNfT9OnCnd62NI4dCPEB39z1H6jfKQ8=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=FqQlE0EOU/iqFsATKE0kpbOFQ5sSC4gOqxzlld1vP2w=;
	h=date:mime-version:subject:message-id:from;

davinci_emac_remove() destroys priv->txchan and priv->rxchan, destroys the
CPDMA controller, and only then calls unregister_netdev().  The net device
is still registered and up while its DMA channels are gone, so a packet
transmitted in that window reaches emac_dev_xmit() (ndo_start_xmit) and
cpdma_chan_submit(priv->txchan) takes the lock of a freed struct
cpdma_chan.  priv->txchan is not cleared and cpdma_chan_destroy() frees the
channel immediately with devm_kfree(), so the access is a use-after-free.

The driver is only usable on DaVinci/OMAP3 ARM platforms
(CONFIG_COMPILE_TEST builds it elsewhere but does not run it), and the
window requires a transmit to overlap an unbind, so ordinary testing does
not hit it.  Found by a static analysis of device removal ordering in
network drivers and validated by reproducing the use-after-free in QEMU on
7.4-rc6 with the unmodified driver.  The kernel is not modified: the driver
is bound to a fake platform device created by a loadable module, and the
remove path is held open after cpdma_ctlr_destroy() from the test
environment so that the network stack can transmit inside that window.

Call unregister_netdev() before the DMA channels and the controller are
destroyed.  unregister_netdev() closes the device synchronously:
dev_deactivate_many() stops the qdisc and synchronizes with outstanding
transmits, ndo_stop() stops the queues and frees the IRQs, and IFF_UP is
cleared before it returns.  After that no path can reach ndo_start_xmit()
and the channels can be destroyed.  The change only moves one statement,
adds no locking, and remove() runs in process context.

Fixes: 3ef0fdb2342c ("net: davinci_emac: switch to new cpdma layer")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y) with a
fake davinci_emac platform device that supplies an MMIO window, a fixed
clock, one fake IRQ and a zero-descriptor CPDMA pool; the driver source and
the module under test were not changed, only the test environment was.  The
remove() path was held open after cpdma_ctlr_destroy() by a kretprobe in
the test environment only, and one packet was queued through
dev_queue_xmit() from another CPU inside that window.  Without this patch
the KASAN report below appears in 3 of 3 boots.  With the patch the same
run completes with no report in 2 of 2 boots: the netdev is already down
when the window opens (flags 0x1002) and dev_queue_xmit() returns
NET_XMIT_DROP without entering emac_dev_xmit().  A reproducer is available
privately on request.

Frames marked [test_env] in the reports below are from the test helper
module that models the missing hardware; they are not part of the driver
under test.

[    9.051143] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[    9.051161] Read of size 1 at addr ffff88800a6d6c90 by task repro/83
[...]
[    9.051430]  cpdma_chan_submit+0x97/0x120 [ti_cpsw_common]
[    9.051563]  emac_dev_xmit+0xde/0x2f0 [davinci_emac]
[    9.051587]  dev_hard_start_xmit+0xd0/0x3a0
[    9.051607]  sch_direct_xmit+0x199/0x490
[    9.051706]  __dev_queue_xmit+0xabc/0x1ce0
[    9.051944]  trigger_fn+0x327/0x350 [test_env]
[    9.052538]  cpdma_chan_destroy+0xa6/0x100 [ti_cpsw_common]
[    9.052566]  davinci_emac_remove+0x61/0xe0 [davinci_emac]

 drivers/net/ethernet/ti/davinci_emac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
diff --git a/drivers/net/ethernet/ti/davinci_emac.c b/drivers/net/ethernet/ti/davinci_emac.c
--- a/drivers/net/ethernet/ti/davinci_emac.c
+++ b/drivers/net/ethernet/ti/davinci_emac.c
@@ -1997,13 +1997,13 @@
 
 	dev_notice(&ndev->dev, "DaVinci EMAC: davinci_emac_remove()\n");
 
+	unregister_netdev(ndev);
+
 	if (priv->txchan)
 		cpdma_chan_destroy(priv->txchan);
 	if (priv->rxchan)
 		cpdma_chan_destroy(priv->rxchan);
 	cpdma_ctlr_destroy(priv->dma);
-
-	unregister_netdev(ndev);
 	of_node_put(priv->phy_node);
 	pm_runtime_disable(&pdev->dev);
 	if (of_phy_is_fixed_link(np))
-- 
2.43.0
