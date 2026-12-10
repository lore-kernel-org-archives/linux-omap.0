Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894813;
	b=l9Om37IA7HQCVEmxqKrcRcz0U6HVX7rxLpeQfQ29EgC2OmmPfR79bUFuyeFNjGGukXrb
	 xrE1Ve+x4sqyKKnNn6ZojPZUEV9VfnpCb835sT04n9O5Rq6IGcJ2VNZi50Y/FBUJIEw6H
	 +S5lZl1b0Oz/uW4cs4151OGZy3fYfADnZImACeE9gBY5EQOtLtDBoqucSU5b5mnp+8IJc
	 3diakfGMyC4kTp+usl6ocP8HO/NenqDOBjWEIjU7Rkx0121KITSw5vj1e+IQTHPjoTTz7
	 TVuMP+Wk3/h4YIrlcrwhLbep/oiIn4VYNJqn8eRr1q7mS3EeE9C1vZJN+faB5OX/Ncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894813;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=zPntUXOplFZ7AKEhPtLAmt/RuT84BcFy8Va8Tk45Kt0=;
	b=T8baa6DKl2i5PMMpRhYRLQPqFsDdidH9rZ4Ob6Sd0m8dAWyrolt0n9LohfsxSFPEO0Lp
	 SnyE/Pbfk7zLfPIpnxcvwyHdK/KUKJ+Bbt0WqJqpE8Xdxm/7CGp9HzUTV2Jkmh6QgRaSE
	 uCQaMxn8f+X0cx648S1TmFo9bGobtq0eF/1huIMgXkXv76anPF6TCYhw4pAHCWDOxXgzS
	 IXUx+UbdlSiTFkrqUNG00RaaBxr5nXKgjQS/5WL9woSesRKQHPckZZhR22h94GzshRw0p
	 2rF9uvnN03lDzWqAc/nVqm1OcE0w/pbVtDcKNicC//pU2Kiw2h7aTTo5TYAjbCTcLDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CNaNJwnI;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C85606A31A;
	Thu, 10 Dec 2026 09:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CNaNJwnI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zP
	ntUXOplFZ7AKEhPtLAmt/RuT84BcFy8Va8Tk45Kt0=; b=CNaNJwnIYUU7AQWs3C
	qCS5saK++a+9hkhQcDas0BvgGkwihMY6Jwd2I2AgQOZ4r7Tclxri7JIGKcOktK+k
	C4g72oe2haGp2nkQqdzGfokw+6IuIUVAihxA5yWUVbCRyaq7qhSIoRokiw0cKu0O
	tsCYLcPX4UH5B9GDGulEs67xU=
Received: from Precision-7960.. (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDnD9Y0cBprJr0lOw--.34121S2;
	Thu, 10 Dec 2026 17:26:13 +0800 (CST)
From: Hans Zhang <18255117159@163.com>
To: bhelgaas@google.com,
	mani@kernel.org,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	vigneshr@ti.com
Cc: a-garg7@ti.com,
	robh@kernel.org,
	s-vadapalli@ti.com,
	linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Hans Zhang <18255117159@163.com>,
	Nianlei Jiang <nl@viewing.cc>
Subject: [PATCH] PCI: j721e: Fix runtime PM reference imbalance in j721e_pcie_ctrl_init()
Date: Thu, 10 Dec 2026 17:26:08 +0800
Message-ID: <20261210092608.1907927-1-18255117159@163.com>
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
X-CM-TRANSID:_____wDnD9Y0cBprJr0lOw--.34121S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF4rKr4fCF4xuF4rWFy7Awb_yoW5CrW7pF
	W2qay7JF1xXFWfXanay3WxXFy3Gr95AFWUJ39ag3WfZr12kF98tryUKFyftFWIkFWkuF1U
	Jw42ya429F13tF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piJ3ktUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC7BWKLmsacDUvkwAA3V

j721e_pcie_ctrl_init() powers off the controller with pm_runtime_put_sync()
before programming the strap settings and powers it back on afterwards
with pm_runtime_get_sync(). If any of the strap programming steps
(j721e_pcie_set_mode(), j721e_pcie_set_link_speed(), or
j721e_pcie_set_lane_count()) fails, the function returns without powering
the controller back on, leaving the runtime PM usage counter unbalanced
and the device suspended. The caller's error path then calls
pm_runtime_put(), underflowing the usage counter.

On error, power the controller back on using pm_runtime_resume_and_get(),
which also replaces the deprecated pm_runtime_get_sync().

Fixes: f842d3313ba1 ("PCI: j721e: Fix programming sequence of "strap" settings")
Co-developed-by: Nianlei Jiang <nl@viewing.cc>
Signed-off-by: Nianlei Jiang <nl@viewing.cc>
Signed-off-by: Hans Zhang <18255117159@163.com>
---
 drivers/pci/controller/cadence/pci-j721e.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d4..15c50a61db96 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -295,9 +295,9 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 	 * To ensure that the "reset-values" are sampled accurately, power
 	 * off the PCIe Controller before programming the "strap" settings
 	 * and power it on after that. The runtime PM APIs namely
-	 * pm_runtime_put_sync() and pm_runtime_get_sync() will decrement and
-	 * increment the usage counter respectively, causing GENPD to power off
-	 * and power on the PCIe Controller.
+	 * pm_runtime_put_sync() and pm_runtime_resume_and_get() will decrement
+	 * and increment the usage counter respectively, causing GENPD to power
+	 * off and power on the PCIe Controller.
 	 */
 	ret = pm_runtime_put_sync(dev);
 	if (ret < 0) {
@@ -308,22 +308,22 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 	ret = j721e_pcie_set_mode(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set pci mode\n");
-		return ret;
+		goto err_power_on;
 	}
 
 	ret = j721e_pcie_set_link_speed(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set link speed\n");
-		return ret;
+		goto err_power_on;
 	}
 
 	ret = j721e_pcie_set_lane_count(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set num-lanes\n");
-		return ret;
+		goto err_power_on;
 	}
 
-	ret = pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0) {
 		dev_err(dev, "Failed to power on PCIe Controller\n");
 		return ret;
@@ -336,6 +336,10 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 		return 0;
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
+
+err_power_on:
+	pm_runtime_resume_and_get(dev);
+	return ret;
 }
 
 static int cdns_ti_pcie_config_read(struct pci_bus *bus, unsigned int devfn,
-- 
2.43.0

