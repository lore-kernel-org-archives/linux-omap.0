Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050395;
	b=4srFMMg3XgD6Qn1PJ2uZT290JswUA1Fneg4nLHe85t6zjG86WaTsTIL+my7i/GButJ57
	 Zzw/BViIkCZjaxO1iG2is4lgNQqddnjxBAC2fjqPddfTj3Xc8DfRgFF7jeiOliOC6g29l
	 Xz6DxXTRH5AtYc1MCsmihokQKrolxpDT18zPzF/lpQl9E4DmtMWMIl6t+jNQg7w6VfbVs
	 vPkh3vhJKRqDgDe11o0Z7dtOuWRPSaSIoWjvX/25qzNJADVO8N588GNvMnqxzL53ewfe4
	 vgZXESX1xklREvwMv+ttNq65KO8shot9On6zTcFVB68Gh0/nOPnN01BmkZUg11XHWHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050395;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=uojRAauHgvkT+Lg8zJzPDwoDwFVBMhJ5s3jHNMbqS98=;
	b=TA4CsdVrDkEOeX7fjVPIUIsFz9XxyIkXff96PZkZrv6Q9IpVKJqcnV30nOV6bRp5H5Ep
	 QLjR+RQmhO310AgDg6ZUsgHqf4nUEXdgdK1Sx19dBXdaj6sror2tYWtyI5clP34IGgg/d
	 sKTNzMOLmOW+Gxf0AHyAaQdCUIM4W0nkF7nrFkajj/hkctjfyKTfQtWiWUFUBC5lrpipU
	 UQ9DZG8mVEScKzjRd/8sdxt5oCZtV8mXQ2XAFScBRtQEM+HWPxnlY67Rky+T8KjzJLKO4
	 OdDkc5peMV5H9ANfmgBCKNeBlVQ2Rj29y5vilE3kCzsqNrXLppudcXjfOhYPw5nR3gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TNQJoq4K;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314C5606A31A;
	Sat, 12 Dec 2026 04:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 314C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TNQJoq4K
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa1ac12;
	Sat, 12 Dec 2026 12:39:50 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: jarkko.nikula@bitmer.com,
	broonie@kernel.org,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-omap@vger.kernel.org
Cc: sen@ti.com,
	tony@atomide.com,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: ti: omap-mcbsp-st: init st_data before exposing st_taps
Date: Sat, 12 Dec 2026 12:39:48 +0800
Message-ID: <20261212043949.2933745-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2688cd8c703a1kunm4613e3b7103347
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQxkaVh8ZTxhMHkhJHUIZQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=TNQJoq4KdCpkRE3jcot63FuoaX9ajhKf4enPGLfBoA0XoNrMv5zLtCRDQTywWWUawd+S6nkt78jHj18yOz2cX12vGw9Kl6KwDeDQMZvjfXa8oJzpYowo3AbpAG7jTPUGBbOedvqWNw/W7ESlWIl2VOAtSi6nNs/ezHRxaGz4ARY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=uojRAauHgvkT+Lg8zJzPDwoDwFVBMhJ5s3jHNMbqS98=;
	h=date:mime-version:subject:message-id:from;

omap_mcbsp_st_init() publishes the sidetone attribute group (st_taps)
via devm_device_add_group() before assigning mcbsp->st_data.  sysfs
attribute callbacks are reachable as soon as the group is created and
do not take any lock held by the probing thread, so during that window
st_taps_show() and st_taps_store() dereference mcbsp->st_data, which is
still NULL.  Writing st_taps then memsets address 0x12 and stores 0 to
st_data->nr_taps at 0x114, causing a kernel oops (NULL pointer
dereference, Oops: 0002) in st_taps_store; reading it faults the same
way in st_taps_show().

BUG: KASAN: null-ptr-deref in st_taps_store+0xbf/0x1c0 [snd_soc_omap_mcbsp]
Write of size 256 at addr 0000000000000012 by task sh/80

Call Trace:
 <TASK>
 __asan_memset+0x24/0x50
 st_taps_store+0xbf/0x1c0 [snd_soc_omap_mcbsp]
 kernfs_fop_write_iter+0x1d7/0x280
 vfs_write+0x602/0x7d0
 ksys_write+0xc9/0x160
 </TASK>

BUG: kernel NULL pointer dereference, address: 0000000000000114
Oops: 0002 [#1] SMP KASAN NOPTI
RIP: 0010:st_taps_store+0xd3/0x1c0 [snd_soc_omap_mcbsp]

Assign mcbsp->st_data before the attributes are published, and clear it
again if devm_device_add_group() fails, so the pointer is only non-NULL
while the attributes exist, matching the previous error semantics.

Fixes: d912fa925584 ("McBSP: OMAP3: Add sidetone feature")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 sound/soc/ti/omap-mcbsp-st.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

Tested on Linux 7.3 with KASAN and LOCKDEP enabled, the driver built
out-of-tree for a 2-CPU x86_64 guest.  With the unmodified driver, a
write loop racing the McBSP probe hit the window - only a few
instructions wide in the in-tree code; the unwidened window was not
exercised - widened by a kretprobe that busy-waits 1 s after
devm_device_add_group() returns, on a platform-device stub registering
the "omap-mcbsp" driver - and faulted in 3/3 runs.  In a negative
control, the driver was rebuilt with only this change applied (the
kernel, the stub and the kretprobe module unchanged) and the same loop
ran 1241 times inside the same widened window with no fault (1/1
run).  The addresses and offsets above are from this x86_64 build.
No new build warnings with W=1 and with the default options.  The
patch was also applied to torvalds/master b83b037f934ea2bc and is
clean under checkpatch --strict; it was not runtime-tested there.

A reproducer (the platform-device stub and the window-widening
kretprobe module) is available privately on request.

diff --git a/sound/soc/ti/omap-mcbsp-st.c b/sound/soc/ti/omap-mcbsp-st.c
index 7c0c23296ec4..fa44bfd76636 100644
--- a/sound/soc/ti/omap-mcbsp-st.c
+++ b/sound/soc/ti/omap-mcbsp-st.c
@@ -348,11 +348,13 @@ int omap_mcbsp_st_init(struct platform_device *pdev)
 	if (!st_data->io_base_st)
 		return -ENOMEM;
 
+	mcbsp->st_data = st_data;
+
 	ret = devm_device_add_group(mcbsp->dev, &sidetone_attr_group);
-	if (ret)
+	if (ret) {
+		mcbsp->st_data = NULL;
 		return ret;
-
-	mcbsp->st_data = st_data;
+	}
 
 	return 0;
 }
-- 
2.43.0

