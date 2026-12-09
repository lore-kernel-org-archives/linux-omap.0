Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825649;
	b=UdR4R4lux+MQuqVcl0gMYh7jGEGKE7k6E39ovFfn/6vzVcfovp6fTw+qEfZt923xL2Up
	 V80BJrJ4pDTlkPwy3xqKQYXcAdjBPXLD3AaI9DOj7MibcDYc0P6O0KaDGlE77kYz7Vt7v
	 2CuH0eBgyxpDM3YMYx8BFHc2VW4RjBkI45Pg8Gmz+UBEwSnZTW115rAu1D0dQo4mFZ3yc
	 +RxbSja1e9I+/ak39eub7iF19QY1CoY04tR2sR+xIcY6VvZFhBGHtkFLfulcGam5R61rD
	 KHIxNfdmRvVGq1uMAEhRjNKFMUdih444NRkNyAG8lLp2OwGDNxyR9h5/DaVQZjzGSqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825649;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=vt1tRs1P2SDaOLxF+PtXWY4BWOl0dg6wxSYC2wFYirA=;
	b=wKS2aLTJEfitQ0hbLarprNqSD9KHWtREFIqlcrwjT2wMVL/ROZW4MEj4Gt7bVkLK+5J4
	 8sD41CKmxA2ymRo1q2w/ckPZl9WhJerLoV7/SnGSCylqSVoAK/Va57TvwHTfilfWKDaim
	 z/9m93nruhAl/BcdfCEQuJoA+vXz3UztZhZK2/rN86KLfDkHk58IiR4OCH+2BjRCAsZ3I
	 99BhJ0GmN4MGU9HA2o6xRNJ8nuMZf9L8Xe+mD4LBcNQs1k9MQKsCGgjKWQxnhLrZ0++iK
	 ZTbIxuRpRaIM7zCNUnYNak2EoKbIeltY+P0Vu2lUgHWhm3DMpP719BqiRuIwNeaDHCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FgTXSAtG;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCC2606A32D;
	Wed,  9 Dec 2026 14:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACCC2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FgTXSAtG
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70528c357;
	Wed, 9 Dec 2026 22:13:54 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: vigneshr@ti.com
Cc: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	linux-pci@vger.kernel.org,
	s-vadapalli@ti.com,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2] PCI: dra7xx: Remove the IRQ domain with the root port
Date: Wed,  9 Dec 2026 22:13:53 +0800
Message-ID: <20261209141353.53963-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25b2757c203a1kunm511d6ace4df96
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSRlIVksdTUJIT0pPTEJDH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=FgTXSAtGoR7YuzMMpNZBg/mePM0tYyuYVTmzp0O/yjhn2SXwi0fl++f1LQqsjYYVDGXdDQ6Dr7sKjLOG8hhyAqX5B0HWgLaox8EprF6Rw2T/UaOxn5U22XPhHaaFoqfpHrafH0gWZKAgUCKlM7dBWPe4XYY/aqHezrSVabJwvxo=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=vt1tRs1P2SDaOLxF+PtXWY4BWOl0dg6wxSYC2wFYirA=;
	h=date:mime-version:subject:message-id:from;

Failed probe and driver removal can leave the chained handler and
INTx domain pointing to freed controller data. Install the handler
after creating the domain in the host init callback. Remove the
handler, mappings and domain in the matching deinit callback.

Tear down the controller on removal before powering off the PHYs.
In endpoint mode, stop the link and notify the endpoint functions
before deinitializing the controller.

This issue was found by our static analysis tool under development.

Fixes: 47ff3de911a7 ("PCI: dra7xx: Add TI DRA7xx PCIe driver")
Fixes: 9a5595ab21a9 ("PCI: dwc: pci-dra7xx: Fix MSI IRQ handling")
Fixes: 3b868d150efd ("PCI: dra7xx: Make it a kernel module")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
  - Stop the endpoint link and notify endpoint functions before teardown.
  - Add Fixes tags for the chained handler and module support.

 drivers/pci/controller/dwc/pci-dra7xx.c | 65 +++++++++++++++++--------
 1 file changed, 44 insertions(+), 21 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-dra7xx.c b/drivers/pci/controller/dwc/pci-dra7xx.c
index 1d8eeb013769..383cf122cf99 100644
--- a/drivers/pci/controller/dwc/pci-dra7xx.c
+++ b/drivers/pci/controller/dwc/pci-dra7xx.c
@@ -91,6 +91,7 @@ struct dra7xx_pcie {
 	struct phy		**phy;
 	struct irq_domain	*irq_domain;
 	struct clk              *clk;
+	int			main_irq;
 };
 
 struct dra7xx_pcie_of_data {
@@ -176,16 +177,6 @@ static void dra7xx_pcie_enable_interrupts(struct dra7xx_pcie *dra7xx)
 	dra7xx_pcie_enable_msi_interrupts(dra7xx);
 }
 
-static int dra7xx_pcie_host_init(struct dw_pcie_rp *pp)
-{
-	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
-	struct dra7xx_pcie *dra7xx = to_dra7xx_pcie(pci);
-
-	dra7xx_pcie_enable_interrupts(dra7xx);
-
-	return 0;
-}
-
 static int dra7xx_pcie_intx_map(struct irq_domain *domain, unsigned int irq,
 				irq_hw_number_t hwirq)
 {
@@ -342,7 +333,7 @@ static irqreturn_t dra7xx_pcie_irq_handler(int irq, void *arg)
 	return IRQ_HANDLED;
 }
 
-static int dra7xx_pcie_init_irq_domain(struct dw_pcie_rp *pp)
+static int dra7xx_pcie_host_init(struct dw_pcie_rp *pp)
 {
 	struct dw_pcie *pci = to_dw_pcie_from_pp(pp);
 	struct device *dev = pci->dev;
@@ -355,8 +346,6 @@ static int dra7xx_pcie_init_irq_domain(struct dw_pcie_rp *pp)
 		return -ENODEV;
 	}
 
-	irq_set_chained_handler_and_data(pp->irq, dra7xx_pcie_msi_irq_handler,
-					 pp);
 	dra7xx->irq_domain = irq_domain_create_linear(of_fwnode_handle(pcie_intc_node),
 						      PCI_NUM_INTX, &intx_domain_ops, pp);
 	of_node_put(pcie_intc_node);
@@ -365,11 +354,25 @@ static int dra7xx_pcie_init_irq_domain(struct dw_pcie_rp *pp)
 		return -ENODEV;
 	}
 
+	irq_set_chained_handler_and_data(pp->irq, dra7xx_pcie_msi_irq_handler, pp);
+	dra7xx_pcie_enable_interrupts(dra7xx);
 	return 0;
 }
 
+static void dra7xx_pcie_host_deinit(struct dw_pcie_rp *pp)
+{
+	struct dra7xx_pcie *dra7xx = to_dra7xx_pcie(to_dw_pcie_from_pp(pp));
+	unsigned int i;
+
+	irq_set_chained_handler_and_data(pp->irq, NULL, NULL);
+	for (i = 0; i < PCI_NUM_INTX; i++)
+		irq_dispose_mapping(irq_find_mapping(dra7xx->irq_domain, i));
+	irq_domain_remove(dra7xx->irq_domain);
+}
+
 static const struct dw_pcie_host_ops dra7xx_pcie_host_ops = {
 	.init = dra7xx_pcie_host_init,
+	.deinit = dra7xx_pcie_host_deinit,
 };
 
 static int dra7xx_pcie_ep_init(struct dw_pcie_ep *ep)
@@ -490,10 +493,6 @@ static int dra7xx_add_pcie_port(struct dra7xx_pcie *dra7xx,
 	/* MSI IRQ is muxed */
 	pp->msi_irq[0] = -ENODEV;
 
-	ret = dra7xx_pcie_init_irq_domain(pp);
-	if (ret < 0)
-		return ret;
-
 	pci->dbi_base = devm_platform_ioremap_resource_byname(pdev, "rc_dbics");
 	if (IS_ERR(pci->dbi_base))
 		return PTR_ERR(pci->dbi_base);
@@ -671,6 +670,19 @@ static int dra7xx_pcie_configure_two_lane(struct device *dev,
 	return 0;
 }
 
+static void dra7xx_pcie_deinit(struct dra7xx_pcie *dra7xx)
+{
+	struct dw_pcie *pci = dra7xx->pci;
+
+	if (pci->mode == DW_PCIE_RC_TYPE) {
+		dw_pcie_host_deinit(&pci->pp);
+	} else {
+		dw_pcie_stop_link(pci);
+		pci_epc_deinit_notify(pci->ep.epc);
+		dw_pcie_ep_deinit(&pci->ep);
+	}
+}
+
 static int dra7xx_pcie_probe(struct platform_device *pdev)
 {
 	u32 reg;
@@ -814,6 +826,7 @@ static int dra7xx_pcie_probe(struct platform_device *pdev)
 		dev_err(dev, "INVALID device type %d\n", mode);
 	}
 	dra7xx->pci->mode = mode;
+	dra7xx->main_irq = irq;
 
 	ret = devm_request_threaded_irq(dev, irq, NULL, dra7xx_pcie_irq_handler,
 					IRQF_SHARED | IRQF_ONESHOT,
@@ -826,10 +839,7 @@ static int dra7xx_pcie_probe(struct platform_device *pdev)
 	return 0;
 
 err_deinit:
-	if (dra7xx->pci->mode == DW_PCIE_RC_TYPE)
-		dw_pcie_host_deinit(&dra7xx->pci->pp);
-	else
-		dw_pcie_ep_deinit(&dra7xx->pci->ep);
+	dra7xx_pcie_deinit(dra7xx);
 
 err_gpio:
 err_get_sync:
@@ -840,6 +850,18 @@ static int dra7xx_pcie_probe(struct platform_device *pdev)
 	return ret;
 }
 
+static void dra7xx_pcie_remove(struct platform_device *pdev)
+{
+	struct dra7xx_pcie *dra7xx = platform_get_drvdata(pdev);
+	struct device *dev = &pdev->dev;
+
+	devm_free_irq(dev, dra7xx->main_irq, dra7xx);
+	dra7xx_pcie_deinit(dra7xx);
+	pm_runtime_put_sync(dev);
+	pm_runtime_disable(dev);
+	dra7xx_pcie_disable_phy(dra7xx);
+}
+
 static int dra7xx_pcie_suspend(struct device *dev)
 {
 	struct dra7xx_pcie *dra7xx = dev_get_drvdata(dev);
@@ -923,6 +945,7 @@ static const struct dev_pm_ops dra7xx_pcie_pm_ops = {
 
 static struct platform_driver dra7xx_pcie_driver = {
 	.probe = dra7xx_pcie_probe,
+	.remove = dra7xx_pcie_remove,
 	.driver = {
 		.name	= "dra7-pcie",
 		.of_match_table = of_dra7xx_pcie_match,

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
