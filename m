Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900971;
	b=rFxRf1zOaLW8tXMYk0NoMvSRb875N7W6EO+Xyx0PE0aDZsVgJYiBUG/CNbwB4xCkBPOs
	 7x0+AAgDPETCIqlJC9QeW22UlN3v3YzdVa2J+TaT908eRK+aU+akHJO2421U7iOQ5AxXw
	 g/GZNUB0DLsRCUc4DEwIxD8N3KhFSSEYr/0bm9iOyxUlSUn8kkt0J5aG9OQT7SodKcEHO
	 fYKIzLatzACjANVYGxaHAee0aN10ZnZwRSKp7Ix0cmID/4POjxM168rzdDXeCnsWvhWPo
	 V8K7xgv/ehYzGnX22r9l15JhK2wXr+oEEFOjtGTmhyyK9eJ1svaO1Jxs/ZkbbMvSXEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900971;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=0CFczmd9w+gZtNhryJI4cx69gQKtx9NBBYn4D+9PoUI=;
	b=WyTlnIc4dW4E22dX4825gqJuyTUaMOoF3W3squwzUhDFxWGwxEZ1ottPuYaPCWp6Z7fw
	 e7Xoo7Oc+5PHLF6bVdt300B7Evz8ADhVIbhPzswpTWIwxHt+XvM+TdeQhudg6iy4yEOeI
	 ee7M001bUqz5r5vSipJEzxLmyjFHr4yMHqkXuaj74U8EFcZg+xv27w6lRlZmlSqTXWtz7
	 nq4jhMEmqTwrvF1mpFINLajLwCIep9L1YYg5tmzaAqH0Qe8bztCqMrN6zdhU/mLBcnx85
	 ZcyxwuoLJasqnhNQFmKoTMwEnInG9nBsEAaRKil4ZvZ/Rixu+Oe6vzoXphdFv414g0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=lDplD2Ky;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA41606A693;
	Thu, 10 Dec 2026 11:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA41606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=lDplD2Ky
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jlVMb4M6Lz5B7RT;
	Thu, 10 Dec 2026 19:09:15 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796900955;
	bh=HdgJVo9r1x2YWd3pws53T7GGUTnIrXHluv4lKZBNleU=;
	h=Date:From:To:Cc:Subject;
	b=lDplD2KyPbEh+wM2dC98bf8AyKsL2Rd8+8NqDYFLZALrsYiig+7HeIgKSogO5J2C3
	 pDSgPli0w4x+w6PVgtk8TubrsFKu/37tX8JJTEwpi3UX31N5S1hWEdfN1gFIdcvOO5
	 UYCjSo0XHnb0acBK0eAuFHqFLS9Jr32xAPgWyZZ5lNpArz4L8LyNbttc769F0kYiRD
	 tm1QBNBiSrrocMA9wOtcDjjNu+0gxC/nEAqJIUeSHpL5sPdrk1+qQZlcq3guRxvUYI
	 akFbNyHa8mt2i0++Xk8QbYvV4IE05oy2J+qQRVGZImJsIaFOQFq+7ArjETtrhOn8a4
	 fH49oiVzLK5EQ==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BAB9EsO018641;
	Thu, 10 Dec 2026 19:09:14 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 19:09:17 +0800 (CST)
X-Zmail-TransId: 2af96b1a885d866-e669f
X-Mailer: Zmail v1.0
Message-ID: <20261210190917080--DFrRQ4TMHC4y8RAiusa@zte.com.cn>
Date: Thu, 10 Dec 2026 19:09:17 +0800 (CST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <lee@kernel.org>, <mfd@lists.linux.dev>
Cc: <tony@atomide.com>, <linux-omap@vger.kernel.org>,
        <support.opensource@diasemi.com>, <patches@opensource.cirrus.com>,
        <ckeepax@opensource.cirrus.com>, <alexander.sverdlin@siemens.com>,
        <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYzIDAvM10gbWZkOiBGaXggYW4gb3V0LW9mLWJvdW5kcyBJUlEgbWFwIGFuZCBlcnJvci1wYXRoIGJ1Z3M=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BAB9EsO018641
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 10 Dec 2026 19:09:15 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A885B.000/4jlVMb4M6Lz5B7RT

This is the third revision of three fixes from the [PATCH 0/5] mfd
series posted on November 7.  The 2/5 twl6030 change was not commented
on and is not resent; the 5/5 gateworks-gsc change was applied as v4.

Shao Mingyin (3):
  mfd: tps65219: Fix the TPS65214 main IRQ bit mapping
  mfd: arizona: Free only registered diagnostic IRQs
  mfd: da9052: Balance the parent IRQ wake reference

 drivers/mfd/arizona-core.c        | 48 ++++++++++++++++++++++++++++++++--------
 drivers/mfd/da9052-irq.c          | 12 ++++++++--
 drivers/mfd/tps65219.c            | 15 ++++++++-------
 include/linux/mfd/arizona/core.h  |  1 +
 include/linux/mfd/da9052/da9052.h |  1 +
 5 files changed, 59 insertions(+), 18 deletions(-)

Changes in v3:
- 1/3: add a comment for the reserved bit 6 entry (Lee); pick up
  Alexander's Reviewed-by.
- 2/3: separate the struct definition from the array declaration and
  declare the loop variables inside the for() statements (Lee); pick up
  Charles's Reviewed-by from v2.
- 3/3: assign the result of enable_irq_wake() directly and add a
  supporting comment, and add a blank line before
  regmap_del_irq_chip() (Lee).

v2: https://lore.kernel.org/all/20261127121734430rp7P_HaHukJyZYs7OMQjx@zte.com.cn/
v1: https://lore.kernel.org/all/202611071607376342uPiYA9rHRC7ZI9Ix-8xh@zte.com.cn/

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
