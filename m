Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278767;
	b=Cnak5Kn0rxtBMrYKJeBxDv7IfeIuyBz2Yc64mJNRMND8vGHMsXTZUDGFsbDK6ENJKLKF
	 BhJjFD/bCur1lo6zJ/va1JdFnL8NBJdakHsofNuJ+VJq7E26kqCYDbB8JgqVyN5GZDWU8
	 5WLst30pphVmBuUQYmyI3WLMr60XfjVpW81qpmrU4owh8Tpb2OBaSS3+EAz/WZgzhZa8C
	 3vb+5jZ/5rBX2+PeD3adeGm+OM0lGJg2+AnxwHjHWaYUc3YR4Yl7D1tqWIcXdixcStkDY
	 H4/5r+SkE18/Ndub+4ygpk18KDoK8sTqco7c6SogLUhNHSeyoHoJ+I8edgIhL6G/wdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278767;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=hCfwpi0t5PTNkmrJlROR9jhwMYmU61cLjprHnV/bCog=;
	b=JWxeKogZcN3YLzCbf/gvuYDAKL/m2L3k4ob+lnArtduN/cz1PFouKTZBV3YCd0ojrz/t
	 ny6iahBhYyiCWImzKMzbeLmjvCfBby3cAdySZqJh8kwo9X4pQhifdX2HPomT6cMLt+iON
	 2malbOwU4DpSA25MonjmY/K03NCuM1jFa5LaUe7fXw3QtGUUc7iv8YGvRFsSwcQM/mz11
	 0fdoGCAsTTj4twwazhXqZb7RS887j34aKrcm1hhKii2tXnQgCHAluZuE2GaXEcprwfnbP
	 KG3xeAQAuR32wlrT06zOyTESHazTKktCeSVjmVLpTckrTrcL9dEoP5+yoPbednOfAaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Go62UUDt;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9098B606A32D
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 06:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9098B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Go62UUDt
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56ef0eb01;
	Thu, 3 Dec 2026 14:19:20 +0800 (GMT+08:00)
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
Subject: [PATCH v2 0/2] mfd: Remove LP873x and TPS65218 child devices on teardown
Date: Thu,  3 Dec 2026 14:19:17 +0800
Message-Id: <20261203061919.586692-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126132803.4091137-1-202300460064@mail.sdu.edu.cn>
References: <20261126132803.4091137-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23a8eb4f403a2kunm1d28153d4f1e10
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSx5IVklCTRpJQk5NTENMH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Go62UUDtfLDwNbmbSniVBYVfxwjQsu98jzvKMN3oA0k//ytJ9XV/lv0vFa3VxzfLbcbv0gRmhooErpItAsy4gnHmOtxCY5EfP+1x5r2rbQ6YpCupuJ52c17yXJ++V09tGYhk5Lh5FK9Upy5+OxTsBv0xCe4Deol30+zAv163GZI=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=hCfwpi0t5PTNkmrJlROR9jhwMYmU61cLjprHnV/bCog=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Pair child device registration with removal in the LP873x and TPS65218
drivers.

---
Changes in v2:
- Return directly from devm_mfd_add_devices() in both probes.
- Correct the TPS65218 Fixes tag.

Tian Xuechen (2):
  mfd: lp873x: Remove the child devices on unbind
  mfd: tps65218: Fix potential use-after-free by child devices

 drivers/mfd/lp873x.c   | 7 +++----
 drivers/mfd/tps65218.c | 9 ++++-----
 2 files changed, 7 insertions(+), 9 deletions(-)

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
