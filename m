Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278767;
	b=GtQiy7feNw4N6HQJDbYqxAVi0eYnTR0nuXSQTnrtbg2Pku+P+1Zx5TmXLULg4fDmFEiR
	 0OPSB5yVZ7QobNz3GOMf8ig0VY6lWcfcDZLYDqRATzq03bWnOT2qwp87lViXtDAhkaeoB
	 iYWuKhe+Sj1wLnBRM4u7q6+xS7eSEykcHWc7QrZh4Zbb041DuqY28aLPoOacZNxKhmDUM
	 GyjkN8NY1WnZdtl+8bnH1H0q+3dttsE8ya8K6THRUR2MXpFbkd5BQ1dDJnpECSe3VyLxJ
	 tj3vnX6RlIAKA5YayE1nzVSN0xfU2ywasN5GC45G1qGNjOOYosAu43tDFvoNiWUlSvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278767;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=B6chWOTpHu3ncIDN1p4tRIY9OwoCvHRyNKoN7Fz4BSI=;
	b=KxD3PWwv0eEN9wHloZwlKhznE9tOjGJlg9QwJFl0UzNWKiKfn9hpO0V8lyk9tOC/OBB8
	 pdIEC+LGGvsQ16csXpeVVro2yzAlZfdj1b0jAu0zPBkrNTw4Q2Swn/z0gFRPx0SBv0TCs
	 UK1pXiWWrypUpcBfy5106zyCj5EbOcgHi5lY7VjIhlxAqk4nLEvyCDTbBvK4CzmTb9XM4
	 vtDrUxpGOBwnumQbqETpFiYrGge3xVq1E7imVsHxfc9xHSV3Eyf8FUhTU66ySDZsjWPrK
	 hHha1u8ov+NsQ0kapq+CD5Z92zlhzVzOGG8OxN9TvBSMWt/1MVcklQorp0n3LV/FNSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=KsaYkbao;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9015C606A32C
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 06:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9015C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=KsaYkbao
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56ef0eb02;
	Thu, 3 Dec 2026 14:19:21 +0800 (GMT+08:00)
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
Subject: [PATCH v2 1/2] mfd: lp873x: Remove the child devices on unbind
Date: Thu,  3 Dec 2026 14:19:18 +0800
Message-Id: <20261203061919.586692-2-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23a8eb95003a2kunm1d28153d4f1e14
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGElKVkJOSU1LHx9OHkxPQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=KsaYkbao9ea2rtYc+JWwIRpLIf3OEvBRzRhqnnEMFACPVhVevZeg7Nryx1LPNn5XJCq+NnqtkmbBPYm8n4f11y/d2/8t9AAOqyLmThy1TZ4jyf8JLEoBSvwKTx2J60q0i37GT2IUK5EYNQ5sKlSdPOisFYAJjNiDbNrI/lcXYrY=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=B6chWOTpHu3ncIDN1p4tRIY9OwoCvHRyNKoN7Fz4BSI=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The regulator and GPIO children stay registered when the I2C driver
is unbound, although they use the parent's managed data. Use managed
MFD registration so the children are removed first.

Fixes: dc21c7ad3a8a ("mfd: lp873x: Add lp873x PMIC support")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/mfd/lp873x.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/lp873x.c b/drivers/mfd/lp873x.c
index ab7bd46..344e3b9 100644
--- a/drivers/mfd/lp873x.c
+++ b/drivers/mfd/lp873x.c
@@ -53,10 +53,9 @@ static int lp873x_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, lp873);
 
-	ret = mfd_add_devices(lp873->dev, PLATFORM_DEVID_AUTO, lp873x_cells,
-			      ARRAY_SIZE(lp873x_cells), NULL, 0, NULL);
-
-	return ret;
+	return devm_mfd_add_devices(lp873->dev, PLATFORM_DEVID_AUTO,
+				    lp873x_cells, ARRAY_SIZE(lp873x_cells),
+				    NULL, 0, NULL);
 }
 
 static const struct of_device_id of_lp873x_match_table[] = {
