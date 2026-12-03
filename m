Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285121;
	b=oMWuvLZ8Nq0D8VyihYjbeKXnJZjNXD6N3x6L/j/Cq5Df6QMIfvYmKL6H4xkk67PcWkcI
	 aCTtuMCweBwUeCofpX8iX0XKr/Owz0vz5yID3zmdqPPxvXPRilSZMyVyjE3xnTF7hEyup
	 toPBtDeKaVyhWvzQBRF3tFewfoPl4EUrAXo6zoih0ob4tK4xvQMyziLxaAScTNii/Qd3E
	 9gbNNISyq3lFjCPVG32fY7Lu3/zw+w4BaeYfhgautMLbetDjyyD35knY1eShYpFUQ88VK
	 jIiXC0J/kqB2vx6JWIkP2E1EfzmAwFhRkB5GWvpq1J/8BbY6nqh7Xz/mAtnS0o+vwgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285121;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=RjWpVDxfHe9Opr2vui4JpC2POXVBRW5iT+TU2mB1mzc=;
	b=u4SqBmO+uuV1Rggw0nutx1jta2Ywce99cvfeTEupVCMVTcrm/D4p7hNsZrM2BhrlAJaF
	 wpkDMWEVEJTE2eXcXbII5uzhRDH46XSWWmSpQxDIzGqTq7Oj9bVsP/T7uHI+GvwQ2Wp8S
	 qei3fVyR0iqqzxisH7uUROPnZdmw/K/xPl016lxO0yEwvfupGGSCtlibJnoRtebC0qspT
	 fN3bOE1aOosU74VoNzVwyiN5ivGe97LXi7MgRvSapcEyxD9f0IC8qIwfwvvZBZdRZ5LPA
	 MTf0W+17g3evs+nurzzDWksnT8I1MboEtFHmQTm49sf0dvZ7zHSHB5Ly2jm4BUWsfgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=CuwROPGS;
	arc=none smtp.remote-ip=185.136.65.225
Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87C2606A681
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 08:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B87C2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=CuwROPGS
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 20261203080518dc5abeb18000020752
        for <linux-omap@vger.kernel.org>;
        Thu, 03 Dec 2026 09:05:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=RjWpVDxfHe9Opr2vui4JpC2POXVBRW5iT+TU2mB1mzc=;
 b=CuwROPGSF+k+1Z/VyfkEhATO3VlPBuRfAjZclV6nuj15NybrHa/dWE7o89rp8zP+7UciHd
 BuOP5opqbZPbNjGeiGyFpLbgdTXWdTcrBozCMhkkWHB8VXY1rBIB0QWqTJ35JtRoaCHScA30
 uHTnMxsmKbwnRFhN5HtJRecC3TryiYdlVZ/FgJPIN5WjvPj+FXARAAzsNNY7xSI6LJ2iOihB
 We3XQgtp6zRcyWIcW4rWWCZpRbQHH8Dzq1X+KjikLcmiI7+uzK+bBZ1gd4khODKVN6rFbiYP
 eUB7mNQ3I/SGbnDHPUDA31JEy459i2LT0+I/iGrce7LaJlAcayjG3nVw==;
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
Subject: [PATCH net-next 3/3] net: ethernet: ti: cpsw: don't untag frames on DSA conduit
Date: Thu,  3 Dec 2026 09:05:11 +0100
Message-ID: <20261203080514.577407-4-alexander.sverdlin@siemens.com>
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

cpsw_rx_vlan_encap() strips the VLAN tag of received frames and passes it
as hwaccel tag, unless the host port is in the force untagged egress mask
of the VLAN. In the latter case the tag is lost. In dual-MAC mode this is
the case for the port VLANs, which default to VID 1 and 2 if not
configured in DT.

DSA tagging protocols which carry information in the VLAN tag, like
LAN9303, which encodes the source port in the VID, then interpret the
payload as the tag. Frames from LAN9303 port 1 are dropped with "Dropping
packet due to invalid source port".

Hand the frames to DSA as received if the netdev is a DSA conduit.

Fixes: 4b41d3436796 ("net: ethernet: ti: cpsw: allow untagged traffic on host port")
Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/net/ethernet/ti/cpsw_priv.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/ti/cpsw_priv.c b/drivers/net/ethernet/ti/cpsw_priv.c
index 0580a7885d339..60f9db93ba735 100644
--- a/drivers/net/ethernet/ti/cpsw_priv.c
+++ b/drivers/net/ethernet/ti/cpsw_priv.c
@@ -18,6 +18,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/skbuff.h>
+#include <net/dsa.h>
 #include <net/page_pool/helpers.h>
 #include <net/pkt_cls.h>
 #include <net/pkt_sched.h>
@@ -248,6 +249,10 @@ void cpsw_rx_vlan_encap(struct sk_buff *skb)
 	/* Remove VLAN header encapsulation word */
 	skb_pull(skb, CPSW_RX_VLAN_ENCAP_HDR_SIZE);
 
+	/* VLAN tag may carry DSA tagging information, keep it intact */
+	if (netdev_uses_dsa(skb->dev))
+		return;
+
 	pkt_type = (rx_vlan_encap_hdr >>
 		    CPSW_RX_VLAN_ENCAP_HDR_PKT_TYPE_SHIFT) &
 		    CPSW_RX_VLAN_ENCAP_HDR_PKT_TYPE_MSK;
-- 
2.56.1

