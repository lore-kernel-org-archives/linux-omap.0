Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285120;
	b=qIvWx685yRBdUbsUask0d7r3NPKUZtd2i30ysJL6vY3q0EWV2FyEeRjGc2Tsgg+epQwK
	 YZbXSJ7ZafrcyfOTcfAngciZkGWAMHg0CyAILs6S71hZ7Mzf9Z6G6JBxr9kPrKPePaTiM
	 Rf4p05NyfDQcnBwgyFhO3LeucUuDGx9SBmIsHIdEee57KI7dI4391GsRA0pedaaA3enTU
	 qqnKmulejDCLGffLCnZfM8aZ9BqmOHEzJCu+YVdCo9/GCzuvjO704nrXRi5ohmChxCRLI
	 No0URt/pyel9joiHXLVI15AHxd1bdsEEgilVRu4L5IimA8AItLVsH2fbxdQEY/16luA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285120;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=Xuu/MC3n1qPL6M3ucIiU4q2S5YAbC38WZ9CgJZIuPFY=;
	b=Q2cRxxkwYytAsbZXP/D8rM9oOtLRekMQA8N29C5YIQHKIMQZynjHEEtCRfZ1xUGOxzaG
	 6Bjwba5xBg65ckYhw0EI552WB1xM9yanJt7Vmjor/J6gHFgsPIbm5RSP/7zYUVvT8sejj
	 bv9S4SmIAE3JJ9C9yjXoOrqwdh9o01l7PUlYgBq7/Gk4F5drd/U/V8XCIWLg+vjAo8R1/
	 AS4zfzGINEBrvn/KvxaK0unw5ofU7a9MXZT6jo+VAbv+ji4EJJQjPBjJ8W1LooaGJB3IT
	 sfrNoEntkAGcxgzC4n4gMPDMnss0qwYzKBuBm18dTlVOYsNc5LlC2DjkinPudGQkRmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=nlyJKYWl;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9470606A32F
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 08:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9470606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=nlyJKYWl
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 2026120308051700d404dcaf00020740
        for <linux-omap@vger.kernel.org>;
        Thu, 03 Dec 2026 09:05:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=Xuu/MC3n1qPL6M3ucIiU4q2S5YAbC38WZ9CgJZIuPFY=;
 b=nlyJKYWlRpRlChGC23YXpQS/wvzLkyEsv7ETw8RyzH833rJXpeEAuXbYipMbuUZDUrHlcs
 GlmJhGYI0xkfKcAOPv4Arqc+E0YbOJWv6kugJH/UBEy76rbap3szzL5bWSMQkFvLSilLSBqG
 +PYlQmT3KRgNWGhpylclxzDPvJVCNW5egkFu5wQcvw419s1s0wuuavrH6aaVM85mtmZLu5r8
 +PnYnRET+hYCw1l0aZdHDI+uvGzOsGZXH2Fh1u+PJ0UAcfpFaTrJBrLDKTgw59m7snjNHgD5
 q7IpNSNPEq8rVuuhuOgKiOwsYkWW5QfqeQBtN1VealvcHmLOo21W0Brg==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: netdev@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Kevin Hao <haokexin@gmail.com>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Murali Karicheri <m-karicheri2@ti.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	linux-omap@vger.kernel.org,
	Lukas Stockmann <lukas.stockmann@siemens.com>
Subject: [PATCH net-next 1/3] net: ethernet: ti: cpsw_new: bypass ALE in promiscuous mode
Date: Thu,  3 Dec 2026 09:05:09 +0100
Message-ID: <20261203080514.577407-2-alexander.sverdlin@siemens.com>
In-Reply-To: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
References: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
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

In dual-MAC mode the ALE is VLAN-aware and the Unknown VLAN register is
left at its reset value, so frames tagged with a VID the ALE doesn't know
are dropped even if the interface is promiscuous. ALE_P0_UNI_FLOOD only
helps with unknown unicast in known VLANs.

This breaks DSA switches with VLAN-based tagging protocols, like LAN9303,
which encodes the source port in the VID: DSA puts the conduit into
promiscuous mode, but the ALE drops the frames coming from the switch.

Bypass the ALE in promiscuous mode, as the legacy cpsw driver does in
dual_emac mode. In dual-MAC mode the ALE never forwards between external
ports and bypass delivers all received frames to the host port only, so
the port separation is preserved. When leaving promiscuous mode restore
the bypass setting configured via devlink.

Switch mode changes reset ALE_BYPASS, re-apply the rx mode of the running
ports afterwards so that the promiscuous state isn't lost.

Fixes: ed3525eda4c4 ("net: ethernet: ti: introduce cpsw switchdev based driver part 1 - dual-emac")
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/net/ethernet/ti/cpsw_new.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/ti/cpsw_new.c b/drivers/net/ethernet/ti/cpsw_new.c
index 9ea7b6ffc992b..5f0fe96814f0c 100644
--- a/drivers/net/ethernet/ti/cpsw_new.c
+++ b/drivers/net/ethernet/ti/cpsw_new.c
@@ -100,15 +100,13 @@ static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
 	}
 
 	if (enable) {
-		/* Enable unknown unicast, reg/unreg mcast */
-		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
-				     ALE_P0_UNI_FLOOD, 1);
+		/* Bypass also delivers frames of VLANs unknown to the ALE */
+		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM, ALE_BYPASS, 1);
 
 		dev_dbg(cpsw->dev, "promiscuity enabled\n");
 	} else {
-		/* Disable unknown unicast */
-		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
-				     ALE_P0_UNI_FLOOD, 0);
+		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM, ALE_BYPASS,
+				     cpsw->ale_bypass);
 		dev_dbg(cpsw->dev, "promiscuity disabled\n");
 	}
 }
@@ -1769,6 +1767,14 @@ static int cpsw_dl_switch_mode_set(struct devlink *dl, u32 id,
 		cpsw_ale_control_set(cpsw->ale, 0, ALE_BYPASS, 0);
 		cpsw->data.dual_emac = true;
 	}
+
+	/* ALE_BYPASS has been reset above, re-apply promiscuity */
+	for (i = 0; i < cpsw->data.slaves; i++) {
+		struct net_device *sl_ndev = cpsw->slaves[i].ndev;
+
+		if (sl_ndev && netif_running(sl_ndev))
+			cpsw_ndo_set_rx_mode(sl_ndev);
+	}
 exit:
 	rtnl_unlock();
 
-- 
2.56.1

