Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284976;
	b=PkanmAxb45grjHRh9WF7MU1y2FIqdirCFHRP56+W0daBnRTmbTXezatsrbiSobwnSUbv
	 IHgLoL6AzdKzMl7BStifL7QTIe1IMgLepyFMhlMv/3rKaD7CkGmjrvXptdwencRocnOxr
	 mgSLjweYMOy2wUclZkEnijjEcB5AphwUHNk6sdmB3E7aX29YelWsXNhV2NLvyeGxoKhN3
	 /HWzIcCfW6A34v5MhGrBUAmiszp7c9EWFw2rtAgWsovpZBD3J5Sr+LVeUbdkbuBg4ZHMW
	 Cf0dxUjYe00X5jW0zCLwHS3CT+hhX9zY7efY97hEc6jW7nrfnh2UnZ9f8x1WGsI0Kzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284976;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=rfemuDmRGfWPF5VgVBzXnLd/inKd7ft4Gln9sK0sffQ=;
	b=URl4eZFY+Eva806OTJH9G9qbxjzhho3fOoaeldGt41Jz9Rugli7rBebSYZqeHNb3lx9m
	 DXfFLFn4flnJZ0FhHKGzW5UTW9OHs3MhlXApL3mciiI2CoyRTh/wBxHKCG3azTO2adunC
	 ddkDEqE5po/CNCsijn6OdfT0cfgFZtuPZJR55NoiiR0MPEvZpnu7wzRA4kLd0vLabNgDP
	 inIbmg5oGqd5x1YfmfkixEPMOhOmtW6uIVpgP0/7EDWEKuCq0D9cSUgaKmb9NyYaE6y2o
	 SQ+/BHvq3dyV3tuJ3GNtLVcD54Ofg1a6rYMVQmcgPw08yrq+xV4/5y7nDdAplHkBFKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=EICiAwiO;
	arc=none smtp.remote-ip=185.136.65.228
Received: from mta-65-228.siemens.flowmailer.net (mta-65-228.siemens.flowmailer.net [185.136.65.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F52606A681
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 08:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F52606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=EICiAwiO
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id 2026120308025162c593d497000207c1
        for <linux-omap@vger.kernel.org>;
        Thu, 03 Dec 2026 09:02:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=rfemuDmRGfWPF5VgVBzXnLd/inKd7ft4Gln9sK0sffQ=;
 b=EICiAwiOHOOERhsB1XPeYjY44Q05D1OEVIP3ukw3Eo5hUEGRBJAqLuoERSZ4yDzzBrZL5o
 G7pCn0VWoOnwbdEOlHo7fAzirDqMAzTf+AFbyqUoC9Wl9HzAosKtV2v25iTD5TMufnC/68uC
 LHWy40JtQ9GLJMsPWohk2PwRRcL1vlnupZaVgAdoNhaiNTqRTvG+oEIBZhVxzAgnnQfFB3//
 2xcX6xparht/VTCJclk/iiAPOmR5Ek0xDnqA3LhE3bmLszUI4579BhKdmp1IMOygog3qO2ty
 Avj44ZgQKFFbm+Ih62398u8IhYXN5EJVYFicfRg08mkhn6VukyHGWBqA==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-i2c@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Vignesh R <vigneshr@ti.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Tony Lindgren <tony@atomide.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Shubhrajyoti D <shubhrajyoti@ti.com>,
	Felipe Balbi <balbi@ti.com>,
	Wolfram Sang <wsa@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	linux-omap@vger.kernel.org,
	Lukas Stockmann <lukas.stockmann@siemens.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/4] i2c: omap: Fail the message on too much work in one IRQ
Date: Thu,  3 Dec 2026 09:02:39 +0100
Message-ID: <20261203080245.572992-4-alexander.sverdlin@siemens.com>
In-Reply-To: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
References: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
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

When omap_i2c_xfer_data() gives up after 100 iterations, it returns 0
(or whatever error bits were collected so far). The IRQ thread then
completes the message, usually without an error, so a partially
transferred message is reported as successful, and the status bits
that kept the loop busy are still pending and fire again.

This has been the case since commit 66b929887874 ("i2c: omap: switch
over to do {} while loop"). Despite "No functional changes otherwise"
in its message, it replaced the plain break out of the loop with
omap_i2c_complete_cmd(). Before, the ISR returned without completing
the message, which then timed out and the controller was reset, as
i2c-davinci with the same loop limit still does.

Disable the controller interrupts and fail the message, which resets
the controller and returns -EIO without waiting for the timeout.

Fixes: 66b929887874 ("i2c: omap: switch over to do {} while loop")
Cc: stable@vger.kernel.org
Reported-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/i2c/busses/i2c-omap.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
index 1c7ddc447ecdb..af8364df32582 100644
--- a/drivers/i2c/busses/i2c-omap.c
+++ b/drivers/i2c/busses/i2c-omap.c
@@ -1143,6 +1143,8 @@ static int omap_i2c_xfer_data(struct omap_i2c_dev *omap)
 		dev_dbg(omap->dev, "IRQ (ISR = 0x%04x)\n", stat);
 		if (count++ == 100) {
 			dev_warn(omap->dev, "Too much work in one IRQ\n");
+			omap_i2c_disable_irqs(omap);
+			err |= OMAP_I2C_CMD_ERR_RESET;
 			break;
 		}
 
-- 
2.56.1

