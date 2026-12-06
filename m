Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593792;
	b=5BbeCabEotDgxHeOpGV8tvK/bNCxertA3tXZ0Et32L8Z8Nlbs69gcSuCsw5O/KYj3G6H
	 Ax5dftwtWp//KRo6g3vARVc/ShWINsXFUuIfLNYV+QmkyZIhbwMySkd0g10wjKkx8Bxkk
	 HRRov12EvuUYEQPlTB3KjXUMRbVvKHN7EtBOuA8nFBkfEjJH238sZZ9L5ftrKOF6QUiNb
	 GobwtJXAJON1GLAfdP/kG14EDKgr2f8LVcLVqajHf66sDlCm3cf867SyDXvqW0nyFYTqx
	 HrVjqzUig+iF9pHBcUw0d5jD/g3xge4OqjTaPqxMF7YJajCqH6r+W39JIyXyzYRY+bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pFioeMri1pSYlSWVif7xRE4StKFkhWhj9VfiQ0+s3Bc=;
	b=sokMo3Oiiy3ECEnjgsWoV9FdX+UOUkqF7FYt0QU2qKYtZuCA4RXNtD6ISO6WIijn93LA
	 CMUvrlPNt2qQrWNYak2AihawqvaaFRe8Q5jaeP4qCe6vuvd5yfD7NtVE/dk8VrCS1d9rH
	 4LZUHXMxKjsZiftBdrQ5JqFOswhV5tyJnzQxqh5vziQbJQmScKnO+Gz2wT4XzzhUhrQFS
	 cD12Y2iJwE2bJCv/tGrnqY0ahMCx0JX3EYy3TZjFnE4vUj7/aMJs06Sn89URVD6Wh/CXW
	 N2yOPY6vTcwtx/YMkuwmxobpT04FHeUI9GWRcsLxjnB6mbO/8uGuEKEn2/LSJH1tOeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyHfK+26;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B699606A31F
	for <linux-omap@vger.kernel.org>; Sun,  6 Dec 2026 21:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B699606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyHfK+26
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38754910f39so746233eec.1
        for <linux-omap@vger.kernel.org>; Sun, 06 Dec 2026 13:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796593791; x=1797198591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pFioeMri1pSYlSWVif7xRE4StKFkhWhj9VfiQ0+s3Bc=;
        b=KyHfK+26UnGNNh9iNYw6AqosjONTn+nxKsGuUpQEQsV+Fd8AZB9yLpYlWkDWunZ//M
         IRCyl9feoznFbXvG0oHnKoS/hkw1E7mWW9IYG8d3a4ahTkt/jD0SFke8fMTetXDUbqaB
         DkIWdzezbm2OUHLiVDCQalcNQ7mwHzXwy977EavgkryMx3LdZmex++ZYXiwIDMFKgFYm
         KG44xPU7J+Qb9/YmYLx3LHlQ18v6+N8Ds43hjjn2nte81g4pefadm6MLeUpT4bSDyY9b
         42IJeMn46eyuB2K3FtX8DoQXNS/7s+damYvuFUmcnxCEk8O4bq5kwOo8XNp2heOMpMv2
         JodQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593791; x=1797198591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pFioeMri1pSYlSWVif7xRE4StKFkhWhj9VfiQ0+s3Bc=;
        b=ymuu0addhWaslBt647QUaFFyy4MUeSySnof1RAiuGrUrFVZSj8cAL4VgVN5b+1uCcv
         WtsVNS/YSsO/9MwEWGxMg6017WdwZkqHJF4H3fxk0a/dJ2ya7tN6EoaRp27NmrfrP9+M
         VmmO2uIuLmYSbbaGU6yQNjWrcJp+TJGErlVchv7lpDnUr5UQU/VuPScHK2k0hmmAkDuN
         pTRyydCuNx6ZL8NC825Bapv8z1ssoVX6VtHbr10r2fLeHbERbjbxNiYuLX87w5fwjBDZ
         FaG9mPbE0MXDhI7aK2z8JOOjEyICWT/Mh861PbDbamxbhpSap0cWIq/ZecXWfVkh+HWq
         jp+g==
X-Forwarded-Encrypted: i=1; AL+hErHwYXhKm1A826MeGw/b4fmi38MpWLhQL5fPSoitB6Jmkn5bIJkFBToVNcl8/uv3xwMd68gexzXzvN2O@vger.kernel.org
X-Gm-Message-State: APuU4Z+9EctL5cJt879yvbUigeC3CmfG9AKzrg6iNaoSDF96EOOFQXlQ
	lBD6Tyu9uTXuB+6NLGf2+klsq8cxfMigFXAsw7iNUUVfNMfJNx0dckEl
X-Gm-Gg: AZFdTZfWzhYNcFieiwOqV6eAqBnDxLcdxRtHnrMUG8tB90hTKHplpZoAwEnjv64w8vU
	JxEh3XbWaW+5tfom9XxD/XwZnOCqXqhlflA4S/+JBitmgMZasikV55kSc5QLqMFkafqZeeg9uVk
	LPM9uXZd898IXqBCNOEEYb/sXEuY928DHZH0+ee5WEMA2WLImr/REdqQB1LitgXMU0bcGjS0T4n
	P+9AfGDNFdjREF+qcc3/bk6br//4zxAE3l5d0b2QpAJrG8pMxupUhQa0LCMHhJdqaQuAczRM7SO
	607uv2phD1URl4e5F51DCELSlaRlrvXjPkNgQZsA0oXh29mFPXnKF3HHW70ZXTlGWTHIYNWtPN5
	wS991ru47vyyoY8IYQjH9bnGMWmDl9nJKpuz5oEPG+TACa1xCcAqm2R3mnhaSHWYV+HKuwB8+Cb
	Tgzs7KPa41WoEEAtBTd7J/+giVLv0+hxbKGh9v3M5qcOqr5OdLEjB583tS5Y/z7dkI+iku0UxFM
	kHAWTy1+atTD2m4sTX50ZCs0Bj9OwXDGy6uqzAV80RiwLwM/W30xSVo0OMeYpHyahs1L0ul2bsJ
	1UHuCPsXINOhQXmygAL4jlC5HUfQjL703r+S5s1TvsH0vEEHA/7zXbvWTZjWHuhWdBLtZDq8RPY
	3+yAhpa01hP9l02YMQGzY4TOjg/iaviGQ/OzslS+8tgd2LHGeAoUeUmd0OlnFgTZ5O3tCGcYYMl
	L/OxolzcO2iBNS50Klg3o=
X-Received: by 2002:a05:7022:5f14:b0:1b5:a243:198a with SMTP id a92af1059eb24-1b5e0bb9fd6mr5088341c88.18.1796593790928;
        Sun, 06 Dec 2026 13:49:50 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm32287642c88.0.2026.12.06.13.49.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:49:50 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Kees Cook <kees+treewide@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@axis.com,
	linux-omap@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Jesper Nilsson <jesper.nilsson@axis.com>,
	Lars Persson <lars.persson@axis.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Tony Lindgren <tony@atomide.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>
Subject: [PATCH] pinctrl: replace remaining GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 13:49:39 -0800
Message-ID: <20261206214944.225180-1-enelsonmoore@gmail.com>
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

A few remaining pinctrl drivers contain GPLv2 boilerplate text in
their header comments. Replace this text with SPDX-License-Identifier
comments.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/pinctrl/mvebu/pinctrl-armada-37xx.c | 5 +----
 drivers/pinctrl/pinctrl-artpec6.c           | 5 +----
 drivers/pinctrl/pinctrl-lpc18xx.c           | 5 +----
 drivers/pinctrl/pinctrl-single.c            | 5 +----
 drivers/pinctrl/ti/pinctrl-ti-iodelay.c     | 5 +----
 5 files changed, 5 insertions(+), 20 deletions(-)

diff --git a/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c b/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
index 074b2c626f6f..95550361cfe8 100644
--- a/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
+++ b/drivers/pinctrl/mvebu/pinctrl-armada-37xx.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0+
 /*
  * Marvell 37xx SoC pinctrl driver
  *
  * Copyright (C) 2017 Marvell
  *
  * Gregory CLEMENT <gregory.clement@free-electrons.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2 or later. This program is licensed "as is"
- * without any warranty of any kind, whether express or implied.
  */
 
 #include <linux/gpio/driver.h>
diff --git a/drivers/pinctrl/pinctrl-artpec6.c b/drivers/pinctrl/pinctrl-artpec6.c
index 8c06dc73bd4f..10533340f136 100644
--- a/drivers/pinctrl/pinctrl-artpec6.c
+++ b/drivers/pinctrl/pinctrl-artpec6.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Driver for the Axis ARTPEC-6 pin controller
  *
  * Author: Chris Paterson <chris.paterson@linux.pieboy.co.uk>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/device.h>
diff --git a/drivers/pinctrl/pinctrl-lpc18xx.c b/drivers/pinctrl/pinctrl-lpc18xx.c
index b154cd22aaef..cc5a031eeaac 100644
--- a/drivers/pinctrl/pinctrl-lpc18xx.c
+++ b/drivers/pinctrl/pinctrl-lpc18xx.c
@@ -1,11 +1,8 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Pinctrl driver for NXP LPC18xx/LPC43xx System Control Unit (SCU)
  *
  * Copyright (C) 2015 Joachim Eastwood <manabian@gmail.com>
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/bitops.h>
diff --git a/drivers/pinctrl/pinctrl-single.c b/drivers/pinctrl/pinctrl-single.c
index 10f52a7a52c1..338e33da88ce 100644
--- a/drivers/pinctrl/pinctrl-single.c
+++ b/drivers/pinctrl/pinctrl-single.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Generic device tree based pinctrl driver for one register per pin
  * type pinmux controllers
  *
  * Copyright (C) 2012 Texas Instruments, Inc.
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/init.h>
diff --git a/drivers/pinctrl/ti/pinctrl-ti-iodelay.c b/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
index 28c893bcad2b..40991a946be6 100644
--- a/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
+++ b/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
@@ -1,12 +1,9 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Support for configuration of IO Delay module found on Texas Instruments SoCs
  * such as DRA7
  *
  * Copyright (C) 2015-2017 Texas Instruments Incorporated - https://www.ti.com/
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/err.h>
-- 
2.43.0

