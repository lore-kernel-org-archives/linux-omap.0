Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907146;
	b=LbysAlHUTpuHmzFmJOXru/sYPFpwU9Gns6kmLM7R27IjDC2SpxVJnGcmmX5mDwZMXO+3
	 16sRsLaaLEMrn1QuTR8U0ILCRUj986S7xurfNQryGGOIz8UfpdeEWtHVm5v5X1VlvMjZv
	 nqiUWBrd0Cww8Xdk2eRM8h9EAN2V2uiIgzroOz6cqkrOVQDXwicFJuXdXXlTbUWo6cYd+
	 vYShDe4z13onGpf3q02/QGH9g0tuQBVxZ1sZJ2Aj6roCQbT5o3zc07CzFk/KX0XJCOFOv
	 8CvZ9pNJIyz83UBi9rQ34sC39MNyZtqYkfgd8+wiqzexx5QfLUNeDykeGfjVWY1eG4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907146;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=GgTGMG8c+bILlv9rIUh4ME2Jp1mlVUcf2xcbnTiZSFI=;
	b=ZgQQSueaxauvg4SuO2Q1l6bRynT+Hda7SkW4xHA18GktTdw5FaWual+/1Zoahks6Cr/K
	 ArTNU1MLFeVPMX1GBQbEw06RpFThNRXUT5GaSHaSDMbxyULddDvssdGeVDIDHEzlGm7Qa
	 uVYQahsKENDqGQm1RwAR6nSeVJq075v+AhLZPLOSBELRc7y2ETGaGdZy3s+NMKzZOcGAc
	 FbLXXw6UeUU+yjH163zgjWUCiWOPKQUKdf+m3y/QQBwKQbJLfifFnr9gzHbC2eNpCauyd
	 CIesHE9PjCAtqwIkxUt8XdB42TC8AqnlhVo7RZpJq4v/8h/+RN3mfQZVantsdF72SFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=EhMB9jcY;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF09606A31A;
	Thu, 10 Dec 2026 12:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=EhMB9jcY
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076c66c5;
	Thu, 10 Dec 2026 20:52:20 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: netdev@vger.kernel.org,
	s-vadapalli@ti.com,
	rogerq@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	r-gunasekaran@ti.com,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	daniel.machon@microchip.com
Subject: [PATCH net v2] net: ethernet: ti: davinci_mdio: Fix potential MDIO bus leak on probe failure
Date: Thu, 10 Dec 2026 20:52:19 +0800
Message-ID: <20261210125219.181745-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2600303c503a1kunm0e32854f9399f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQk8YVkpPHxpMTR9OTk9PT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=EhMB9jcYSYQVBi8io09iG+rv89oUZBIZH7tA600gV9Amkia/u46E+tD2ngylctlKvWpvhpsIbSc2g38VIMudvw8dDTY4GH/u+JJleDOzWvSkCNEshmXyd75KNIi4RHzY8JDaRZLj9HSRIddPu2qwXbx148wiCVIuwPfGQpcmeEw=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=GgTGMG8c+bILlv9rIUh4ME2Jp1mlVUcf2xcbnTiZSFI=;
	h=date:mime-version:subject:message-id:from;

In manual mode, alloc_mdio_bitbang() allocates the bus and takes a
module reference. If of_mdiobus_register() fails, the error path
disables runtime PM and returns without freeing the bus. Earlier
probe failures after allocation can also leak it.

Manage the bitbang bus with a cleanup action so probe failure and
normal removal both release it.

This issue was found by our static analysis tool under development.
Table VII of the APISpecGen paper previously reported the same leak.

I checked the error path in the source and built davinci_mdio.o on arm64
with W=1 under allyesconfig and allmodconfig. I did not trigger the
failure on hardware or run networking selftests.

Fixes: d04807b80691 ("net: ethernet: ti: davinci_mdio: Add workaround for errata i2329")
Link: https://www.ndss-symposium.org/wp-content/uploads/2025-2001-paper.pdf#page=16
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
  - Wrap the cleanup registration to keep it under 80 columns.
  - Link to v1: https://lore.kernel.org/r/20261208105718.2841615-1-liguangshuo@mail.sdu.edu.cn

 drivers/net/ethernet/ti/davinci_mdio.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/ti/davinci_mdio.c b/drivers/net/ethernet/ti/davinci_mdio.c
index c413887657e9..2e66a414d861 100644
--- a/drivers/net/ethernet/ti/davinci_mdio.c
+++ b/drivers/net/ethernet/ti/davinci_mdio.c
@@ -534,6 +534,11 @@ static const struct mdiobb_ops davinci_mdiobb_ops = {
 	.get_mdio_data = davinci_get_mdio_data,
 };
 
+static void davinci_mdio_free_bitbang(void *bus)
+{
+	free_mdio_bitbang(bus);
+}
+
 static int davinci_mdio_probe(struct platform_device *pdev)
 {
 	struct mdio_platform_data *pdata = dev_get_platdata(&pdev->dev);
@@ -573,6 +578,13 @@ static int davinci_mdio_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	}
 
+	if (data->manual_mode) {
+		ret = devm_add_action_or_reset(dev, davinci_mdio_free_bitbang,
+					       data->bus);
+		if (ret)
+			return ret;
+	}
+
 	if (IS_ENABLED(CONFIG_OF) && dev->of_node) {
 		const struct davinci_mdio_of_param *of_mdio_data;
 
@@ -662,12 +674,7 @@ static void davinci_mdio_remove(struct platform_device *pdev)
 {
 	struct davinci_mdio_data *data = platform_get_drvdata(pdev);
 
-	if (data->bus) {
-		mdiobus_unregister(data->bus);
-
-		if (data->manual_mode)
-			free_mdio_bitbang(data->bus);
-	}
+	mdiobus_unregister(data->bus);
 
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);

base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
