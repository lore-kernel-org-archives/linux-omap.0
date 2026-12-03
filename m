Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278767;
	b=dNQ6vGci74ESXRkDwEltVvaBTDFrYl5XT2qox/yGB/E9VKIO4V38LWl3CvDdnYqsSvVg
	 t1Isi7PUotYRU1g3bzg3Pp53S6JZofISqiFMSPryqgnqq1qnFZmKK5kDTSnu/QeV+SHLV
	 JygcC4DQDKziBv7mz5oHEfXDaRrLJ8lq/qq81FLWgiF2gcudGvetEyEYKUn8cvMAKOjP+
	 lVuK44Wz6WSXAl2ca7GqAajx8Dvg2aJN5uOfKD9FdpTfrV0NNveHZNGwSia9CFPufXtuC
	 zgbXdwmSZaKUqgYtm8QebV5zjSD4d4+34UGv6YSErwDrDg7Nfhv4BDRERzaQnPi6r2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278767;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Nw2TVrsCI+u0Ex3EilA0jbnEn2UxXqcWth0AHIUCZjk=;
	b=lWxbJZrw1MHyzcYF/NjmiPgJXMVq+ooo8JyVd45wmo2pyrJm45y1h1FbKbSnjPjiPXE1
	 hYgLhTXGk7+AWCylj3nVoT+5fwh/BmxjYQ1Vc5Ey8/xntrZR/HMZaYwLKo/ShiBM+K00T
	 mQIGGVmwzGPgjj9FBqTHJaA6OG4MUo3n9QirixdAwhVZeBXwnX244F5KS6MhFHM25Ttoo
	 PwXyGS8hXYMhAnK6jQMhSEPES29cWnU5L8Y5UCIV+7dN+JgR6n9AS/oL6zFeLHz96w7xx
	 qhtxMXOHbj8OZ2RPQ/+cmDDhUWf2md3X52qvo/qL/zSnTgrGdSHqUmUhxhvLpYKaR8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=I1X2hnol;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAC8606A32F
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 06:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DAC8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=I1X2hnol
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56ef0eb03;
	Thu, 3 Dec 2026 14:19:22 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: lee@kernel.org,
	aaro.koskinen@iki.fi,
	andreas@kemnade.info,
	khilman@baylibre.com,
	rogerq@kernel.org,
	tony@atomide.com,
	j-keerthy@ti.com
Cc: mfd@lists.linux.dev,
	linux-omap@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH v2 2/2] mfd: tps65218: Fix potential use-after-free by child devices
Date: Thu,  3 Dec 2026 14:19:19 +0800
Message-Id: <20261203061919.586692-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203061919.586692-1-202300460064@mail.sdu.edu.cn>
References: <20261126132803.4091137-1-202300460064@mail.sdu.edu.cn>
 <20261203061919.586692-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23a8ebd4f03a2kunm1d28153d4f1e17
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTUofVhhCQ0hNQx5OSx9NGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=I1X2hnolPrXG1QnZ7JeU2dhhVCzeStdmsjysdoiXZbZPO6h5yotx/ZZ9NS16/8NY8VB8ujIrti+Dbe+QwMr+8NMhFNaMuf8oKSk1NPWsWwW0cTtbEo+ZejoKdavWSDKKAbODdVjxMLqTTUM5nYg16IWnyAUPaphy3v68c/JDib8=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=Nw2TVrsCI+u0Ex3EilA0jbnEn2UxXqcWth0AHIUCZjk=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The MFD children are not removed on unbind, although the parent context
and IRQ chip are device-managed. The children can retain access to
released resources.

Use managed MFD registration to remove the children before the IRQ chip
and parent context are released.

Fixes: 4531156db726 ("mfd: tps65218: Use mfd_add_devices instead of of_platform_populate")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/mfd/tps65218.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/mfd/tps65218.c b/drivers/mfd/tps65218.c
index 491c379..94d85f4 100644
--- a/drivers/mfd/tps65218.c
+++ b/drivers/mfd/tps65218.c
@@ -328,11 +328,10 @@ static int tps65218_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
-	ret = mfd_add_devices(tps->dev, PLATFORM_DEVID_AUTO, tps65218_cells,
-			      ARRAY_SIZE(tps65218_cells), NULL, 0,
-			      regmap_irq_get_domain(tps->irq_data));
-
-	return ret;
+	return devm_mfd_add_devices(tps->dev, PLATFORM_DEVID_AUTO,
+				    tps65218_cells, ARRAY_SIZE(tps65218_cells),
+				    NULL, 0,
+				    regmap_irq_get_domain(tps->irq_data));
 }
 
 static const struct i2c_device_id tps65218_id_table[] = {
