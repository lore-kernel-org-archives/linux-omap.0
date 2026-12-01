Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118367;
	b=4Fp7kLFcQxxptptxt6zCvRsKV5Ik0EP/9+RMF+pCRcBWQo8OvNEdi8nMxsw7hRBX/PyT
	 sEP4vYAv8nclfzHm284jS/8qX+gC5un9TNYJi4x6+U8mG1YhffQD2Eyw8DdZXMfcMpjHa
	 4B4Ug0MKHNFGWtYjmuvdWB+nISLHDmjS5O8VACxhoAO25jDJV+JNSW1WSWrSwSpEypdJY
	 Mw6AGhnPv4dHVTFwu5IVwcV2JbGLWl42RbpQQJhxfIlvcys8ebgtAVjk+FZ4Gb6oRHDw/
	 1pP+fEu4LYOsB+qJgyRu3fmWEgHf5m3SC7POwY/FZ6UIxIUUyOma63Zr27HNXzLKh2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118367;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=Z7h09IDA92VbWJY7QYmBlTKiJYJe5EWeQ829qkfLIE0=;
	b=ZLSdrXVDRoH87E10cPAZeDBYihmwcku6yBLUeyx9rYmoqXr469ND/SoF71oyhbtNk3Uy
	 pQ4Tt/usAMFu1CApaOUksGSAsaewN1KcYRx5m0dwsyb+PUGu+f9qzVmIIJz2kH4RIxDhs
	 E3/7KPBAww5cZwyeZs59NWZJ0D9+c0nXCPH9gQFxNaa8Gx10QGArs0kQHsyNIcenWlwLc
	 FMqDrAxjdmzdKSgkFS6Fm7c6me7jblwVzHoR6lL9O3uycQN0io8oyky99cKp1UkFehTxU
	 sOHa/KsOlpBm532n2f+CkZxISgLjyH7ahhp6smUdQaAisiwFeuYldNkFhcH6T5XTJfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FV9LgLUG;
	arc=none smtp.remote-ip=91.218.175.202
Received: from mta0.migadu.com (out-202.mta0.migadu.com [91.218.175.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D042606A325
	for <linux-omap@vger.kernel.org>; Tue,  1 Dec 2026 09:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D042606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FV9LgLUG
X-Envelope-To: linux-omap@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BqfYdE8WzhjFGAXqZj7owB1E7oHEd1e4XxlERPL3Ikk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796118364; v=1; x=1796723164;
 b=FV9LgLUGB5AQco0ZDP35fOmlspkgU9yHLG7ZFKmUgN8qJCBcSHu8LRbUW9f9iuEF2fiKwysl
 KS3CC47Nt7gCoJn8Jqb3pWeUa0nAwYEHVRED35hIIlpdFLeOoSOMNONusfTcbvT8cWJzd/Osm43
 mxvqkxnOOKxwFqmD74Nl39j0=
X-Envelope-To: linux-omap@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b3f2742f9960b128;
	Tue, 01 Dec 2026 09:46:04 +0000
X-Mizu-Trace-ID: b3f2742f9960b128
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Subject: [PATCH 0/2] Add subsys_i2c_driver() helpers and convert MFD I2C
 drivers
Date: Tue, 01 Dec 2026 17:45:50 +0800
Message-Id: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAMAzAviI9W9gGivgV8TDXTntwyoqiiH93e
 EwgeUA5Cyv01QOZT1HZUgFbVxAWn2ZGocLgjGutMxY9EYoLqMekt+IaCYsPNDWx7byFEu6Zo1z
 /dBjf9wPR5tfkZAAAAA==
X-Change-ID: 20261201-add-i2c-subsys-mfd-120cdb5f68a1
To: Andi Shyti <andi.shyti@kernel.org>, Lee Jones <lee@kernel.org>, 
 Support Opensource <support.opensource@diasemi.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-i2c@vger.kernel.org, mfd@lists.linux.dev, 
 patches@opensource.cirrus.com, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3

Many I2C drivers open-code their own init/exit functions because they need
to be registered at the subsys_initcall() level when built in, which
prevents them from using module_i2c_driver(). The recently added
subsys_driver() and subsys_platform_driver() helpers address this for
platform drivers; this series adds the I2C equivalents and converts the
MFD users.

Patch 1 adds two macros in <linux/i2c.h>:

 - subsys_i2c_driver() for drivers that need an unregister path. It
   replaces the subsys_initcall()/module_exit() pair.

 - subsys_i2c_driver_probe() for drivers without an exit callback. It
   replaces a bare subsys_initcall().

Patch 2 converts 34 MFD driver files: some use subsys_i2c_driver() and
some use subsys_i2c_driver_probe(). The error messages around i2c_add_driver()
are dropped because registration failures are already reported by the
driver core, and initcall_debug can be used to see initcall return values.
No functional change is intended.

Because patch 2 depends on patch 1, I can resend the conversion after the
helper is merged, or the MFD maintainer can take both patches through an
immutable branch.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Peng Fan (2):
      i2c: add subsys_i2c_driver() macro
      mfd: Convert to subsys_i2c_driver()

 drivers/mfd/88pm800.c       | 13 +------------
 drivers/mfd/88pm805.c       | 13 +------------
 drivers/mfd/88pm860x-core.c | 18 +-----------------
 drivers/mfd/aat2870-core.c  |  7 +------
 drivers/mfd/act8945a.c      | 13 +------------
 drivers/mfd/as3711.c        |  7 +------
 drivers/mfd/da903x.c        | 13 +------------
 drivers/mfd/da9052-i2c.c    | 21 +--------------------
 drivers/mfd/da9055-i2c.c    | 21 +--------------------
 drivers/mfd/lm3533-core.c   | 13 +------------
 drivers/mfd/lochnagar-i2c.c | 13 +------------
 drivers/mfd/lp8788.c        | 13 +------------
 drivers/mfd/max77843.c      |  7 +------
 drivers/mfd/max8907.c       | 19 +------------------
 drivers/mfd/max8925-i2c.c   | 13 +------------
 drivers/mfd/max8997.c       |  7 +------
 drivers/mfd/max8998.c       |  7 +------
 drivers/mfd/mc13xxx-i2c.c   | 13 +------------
 drivers/mfd/palmas.c        | 13 +------------
 drivers/mfd/rc5t583.c       |  7 +------
 drivers/mfd/rohm-bd718x7.c  | 13 +------------
 drivers/mfd/rohm-bd96801.c  | 14 +-------------
 drivers/mfd/rsmu_i2c.c      | 13 +------------
 drivers/mfd/tc3589x.c       | 13 +------------
 drivers/mfd/tps6105x.c      | 13 +------------
 drivers/mfd/tps65010.c      | 15 +--------------
 drivers/mfd/tps6507x.c      | 13 +------------
 drivers/mfd/tps65090.c      |  7 +------
 drivers/mfd/tps65217.c      | 13 +------------
 drivers/mfd/tps6586x.c      | 13 +------------
 drivers/mfd/tps65910.c      |  7 +------
 drivers/mfd/wm831x-i2c.c    | 13 +------------
 drivers/mfd/wm8350-i2c.c    |  7 +------
 drivers/mfd/wm8400-core.c   | 15 +--------------
 include/linux/i2c.h         | 23 +++++++++++++++++++++++
 35 files changed, 57 insertions(+), 386 deletions(-)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261201-add-i2c-subsys-mfd-120cdb5f68a1

Best regards,
-- 
Peng Fan <peng.fan@nxp.com>

