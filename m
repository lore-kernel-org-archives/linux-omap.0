Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897929;
	b=aBIsJxLQr7JpCeUKzx4M0/RQ0XFj5G+NBUgnDf8rxzj608xnjiDWiZFqDXOXKjb7nsvx
	 QvQW95lN9eMbp+wUPcX/yFi+aX5a7/iYHzC+vB+spIjhzpDigIu3u5lg/11OQUoOCK0Av
	 5YgeJQ3yFP1Wciqq9L5Ft5ZCjkwnbF0GlY00KqI6oDoyU26P1kv/X+9OHOfXbsb2tUSuv
	 JhlF3lnwjlRT4xErTOvh8Q7iSDWcvB9MO6hrcvLUkWiERM4HTj6IHmrJ0odMZ3Ju2hKrW
	 lFX75xnpmnBLWBHk8LocK1GKfzCGyf0g+U3rUdBBoflZXlrG1dziXJD9i+8q6seWnNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897929;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7FNlsFY7oNS7OvVUWuosBZfBMzAi4/balbRd81hptsE=;
	b=iG/Cnz0V6ZG5Ufh3FxQm916wFjycfZfU9xwO/z61DIYP5n39C6rbSWpyFCoSGpvxTo4i
	 R3FGySOSOhlunP1uP2niQNOUm5wE3fmQe8bVHmoPbDyt151tKWHbxMxABEurYX++rK4JN
	 d0gKrYXTXbLVR6bMV1d0rKN1isH4k1ynFrbwjzEb6Y2Q4Ggrcea/e8F5CPJ/Z/m5N3S6I
	 YqHgxmRHRoLu+eWZdNCfluHr1bojLwPYgsGMrr/1XW6IqUoSVOMvZtHT4HGBZE9IjlN5J
	 8EBdk5KFOdfJezneZRd6lTWDQ3qSD6uN/FbTU3GjNofAOwbDOoc+fJl+lBuGBP4SfMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G2fIe599;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08434606A33B;
	Thu, 10 Dec 2026 10:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08434606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G2fIe599
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=7F
	NlsFY7oNS7OvVUWuosBZfBMzAi4/balbRd81hptsE=; b=G2fIe599p3u6K2Qqf2
	xs9SBwrhDOow3a8uj0UA0Mycom798oVYExg/Eeb8egZIHOXecEy5W4dWeVBriPjk
	1QHHUI7ra6Yf77Uy932VtXjhNFOCMhR1dEnsIhTYyXcC7r6Zs4RMc4vAo289NaIj
	DhHEWvLgJ8++2zq9bLL/LrnWU=
Received: from Precision-7960.. (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDXL1BkfBprMLKNLA--.31611S2;
	Thu, 10 Dec 2026 18:18:13 +0800 (CST)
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
Subject: [PATCH v2] PCI: j721e: Fix runtime PM reference imbalance in j721e_pcie_ctrl_init()
Date: Thu, 10 Dec 2026 18:18:06 +0800
Message-ID: <20261210101806.1932694-1-18255117159@163.com>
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
X-CM-TRANSID:PigvCgDXL1BkfBprMLKNLA--.31611S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1DKr4UtF4UZFWfCF4UJwb_yoW5KFWUpF
	Wjqay7AFn7XrWfJFnay3WxZa4agr9xJFWUJ39ag3Z3ZF17C34Utry5KFySqFW7CFWkZ3WU
	Jw47t3W7CFnxKFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piMGQDUUUUU=
X-CM-SenderInfo: rpryjkyvrrlimvzbiqqrwthudrp/xtbC6wWZPWsafGWGHgAA36

j721e_pcie_ctrl_init() uses pm_runtime_put_sync() to power the controller
off before programming the strap settings, and pm_runtime_get_sync() to
power it back on afterwards. If any of the strap programming steps fails,
the function returns without re-acquiring the reference dropped by
pm_runtime_put_sync(), leaving the runtime PM usage counter unbalanced and
the controller powered off. The caller's error path then calls
pm_runtime_put() again, underflowing the usage counter.

Restore the dropped reference with pm_runtime_get_noresume() on the error
paths, and use pm_runtime_resume_and_get() to power the controller back on,
which also replaces the deprecated pm_runtime_get_sync().

Fixes: f842d3313ba1 ("PCI: j721e: Fix programming sequence of "strap" settings")
Co-developed-by: Nianlei Jiang <nl@viewing.cc>
Signed-off-by: Nianlei Jiang <nl@viewing.cc>
Signed-off-by: Hans Zhang <18255117159@163.com>
---
Changes in v2:
- Restore the reference dropped by pm_runtime_put_sync() with
  pm_runtime_get_noresume() on the error paths instead of
  pm_runtime_resume_and_get(), which leaves the usage counter unbalanced
  when the resume fails.
- Also balance the usage counter on the pm_runtime_put_sync() and
  pm_runtime_resume_and_get() failure paths.
---
 drivers/pci/controller/cadence/pci-j721e.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d4..4c3dda31cbab 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -295,38 +295,38 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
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
 		dev_err(dev, "Failed to power off PCIe Controller\n");
-		return ret;
+		goto err_balance_usage;
 	}
 
 	ret = j721e_pcie_set_mode(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set pci mode\n");
-		return ret;
+		goto err_balance_usage;
 	}
 
 	ret = j721e_pcie_set_link_speed(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set link speed\n");
-		return ret;
+		goto err_balance_usage;
 	}
 
 	ret = j721e_pcie_set_lane_count(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set num-lanes\n");
-		return ret;
+		goto err_balance_usage;
 	}
 
-	ret = pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0) {
 		dev_err(dev, "Failed to power on PCIe Controller\n");
-		return ret;
+		goto err_balance_usage;
 	}
 
 	/* Enable ACSPCIE refclk output if the optional property exists */
@@ -336,6 +336,10 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 		return 0;
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
+
+err_balance_usage:
+	pm_runtime_get_noresume(dev);
+	return ret;
 }
 
 static int cdns_ti_pcie_config_read(struct pci_bus *bus, unsigned int devfn,
-- 
2.43.0

