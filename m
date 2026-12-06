Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598165;
	b=4XQjll0HVVNRX0bBDtwdvsOppbTVencXTQwTTim8/35ps5EJvg24VRW+JIQnC1ymz0Li
	 hVceAluInrS5UPL16i9UHwKqtqoUXL64wZRKfaN8XuoNhu8r1khj1+i9+yOD9L6bmVZoT
	 ERMW2eCfQD1vuHz5X0h0CVF84ah4XFOBhC1bFCiFoMizGC8MP5q1EGTTHbX98C5g19kv6
	 FgvxInH2jaWRbaH7miWYAbj2CN3V5uPM+aFCRlNAmIYM8fGRTc5KpAFNAsb1BSzDE236X
	 b9ZaDOtJIrfxM2IYlvXy3My6d1nKhG7OPcD0TIsDSZXCse5CSzAmL8tEqme6g5npJCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LX1P1hekGr4iddLEDJujiMZcW3qexD6p49A3e6u6obI=;
	b=dyH9QYLapxSJl54S2CYSB/oytmc5O62qyQioqNs7o+lai4PTeBdin6xRH3irQVWqn+Gg
	 r29iJJuuvGLzL+X/mA2GaMq2YUskcptCR0EYyOujL78qJmfAKwp+bUm+6ii3gIRaNWFHi
	 0pZbUM5dyq38g9Sf7H2BuixY7FuN95rFNxotggJH1wu51plGfUo3lkNY3BwSY8rmsiAl4
	 2Cjo4Per7KiTQ0AK7JeqZQD6jbcDDxB7cCHc1wEJpYQDc6tCI9vLhi/C5z0KLLSSbl+RH
	 2Zn3rDPmK+KcwxoPWOMMYaC6hBYPGH0IzK0V1jWTHXYmACT3RZAHaCKQByb0Ch4xgrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kneSQemD;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B04606A31F
	for <linux-omap@vger.kernel.org>; Sun,  6 Dec 2026 23:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kneSQemD
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so17321225e9.3
        for <linux-omap@vger.kernel.org>; Sun, 06 Dec 2026 15:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796598163; x=1797202963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LX1P1hekGr4iddLEDJujiMZcW3qexD6p49A3e6u6obI=;
        b=kneSQemDnQPCgecoug9IR1wNWr8Dvi9ELPEjS3F1hdyLlaYDqppGEcctGaTIBMAfu/
         7KQqGzah7HvpsWzSH8iY45JZGwvlx+Ini7aAeROecy3IU947tQKGb25LraE+cS2y91xO
         7Bc0ID5bUSHaB8iO6/JuVqPrnQYGySuT/yCL7aHtCE4p8Wjznm4UUt+RzgIvn5KIqL2C
         tswODzufiS0uMEtUBYlTHZPwRcyq80lqTTtn45TNrWUeResLEvi5tVJpJziMQncvTZwV
         uE829SWuepwj+ev7kafzcwRZ2aL4Ynya/iuOYSJ7a3Et36AjPOu3uSwfAMv7bKSdrXJL
         WK4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598163; x=1797202963;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LX1P1hekGr4iddLEDJujiMZcW3qexD6p49A3e6u6obI=;
        b=c/MCFE31MgAqrX+M4z9ZNDnXFunDGe2+cmOL1yJPWULnz8tWJyPCFV/LW8/vIXOi+e
         D3hA0s/TM1sDEU9VfkKSQ3k0giZbr1v+mtoVLRH9U9lE/sFkRiXgcntfi27gqGN+v1OR
         xVSSFcGTjkMNUnZXy8914oeQ6h7CtIRDn26l5VmFZVvnXtJ+afpkMGvUdGJG2o/L4zes
         2ltbOBqUFiShuSHXlpmUsnvAB+McSXxczBifHdVYxoA5aQXqY3rMbhIggObA1BlK692n
         5XebtiPnp5xFh30SJLB8fyTt8f7PgcqTr2glQK5JAiw7yNJUSv47HqsjTjZpoWht6XDc
         te6A==
X-Forwarded-Encrypted: i=1; AL+hErFXoPemDYg1xYucgBoS8kEApqfFkfbDYdg9yiLKHNVP03uL/rg+Q0tUeMf+/ra0TakAQVzSXyhf1Y85@vger.kernel.org
X-Gm-Message-State: APuU4Z8nLtF2D8uES+XM7fC86LV2VhDLPlx8o8+vgo+I5imJ9RoWHRUu
	kCr1E7o0u4tOe78crAwhBxftDGIza4kX9vy+ZcJ0vgS4CZWmCdyTONhg
X-Gm-Gg: AZFdTZf8ospfKb8Wi3I0XKK/2R0hLZ0CNiIleLRknaKzdFYfcQYoi1diCscHAFXEsKE
	pZhaVcnbZ3y28kTuV1O5yB6v/I78BzL2mIBe5cehCpuj0q22KcmrS1zioSHcmQI2EGh8QPzv13F
	Rb5cQ9erFAohA+qcLzOaTPn4tmy0NNi5H2t9ZWwKzPvcfWojebvyC8cjGNJcLwOoS75vIIcS1Ff
	KCReI6nWUFcPtzCGvOB+4mRj8487XQ+MjxsrVOgWgOhlbryuqqShn8QF1y1OsO4E6jB/10xUMQ6
	sobIEliQj2kiQGSvvmMSVLXgM4Njnn24k6Xl/FOF+Vc1U3M2WXSI40/Zj2k/JWLB1Vua2S7elVW
	fjIw2+oV7UFQFKZg15489OBFCpYzsVXtfqwfgjpBeETjow26dcgU9AR/21r8chE6JxeXlKN7k0u
	2SzkIGTC3hKNb9xPoKmTz/N8bw/DuOdNJ9Xaj6/qjEgmqDCYvZWVd92nNzxFUFlnNdNW5lCdBUD
	tdpkxcTiPWJeFkL14LNdLWgcalIjMwYi1zqs+N2XnT/ge7+p7DJg7W1NgDF7K5/FZDp/tRhM+X7
	iX8lDMEqlU9fe0Evpgx6C7zRXkCltRqIplojTBJGpUAb72fhXTfQFPk/7p1Lk8W3Su4euVqpcmY
	SMz8TMg5/hP20eEc=
X-Received: by 2002:a05:600c:34c3:b0:4bb:c483:ecac with SMTP id 5b1f17b1804b1-4bbeb6fcf2bmr173579295e9.3.1796598163380;
        Sun, 06 Dec 2026 15:02:43 -0800 (PST)
Received: from nixos-office (bl22-190-205.dsl.telepac.pt. [2.83.190.205])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm456770995e9.1.2026.12.06.15.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:02:42 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: lee@kernel.org,
	aaro.koskinen@iki.fi,
	andreas@kemnade.info,
	khilman@baylibre.com,
	rogerq@kernel.org,
	tony@atomide.com,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-omap@vger.kernel.org
Cc: Julian Braha <julianbraha@gmail.com>
Subject: [PATCH] mfd: remove unused tps65911 comparator driver
Date: Sun,  6 Dec 2026 23:02:39 +0000
Message-ID: <20261206230239.3574694-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

tps65911-comparator.c has been dead since it was merged in v3.0 with
commit 6851ad3ab346 ("TPS65911: Comparator: Add comparator driver").

In reviews to add the Kconfig and Makefile entries, it was expected that
its config option TPS65911_COMPARATOR would later be selected [1], but
this has never happened.

Let's remove this dead code.

Link: https://lore.kernel.org/all/BANLkTik7kNzrCs9yv2DxTZykWGLw_QDDnw@mail.gmail.com/ [1]
Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
 drivers/mfd/Kconfig               |   3 -
 drivers/mfd/Makefile              |   1 -
 drivers/mfd/tps65910.c            |   9 --
 drivers/mfd/tps65911-comparator.c | 175 ------------------------------
 include/linux/mfd/tps65910.h      |   2 -
 5 files changed, 190 deletions(-)
 delete mode 100644 drivers/mfd/tps65911-comparator.c

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c155f0..a86095394d81 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -1790,9 +1790,6 @@ config MFD_TPS65086
 	  additional drivers must be enabled in order to use the
 	  functionality of the device.
 
-config TPS65911_COMPARATOR
-	tristate
-
 config MFD_TPS65090
 	bool "TI TPS65090 Power Management chips"
 	depends on I2C=y
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index f8101d2a9ce9..b7d51244a835 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -216,7 +216,6 @@ obj-$(CONFIG_MFD_OMAP_USB_HOST)	+= omap-usb-host.o omap-usb-tll.o
 obj-$(CONFIG_MFD_PM8XXX) 	+= qcom-pm8xxx.o ssbi.o
 obj-$(CONFIG_MFD_QCOM_RPM)	+= qcom_rpm.o
 obj-$(CONFIG_MFD_SPMI_PMIC)	+= qcom-spmi-pmic.o
-obj-$(CONFIG_TPS65911_COMPARATOR)	+= tps65911-comparator.o
 obj-$(CONFIG_MFD_TPS65090)	+= tps65090.o
 obj-$(CONFIG_MFD_AAT2870_CORE)	+= aat2870-core.o
 obj-$(CONFIG_MFD_AT91_USART)	+= at91-usart.o
diff --git a/drivers/mfd/tps65910.c b/drivers/mfd/tps65910.c
index 6243b66b1b6f..736aef8e60fc 100644
--- a/drivers/mfd/tps65910.c
+++ b/drivers/mfd/tps65910.c
@@ -377,7 +377,6 @@ static struct tps65910_board *tps65910_parse_dt(struct i2c_client *client,
 	struct device_node *np = client->dev.of_node;
 	struct tps65910_board *board_info;
 	unsigned int prop;
-	int ret;
 
 	*chip_id  = (unsigned long)device_get_match_data(&client->dev);
 
@@ -386,14 +385,6 @@ static struct tps65910_board *tps65910_parse_dt(struct i2c_client *client,
 	if (!board_info)
 		return NULL;
 
-	ret = of_property_read_u32(np, "ti,vmbch-threshold", &prop);
-	if (!ret)
-		board_info->vmbch_threshold = prop;
-
-	ret = of_property_read_u32(np, "ti,vmbch2-threshold", &prop);
-	if (!ret)
-		board_info->vmbch2_threshold = prop;
-
 	prop = of_property_read_bool(np, "ti,en-ck32k-xtal");
 	board_info->en_ck32k_xtal = prop;
 
diff --git a/drivers/mfd/tps65911-comparator.c b/drivers/mfd/tps65911-comparator.c
deleted file mode 100644
index cc8545a972bc..000000000000
--- a/drivers/mfd/tps65911-comparator.c
+++ /dev/null
@@ -1,175 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- * tps65910.c  --  TI TPS6591x
- *
- * Copyright 2010 Texas Instruments Inc.
- *
- * Author: Jorge Eduardo Candelaria <jedu@slimlogic.co.uk>
- */
-
-#include <linux/kernel.h>
-#include <linux/module.h>
-#include <linux/init.h>
-#include <linux/slab.h>
-#include <linux/err.h>
-#include <linux/platform_device.h>
-#include <linux/debugfs.h>
-#include <linux/gpio/consumer.h>
-#include <linux/mfd/tps65910.h>
-
-#define COMP1					0
-#define COMP2					1
-
-/* Comparator 1 voltage selection table in millivolts */
-static const u16 COMP_VSEL_TABLE[] = {
-	0, 2500, 2500, 2500, 2500, 2550, 2600, 2650,
-	2700, 2750, 2800, 2850, 2900, 2950, 3000, 3050,
-	3100, 3150, 3200, 3250, 3300, 3350, 3400, 3450,
-	3500,
-};
-
-struct comparator {
-	const char *name;
-	int reg;
-	int uV_max;
-	const u16 *vsel_table;
-};
-
-static struct comparator tps_comparators[] = {
-	{
-		.name = "COMP1",
-		.reg = TPS65911_VMBCH,
-		.uV_max = 3500,
-		.vsel_table = COMP_VSEL_TABLE,
-	},
-	{
-		.name = "COMP2",
-		.reg = TPS65911_VMBCH2,
-		.uV_max = 3500,
-		.vsel_table = COMP_VSEL_TABLE,
-	},
-};
-
-static int comp_threshold_set(struct tps65910 *tps65910, int id, int voltage)
-{
-	struct comparator tps_comp = tps_comparators[id];
-	int curr_voltage = 0;
-	int ret;
-	u8 index = 0, val;
-
-	while (curr_voltage < tps_comp.uV_max) {
-		curr_voltage = tps_comp.vsel_table[index];
-		if (curr_voltage >= voltage)
-			break;
-		else if (curr_voltage < voltage)
-			index ++;
-	}
-
-	if (curr_voltage > tps_comp.uV_max)
-		return -EINVAL;
-
-	val = index << 1;
-	ret = regmap_write(tps65910->regmap, tps_comp.reg, val);
-
-	return ret;
-}
-
-static int comp_threshold_get(struct tps65910 *tps65910, int id)
-{
-	struct comparator tps_comp = tps_comparators[id];
-	unsigned int val;
-	int ret;
-
-	ret = regmap_read(tps65910->regmap, tps_comp.reg, &val);
-	if (ret < 0)
-		return ret;
-
-	val >>= 1;
-	return tps_comp.vsel_table[val];
-}
-
-static ssize_t comp_threshold_show(struct device *dev,
-				struct device_attribute *attr, char *buf)
-{
-	struct tps65910 *tps65910 = dev_get_drvdata(dev->parent);
-	struct attribute comp_attr = attr->attr;
-	int id, uVolt;
-
-	if (!strcmp(comp_attr.name, "comp1_threshold"))
-		id = COMP1;
-	else if (!strcmp(comp_attr.name, "comp2_threshold"))
-		id = COMP2;
-	else
-		return -EINVAL;
-
-	uVolt = comp_threshold_get(tps65910, id);
-
-	return sprintf(buf, "%d\n", uVolt);
-}
-
-static DEVICE_ATTR(comp1_threshold, S_IRUGO, comp_threshold_show, NULL);
-static DEVICE_ATTR(comp2_threshold, S_IRUGO, comp_threshold_show, NULL);
-
-static int tps65911_comparator_probe(struct platform_device *pdev)
-{
-	struct tps65910 *tps65910 = dev_get_drvdata(pdev->dev.parent);
-	struct tps65910_board *pdata = dev_get_platdata(tps65910->dev);
-	int ret;
-
-	ret = comp_threshold_set(tps65910, COMP1,  pdata->vmbch_threshold);
-	if (ret < 0) {
-		dev_err(&pdev->dev, "cannot set COMP1 threshold\n");
-		return ret;
-	}
-
-	ret = comp_threshold_set(tps65910, COMP2, pdata->vmbch2_threshold);
-	if (ret < 0) {
-		dev_err(&pdev->dev, "cannot set COMP2 threshold\n");
-		return ret;
-	}
-
-	/* Create sysfs entry */
-	ret = device_create_file(&pdev->dev, &dev_attr_comp1_threshold);
-	if (ret < 0)
-		dev_err(&pdev->dev, "failed to add COMP1 sysfs file\n");
-
-	ret = device_create_file(&pdev->dev, &dev_attr_comp2_threshold);
-	if (ret < 0)
-		dev_err(&pdev->dev, "failed to add COMP2 sysfs file\n");
-
-	return ret;
-}
-
-static void tps65911_comparator_remove(struct platform_device *pdev)
-{
-	struct tps65910 *tps65910;
-
-	tps65910 = dev_get_drvdata(pdev->dev.parent);
-	device_remove_file(&pdev->dev, &dev_attr_comp2_threshold);
-	device_remove_file(&pdev->dev, &dev_attr_comp1_threshold);
-}
-
-static struct platform_driver tps65911_comparator_driver = {
-	.driver = {
-		.name = "tps65911-comparator",
-	},
-	.probe = tps65911_comparator_probe,
-	.remove = tps65911_comparator_remove,
-};
-
-static int __init tps65911_comparator_init(void)
-{
-	return platform_driver_register(&tps65911_comparator_driver);
-}
-subsys_initcall(tps65911_comparator_init);
-
-static void __exit tps65911_comparator_exit(void)
-{
-	platform_driver_unregister(&tps65911_comparator_driver);
-}
-module_exit(tps65911_comparator_exit);
-
-MODULE_AUTHOR("Jorge Eduardo Candelaria <jedu@slimlogic.co.uk>");
-MODULE_DESCRIPTION("TPS65911 comparator driver");
-MODULE_LICENSE("GPL v2");
-MODULE_ALIAS("platform:tps65911-comparator");
diff --git a/include/linux/mfd/tps65910.h b/include/linux/mfd/tps65910.h
index 3813fc9c2b55..b52eb9a16bfe 100644
--- a/include/linux/mfd/tps65910.h
+++ b/include/linux/mfd/tps65910.h
@@ -869,8 +869,6 @@ struct tps65910_board {
 	int gpio_base;
 	int irq;
 	int irq_base;
-	int vmbch_threshold;
-	int vmbch2_threshold;
 	bool en_ck32k_xtal;
 	bool en_dev_slp;
 	bool pm_off;
-- 
2.56.1

