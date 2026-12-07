Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626898;
	b=mijbVLwnQR1NFfKZxP0g7/0ve3ulR89jUO0GGzPxo+EIR1b0zdwaQvR/OwiMUL2wTFU8
	 6PJNlj8gFZK6Nhdt76gvAXjm8qyrXzjKXMGWu6r+IYtvQiEJgSXo1KA90WFBs0EgEyBRA
	 93ZIPueFht3W/EooUmmi1j8E8TYxJgYocyNDchbmuQahF/4GQoRYUwnJQWsSdWMkmSj9x
	 4pzBlWV5hIAoHNDqfhcwJiHIjNYyNzm7/MirSMZxg7IS2VGJQ8ifnGhWZAb9IFbZTb3Ab
	 fcFkPZ/BRmmu4sjj9EY3kLqq7WqTwjwnSVNzhUhSWtmqBE1uBpeirAXlz/hagkwoCyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QhT8D+2/E8l2MV32eenTtlbkBdDkofWPuG6FV62giYw=;
	b=Hbh6MxF+rxBglzsEx+aG/lw1gd/3O1UlZNXFa8UpCZj39MDT4eONUbrwIBCElirX4sVs
	 HouG9QH/6lFfbxAKWATn1QIKtKsQdn5gGP6tM9i22Ds7xDdpX4BnWqP1cpplQyzFfzRRx
	 YidOgSgMF12KkfXxUQV9DZ197HZ+151vuD+a9N21pFeG4OfEFPTqhL2Q/5cGjri3n65KV
	 lIPU0NoFCqwofQmca6r9nLQ/Az1yo9GjFynbfS4OdoaJDQMQVx7FYOxbX+7wC6B9ilgRK
	 D/rNpwm3uvIs2FmdmPq1P1Y7IPSMn8i0TfdrYxKNvRshDfhZDEoeko1L+fARaC+s/yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RptckGhr;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1344606A31F
	for <linux-omap@vger.kernel.org>; Mon,  7 Dec 2026 07:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1344606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RptckGhr
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04fab527eso27192675ad.0
        for <linux-omap@vger.kernel.org>; Sun, 06 Dec 2026 23:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626897; x=1797231697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QhT8D+2/E8l2MV32eenTtlbkBdDkofWPuG6FV62giYw=;
        b=RptckGhryA/K1baTZF82PpubSJmDUDMOQDiGvQ0q+9ITSr0Jbuscn/hRgjDa1rrRd3
         bSoviQcdo2bWpLKuhGAsiRYs9IuXRLV/V0KL6PDECRFdB/QaVPxIlVsaOAroe17D2/ZT
         wjFg3T0eqNdRT+JMuU66LafvdnYCxj9Z6aaHLEHhVGWKO8WvX04aUDvAX3xWMYF1lM+7
         l7ExWOMEQpOUwuLscjdYE7r3B8oLlXZS+eA9bhJWchUqusZKK+Bwe2/7sU85kUWGfeVC
         TF65icDJOJY4YZIag0iDP2q0B19crwyD/lGye5gXrUR2BxLS6x18ySn7h+P9OdE472Cy
         2MmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626897; x=1797231697;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QhT8D+2/E8l2MV32eenTtlbkBdDkofWPuG6FV62giYw=;
        b=1o0HkkQQlgMuFoq83zzLTw0y+Ts5ZFGj6NYMOUkKSMLkN9i5cGkbBNZBA+N6rtmLiY
         z5w+K2pYulypEySb6vN3YMDFS3+G4F07cvnlXeabW6kKDbJvRlJHpC9XxHdlBwjhdWdf
         FLXbRWIQpMVuAfuu+4KbkvXBkWYoCdSWtsvEYdJ+Z3cWzFH453zQW924W0yd+EvcTKKV
         OSAKj3V1hPd75EdjI68ILtAgptBaTWk5vidX6Y34jbolowUsX38cPHjbSu9tQltXqbm6
         DJ0YDWaPC6PZT7t+43GcTZJIyWAY0z4IWa44YHiH6fqQVp744ZQGQouAwIFUtIoP5dgq
         LKxA==
X-Gm-Message-State: AB4q+uGYli9J83AoOO4lb+9WOHdknammgVgGTXe0rzOrE1mbshJXTTvW
	RjS1FFE+XJuzUlzYvWItiMRiFrHaYq2dmmdQux7YLwepv0QlTb9Pxh2S
X-Gm-Gg: AZFdTZdDIqiOJdn9hpp0JEs1XvlAvU5i3cM1vLIkWwH99E1X/m8Z9E/rj6i9uk4y+9t
	sBL2NIeDhg/3c93SzoRacQCKYrLhbHQPhM3JK+jhz6CsAGFjkYCpt99JSLgdozL60ST46I5LYc1
	DQI6/lDmuLudzMS7I+rdablyTIDxnU3X6WcYcW7OwX3/Y08mEXIUNWtSGlBab0k6ZvXCMbNTrfe
	L5hy1zTuCEUW5fj9iopjFZejDayZJiyw+eYsHjrq/EbVe0vn1FA6kzPnnX/eOYkN//6pHP5D034
	pJ95O4GAVx9cO1Fu9ZmjrKLKiHN9PSWCV8kYp7yXIPn+jnVz5ATro9Qt8oHLEkkxaBmRyQPit/W
	hJjnfvQRLWSNSnV/ZQYHzyvwOurZEBA4Fl/CD0WcOwBbTPRkd6BTAJpFJ7RXfXPBxygYxmfPKTK
	Yk5JlDkwS/7nxH9m2Q6pMnJHLalCxTGR8AzmVpJjnWdRNeGM6tCK10YMhviNSzm+fgW3XRvaF0W
	CWTmC4hq9+1KIXL1vVCh+zvedi7TOOKJAyeAVKbCGRiXsvrWM87gPhXYJHAFO4RSOMWqRIc+k/N
	7Ce+jfqzLmjSFqYBWbi2qOE8uDHyne4/Fry5R1YT/CjLrB7wzmebsWnnpqNZke/7oxdG6DWNXfX
	GWFJzFURL4OGCRRATAS9U/SjrlLd7iDzSlBSTjlWPhJ8q/yI=
X-Received: by 2002:a17:903:40d1:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f1ba22990amr97650925ad.56.1796626896939;
        Sun, 06 Dec 2026 23:01:36 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm44264925ad.29.2026.12.06.23.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:01:36 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>
Cc: linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] bus: ti-sysc: remove device from restored_modules on remove
Date: Mon,  7 Dec 2026 15:01:30 +0800
Message-Id: <20261207070130.2593802-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

For devices with SYSC_QUIRK_REINIT_ON_CTX_LOST, sysc_probe() allocates a
struct sysc_module pointing to the devm-allocated ddata and adds it to
sysc_soc->restored_modules, which sysc_reinit_modules() walks on
CPU_CLUSTER_PM_EXIT.  sysc_remove() never unlinks or frees this entry,
leaking the node and leaving a dangling ddata pointer once the device is
unbound.

Since sysc_context_notifier() runs under cpu_pm_notify() RCU read lock,
convert sysc_soc->restored_modules to RCU list helpers and call a new
sysc_del_restored() at the start of sysc_remove(), waiting for
synchronize_rcu() before freeing the entry and tearing down the device.

Fixes: 9d881361206e ("bus: ti-sysc: Add quirk handling for reinit on context lost")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on arm64 (ARCH_K3=y, TI_SYSC=y).  No physical TI
OMAP/K3 hardware is available; tested in arm64 QEMU (CONFIG_CPU_PM=y +
KASAN + PROVE_RCU + lockdep) by compiling ti-sysc.c directly against the
in-kernel cpu_pm notifier chain: unpatched hits KASAN UAF in
sysc_context_notifier() via cpu_cluster_pm_exit(), while patched runs 60
remove cycles and live cpu_pm_unregister_notifier() cleanup with zero
warnings.  Note for older stable backports: sysc_cleanup_static_data()
relies on cpu_pm_unregister_notifier() calling synchronize_rcu() (commit
61f7eee7d466).
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/bus/ti-sysc.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/bus/ti-sysc.c b/drivers/bus/ti-sysc.c
index 12285ad9ef51f..c48e4189790e8 100644
--- a/drivers/bus/ti-sysc.c
+++ b/drivers/bus/ti-sysc.c
@@ -20,6 +20,8 @@
 #include <linux/cpu_pm.h>
 #include <linux/delay.h>
 #include <linux/list.h>
+#include <linux/rculist.h>
+#include <linux/rcupdate.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
@@ -2421,16 +2423,17 @@ static int __maybe_unused sysc_child_runtime_resume(struct device *dev)
 	return pm_generic_runtime_resume(dev);
 }
 
-/* Caller needs to take list_lock if ever used outside of cpu_pm */
 static void sysc_reinit_modules(struct sysc_soc_info *soc)
 {
 	struct sysc_module *module;
 	struct sysc *ddata;
 
-	list_for_each_entry(module, &sysc_soc->restored_modules, node) {
+	rcu_read_lock();
+	list_for_each_entry_rcu(module, &sysc_soc->restored_modules, node) {
 		ddata = module->ddata;
 		sysc_reinit_module(ddata, ddata->enabled);
 	}
+	rcu_read_unlock();
 }
 
 /**
@@ -2479,7 +2482,7 @@ static void sysc_add_restored(struct sysc *ddata)
 
 	mutex_lock(&sysc_soc->list_lock);
 
-	list_add(&restored_module->node, &sysc_soc->restored_modules);
+	list_add_rcu(&restored_module->node, &sysc_soc->restored_modules);
 
 	if (sysc_soc->nb.notifier_call)
 		goto out_unlock;
@@ -2491,6 +2494,26 @@ static void sysc_add_restored(struct sysc *ddata)
 	mutex_unlock(&sysc_soc->list_lock);
 }
 
+static void sysc_del_restored(struct sysc *ddata)
+{
+	struct sysc_module *restored_module = NULL, *pos;
+
+	mutex_lock(&sysc_soc->list_lock);
+	list_for_each_entry(pos, &sysc_soc->restored_modules, node) {
+		if (pos->ddata == ddata) {
+			list_del_rcu(&pos->node);
+			restored_module = pos;
+			break;
+		}
+	}
+	mutex_unlock(&sysc_soc->list_lock);
+
+	if (restored_module) {
+		synchronize_rcu();
+		kfree(restored_module);
+	}
+}
+
 static int sysc_notifier_call(struct notifier_block *nb,
 			      unsigned long event, void *device)
 {
@@ -3071,7 +3094,7 @@ static void sysc_cleanup_static_data(void)
 	mutex_lock(&sysc_soc->list_lock);
 	list_for_each_safe(pos, tmp, &sysc_soc->restored_modules) {
 		restored_module = list_entry(pos, struct sysc_module, node);
-		list_del(pos);
+		list_del_rcu(pos);
 		kfree(restored_module);
 	}
 	list_for_each_safe(pos, tmp, &sysc_soc->disabled_modules) {
@@ -3275,6 +3298,9 @@ static void sysc_remove(struct platform_device *pdev)
 	struct sysc *ddata = platform_get_drvdata(pdev);
 	int error;
 
+	if (ddata->cfg.quirks & SYSC_QUIRK_REINIT_ON_CTX_LOST)
+		sysc_del_restored(ddata);
+
 	/* Device can still be enabled, see deferred idle quirk in probe */
 	if (cancel_delayed_work_sync(&ddata->idle_work))
 		ti_sysc_idle(&ddata->idle_work.work);
-- 
2.34.1

