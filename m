Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727447;
	b=CuqvaV95gJFWf2uv1kwkrR7b18aG5XKlaTp0EMNiYX8suM/V62HjJv9/J3Fun/noqHyZ
	 C1UdNZTrH+Q+LwDumj00xfeM8kj19vjNgemRgM06xfOQbkAaaIhu5TWoGHYfKqM4KPaUw
	 6FTcZkOMQpiZMdmZrU1VU5l8M9x+4rOhgGMhvz6ZpKsS50PB0hiR117ErIMRp/5e26XR1
	 HpRkh7cPhHIn4hYwZTNW4cBK0TzRCRSGu0c0pqxxPsC5JzcwlN45w4AZZfSWRqHXn2ca8
	 pUH4vp8wxXE+cgSI3Oe/L1OIR/JZi6yItCMB55v2aotmaykqEanE/mjlrQexKJKUd1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727447;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ETrcVCLjMRahOG4tqlg6KNHSLMyz76tyvC0Pefib3GI=;
	b=izHgBfINxEEp2Kxfz22LDi21lgjjZN9DI96NDnvHVyjt1IFxOpTG8G4A5UiukpefW9BO
	 Q3G32RdmoQlwXWFRObwsGOIB3Ae33NdC4xL9bHVuyOx40j3v5yp5Bdd4d34/Q5KqDNafI
	 MtTag2umvI1ZgkJVztkstrLJ1ttLa7rmZRUF0apZY/ic5TrbJR/IW8Ni0A2OJjMMti7cK
	 05sFX+Uyqe52RSot4QXSTmodq7wT/q1Ik1uqCtoeV6B60PznoLeVsj86WLMZ1d+2v9hPQ
	 9ZYBw54koxWGOjwXnIb3LO15UpcLs79jaiFjKMVoE+Pc25nk3SG/UXeMIXd1m3ZfJNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=SgMjeEqH;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49713606A31D;
	Tue,  8 Dec 2026 10:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49713606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=SgMjeEqH
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7027e89ba;
	Tue, 8 Dec 2026 18:57:19 +0800 (GMT+08:00)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: ethernet: ti: davinci_mdio: Fix potential MDIO bus leak on probe failure
Date: Tue,  8 Dec 2026 18:57:18 +0800
Message-ID: <20261208105718.2841615-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2554d014503a1kunm250a3ee815fc9a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTx8eVkhKTU8ZShlPH0hDSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=SgMjeEqHtWuobgWwxKTi4cwRyn24YtFft6D+Rf0IEli/ySulnmvcRtXhpLJFh88bMQwPL5Y3dm0HCnaPIATMAzp4yWEiMFWxwX2KnRFY4NI2ynYcEHCxlyvYV+8mC4xU/jPiFNzm6eARwXwfgWYDczDrIbyOh9Cgodu3r12l6FY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=ETrcVCLjMRahOG4tqlg6KNHSLMyz76tyvC0Pefib3GI=;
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
 drivers/net/ethernet/ti/davinci_mdio.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/ti/davinci_mdio.c b/drivers/net/ethernet/ti/davinci_mdio.c
index c413887657e9..9215a7d09f98 100644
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
@@ -573,6 +578,12 @@ static int davinci_mdio_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	}
 
+	if (data->manual_mode) {
+		ret = devm_add_action_or_reset(dev, davinci_mdio_free_bitbang, data->bus);
+		if (ret)
+			return ret;
+	}
+
 	if (IS_ENABLED(CONFIG_OF) && dev->of_node) {
 		const struct davinci_mdio_of_param *of_mdio_data;
 
@@ -662,12 +673,7 @@ static void davinci_mdio_remove(struct platform_device *pdev)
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

base-commit: d7125270506fc835861b11c289d2202fea9fc777
