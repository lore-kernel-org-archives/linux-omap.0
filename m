Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613810;
	b=JfZEZ8zhGSRhf6S5VPlRfyVnuwRAW7RxL0ru3L9nW9poIYsX36hSYuTA0yE9o4d4eSsR
	 n6BnaBUm9oeZGe0pcAxZEBH2h66hebIIxS/taFYXgF5GqSdTUuBRHkDsHCydMdwcTkBmV
	 5gZhpLaEWpR3tOhrA3VxeP8diFbsPeJkLCcS4R2mDRp5eXkRohFskgyUR++MgaoCwL5Kp
	 +9ynL7nt0ghN0MK8zAoisf+cUpxR60dCY5zPFU3E4xMkcniU5646aG9BqAC9Mdcu5wq8J
	 VskSbROXJ5uL/O5gTLLyTND9hPLBVwWTpjVa3rrST2L6gRUv3M/hYALt77xM2Smwe6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613810;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=L97PmqpkmERr9vzzbWBtEX8192j8564hQtgqmKKJp8M=;
	b=oV/hQbIKfU3sOepOaibYLxO7NMX7nghWt6OUfokyU79cMbzDdRmlNXC0T2Exo7rtKnEk
	 TF6cKdVy74vC2JS8y2onjMRScmTlB2PcIPBGfn8bK5C/3E83CkqVgfiKTuWVMUlLSSNvU
	 19Si9sGzeIyxmtOse3q+YMIAReO//rqiZtiUqBCpadAytvn7rRZ4kNYrOiXs3x7V/bIfi
	 Ylo/6OWLmJxpoJ7ApGCkNWZVwMH9rAsQSyKqeBHEusshvB46DTia6t85spW8Nl0qaYccn
	 R3Lm6PF3W+vR4dtEi8ODsnreZFMLemBnlgaSA7V6GaS7oQgQgou4/L/+bjEumOEA4+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=J0rj8rZ8;
	arc=none smtp.remote-ip=185.136.64.227
Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE406606A334
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 17:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE406606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=J0rj8rZ8
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 2026121817100699554200790002078f
        for <linux-omap@vger.kernel.org>;
        Fri, 18 Dec 2026 18:10:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=L97PmqpkmERr9vzzbWBtEX8192j8564hQtgqmKKJp8M=;
 b=J0rj8rZ82qyhkLVSvg5ZQaIOTpF3LqTo7HhM+pduUFGVfNFKrocie4OLK0OZs7d8FOf/g1
 UOa1GdoB3BKUukgsOFtZArgYGkK9q7h6efIk7nhOQdA+WKGjm5GWb7MPrjfP33ZTuoDjDN8K
 HWwISEq1WLUlUp//Iym+HPozNh3MC93jSCPoIjjB5eQFMLoe0P/FlU2Mi+4okfoN2H+WJciZ
 rbrL+U4z+OkCkq+8ErDqM+/RpokP/9CYI98ejyAhaMCWDnZHPoCgvpgiw5pwYbnHbk/vOxx9
 A3pksh1a5bQFOR0DAuJ7Bfi2M4218H/z7VzTlYSaNAyAjaEfRcJ7ak+w==;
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
	Simon Horman <horms@kernel.org>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Kevin Hao <haokexin@gmail.com>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Murali Karicheri <m-karicheri2@ti.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	linux-omap@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH net-next v2 2/2] net: ethernet: ti: cpsw: forward unknown VLANs in promiscuous switch mode
Date: Fri, 18 Dec 2026 18:09:59 +0100
Message-ID: <20261218171001.2678600-3-alexander.sverdlin@siemens.com>
In-Reply-To: <20261218171001.2678600-1-alexander.sverdlin@siemens.com>
References: <20261218171001.2678600-1-alexander.sverdlin@siemens.com>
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

In switch mode the ALE is VLAN-aware. According to the ALE ingress process
in the AM335x TRM (SPRUH73Q, 14.3.2.7.2.1), a VLAN-aware ALE which doesn't
find the VID of a received frame uses the Unknown VLAN register
(ALE_UNKNOWNVLAN) in place of the VLAN entry: its member list,
(un)registered multicast flood and force untagged egress masks. The
register is left at its reset value 0, so the member list is empty and such
frames are dropped even if the interface is promiscuous. This is where the
"drop packet if VLAN not found" behaviour of ALE_VLAN_AWARE comes from;
a VLAN-unaware ALE uses all-ports masks instead.

This breaks DSA switches with VLAN-based tagging protocols, like LAN9303,
which encodes the source port in the VID: DSA puts the conduit into
promiscuous mode, but the ALE drops the frames coming from the switch.

dual_emac mode already bypasses the ALE in promiscuous mode. In switch mode
program the unknown VLAN member list and flood masks to all ports while
promiscuous. ALE_VLAN_AWARE stays set, so known VLANs keep their own masks,
and the unknown VLAN force untagged egress mask stays 0, so the tags are
preserved.

While promiscuous, frames of unknown VLANs are also forwarded between the
slave ports. In switch mode every VLAN the host knows is already a member
of all ports (cpsw_add_default_vlan(), cpsw_add_vlan_ale_entry()) and
promiscuous mode already floods unknown unicast, so this extends the
existing behaviour to VIDs the ALE doesn't know.

Tested on AM3352 in switch mode with a LAN9303 behind the only enabled
slave port: the frames tagged by the switch now reach the host.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/net/ethernet/ti/cpsw.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/ti/cpsw.c b/drivers/net/ethernet/ti/cpsw.c
index 898f2b747739d..3c800de791a99 100644
--- a/drivers/net/ethernet/ti/cpsw.c
+++ b/drivers/net/ethernet/ti/cpsw.c
@@ -150,11 +150,27 @@ static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
 
 			/* Flood All Unicast Packets to Host port */
 			cpsw_ale_control_set(ale, 0, ALE_P0_UNI_FLOOD, 1);
+
+			/* Forward packets of VLANs unknown to the ALE */
+			cpsw_ale_control_set(ale, 0, ALE_PORT_UNKNOWN_VLAN_MEMBER,
+					     ALE_ALL_PORTS);
+			cpsw_ale_control_set(ale, 0, ALE_PORT_UNKNOWN_MCAST_FLOOD,
+					     ALE_ALL_PORTS);
+			cpsw_ale_control_set(ale, 0,
+					     ALE_PORT_UNKNOWN_REG_MCAST_FLOOD,
+					     ALE_ALL_PORTS);
 			dev_dbg(&ndev->dev, "promiscuity enabled\n");
 		} else {
 			/* Don't Flood All Unicast Packets to Host port */
 			cpsw_ale_control_set(ale, 0, ALE_P0_UNI_FLOOD, 0);
 
+			cpsw_ale_control_set(ale, 0, ALE_PORT_UNKNOWN_VLAN_MEMBER,
+					     0);
+			cpsw_ale_control_set(ale, 0, ALE_PORT_UNKNOWN_MCAST_FLOOD,
+					     0);
+			cpsw_ale_control_set(ale, 0,
+					     ALE_PORT_UNKNOWN_REG_MCAST_FLOOD, 0);
+
 			/* Enable Learn for all ports (host is port 0 and slaves are port 1 and up */
 			for (i = 0; i <= cpsw->data.slaves; i++) {
 				cpsw_ale_control_set(ale, i,
-- 
2.56.1

