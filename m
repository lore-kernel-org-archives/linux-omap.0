Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906627;
	b=2aiu8L1m+bxSbYwB90DNBAm92fFyQG7iEBCJ2174Y0e5uBA8WJptzf+ff3FahLIKXMff
	 AC4X6rBsBWfVo/VYev+MzjZkqsTJZMwzduYoIIBseRtnP8E/Q73uUSBE3vPTGcqjhNWxX
	 FHilagWNq3xh29XpEACmGjWiOuglysCMpg4ndcfSPk4J5OXBfLMEAfpPErKgQEQAHDidX
	 LeXuKNSvliGNV+FA69MYorDWbEkbRLidMtQ5HcZZOutORrYQdQ+XjDe1KC31TkXLjYkDi
	 51w9eMWhVMjJLe3xGnChb1WYdgEo2quKezOLdew9F7+EAoi3mZO0VJVksLm9S2ybzWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906627;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=wOZrxeVStya+igWIptccyprufdVvnsuMIbkmWjz5DYc=;
	b=iTeRE++jO8liE8Wqbcegq7/do5gh6X93OtdV8VL0rZEUE3Um86cNqLw3zu1odMiaJJRC
	 JuE5uLjnAXcOgq8rXJpGKxJuDVfS6vZhR4Bli2Ndm6Z/yCZr25DuRAj2GBAzKaLSHTyoo
	 ACkpOWv7jPmEhDLY62BOb2frIwGAd7gOy7/rA3vnoHCnr13xZEOSjntG1BR7qjH3KEbUy
	 h7pb2OYMxUdDZhcaSaHaqQx5Yt/gulfricUpK15xQ9fMrVDovraKBZU5bw5YimlO4SV11
	 mACSAzvG6csduTWRV2mwlOiSWTATFslvH3y3YJ1XtMG9QBlTBwZeDAJ9IB4SVOyOxHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RPcjENxj;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D51606A31A
	for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 12:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RPcjENxj
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707699a48;
	Thu, 10 Dec 2026 20:43:42 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andreas@kemnade.info
Cc: aaro.koskinen@iki.fi,
	khilman@baylibre.com,
	rogerq@kernel.org,
	tony@atomide.com,
	lee@kernel.org,
	gg@slimlogic.co.uk,
	sameo@linux.intel.com,
	grygorii.strashko@ti.com,
	linux-omap@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: twl6030: Fix potential stale IRQ data on removal
Date: Thu, 10 Dec 2026 20:43:41 +0800
Message-ID: <20261210124341.149796-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202131202.529b502c@kemnade.info>
References: <20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn> <20261202131202.529b502c@kemnade.info>
Content-Type: text/plain; charset="us-ascii"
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
X-HM-Tid: 0aa25ffb1d5b03a1kunm99193cd79325f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGB4YVhgYQk1LQx8YH0wYS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=RPcjENxjLB//vwEuD0EHfyodWvpxn06G4s6HXb1uGHVD8jREay2Gpbv7itWSvQlXFDNNvhmZpAybYiW8mJgBPMfLsGfDIg7lVBU341Lt4U+jorRd/0BWI+E/10Qvj/Py/4JdiWVB8uVWtIsVL5jN+JfMct+iN/pAAohSHNOnQoM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=wOZrxeVStya+igWIptccyprufdVvnsuMIbkmWjz5DYc=;
	h=date:mime-version:subject:message-id:from;

Hi Andreas,

> Can you point to the commit invalidating that note?

Yes, it's c7a29ed399bb ("mfd: twl-core: Clear twl_priv pointer on
teardown and probe failure"). It added of_platform_depopulate() and,
for TWL6030, mfd_remove_devices() before twl6030_exit_irq() in
twl_remove().

I should have mentioned that dependency in the commit message.
I'll include it in v2 and move the loop variable into the for
statement as Lee suggested.

Thanks,
Guangshuo
