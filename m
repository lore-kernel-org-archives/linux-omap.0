Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026113;
	b=L4yPzFp31XvOR3eR4Oj6kedZMg9RMFoj7De4wp+DquJkuBfBf/H746UaMT9OSxr9/8UP
	 uXPbpe1igWvFwnrLwTgPgtTFZo6m6XgYmawLojI4D0mxvnMbVoakf5ShE/z6rLgQxRSo5
	 KZSOa8/OGFdsSLbwtOxB4SdJ3SuEMEHNOaX+b+kLaNKn0XnxmdwDFq5mpogilD+42YMLD
	 Im7KdVN35/4+4FnD67YrE/iPdPw/kpNRBCfVg1mbOtiNZsFBKhgHjJqcN7tXfU+2Fum58
	 1VWNC3iWQ/luUXUfbak2rE7r0cnCVOdZkytkqBL+2dEbQvA/tgPwDwl/WFV1SF2sfng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026113;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=t+jL2kZNi1HBhbdXn2PTg+TJ0FDqMXHdz4SBFPt5KDk=;
	b=4JNaGH2rb5YDXKZbhZ8z/l1Deb68OtUvcOFYjLYS7JexflTpYLxD57dtcm9BQ7FixiGd
	 sj2w9cwUwhWh9HxzcTfIqnSUlENOGQ5pyA1Edq2XpS08FV0lz4iszsRQTEk2ypYp4BgYr
	 FxQ82bkE9z2g8QAHN9Zr+XYyixYa36WtBoNMRYDvM4kHhOYcr+sgWF+JCU7Qw54iI03fQ
	 2JJjHslhsqGjbB4DzeiRG7HFkiqE+gIzltcFp7lzLXkIZ+aTfCt12tqEPgvxefGMn2M1N
	 0uYQK2LR+PB4TOzxlx5mzwWLO94obmsj+S0cNMyCyb9FifIMmx9hniPFz4lP71z1zEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="TM/UHuPF";
	arc=none smtp.remote-ip=91.218.175.148
Received: from mta0.migadu.com (out-148.mta0.migadu.com [91.218.175.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B98606A320
	for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 08:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B98606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TM/UHuPF
X-Envelope-To: linux-omap@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4Gf3t7XPlLhXXCXgG64vGJm4P5gOQaLG4kJHCFDALAA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796026110; v=1; x=1796630910;
 b=TM/UHuPFTvzJHE1uhL7KW653afChvO5kT9+yrBy6O0DYwa+wL2MOY2DgewaGk4b/xCsbJyae
 xHiBA+oVhD80r6w9qfopqtUDn5USsN4/2BRz2TY3I53WzaA1+3sNm9ciwqixxRoZvABP/DLe3Jd
 iqI/lWoXjbGGSAFZZuGNyZPM=
X-Envelope-To: linux-omap@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5cb544f505593894;
	Mon, 30 Nov 2026 08:08:30 +0000
X-Mizu-Trace-ID: 5cb544f505593894
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Date: Mon, 30 Nov 2026 16:08:08 +0800
Subject: [PATCH v2] i2c: Convert to subsys_platform_driver()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-i2c-subsys-v2-1-54bc7dcd0bee@nxp.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDQ2MD3UyjZN3i0qTiymJdS0OLJANTo0RTi2RjJaCGgqLUtMwKsGHRsbW
 1AABgGgBcAAAA
X-Change-ID: 20261130-i2c-subsys-918b052a58c3
To: Codrin Ciubotariu <codrin.ciubotariu@microchip.com>, 
 Andi Shyti <andi.shyti@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Bartosz Golaszewski <brgl@kernel.org>, Mika Westerberg <westeri@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony Lindgren <tony@atomide.com>, 
 Vignesh R <vigneshr@ti.com>, Andreas Kemnade <andreas@kemnade.info>, 
 Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
 Vladimir Zapolskiy <vz@mleia.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 imx@lists.linux.dev, linux-omap@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Peng Fan <peng.fan@nxp.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.3

From: Peng Fan <peng.fan@nxp.com>

Replace the open-coded subsys_initcall()/module_exit() platform driver
registration with subsys_platform_driver().

No functional change.

Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vz@mleia.com> # I2C PNX
Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Changes in v2:
- Collects R-b
- Drop empty line, add back some comments, move subsys_platform_driver
  above "MODULE_X" macros for some drivers. (Wolfram Sang)
- Link to v1: https://lore.kernel.org/all/20261104113316.1634141-1-peng.fan@oss.nxp.com/
---
 drivers/i2c/busses/i2c-at91-core.c          | 14 +-------------
 drivers/i2c/busses/i2c-davinci.c            | 13 +------------
 drivers/i2c/busses/i2c-designware-platdrv.c | 13 +------------
 drivers/i2c/busses/i2c-imx.c                | 13 +------------
 drivers/i2c/busses/i2c-mxs.c                | 13 +------------
 drivers/i2c/busses/i2c-omap.c               | 14 +-------------
 drivers/i2c/busses/i2c-pnx.c                | 16 ++--------------
 drivers/i2c/busses/i2c-pxa.c                | 14 +-------------
 drivers/i2c/busses/i2c-s3c2410.c            | 13 +------------
 drivers/i2c/busses/i2c-sh_mobile.c          | 13 +------------
 drivers/i2c/busses/i2c-versatile.c          | 14 +-------------
 11 files changed, 12 insertions(+), 138 deletions(-)

diff --git a/drivers/i2c/busses/i2c-at91-core.c b/drivers/i2c/busses/i2c-at91-core.c
index 2a515a2e4ef5..0846321a9912 100644
--- a/drivers/i2c/busses/i2c-at91-core.c
+++ b/drivers/i2c/busses/i2c-at91-core.c
@@ -340,19 +340,7 @@ static struct platform_driver at91_twi_driver = {
 		.pm	= pm_ptr(&at91_twi_pm),
 	},
 };
-
-static int __init at91_twi_init(void)
-{
-	return platform_driver_register(&at91_twi_driver);
-}
-
-static void __exit at91_twi_exit(void)
-{
-	platform_driver_unregister(&at91_twi_driver);
-}
-
-subsys_initcall(at91_twi_init);
-module_exit(at91_twi_exit);
+subsys_platform_driver(at91_twi_driver);
 
 MODULE_AUTHOR("Nikolaus Voss <n.voss@weinmann.de>");
 MODULE_DESCRIPTION("I2C (TWI) driver for Atmel AT91");
diff --git a/drivers/i2c/busses/i2c-davinci.c b/drivers/i2c/busses/i2c-davinci.c
index 34f5f99dfd62..b49f3fddbddb 100644
--- a/drivers/i2c/busses/i2c-davinci.c
+++ b/drivers/i2c/busses/i2c-davinci.c
@@ -896,19 +896,8 @@ static struct platform_driver davinci_i2c_driver = {
 		.of_match_table = davinci_i2c_of_match,
 	},
 };
-
 /* I2C may be needed to bring up other drivers */
-static int __init davinci_i2c_init_driver(void)
-{
-	return platform_driver_register(&davinci_i2c_driver);
-}
-subsys_initcall(davinci_i2c_init_driver);
-
-static void __exit davinci_i2c_exit_driver(void)
-{
-	platform_driver_unregister(&davinci_i2c_driver);
-}
-module_exit(davinci_i2c_exit_driver);
+subsys_platform_driver(davinci_i2c_driver);
 
 MODULE_AUTHOR("Texas Instruments India");
 MODULE_DESCRIPTION("TI DaVinci I2C bus adapter");
diff --git a/drivers/i2c/busses/i2c-designware-platdrv.c b/drivers/i2c/busses/i2c-designware-platdrv.c
index 13dd7c50486a..ea83b0b329b1 100644
--- a/drivers/i2c/busses/i2c-designware-platdrv.c
+++ b/drivers/i2c/busses/i2c-designware-platdrv.c
@@ -315,18 +315,7 @@ static struct platform_driver dw_i2c_driver = {
 	},
 	.id_table = dw_i2c_platform_ids,
 };
-
-static int __init dw_i2c_init_driver(void)
-{
-	return platform_driver_register(&dw_i2c_driver);
-}
-subsys_initcall(dw_i2c_init_driver);
-
-static void __exit dw_i2c_exit_driver(void)
-{
-	platform_driver_unregister(&dw_i2c_driver);
-}
-module_exit(dw_i2c_exit_driver);
+subsys_platform_driver(dw_i2c_driver);
 
 MODULE_AUTHOR("Baruch Siach <baruch@tkos.co.il>");
 MODULE_DESCRIPTION("Synopsys DesignWare I2C bus adapter");
diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 89f2b764bbc4..14885a3ab924 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -2126,18 +2126,7 @@ static struct platform_driver i2c_imx_driver = {
 	},
 	.id_table = imx_i2c_devtype,
 };
-
-static int __init i2c_adap_imx_init(void)
-{
-	return platform_driver_register(&i2c_imx_driver);
-}
-subsys_initcall(i2c_adap_imx_init);
-
-static void __exit i2c_adap_imx_exit(void)
-{
-	platform_driver_unregister(&i2c_imx_driver);
-}
-module_exit(i2c_adap_imx_exit);
+subsys_platform_driver(i2c_imx_driver);
 
 MODULE_LICENSE("GPL");
 MODULE_AUTHOR("Darius Augulis");
diff --git a/drivers/i2c/busses/i2c-mxs.c b/drivers/i2c/busses/i2c-mxs.c
index 0e634c23919b..7a4c2d0e29a0 100644
--- a/drivers/i2c/busses/i2c-mxs.c
+++ b/drivers/i2c/busses/i2c-mxs.c
@@ -888,18 +888,7 @@ static struct platform_driver mxs_i2c_driver = {
 	.probe = mxs_i2c_probe,
 	.remove = mxs_i2c_remove,
 };
-
-static int __init mxs_i2c_init(void)
-{
-	return platform_driver_register(&mxs_i2c_driver);
-}
-subsys_initcall(mxs_i2c_init);
-
-static void __exit mxs_i2c_exit(void)
-{
-	platform_driver_unregister(&mxs_i2c_driver);
-}
-module_exit(mxs_i2c_exit);
+subsys_platform_driver(mxs_i2c_driver);
 
 MODULE_AUTHOR("Marek Vasut <marex@denx.de>");
 MODULE_AUTHOR("Wolfram Sang <kernel@pengutronix.de>");
diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index 6a577db3cb64..5a1e43f47e71 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -1608,20 +1608,8 @@ static struct platform_driver omap_i2c_driver = {
 		.of_match_table = of_match_ptr(omap_i2c_of_match),
 	},
 };
-
 /* I2C may be needed to bring up other drivers */
-static int __init
-omap_i2c_init_driver(void)
-{
-	return platform_driver_register(&omap_i2c_driver);
-}
-subsys_initcall(omap_i2c_init_driver);
-
-static void __exit omap_i2c_exit_driver(void)
-{
-	platform_driver_unregister(&omap_i2c_driver);
-}
-module_exit(omap_i2c_exit_driver);
+subsys_platform_driver(omap_i2c_driver);
 
 MODULE_AUTHOR("MontaVista Software, Inc. (and others)");
 MODULE_DESCRIPTION("TI OMAP I2C bus adapter");
diff --git a/drivers/i2c/busses/i2c-pnx.c b/drivers/i2c/busses/i2c-pnx.c
index 9df76f4b15b7..1222fdfd4d76 100644
--- a/drivers/i2c/busses/i2c-pnx.c
+++ b/drivers/i2c/busses/i2c-pnx.c
@@ -734,23 +734,11 @@ static struct platform_driver i2c_pnx_driver = {
 	.probe = i2c_pnx_probe,
 	.remove = i2c_pnx_remove,
 };
-
-static int __init i2c_adap_pnx_init(void)
-{
-	return platform_driver_register(&i2c_pnx_driver);
-}
-
-static void __exit i2c_adap_pnx_exit(void)
-{
-	platform_driver_unregister(&i2c_pnx_driver);
-}
+/* We need to make sure I2C is initialized before USB */
+subsys_platform_driver(i2c_pnx_driver);
 
 MODULE_AUTHOR("Vitaly Wool");
 MODULE_AUTHOR("Dennis Kovalev <source@mvista.com>");
 MODULE_DESCRIPTION("I2C driver for Philips IP3204-based I2C busses");
 MODULE_LICENSE("GPL");
 MODULE_ALIAS("platform:pnx-i2c");
-
-/* We need to make sure I2C is initialized before USB */
-subsys_initcall(i2c_adap_pnx_init);
-module_exit(i2c_adap_pnx_exit);
diff --git a/drivers/i2c/busses/i2c-pxa.c b/drivers/i2c/busses/i2c-pxa.c
index bbc5a6141b0b..c981532fb127 100644
--- a/drivers/i2c/busses/i2c-pxa.c
+++ b/drivers/i2c/busses/i2c-pxa.c
@@ -1606,19 +1606,7 @@ static struct platform_driver i2c_pxa_driver = {
 	},
 	.id_table	= i2c_pxa_id_table,
 };
-
-static int __init i2c_adap_pxa_init(void)
-{
-	return platform_driver_register(&i2c_pxa_driver);
-}
-
-static void __exit i2c_adap_pxa_exit(void)
-{
-	platform_driver_unregister(&i2c_pxa_driver);
-}
+subsys_platform_driver(i2c_pxa_driver);
 
 MODULE_DESCRIPTION("Intel PXA2XX I2C adapter");
 MODULE_LICENSE("GPL");
-
-subsys_initcall(i2c_adap_pxa_init);
-module_exit(i2c_adap_pxa_exit);
diff --git a/drivers/i2c/busses/i2c-s3c2410.c b/drivers/i2c/busses/i2c-s3c2410.c
index 35583d7f34a7..e38b654ade3d 100644
--- a/drivers/i2c/busses/i2c-s3c2410.c
+++ b/drivers/i2c/busses/i2c-s3c2410.c
@@ -1188,18 +1188,7 @@ static struct platform_driver s3c24xx_i2c_driver = {
 		.of_match_table = of_match_ptr(s3c24xx_i2c_match),
 	},
 };
-
-static int __init i2c_adap_s3c_init(void)
-{
-	return platform_driver_register(&s3c24xx_i2c_driver);
-}
-subsys_initcall(i2c_adap_s3c_init);
-
-static void __exit i2c_adap_s3c_exit(void)
-{
-	platform_driver_unregister(&s3c24xx_i2c_driver);
-}
-module_exit(i2c_adap_s3c_exit);
+subsys_platform_driver(s3c24xx_i2c_driver);
 
 MODULE_DESCRIPTION("S3C24XX I2C Bus driver");
 MODULE_AUTHOR("Ben Dooks <ben@simtec.co.uk>");
diff --git a/drivers/i2c/busses/i2c-sh_mobile.c b/drivers/i2c/busses/i2c-sh_mobile.c
index 1aefa1bb54ce..0a9964c76d05 100644
--- a/drivers/i2c/busses/i2c-sh_mobile.c
+++ b/drivers/i2c/busses/i2c-sh_mobile.c
@@ -986,18 +986,7 @@ static struct platform_driver sh_mobile_i2c_driver = {
 	.probe		= sh_mobile_i2c_probe,
 	.remove		= sh_mobile_i2c_remove,
 };
-
-static int __init sh_mobile_i2c_adap_init(void)
-{
-	return platform_driver_register(&sh_mobile_i2c_driver);
-}
-subsys_initcall(sh_mobile_i2c_adap_init);
-
-static void __exit sh_mobile_i2c_adap_exit(void)
-{
-	platform_driver_unregister(&sh_mobile_i2c_driver);
-}
-module_exit(sh_mobile_i2c_adap_exit);
+subsys_platform_driver(sh_mobile_i2c_driver);
 
 MODULE_DESCRIPTION("SuperH Mobile I2C Bus Controller driver");
 MODULE_AUTHOR("Magnus Damm");
diff --git a/drivers/i2c/busses/i2c-versatile.c b/drivers/i2c/busses/i2c-versatile.c
index ad2fc895bb8d..7c482de2e609 100644
--- a/drivers/i2c/busses/i2c-versatile.c
+++ b/drivers/i2c/busses/i2c-versatile.c
@@ -115,19 +115,7 @@ static struct platform_driver i2c_versatile_driver = {
 		.of_match_table = i2c_versatile_match,
 	},
 };
-
-static int __init i2c_versatile_init(void)
-{
-	return platform_driver_register(&i2c_versatile_driver);
-}
-
-static void __exit i2c_versatile_exit(void)
-{
-	platform_driver_unregister(&i2c_versatile_driver);
-}
-
-subsys_initcall(i2c_versatile_init);
-module_exit(i2c_versatile_exit);
+subsys_platform_driver(i2c_versatile_driver);
 
 MODULE_DESCRIPTION("ARM Versatile I2C bus driver");
 MODULE_LICENSE("GPL");

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261130-i2c-subsys-918b052a58c3

Best regards,
-- 
Peng Fan <peng.fan@nxp.com>

