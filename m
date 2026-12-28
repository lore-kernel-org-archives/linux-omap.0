Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445822;
	b=NFWWXFNVDTQsbbdYdVaUwTmTWhN2dWHnk0u+hSObOocCI80NZw8uIXExQ4kHJEd0hDOl
	 HBKfkCXdQCAVb51vgGNI/s/OLa2EsDA/vonYR7h+VN6f6Pka3xqL9iIlefNFxW+6+w7Rf
	 pG1bCLNxvbKbf5A0lHIUSaCWlJwApewooHzG6x44gUa+eua20NPjoI1/ibJL21bT1gUVJ
	 EHZKc/x2l8xl91rDcwN6+w1aGJ/brfJA37lY0mOg7CMgUFx6Mb8Mf/fk83AeWFjXXBTvo
	 Ox/Z0+CggxsCH901Lb6Wh35RH46gU1c0d55GHtcaoDxYgsd4OwczOv5DCWvIiSk0bhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=587ahsgUWTMxU/K4B/GHxP8oUbOXdRxwr856pBTE65E=;
	b=dtZ+LzIAjinsPe8t2zQVZ+zyyMcbHnQGXyiBgSoN8WpSLjyeqMdKr5Aqd5xF89xgIUl1
	 IZBUZZ/+RCiisL0a3QjiWmtljM1TbEzTXrOqBWF8fa0VzLBCrcgqW5gBysttO9fJqKf6Z
	 9HHKETspLo5/IYYV/UJSQmi+xK3iedNqKI2XAQplKkv4pd1tUOtK8qQtHS/a7KM6yFVeG
	 3RSGgyx5hjuxp68qsC17T3v/+OozE5f2fksmL9A2UnrMbU3U4YEaj4L59pUBKIDODK2Qc
	 v51qQu1mjdnFrk9k5nTdSnh9yaKdVvDz2NtvtGCsQ+jtkyc4VvEm47+SW4UxkCEbqyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pSjC/DjO";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F31F606A31F
	for <linux-omap@vger.kernel.org>; Mon, 28 Dec 2026 08:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F31F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSjC/DjO
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so3359241b3a.1
        for <linux-omap@vger.kernel.org>; Mon, 28 Dec 2026 00:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445821; x=1799050621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=587ahsgUWTMxU/K4B/GHxP8oUbOXdRxwr856pBTE65E=;
        b=pSjC/DjOMCSE2zMSsw9XFqriJABHIqH6Z1AZSEYp4gHwrQ+oFLOsve7HUXvUtJyuAU
         dt1lUoOZdsNQ+ktsoZwD6eB4ZqVh7RCkTk3Q3vL8scG0enfXJHqpSA0N3vT7RIKkW2M6
         XF1v22vMWI26MqjcPsXZOcLoNu4BcuImOmfPhxhYORVdqsdInNvVRxCj62rBzqZoriSe
         gGItdWjKMz35SZyy3DJSmbSJq8doivybAvDE/MHWJ0SkjxGpw6jOEqqsA2YMRgyO9Wc8
         pVK0CyL1MLuwKqNu4oMXRJwcPQBqw+xurz39e4+fsnijgiefBuNVZXW4od2+RBnTGzk7
         5oEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445821; x=1799050621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=587ahsgUWTMxU/K4B/GHxP8oUbOXdRxwr856pBTE65E=;
        b=rbRhHd5UyyO6kWuXrDBx8ucEVYvGfjD7xPnEEo1RhkeoSHimtwWj5m0DNWXGeccqzU
         9QcS5U1NvW6b8iPQXwVaZDL7WsPbBGX47V+QMoqgR+f0eI6JMdEYiOatJyOFjo1XTCrY
         4NS7TFvfnCvlo4XIrtkA1q+HjGSylI/Yopbo+wlR7x13DA6BLzsDIYxFDPigFY7K0wNx
         lHgEKmOMQVyUgaGKPRQKUVWX6G1e3ibzE/bVp0oeXOpz6yhnyAaotGbb2pErbgNn5HiH
         iR2GMi+aQfB1QGTfr68MsmK5taLIi/n3HFESnMcxWoBevFJ+GV/rn0ZmlWZRkrqhNhYD
         YJbA==
X-Forwarded-Encrypted: i=1; AL+hErH2pjXECRPFsRBAy3uMbyV6Zoje+dURt4Xs4SsRe5yPAFLUg05deQ9hrpFE6srHYlQaFkEzHzLGRXNK@vger.kernel.org
X-Gm-Message-State: AB4q+uHA6hqbMEHXaDl6z+MMYc1hzH5FAQb9dA942Gfgx+D3qBTCf1ZC
	Rur49Nf37FN4J9UenBQQeE9GIVNaytiM+2K006tYLzg231wMAk41lnUn115HGfAp
X-Gm-Gg: AZFdTZfej7Mnlak2Uqo+9nFiJOfvx0LOPYAtWpTfjcHsmZwTgPZGCj37daivVlirrJK
	p/iitm+hrXvEaWXPAQvat8HCZwSOtThXE//rV86oxxN1HF6vy7Zr2OPqH8qvpZRHMKxzsCRfTqy
	U+6DQHJoqOBdq/SjDB+czvwJllFndhvRF3K/UeZceDZGEA7DtuknE3wDGZirJ8YizmNArPyDdws
	cMs2WGNFHHPjbU+k0TuBPkWYhc360aROE0hr/0vu3KymHTmRl27jweE1LDhH27XosCrX0FQ/8b7
	fvBCygRqP6TPRxpAErBeo5UWMRXqMZck9XxTKO4psPaT3/WLV6SDdCtOH+1exyVMjIRS02eKfG2
	UUX3d9Tq7gQWCnas89sc/SQIiF1VhCU5Bsz2VTBeXWMAILVhJuE3mLfTEoMaSlWqY8vzpruaUfD
	+QOC5WF0Is50lVjWj6Iul+LQBhvqhkSzoXIfilkPHjhp76sE7NrBEVcDexUF1ybaVtw6HCMHZGv
	kQUzTVWd5Q+01OKKrxlpFmRhv/pNT8p9UiaM4rpvHMoowEqAQ/WTF873gHVJDk7fGPo9VZ0SGxH
	xd2SGkG941fDR8xh7KITb+65KVJWO/HZ/jPkuWB3YHKkckTyulpXLrTbm10gSbXWIJOXYYnVMpZ
	vLjf/Kdg3MnwnSH8dDFeBwxOU9pWhtZdj651B+GzoxqKIzZe8mHZyB55zhBwJc6yidsm/Hg6uQn
	D8KuV52ypZQ9tSltm8gnC4Ng==
X-Received: by 2002:a05:6a00:2190:b0:89e:37b0:d1bc with SMTP id d2e1a72fcca58-8f274e02541mr14747651b3a.28.1798445820861;
        Mon, 28 Dec 2026 00:17:00 -0800 (PST)
Received: from james-kubuntu.localdomain (n58-110-95-24.mas4.nsw.optusnet.com.au. [58.110.95.24])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm20096019b3a.37.2026.12.28.00.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:17:00 -0800 (PST)
Sender: James Poulos <jamespoulos113@gmail.com>
From: James Poulos <supernitsuasnowpee@gmail.com>
To: deller@gmx.de
Cc: tzimmermann@suse.de,
	linux-fbdev@vger.kernel.org,
	linux-omap@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	James Poulos <supernitsuasnowpee@gmail.com>
Subject: [PATCH] fbdev: omapfb: Request memory regions for DISPC, DSS and VENC
Date: Mon, 28 Dec 2026 19:16:52 +1100
Message-ID: <20261228081652.222726-1-supernitsuasnowpee@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The DISPC, DSS and VENC drivers map their registers with devm_ioremap()
without requesting the memory regions first. The ranges are therefore
not marked as busy in /proc/iomem, and a conflicting driver that maps
the same registers is not detected.

Use devm_platform_ioremap_resource(), which requests the region before
mapping it. The mappings were already device-managed, so their lifetime
does not change. The component framework releases them on unbind, which
allows the regions to be requested again on a later bind.

The register ranges of these blocks do not overlap in the omap3, omap4,
omap5, dra7 and am437x device trees. The omapdrm driver already uses the
same helper for the same blocks.

Remove the DSSERR() messages, as the helper reports errors itself.

This addresses part of the "Request memory regions in all fbdev drivers"
item in Documentation/gpu/todo.rst.

The code and this changelog were generated with Claude Code (Claude Opus
5.6), which was prompted with the text of that TODO item. Compile-tested
only, on x86 with COMPILE_TEST. Not tested on OMAP hardware.

Signed-off-by: James Poulos <supernitsuasnowpee@gmail.com>
---
 drivers/video/fbdev/omap2/omapfb/dss/dispc.c | 16 +++-------------
 drivers/video/fbdev/omap2/omapfb/dss/dss.c   | 16 +++-------------
 drivers/video/fbdev/omap2/omapfb/dss/venc.c  | 16 +++-------------
 3 files changed, 9 insertions(+), 39 deletions(-)

diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
index cbe3cc545131..3c2c0c3423f3 100644
--- a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
+++ b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
@@ -3902,7 +3902,6 @@ static int dispc_bind(struct device *dev, struct device *master, void *data)
 	struct platform_device *pdev = to_platform_device(dev);
 	u32 rev;
 	int r = 0;
-	struct resource *dispc_mem;
 	struct device_node *np = pdev->dev.of_node;
 
 	dispc.pdev = pdev;
@@ -3913,18 +3912,9 @@ static int dispc_bind(struct device *dev, struct device *master, void *data)
 	if (!dispc.feat)
 		return -ENODEV;
 
-	dispc_mem = platform_get_resource(dispc.pdev, IORESOURCE_MEM, 0);
-	if (!dispc_mem) {
-		DSSERR("can't get IORESOURCE_MEM DISPC\n");
-		return -EINVAL;
-	}
-
-	dispc.base = devm_ioremap(&pdev->dev, dispc_mem->start,
-				  resource_size(dispc_mem));
-	if (!dispc.base) {
-		DSSERR("can't ioremap DISPC\n");
-		return -ENOMEM;
-	}
+	dispc.base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(dispc.base))
+		return PTR_ERR(dispc.base);
 
 	dispc.irq = platform_get_irq(dispc.pdev, 0);
 	if (dispc.irq < 0) {
diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dss.c b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
index 3624a7fbdca8..172298a3cff2 100644
--- a/drivers/video/fbdev/omap2/omapfb/dss/dss.c
+++ b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
@@ -1066,7 +1066,6 @@ static int dss_video_pll_probe(struct platform_device *pdev)
 static int dss_bind(struct device *dev)
 {
 	struct platform_device *pdev = to_platform_device(dev);
-	struct resource *dss_mem;
 	u32 rev;
 	int r;
 
@@ -1076,18 +1075,9 @@ static int dss_bind(struct device *dev)
 	if (!dss.feat)
 		return -ENODEV;
 
-	dss_mem = platform_get_resource(dss.pdev, IORESOURCE_MEM, 0);
-	if (!dss_mem) {
-		DSSERR("can't get IORESOURCE_MEM DSS\n");
-		return -EINVAL;
-	}
-
-	dss.base = devm_ioremap(&pdev->dev, dss_mem->start,
-				resource_size(dss_mem));
-	if (!dss.base) {
-		DSSERR("can't ioremap DSS\n");
-		return -ENOMEM;
-	}
+	dss.base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(dss.base))
+		return PTR_ERR(dss.base);
 
 	r = dss_get_clocks();
 	if (r)
diff --git a/drivers/video/fbdev/omap2/omapfb/dss/venc.c b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
index ed283029ad95..c9082689cd44 100644
--- a/drivers/video/fbdev/omap2/omapfb/dss/venc.c
+++ b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
@@ -806,7 +806,6 @@ static int venc_bind(struct device *dev, struct device *master, void *data)
 {
 	struct platform_device *pdev = to_platform_device(dev);
 	u8 rev_id;
-	struct resource *venc_mem;
 	int r;
 
 	venc.pdev = pdev;
@@ -815,18 +814,9 @@ static int venc_bind(struct device *dev, struct device *master, void *data)
 
 	venc.wss_data = 0;
 
-	venc_mem = platform_get_resource(venc.pdev, IORESOURCE_MEM, 0);
-	if (!venc_mem) {
-		DSSERR("can't get IORESOURCE_MEM VENC\n");
-		return -EINVAL;
-	}
-
-	venc.base = devm_ioremap(&pdev->dev, venc_mem->start,
-				 resource_size(venc_mem));
-	if (!venc.base) {
-		DSSERR("can't ioremap VENC\n");
-		return -ENOMEM;
-	}
+	venc.base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(venc.base))
+		return PTR_ERR(venc.base);
 
 	r = venc_get_clocks(pdev);
 	if (r)
-- 
2.53.0

