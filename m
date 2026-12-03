Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300060;
	b=gxtXcZeIeezBuy6Z/MwozCYoYDm3sqEUxACE6fo0Zb0EJiJ+Ftup+5/QAs446dvEYyN2
	 5d9kVVj/UsGyATGg2xESa1+Eu0DyhLwrZa1yYpuPURfheGHYgMLbXmwrktbWmvzwoPW8t
	 UW719R3wfQC16ReN3l+VMQ4XncsanEroJ2aWpfwKH3pJo5hbla3BaIoOMdR20NhZif/M3
	 0V2Vx5sQU7C+y0OjOA1NdLIBeRfyQD8CrCFf9G9gVGsRpD9Gsvuo2ovChGviwBIr+Yfto
	 mgOg/ebqxlxXmYSitgbxg2TOSblygo3YrVv13O1In4EZv4xF7lHVDEXtbJxIm+9L4NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300060;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gfVEpIp4VJ4g+RnrKs2Q5TjrNwOfRx1wa5PtOY55YP8=;
	b=q7VP0MSD8qzP3aAJsLvQ7c6iwma4MZ/11izAWgN5XtQiCzmxCpgEiBLKnZvqK0RFQNcO
	 Xshqm0UMbDHCfZZaTTXl3LEDMitX0O+amf9n5uRW0p9vRfauZ2HgDiVMG+1xzS4rr2/h0
	 omMH9c4rVRy9RQi6E++u+e+gXW93XSq+gqySSvoYfoiIOYoEBB/cMdn50nYChzkkxHUUs
	 rb8+7Nm11Gq7cKy7C+Aox4IjzB7cDLwG/ZurJrlAjQFNoGY6La+9i+7JzTNQl99bbn1Ya
	 S2czzWCCX7j2KE71M2OkJrYpoawbBrxwutAYfJszsqkOHe42GZEyhoTdEMRCu0dezsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFe6JbD1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB15606BCF2;
	Thu,  3 Dec 2026 12:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFe6JbD1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796300059;
	b=mU1kEODf+nxo1L3XLuKCQMMH7PLyr3hPL1L2IkTufLMtZB05ZXXxwAjcMRumh/tEDRI2
	 LTonRptVpTu+sxX+G0OeG7TyK1i4UiIOFEvLggsdWtCQYTnjvRLyJits1lDiSV9vrXIPS
	 7+gSpulCjz3iAYZI0paDTRPDdsKvurMY7qxoCZlqWwuEF0vQKd2dtuzzCOEqlAP/g+BN6
	 FthcTQlV7784PRJXweMnHray638+EimyzxXkFRpKx9MA8KKLXnj+72v5SyzySHlED8H0n
	 t/1gaJyDBR4b5T93tgYEexfZyBecrQhxbo0nbcB5JSGD/3rjdOfbuTuowPVo1smmw2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796300059;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gfVEpIp4VJ4g+RnrKs2Q5TjrNwOfRx1wa5PtOY55YP8=;
	b=RarDmKwI8wIT3QFQQ9w2KghF9uTDlT+KGoUW2EVNpQlvP671CxZ+3LrHFyPqDCU4UjxC
	 pL036ZVESwasmdGBFeEPK8W+kRL8JgtWarim1khV5OMbA+CPsqaxgtAx4+XyG97T0tpRo
	 fV3iWLohzU1nDHxLfICdGhXvWwPVDNCb/yWt0ysoQ7vXZbj0avTibLKIKPXgMcoL1j2ok
	 eVmHCgt8OMLagfI67zIW8AkY2qmotf7TO6OXreIRCxCajNKoJUKy9zkCeiJU6Ib1Yj8Xg
	 FCAFJQ9qQVxR3luDZHvApb9e9mYIugT5jQMArOeeHMoLfW58rDoBXaRkyVI0FUV64Qw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DF3ED1F00A1F;
	Thu,  3 Dec 2026 12:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300059;
	bh=gfVEpIp4VJ4g+RnrKs2Q5TjrNwOfRx1wa5PtOY55YP8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XFe6JbD1aMLOc4NRK1cKa4Ee63L51XlYXFFvXUGBtLGD4GAP9ruR2AAUcWtBkZJ/f
	 AYHKa9ThP5e1aUJIHmmeQAlV5gEoZEcO+bQudQQd9QLk7tpDmg/vIjyUakvhMH9kMY
	 RR04HoPLzmER7NOAIF1+e3ewEfY8ykt7AQdVWy/SsilMaejrozcr5DNxNseAq40faC
	 OvMVYApfpnE4IyXH9/g98rHMeeFFLV6jfdbDBxSUs3L/M5wi2oY3y5dLlYvPQ8uno4
	 cInhvpLJmbxxEFxyAcUXylXCiHWjRNBVzvRYsSQwQITkkOZc8qIfVJ0InkW4tNHEvX
	 3rBG91fm7FHWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6CC814F970;
	Thu,  3 Dec 2026 12:14:18 +0000 (UTC)
From: Manuel Janocha via B4 Relay <devnull+manuel.janocha.amperfied.com@kernel.org>
Date: Thu, 03 Dec 2026 12:14:15 +0000
Subject: [PATCH net v4 1/4] net: netcp: do not disable interrupts in the
 VLAN callbacks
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
Message-Id: <20261203-cpsw-ale-lock-v4-1-4ecfbc4bb042@amperfied.com>
References: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
In-Reply-To: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
To: Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Roger Quadros <rogerq@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-omap@vger.kernel.org, netdev@vger.kernel.org, 
 Kuniyuki Iwashima <kuniyu@google.com>, 
 Manuel Janocha <manuel.janocha@amperfied.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796300057; l=3599;
 i=manuel.janocha@amperfied.com; s=20261127; h=from:subject:message-id;
 bh=nhj7OC44yOo7VuLuw0zBb+Uym7VEq7tOt9LJ+PwE4RU=;
 b=y5zX0iwkjS5ZzHIWyDKxuKtziNxqV9pS7jliRep1ANbmcfp1MvSmHD2SIaJeogeSCzKymKt8k
 +LaV6b8fCGgAmACxc7bvzQz91NL3BfAfP8TlNsqFFgVeZufwAMcB8YF
X-Developer-Key: i=manuel.janocha@amperfied.com; a=ed25519;
 pk=DEqXiAa78UfHuuvMWJsylc0F41gl8N+i7WtqrDb4xCQ=
X-Endpoint-Received: by B4 Relay for manuel.janocha@amperfied.com/20261127
 with auth_id=1666
X-Original-From: Manuel Janocha <manuel.janocha@amperfied.com>
Reply-To: manuel.janocha@amperfied.com
Content-Transfer-Encoding: 7bit

From: Manuel Janocha <manuel.janocha@amperfied.com>

netcp_rx_add_vid() and netcp_rx_kill_vid() take netcp->lock with
spin_lock_irqsave(). The lock only protects the module list walk and
is otherwise taken in netcp_set_rx_mode() with spin_lock() under
netif_addr_lock_bh(), and with spin_lock_irqsave() in the hook
registration functions, which run in process context. It is never taken
from hard interrupt context. Both callbacks are ndo_vlan_rx_add_vid and
ndo_vlan_rx_kill_vid, which the VLAN core calls in process context.

The callbacks end up in gbe_add_vid() and gbe_del_vid(), which call
cpsw_ale_add_vlan() and cpsw_ale_del_vlan(). These scan the whole ALE
table with MMIO accesses and run with interrupts disabled for that
time.

Use spin_lock_bh() instead. This keeps the exclusion against
netcp_set_rx_mode() and does not disable hard interrupts.

The next patch, "net: ethernet: ti: cpsw_ale: serialize ALE table
accesses", makes cpsw_ale_add_vlan() and cpsw_ale_del_vlan() take a
lock with spin_lock_bh(). With netcp->lock still taken by
spin_lock_irqsave(), spin_unlock_bh() would then run with hard
interrupts disabled, which trips lockdep_assert_irqs_enabled() in
__local_bh_enable_ip() and can run pending softirqs with interrupts
off. That patch needs this one to be correct, so this one carries the
same Fixes tag and both are backported together.

Testing: compile-tested only (arm, multi_v7_defconfig with the netcp
drivers enabled, W=1). No hardware with netcp was available.

Tooling: this patch and its changelog were prepared with an AI coding
assistant (Claude).

Fixes: 1767bb2d47b7 ("ipv6: mcast: Don't hold RTNL for IPV6_ADD_MEMBERSHIP and MCAST_JOIN_GROUP.")
Cc: stable@vger.kernel.org
Signed-off-by: Manuel Janocha <manuel.janocha@amperfied.com>
---
 drivers/net/ethernet/ti/netcp_core.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/ti/netcp_core.c b/drivers/net/ethernet/ti/netcp_core.c
index f5e093dc983b..09fa4c732155 100644
--- a/drivers/net/ethernet/ti/netcp_core.c
+++ b/drivers/net/ethernet/ti/netcp_core.c
@@ -1881,12 +1881,11 @@ static int netcp_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid)
 	struct netcp_intf *netcp = netdev_priv(ndev);
 	struct netcp_intf_modpriv *intf_modpriv;
 	struct netcp_module *module;
-	unsigned long flags;
 	int err = 0;
 
 	dev_dbg(netcp->ndev_dev, "adding rx vlan id: %d\n", vid);
 
-	spin_lock_irqsave(&netcp->lock, flags);
+	spin_lock_bh(&netcp->lock);
 	for_each_module(netcp, intf_modpriv) {
 		module = intf_modpriv->netcp_module;
 		if ((module->add_vid) && (vid != 0)) {
@@ -1898,7 +1897,7 @@ static int netcp_rx_add_vid(struct net_device *ndev, __be16 proto, u16 vid)
 			}
 		}
 	}
-	spin_unlock_irqrestore(&netcp->lock, flags);
+	spin_unlock_bh(&netcp->lock);
 
 	return err;
 }
@@ -1908,12 +1907,11 @@ static int netcp_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vid)
 	struct netcp_intf *netcp = netdev_priv(ndev);
 	struct netcp_intf_modpriv *intf_modpriv;
 	struct netcp_module *module;
-	unsigned long flags;
 	int err = 0;
 
 	dev_dbg(netcp->ndev_dev, "removing rx vlan id: %d\n", vid);
 
-	spin_lock_irqsave(&netcp->lock, flags);
+	spin_lock_bh(&netcp->lock);
 	for_each_module(netcp, intf_modpriv) {
 		module = intf_modpriv->netcp_module;
 		if (module->del_vid) {
@@ -1925,7 +1923,7 @@ static int netcp_rx_kill_vid(struct net_device *ndev, __be16 proto, u16 vid)
 			}
 		}
 	}
-	spin_unlock_irqrestore(&netcp->lock, flags);
+	spin_unlock_bh(&netcp->lock);
 	return err;
 }
 

-- 
2.34.1


