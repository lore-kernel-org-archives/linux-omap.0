Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672106;
	b=B9lk3y5DFjGJu01AtPan2bZQoO0Y1gvMd+Opx3TXZO4O3Kjynf8Dp1MCI9Wap0ntmB1M
	 NPM0XMrfUcWx2xPzAkj9L3poIyMnjR6kIxF8HRdnUdhGc31dWy1paUH1klMsCReJ6SQVr
	 m0UwF4EfRUv3PZInrPUrF4/2p5qQI28IIJFII6wd9ediiI1b8ADAI9WHsjV9CI8m+v8oX
	 uRdQ9n+8gMGXyxu1FfzuLzgS64jnIuhyhBXm4KhrRzEiWcgUGQnXaXyTvf8p+gbAxB6F4
	 ke585TFoXDpiTxNk2Tm5RS1AB6wQs371PGrZFYHQydaBuznqvNan+VYBouNKcJeu5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672106;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=8XGFDxhdYuqpC3use9kEM9LIjKx4iphQnmlag/bd6fo=;
	b=Zz/TH/WXhcmdcUXhIshyis4i5ESeT0LrULr2GaGh9ko29qVRwzZACQ2Obu5TYXQsDaUS
	 cbn0qlyPtvWmoik71wdney5UfwBO6nmfLIgBTcSiAOK1QmNhOb9VXzBunQQ1C3DYNMcZv
	 dukpwsiQvHDlxWvHosonX3S+aJHwr1h/8uQLXWVbvCQ/HXwC7Pd5EJZWc/TtuBSQdaTVT
	 Jh03ErRdFTyvjejdv+izIUFBUmJ6YLyEc9aexTajdPseTt2rySSkZ9vyY6lkfb5irGBUn
	 viDiAqE2/RfA0oUZqYFpAWfLtewDfDhuebl9CJncAAjMUVd1zqEes3SObsa/tKT4FYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=qwkEDOC1;
	arc=none smtp.remote-ip=185.136.64.226
Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1933C606A32F
	for <linux-omap@vger.kernel.org>; Mon,  7 Dec 2026 19:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1933C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=qwkEDOC1
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261207193454e6fb18e9bd00020713
        for <linux-omap@vger.kernel.org>;
        Mon, 07 Dec 2026 20:34:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=8XGFDxhdYuqpC3use9kEM9LIjKx4iphQnmlag/bd6fo=;
 b=qwkEDOC1+5uu+3TtkOizx51kTx6TEPZX+gXXpPT/H4+vKuyU/n99yNkLF0ZVI2lSM4SLoC
 rQbAWwmKrFxVdPKIU+BwFXPbnBJmum14ZN4LYD8oKAPtErPXi7wvKcD/WDRymqQMcbURJATY
 6DSKEBmI1gvcG8ytvB1k3qqo8VPCmY39nsNK9mhu77yRAlB9IHZDos5gDjYRR7f1izp8B7z+
 3DUP7cIpcnVQbmwsw/Oo7uEyLPMIT8XGCKY3QXOb7/bndaucrY0+o90uIZM4DIdugoudvtnb
 LuvT5aZ9kTci6bf+uh8GC44zgdhk8npr8ev5Ul4y3wRhwlf3t0Jzvbdg==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: Tony Lindgren <tony@atomide.com>,
	linux-omap@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Diogo Ivo <diogo.ivo@bootlin.com>
Subject: [PATCH] bus: ti-sysc: Express the deferred init idle delay in milliseconds
Date: Mon,  7 Dec 2026 20:34:49 +0100
Message-ID: <20261207193452.2234511-1-alexander.sverdlin@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

Modules tagged ti,no-reset-on-init, ti,no-idle-on-init or ti,no-idle
(and the stdout-path UART, which gets the first two quirks implicitly)
keep their init-time runtime PM reference until a delayed work drops it.
Since commit 76f0f772e469 ("bus: ti-sysc: Improve handling for
no-reset-on-init and no-idle-on-init") the delay has been passed as a
raw 3000, which is in jiffies.

ARM leaves the "Timer frequency" choice without a default, so it falls
to HZ_100, and neither omap2plus_defconfig nor multi_v7_defconfig has
ever set CONFIG_HZ. The effective delay has thus been 30 s for in-tree
configurations. With a different HZ it varies, down to 3 s at HZ=1000.

The delay only postpones pm_runtime_put(), so for most modules it is a
power matter. It is user visible for the watchdog, though: the WDT
module_disable quirk stops a bootloader-started watchdog when the
module idles, so for a watchdog not reset on init and not claimed by
omap_wdt this delay is how long the bootloader timeout keeps running.

Keep the established 30 s and make it independent of HZ.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/bus/ti-sysc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/bus/ti-sysc.c b/drivers/bus/ti-sysc.c
index a55d12f7ec70c..5eebc69174816 100644
--- a/drivers/bus/ti-sysc.c
+++ b/drivers/bus/ti-sysc.c
@@ -3257,7 +3257,7 @@ static int sysc_probe(struct platform_device *pdev)
 	if (ddata->cfg.quirks & (SYSC_QUIRK_NO_IDLE |
 				 SYSC_QUIRK_NO_IDLE_ON_INIT |
 				 SYSC_QUIRK_NO_RESET_ON_INIT)) {
-		schedule_delayed_work(&ddata->idle_work, 3000);
+		schedule_delayed_work(&ddata->idle_work, msecs_to_jiffies(30000));
 	} else {
 		pm_runtime_put(&pdev->dev);
 	}
-- 
2.56.1

