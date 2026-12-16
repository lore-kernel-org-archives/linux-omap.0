Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.180.195.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442467;
	b=ECXCyA1jyIaweiWd/PiMw8yIzwSfbLwrjP9ZESrLCv6YV+m8nYo2BE6hei74dD91B+UU
	 081lKE1elWZYI2eIqz9Pk3niIG6qGEQsC2ESHl4vFTo+zMitXat9h1b2rSRBnYsdNO81o
	 e9GQBPCLU1+bH+0BPFvHwONWDQCQiKzpyL+tNHuK0wMpKSDKx3wyU6vTQiCEQ5w5k8t4E
	 b7pKSaHm5JQU65UxLY9Jjnbd7RCYKYVvOgTe/UXziTSmeAH2w7bNX/CHIYgXvyGFZBqgv
	 fiqYAezAwvZ2JrL1C55bAsnKtJE9G9Q1IYZGrYqrXkMi1CtaO62EP7hkM5D5OobrV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442467;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=r9Kl9vvlqYw9kspXVHjtNicJD3CwrwGnxjzjeKPc0Jw=;
	b=kcLL1tvCQ49g2B2PC633zXFuhmHP/HnGwL6b/HplZaD7Gbr5qUfvsx2yVXHQ1E4PNfOl
	 E7MZeE73FiVF3u3fKFJZfxJJh2cRAzrPa8A3TRfCLjNeyVuKf9y/NUz5sv0t1FF8Kt0OR
	 qRTCzCQfRbnXhnlnnCp6nW7aOh3QGMHg/ih0XYiyeIZgQ4EJ4HpbAdrjtvbxCcUwkjqR/
	 4+nTow8Sbd2lk4m16WZfcju3mG1d1o/wT5epEOxI3rRIiJ8PYLIXajj4CqbOP+2YOwRv7
	 38YpJiJlFFcAx9iSENuSFac0qwi8P0uAHvNqirux6y0C8AUMvIJkvVvAXAoEoTZ1MeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mkio.de;
	spf=pass smtp.mailfrom=mkio.de;
	dkim=pass header.d=mkio.de header.i=@mkio.de header.a=rsa-sha256 header.s=default header.b="h/SUyidH";
	arc=none smtp.remote-ip=207.180.195.6
Received: from mail-relay.contabo.net (mail-relay.contabo.net [207.180.195.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5954606A320;
	Wed, 16 Dec 2026 17:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5954606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mkio.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mkio.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mkio.de header.i=@mkio.de header.a=rsa-sha256 header.s=default header.b=h/SUyidH
Received: from pxmg2.contabo.net (localhost.localdomain [127.0.0.1])
	by mail-relay.contabo.net (Proxmox) with ESMTP id 6B5F87C232A;
	Wed, 16 Dec 2026 18:34:16 +0100 (CET)
Received: from m2731.contabo.net (m2731.contabo.net [193.34.145.203])
	by mail-relay.contabo.net (Proxmox) with ESMTPS id 450717C2242;
	Wed, 16 Dec 2026 18:34:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mkio.de;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=r9Kl9vvlqYw9kspXVHjtNicJD3CwrwGnxjzjeKPc0Jw=; b=h/SUyidHdygG0MhrKzLlDYjFAk
	pNd3386uWn0aJJ7MSEyFx8+A0jGWQFvvb44HZhpOBY0YQIfTUKRjT92OayU7zTXwOb3EFwRBp6ryk
	rixyPZBCsmrt1JE5SjvNMzQWagLlitVJgIUeGELuLh3ZENTzVgVxNZnMlu7hye+GhvZHjLW3qJNln
	m4RI4wKtQ2UcjgsZMSJDmsUa/B7nCyybjShGAmbEO5j0HIuTvtcr9353k/PAWiHhVYs9g7L1clx89
	hH7xy/Z+AVD82wIPQDQDnByg3UOs7V3a7tokP8Toj/zQz/pTy0iNJDNofPMREoCrr7DAJWXqVeHRg
	WYc8KAuw==;
Received: from ip-078-042-120-089.um17.pools.vodafone-ip.de ([78.42.120.89]:61854 helo=p14s.int.kistler.com)
	by m2731.contabo.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <mk@mkio.de>)
	id 1xdstI-0000000013B-0sMc;
	Wed, 16 Dec 2026 18:34:16 +0100
From: Markus Klotzbuecher <mk@mkio.de>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-omap@vger.kernel.org,
	Michael Welling <mwelling@ieee.org>,
	stable@vger.kernel.org
Subject: [PATCH] spi: omap2-mcspi: fix DMA array size with cs-gpios
Date: Wed, 16 Dec 2026 18:34:11 +0100
Message-ID: <20261216173411.2793772-1-mk@mkio.de>
X-Mailer: git-send-email 2.53.0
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - m2731.contabo.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - mkio.de
X-Get-Message-Sender-Via: m2731.contabo.net: authenticated_id: mk@mkio.de
X-Authenticated-Sender: m2731.contabo.net: mk@mkio.de
X-Source: 
X-Source-Args: 
X-Source-Dir: 

The per chip select DMA state is allocated for ti,spi-num-cs entries
(default 1), but spi_register_controller() then raises num_chipselect
to the number of cs-gpios entries. omap2_mcspi_transfer_one(),
omap2_mcspi_can_dma() and omap2_mcspi_max_xfer_size() index the array
by chip select and read past its end for every GPIO chip select above
ti,spi-num-cs. On remove, omap2_mcspi_release_dma() also releases and
clears whatever non-NULL pointers it finds there.

KASAN on AM625 with three cs-gpios, no ti,spi-num-cs and a transfer on
chip select 2:

  BUG: KASAN: slab-out-of-bounds in omap2_mcspi_max_xfer_size+0x6c/0xa8
  Read of size 8 at addr ffff3b874886a168 by task xfer/739
  ...
  The buggy address is located 104 bytes to the right of
   allocated 256-byte region [ffff3b874886a000, ffff3b874886a100)

k3-am62-verdin-ivy.dtsi has this setup on main_spi1, with a FRAM on
chip select 2.

Allocate the array for the larger of both counts. The added entries
stay zeroed, so these chip selects keep using PIO.

Fixes: bc7f9bbc80bc ("spi: omap2-mcspi: Add gpio_request and init CS")
Cc: stable@vger.kernel.org
Signed-off-by: Markus Klotzbuecher <mk@mkio.de>
---
Tested on a BeaglePlay (AM625) with KASAN, 6.12.57-ti plus the
devm_kcalloc() variant of this change, main_spi2 with three cs-gpios
and three spidev children: the report above without the fix; with it,
transfers on all three chip selects and an unbind/bind cycle are
KASAN clean.

The hunk context differs in stable trees (devm_kcalloc() instead of
devm_kzalloc_objs()); the change itself is the same.

Not addressed here: omap2_mcspi_setup() still maps chip select N to the
channel registers at N * 0x14, so a GPIO chip select at or above the
number of hardware channels programs unrelated registers.

 drivers/spi/spi-omap2-mcspi.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-omap2-mcspi.c b/drivers/spi/spi-omap2-mcspi.c
index e228323f80c6..ddcbe76cc763 100644
--- a/drivers/spi/spi-omap2-mcspi.c
+++ b/drivers/spi/spi-omap2-mcspi.c
@@ -14,6 +14,7 @@
 #include <linux/delay.h>
 #include <linux/dma-mapping.h>
 #include <linux/dmaengine.h>
+#include <linux/gpio/consumer.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/platform_device.h>
 #include <linux/err.h>
@@ -1606,7 +1607,7 @@ static int omap2_mcspi_probe(struct platform_device *pdev)
 	const struct omap2_mcspi_platform_config *pdata;
 	struct omap2_mcspi	*mcspi;
 	struct resource		*r;
-	int			status = 0, i;
+	int			status = 0, i, num_dma;
 	u32			regs_offset = 0;
 	struct device_node	*node = pdev->dev.of_node;
 
@@ -1667,9 +1668,15 @@ static int omap2_mcspi_probe(struct platform_device *pdev)
 
 	INIT_LIST_HEAD(&mcspi->ctx.cs);
 
+	/*
+	 * spi_register_controller() raises num_chipselect to the number of
+	 * cs-gpios entries, and the DMA state is indexed by chip select
+	 */
+	num_dma = max_t(int, ctlr->num_chipselect,
+			gpiod_count(&pdev->dev, "cs"));
 	mcspi->dma_channels = devm_kzalloc_objs(&pdev->dev,
 						struct omap2_mcspi_dma,
-						ctlr->num_chipselect);
+						num_dma);
 	if (mcspi->dma_channels == NULL)
 		return -ENOMEM;
 
-- 
2.53.0


