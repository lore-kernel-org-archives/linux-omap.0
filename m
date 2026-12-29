Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549133;
	b=awIgj2xn339muJH61jEvuDL5NpU/89vqNrYqmER39wpefL2++XSQ9zAfXMmpOhuL+6Si
	 elDtywg5N0G7c+3I4r/hUKsO0k9Y7oB5QVeus2cYaw+ZsQKrc7QXLim8OuJQMQiY7/U0R
	 GkoutElYLAT8oKisg29XArPXF8bP6UQJxlB/Y4JFkJzjif2+ZnnXlGq+AIhDmtEKWDuYY
	 br+9ahTD/o4fparWh5kGqAQ3SJXIU/NE1L0NiAC+1thkKRS/7Ivg/Ru00F06YlXIb5W/1
	 bo6X9/kZNdzKaMPVjMC2lFsbAQqF7dsSMI2gQhxhCKZosZ3VlGgvKDUx7zjcomn2DJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549133;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FtEhOmynf+4m/MGR3793R4gZEWmroVaJKeUKjqT6VXc=;
	b=zmWmrcEv0u24QkrQ6ndHLTs1+yPCXSzHLda9xVfYmw3fEhkegKaflFwLIGjyizmQ10mU
	 i0gc/VWNBWbUTPXlAAjQuDiRpCUJ0B4IWsCdzKsijibre5ABsU6pKPXYsOBqdVZZxxGuw
	 0ZON16AEfmssSW9K3Fq9WvdLG58U9vwnOkFuut3tqyr7HwQtASB5kTPGm38XWAZfrnEnv
	 knxuuw6eRCDp5iWKfJDXGlUL2gfY4g2xFpJ08YhcaA7oStSmXfdh6kifwdX2el+XxGd7w
	 wAkbtkcZ5JHcNTlgWPhYLETHsfDBQg/0RbYAMYleE8dZXTQuhb9dvQxmAYmyUzp/Cjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxtNzsxs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A058606A31F;
	Tue, 29 Dec 2026 12:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxtNzsxs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798549133;
	b=yHyb0sCXC/DXOYD/ynKfGuq2aW/Rl73BLWD6VVxXx5ZhR5o3+NOhLha/CEsVWuYzwjc+
	 FGtGjOxHvlYF5iFc+T7iaM0luXQpJEaVAXtd8RgHErVYJjPsh9Tmsdmtit4ML+h6+JYo+
	 MPo3o4GLH5/IECD0yFBFdo0pYMdtO9NeiI+x0Q+IA1HH32eLhYY1LhYSpve/ZCSs20ClK
	 c4H4a9aq5Ovbzel8PBhd2MRxAI+hbuclvVfLhjWd7T3L36N0ody66K2noBXR5uZxlVN5x
	 QlWKt/YyIP4yj24Tlb9AUIyy+Cm+jQIfzndt0yMLFJafc3sRt9V4EFD9RhIFXyvNlWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798549133;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FtEhOmynf+4m/MGR3793R4gZEWmroVaJKeUKjqT6VXc=;
	b=RYUbl+8bmI308UItPhWHUTpD2LbSscnDucOCRSnGP9SsKmF/+fBlmTQanWt5FDao/0iF
	 EvWBsXCeoUb1RrquUfj+pWHKLfZKF8X5OwYjj8fzlN/kpa/ZpoWS3+loFhvz+6NHMo2CW
	 lNch3owFS7sopSlX6Ma9rKHwC/H5RyD/z841XhgqEhi7UZbIvXjh78jv2iDyk/sX7Qkbl
	 /XAT+9lPbloKLx5oeXgAAHMhrN8osI1EnQeefm4vmG8vBERi4kWMZhWqjb4yfYJlX9efW
	 99bEJa8jVQB/OgCOuTu4SSOugn6yMwN4oqf6QM5Ne/AtjH+OxwsUiK+DYL1WSt0/YVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE1271F000D9;
	Tue, 29 Dec 2026 12:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549133;
	bh=FtEhOmynf+4m/MGR3793R4gZEWmroVaJKeUKjqT6VXc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OxtNzsxs2nTqgwe4kGxuMw9LvnwqK+uH1dhP27ojZk6FerQotWFdcti0FMOibVnSz
	 TjHxn9Bm1kjv0ZxPUULdzOGjieBXZkXFZnIXovH6MthHgJQyF9yvA7LD5i5NtiCyUx
	 upxroJxms70KabeWPenQMWmbg7I8TjhdvVVU48A6l4sa82YAX5v//5Ss6uoIQoBoTj
	 qEnBKWo0ILc5jVy5AmFd2c8pbWDiMPfnTTepIL4IhWJ3zckXrgg0i8QQ0simfNgQ2n
	 O6JRdyhysloskNPOBhAOWsk4qH/jPIg23HdxX/YkUCeB3NSdX7bt45G33CVcAy1YUI
	 xjN/XhqdyZweg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E79B5863F;
	Tue, 29 Dec 2026 12:58:52 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Tue, 29 Dec 2026 14:58:52 +0200
Subject: [PATCH] fbdev: omap2: take the mmap length from the pinned region
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-p-21-v1-1-1ae98ce64fea@akamai.com>
X-B4-Tracking: v=1; b=H4sIAIuuM2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3QJdI0PdJAtDSyMj42QLY4sUJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAIG0QuJoAAAA
X-Change-ID: 20261228-p-21-b819223c838d
To: Helge Deller <deller@gmx.de>, Hongling Zeng <zenghongling@kylinos.cn>
Cc: linux-omap@vger.kernel.org, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Arad Cohen <arcohen@akamai.com>, 
 stable@vger.kernel.org, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798549131; l=2892;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=jRfsvhoI3+BIrFWfZUXw6V/vdMibMWX67k1htjJsC6k=;
 b=9kaUEHQV7ue2UuZaU/FnzbHdIAtYlkhFEtl2mGUtlWzQl7rsbCi7MGmO5KxEXGJxrJswh9e99
 OCGj9/f3QOVC1ja2I6dutQLT/zbRNkucl4ZgsMIjxFvWhwAJWWwaX4C
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

Commit 7958e67375aa ("fbdev: omap2: fix use-after-free in omapfb_mmap")
made omapfb_mmap() take the start address from the region it pins (rg)
instead of from ofbi->region, but the length is still taken from
fbi->fix.smem_len. OMAPFB_SETUP_PLANE does not serialize against
fb_mmap(): it can switch ofbi->region and update fix.smem_len in
set_fb_fix() after omapfb_mmap() has pinned the old region. The mapping
then starts at the old region but has the length of the new one, and
vm_iomap_memory() maps whatever memory follows the old region into user
space.

Take the length from rg too: rg->size, as set_fb_fix() uses, or in the
VRFB case the size of the 0 angle view that omap_vrfb_map_angle()
mapped, and 0 if that view is not set up (e.g. after the region was
freed), so that mmap() fails then.

Found with an AI-assisted code review (Claude Code).
Not tested on OMAP hardware.

Fixes: 7958e67375aa ("fbdev: omap2: fix use-after-free in omapfb_mmap")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Compile-tested on linux-next 20261221 (x86_64, COMPILE_TEST, W=1).
---
 drivers/video/fbdev/omap2/omapfb/omapfb-main.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
index b58ef8ed9113..32d51b092640 100644
--- a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
+++ b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
@@ -1089,7 +1089,6 @@ static const struct vm_operations_struct mmap_user_ops = {
 static int omapfb_mmap(struct fb_info *fbi, struct vm_area_struct *vma)
 {
 	struct omapfb_info *ofbi = FB2OFB(fbi);
-	struct fb_fix_screeninfo *fix = &fbi->fix;
 	struct omapfb2_mem_region *rg;
 	unsigned long start;
 	u32 len;
@@ -1099,12 +1098,21 @@ static int omapfb_mmap(struct fb_info *fbi, struct vm_area_struct *vma)
 
 	rg = omapfb_get_mem_region(ofbi->region);
 
-	if (ofbi->rotation_type == OMAP_DSS_ROT_VRFB)
+	/*
+	 * Take the length from rg as well: fix->smem_len can already
+	 * describe a different region if OMAPFB_SETUP_PLANE has run.
+	 */
+	if (ofbi->rotation_type == OMAP_DSS_ROT_VRFB) {
 		start = rg->vrfb.paddr[0];
-	else
+		/* the 0 angle view, as mapped by omap_vrfb_map_angle() */
+		len = 0;
+		if (rg->vrfb.vaddr[0])
+			len = rg->vrfb.yres * OMAP_VRFB_LINE_LEN *
+			      rg->vrfb.bytespp;
+	} else {
 		start = rg->paddr;
-
-	len = fix->smem_len;
+		len = rg->size;
+	}
 
 	DBG("user mmap region start %lx, len %d, off %lx\n", start, len,
 			vma->vm_pgoff << PAGE_SHIFT);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-21-b819223c838d

Best regards,
--  
Shahak Morag <smorag@akamai.com>


