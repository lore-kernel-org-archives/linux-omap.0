Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441028;
	b=YmiviLHaotB5cYooNiV+WQ2tMPa8xkDLUKDuyXuYF/2o6fSMDDdW8TOcl6XI2f5R7YF+
	 4q+a9KeKsFhGAZUbKmD9U4nboVA7xT0RVhNm+8kq1A76cRfNddpdUrUcCmTJUzbvlSw5o
	 OTapbxBfLKlaPzHfWXuVNT1zSKi9VnrY6yLEYeHpcW1G4pnXvkTUDJPOwZU5HjDF2ON9N
	 FXGTo5FUPqWT2EHmEs5vsziI3SuhTmiWWQ+3iHxRt9lTpHmBdCyM3q06OQ3vDapaqwRn4
	 o07fnBJMkIjryj9jUWmZhyXM9Bbte1rBu0JaV0D8H+OZW9BE7Lxu/BXOkGXaKDwuD/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WY9aYcXOrZHZ4clX6RR9sICYnuwv8vwX/dN8KwASSDs=;
	b=Wtj42zoMRtfJFZKN7dDI0Qr+eaeflS816idbhyv5uJUSn4HpXk1erI0T8IfoWR2pH3Lq
	 qeMhNpiF3+IrWkTydju0802S9OtJ69Nr87gujbDpXd2Eye0hTYrTYfZky+p+NUfoBrKOR
	 sGIsCbNwwS0u7OErpsi2Z6kLa9JYKOPYGtafSOBXSU69l7pzfgVHvXPOcqsG/k40HZAQx
	 W/mVpc9yRKyfdKdbX1P+6t3Yf3muqppFU8Z6iY9MrKWzi1xtDRS/3shHMgylHNYn8CDEG
	 Im20kzOq7AlaN3gG5HF+N0MQOdSQ1pRTlJkRv+VgJTgjAIuTW9pwOAx/pYRBQN6j3/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GetYmoJb;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C17606A321
	for <linux-omap@vger.kernel.org>; Wed, 16 Dec 2026 17:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C17606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GetYmoJb
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38431138772so2925832eec.1
        for <linux-omap@vger.kernel.org>; Wed, 16 Dec 2026 09:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797441027; x=1798045827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WY9aYcXOrZHZ4clX6RR9sICYnuwv8vwX/dN8KwASSDs=;
        b=GetYmoJbhknz1MwASkTm08cVqnoBENjHrLNjDC9iEyJaq+eX/zzqyKuIhyu2N8blog
         HfyEdwUtTIY3oHgpTDmFzDoRKSEIQMPgbToz4Qm1PBV6BLFPyWEC3dDUG2a2I6eWk/SU
         EF1QmHhcX4Oygw56rpPx/fsKvhkACdIWKFM3JEPnhboQaSOdr9ufXTtDVnd9y6U1Fgid
         AHqg0wwaP2gB1XVBlFdDa6P2NSkMud0Ax2Tr14+E/Sjm/BYcsM3WwMVqOUN2/dJ0PYV3
         YJdWdKqjmcS4AWXhP5ogkJHaUezrL5ro5wP9CKoEps/dJbdKAOo2k6iZ/CGIN3PgtMye
         dBBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441027; x=1798045827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WY9aYcXOrZHZ4clX6RR9sICYnuwv8vwX/dN8KwASSDs=;
        b=0R1VOqGJoZbY/f/5M8BYFPcqA2EGpEYXjyMyNbBXhB+Oi/3fPX4bbOpd/Pn0ED7HZQ
         W7SvI+RUyf+kAMjHzS3PQ+95dKq42poqyTteut9KIkleWw1k9z02dK5OPaXW5h9vKFhP
         qdlaoSrnskZ6aSLnguHnd3SuEGsD6DW9ZvXPRiMkDrIBr0J80DeRhQ5r0mNbkeUA+HsV
         0SmTuvT3bXZ5TOkXCTCuKgU9Y8eceZJpJJcChHp9xcspILZR1mZmJh9eP+3FOzBruzJj
         9SknG1n94dXb9aBe+QdBHeVgnvqUoJoOxLQdV4KeAwTVXgfNW957uo9MgKK2g26Am0kN
         JDGQ==
X-Forwarded-Encrypted: i=1; AL+hErF45Mcj61hX1Qd1JzBfXmP1mAl9WjRUXz7AI11seKoYZrVMrvGQpcdaTd5ZUz/AFfHtD58lO6x3aamV@vger.kernel.org
X-Gm-Message-State: AB4q+uFUenLBddvu8/7Rcma9Ll2DgpheuiWboZxbDfodkq/W5KN/Oxyk
	lI9lz2tfNLAMflM4IN8JSccGswVLqb26AKFA0Y6sm0FW+ozOUpo6iKAs0Zno
X-Gm-Gg: AZFdTZe3atqD97rfeik9vo68Aw/U5ojBP7b8yDuh1CUKtmgFx2TDnytPOvEmBPegl4w
	7xE2rxkJh/CHbnaJwAxKxuNM0h25NL42IzdocceZD3tGzj3xIty2KuHqhsQoqc/fOPMoQIKxRAa
	Clop4SrCpXy+I6MsXPk0oMBmBZcbyV7cCwZB0nInXUVvy0+SeDc/acoTlQxeW7IK0N2sZclLp7n
	AbJyklFRf7xZI+gQh8cCz0vq4eaDcg989XqOPvQ2pz6HP/UOHqaz4nauTdn8rNUPdlHHRQK6IJQ
	4ZLmputGvPzPRVaT5ib0kkLYpmGB/G9PDwNAWeT631Tgy3MsUAbXgZL1AXV2qsIie4Gw08omNP8
	Sq5YtoL6ZvlYD3lgxe9FEnN0a9wyStCaz2R4lfSMEsivhQ3vbsp7ICe/EuKYvMFzk2ZVNSkQnTJ
	4vEd4yeUIJlqW0WXSTXie1orBthkbuJV7YMkpJZE1OTIltOfNZEI3MC/zpI0KQmZg8LmeW5+tAV
	kj6J4067xLbqFutogy50ITjwXhX8Ymltc+X/wgDF67KqiVAaGnEF+X2CkGyWNM5tT1BjPpAlGBT
	k4Tk7Uf6TI6Mtup32WhBxt7+yAx7C6CR1BbhcF7eYzN9QFzKlla8XLfh+o4yYt24jDdm9CnnJV5
	Q8IetFvzVIcq4EEPJTEcuAX0SOQFtHna+Zn8=
X-Received: by 2002:a05:7301:9c84:b0:387:2e08:8085 with SMTP id 5a478bee46e88-38a54356fccmr4323911eec.31.1797441027145;
        Wed, 16 Dec 2026 09:10:27 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm13703597eec.26.2026.12.16.09.10.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 09:10:26 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Nishanth Menon <nm@ti.com>,
	Santosh Shilimkar <ssantosh@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] soc: ti: pm33xx: Fix nvmem reference leak on every suspend
Date: Thu, 17 Dec 2026 01:10:20 +0800
Message-ID: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
X-Mailer: git-send-email 2.50.1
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

am33xx_pm_end() calls devm_nvmem_device_get() on the RTC class device
(&omap_rtc->dev) on every suspend attempt, am33xx_pm_begin() does the
same for suspend-to-RAM with off-mode enabled, and am33xx_pm_rtc_setup()
does it once per probe. Each call takes a reference on the nvmem device
and on the rtc-omap module and adds a devres entry to the RTC device,
which pm33xx does not own, and nothing in pm33xx puts them. They are
only dropped when the RTC device is deleted, so every system suspend,
which root or a user allowed to suspend can repeat, adds one more set
until rtc-omap is unbound.

Use nvmem_device_get() instead and put the nvmem device after the last
access to the scratch registers in each function. A failed lookup takes
no reference, so the error paths are unchanged.

Fixes: 5a99ae0092fe ("soc: ti: pm33xx: AM437X: Add rtc_only with ddr in self-refresh support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm (omap2plus_defconfig), GCC 14.2, W=1, CONFIG_SOC_AM33XX=y CONFIG_AMX3_PM=m (object only, no new warnings).
Not runtime-tested.
Trigger: every system suspend (echo mem > /sys/power/state, rtcwake) on an AM335x/AM437x board where pm33xx has probed with the on-chip RTC; root, or a local user allowed to suspend through logind, controls it.
Found by our LLM-integrated static analysis tool under development.

 drivers/soc/ti/pm33xx.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/soc/ti/pm33xx.c b/drivers/soc/ti/pm33xx.c
index 82979122417d..fa5cf828a091 100644
--- a/drivers/soc/ti/pm33xx.c
+++ b/drivers/soc/ti/pm33xx.c
@@ -276,11 +276,12 @@ static int am33xx_pm_begin(suspend_state_t state)
 	struct nvmem_device *nvmem;
 
 	if (state == PM_SUSPEND_MEM && pm_ops->check_off_mode_enable()) {
-		nvmem = devm_nvmem_device_get(&omap_rtc->dev,
-					      "omap_rtc_scratch0");
-		if (!IS_ERR(nvmem))
+		nvmem = nvmem_device_get(&omap_rtc->dev, "omap_rtc_scratch0");
+		if (!IS_ERR(nvmem)) {
 			nvmem_device_write(nvmem, RTC_SCRATCH_MAGIC_REG * 4, 4,
 					   (void *)&rtc_magic_val);
+			nvmem_device_put(nvmem);
+		}
 		rtc_only_idle = 1;
 	} else {
 		rtc_only_idle = 0;
@@ -305,7 +306,7 @@ static void am33xx_pm_end(void)
 	u32 val = 0;
 	struct nvmem_device *nvmem;
 
-	nvmem = devm_nvmem_device_get(&omap_rtc->dev, "omap_rtc_scratch0");
+	nvmem = nvmem_device_get(&omap_rtc->dev, "omap_rtc_scratch0");
 	if (IS_ERR(nvmem))
 		return;
 
@@ -328,6 +329,7 @@ static void am33xx_pm_end(void)
 				   (void *)&val);
 	}
 
+	nvmem_device_put(nvmem);
 	rtc_only_idle = 0;
 
 	pm_ops->finish_suspend();
@@ -452,8 +454,7 @@ static int am33xx_pm_rtc_setup(void)
 			goto err_iounmap;
 		}
 
-		nvmem = devm_nvmem_device_get(&omap_rtc->dev,
-					      "omap_rtc_scratch0");
+		nvmem = nvmem_device_get(&omap_rtc->dev, "omap_rtc_scratch0");
 		if (!IS_ERR(nvmem)) {
 			nvmem_device_read(nvmem, RTC_SCRATCH_MAGIC_REG * 4,
 					  4, (void *)&rtc_magic_val);
@@ -465,6 +466,7 @@ static int am33xx_pm_rtc_setup(void)
 			val = pm_sram->resume_address;
 			nvmem_device_write(nvmem, RTC_SCRATCH_RESUME_REG * 4,
 					   4, (void *)&val);
+			nvmem_device_put(nvmem);
 		}
 	} else {
 		pr_warn("PM: no-rtc available, rtc-only mode disabled.\n");

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
