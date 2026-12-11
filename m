Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956525;
	b=u1iUPFZ4UcIkJRgeH6N9yLQnA0jFlXo1PsUNa85LnvE9iLUgi1HJtRrSjbGqrsbD4o4/
	 SiD319evwr/P1CzPVowYIzVlF76vpg9S4AWvQqgT5x+9u2sN7kLno21Ym6FWNoakul3ry
	 y70k0UiZAW/RyQkaNBU8qCdaRCuAfEocWRErwFCNiSMJnJuZROoAkNh3pvV/muEzSgfcm
	 0qGPu4ycQowUVd/6R2J3uStxpKWYdb8j64spBGjF/DJy7rsgvdDyo7AW8gDXXfYu/obPS
	 w+QphoDKbdcl/3C1huDLyzjN8uc0pRWwkbPQnlWyXKm9NdTPOf6Jgvqe1jPdVG4eBFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956525;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=T/PpN5rEGHCxAADAePMkqmsi3bxQKmowOGYrUYfWDws=;
	b=IzOdVsoSDjnSiNhXdY0TeoC8HCscyfaAlXAekECYSELo5PmU6vJ0eNCYNJI8P2QaWSJS
	 uGp1fQkOvHmCHrwaNq+V5pZbiOj2A40kf8zS09bDUq3380eOl+nljzwZvYLU2NaSOnTLN
	 pEssF5k/76oFZMkJF8yt6fQkR7tJ6XqyH8kXJMLVWp9RaxZuX1TFqP10SglLO5ozhpFmx
	 x1UCaBjutkZwnPNXa2St7IJkWyPJoDMFIv8KJPvEmfuFgjHVvVjqkrHDMc7R+h7kkSI3Y
	 9Vs7uObPWznM3h+BfwckcR/l0mG7drafQYOJ0Ye7QNck3kOPzSzXG0y2zFWw7QnQgOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Rxcp1Ccg;
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D48606A31A;
	Fri, 11 Dec 2026 02:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=Rxcp1Ccg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=T/
	PpN5rEGHCxAADAePMkqmsi3bxQKmowOGYrUYfWDws=; b=Rxcp1Ccgj/tVgs3zRq
	1eYGNNBM6cHHykWUIGlwvNGkCc0WdCnxs+nXEw+4tbtg0lIHd1ISJqMXPP4966rG
	UnNwjK4DICM2lFboSgkz5x9d1oVYBRUVAu71rWqPVLHCbRt2ys4bqi7os0Xy16DY
	H6bjan8KVOVxnrIIOGKLg9dWw=
Received: from jrlc.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3n4BLYRtrmuIaFA--.53989S3;
	Fri, 11 Dec 2026 10:34:51 +0800 (CST)
From: XueBing Chen <chenxb_99091@126.com>
To: Tony Lindgren <tony@atomide.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	XueBing Chen <chenxb_99091@126.com>
Subject: [PATCH 1/1] pinctrl: single: Allocate context at probe time
Date: Thu, 10 Dec 2026 21:34:51 -0500
Message-Id: <20261211023451.188805-2-chenxb_99091@126.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211023451.188805-1-chenxb_99091@126.com>
References: <20261211023451.188805-1-chenxb_99091@126.com>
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
X-CM-TRANSID:_____wD3n4BLYRtrmuIaFA--.53989S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr4DtF4DGFyDKrW3XF1xuFg_yoW5Xw4Upa
	n3AFW5KrWUJ39rZr1vv3WDZFy3Cw4Iq3y8Cryvk3s5Gay5CrZ5JFZ5Aas0qrW5WrWkuFy5
	tF40q34DA3WUJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRiNVPUUUUU=
X-CM-SenderInfo: hfkh05lebzmiizr6ij2wof0z/xtbBqAsM0WsbYUtyowAA31

pcs_save_context() is called from the noirq suspend path. In this
context, the memory allocator has already restricted I/O and filesystem
reclaim paths (see kernel/power/main.c). While GFP_KERNEL is not
strictly illegal here, allocating memory at this stage is fragile and
can abort the entire suspend process on failure.

The buffer size (pcs->size) is fixed and known at probe time. Allocate
saved_vals during pcs_probe() instead, using GFP_KERNEL. This moves
the allocation failure to device initialization, leaving the suspend
path to only save register values.

Use devm_kmalloc() instead of devm_kzalloc(), as the saved register
values are always written before being read during restore, making
zero-initialization functionally unnecessary.

Signed-off-by: XueBing Chen <chenxb_99091@126.com>
---
 drivers/pinctrl/pinctrl-single.c | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-single.c b/drivers/pinctrl/pinctrl-single.c
index 10f52a7a5..b0dcdabbf 100644
--- a/drivers/pinctrl/pinctrl-single.c
+++ b/drivers/pinctrl/pinctrl-single.c
@@ -1631,7 +1631,7 @@ static int pcs_irq_init_chained_handler(struct pcs_device *pcs,
 	return 0;
 }
 
-static int pcs_save_context(struct pcs_device *pcs)
+static void pcs_save_context(struct pcs_device *pcs)
 {
 	int i, mux_bytes;
 	u64 *regsl;
@@ -1640,12 +1640,6 @@ static int pcs_save_context(struct pcs_device *pcs)
 
 	mux_bytes = pcs->width / BITS_PER_BYTE;
 
-	if (!pcs->saved_vals) {
-		pcs->saved_vals = devm_kzalloc(pcs->dev, pcs->size, GFP_ATOMIC);
-		if (!pcs->saved_vals)
-			return -ENOMEM;
-	}
-
 	switch (pcs->width) {
 	case 64:
 		regsl = pcs->saved_vals;
@@ -1663,8 +1657,6 @@ static int pcs_save_context(struct pcs_device *pcs)
 			*regshw++ = pcs->read(pcs->base + i);
 		break;
 	}
-
-	return 0;
 }
 
 static void pcs_restore_context(struct pcs_device *pcs)
@@ -1699,13 +1691,8 @@ static int pinctrl_single_suspend_noirq(struct device *dev)
 {
 	struct pcs_device *pcs = dev_get_drvdata(dev);
 
-	if (pcs->flags & PCS_CONTEXT_LOSS_OFF) {
-		int ret;
-
-		ret = pcs_save_context(pcs);
-		if (ret < 0)
-			return ret;
-	}
+	if (pcs->flags & PCS_CONTEXT_LOSS_OFF)
+		pcs_save_context(pcs);
 
 	return pinctrl_force_sleep(pcs->pctl);
 }
@@ -1847,6 +1834,12 @@ static int pcs_probe(struct platform_device *pdev)
 	}
 
 	pcs->size = resource_size(pcs->res);
+	if (pcs->flags & PCS_CONTEXT_LOSS_OFF) {
+		pcs->saved_vals = devm_kmalloc(pcs->dev, pcs->size, GFP_KERNEL);
+		if (!pcs->saved_vals)
+			return -ENOMEM;
+	}
+
 	pcs->base = devm_ioremap(pcs->dev, pcs->res->start, pcs->size);
 	if (!pcs->base) {
 		dev_err(pcs->dev, "could not ioremap\n");
-- 
2.34.1

