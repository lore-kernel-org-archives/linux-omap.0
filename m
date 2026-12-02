Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796207383;
	b=5Xq7QO7mbtQlbxYuulaOd80U9mLDh+otrHbh+lRxI9c0V8mEDRwNm4pq3EahHQ7BY7x9
	 OAg+w7wVjiWT0caDBeuZYp5GQWomlHwiEJWo5cpSGKCH8TFglcKJiNQhyi80GG6uy8KKz
	 ejutDWb32D3OkayP5qrQEV+0Wd4QgH0ZuTImmDlK51b4gn+RyvaBA2hSNYkZ+md5fAjJu
	 +wXFwC9lEjwVU8jIDTnUAA9Z/LLUPB0pHsLySWh6Xz8sResrVhquLuCCk6GQlEbdJ2V+H
	 jS4rDnxJ/cT1iS/3Wiuv+aZWmqursAcTMuWb3fK3cXcRrArW6XAgLtiCBoqpksj4yIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207383;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JriDCzM1gLcfN1dIvf9g30QAYS8l5gLxhkGQl9Bwf1k=;
	b=gYpZVPUsnDuWmie6ySeo4QQ6OeYpLPdX+vcsgpTx5+DfXdvgRamMRFsjlGKI9l31XWaG
	 jaQNYtIrQtowhw++syyM4h/mYIh5plTyUGc1J7pUrpzwI1r+oUw2op0UTSpJJq6T3yhRb
	 oatSieYBM7UEQQ5MpzahFjPP4/+lRN/HQ26Ai6EljWud+fxWrBBoQwih7p5dxgKUjjgig
	 shZEz0859OMCV9tz06lYT9dXyqx9TE4tkwN2qGjcklZFkqNupmnALbFxHsHrmF6V9heE/
	 50Dh8ph8d4M3gkWCOXNrnq5v9ezZEByRanmte+iwnApzGG3HXadg75e6mj9Q+lZM+1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cipFFufk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA48606A322;
	Wed,  2 Dec 2026 10:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cipFFufk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796207383;
	b=MHcTUMVrc17EKkgu0Tg088na86xu4MriBEGtDPQgDoO/AqbRrbKICsZ07MK9vPHrE+5Q
	 lvCLl4HhTBtS07Ls2MpWPZo+66czShLeZ5zew0B1A5iwMydrTKLFV8z1g83iQvGznV2HW
	 3scwmmAxkJ2TO1KsznWhZ7kRs+YVQiMXXhdu/uzq/UlSg0DuV+AHLyjY1eyGyEJewu5jg
	 mtwvyr7ZtEuLcGyDUqyFwRsgZwlLeyjDk8zhKJvt+tCLWu47cmCwn24h1HkQpvrYfEC5p
	 eSJM7YjtBqccHP8Pd35RtbRxY3MT40ZkxcDEjICk19vh9im2iYwD0RTsatq3KrprtAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207383;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JriDCzM1gLcfN1dIvf9g30QAYS8l5gLxhkGQl9Bwf1k=;
	b=wm5gb8FKFLutaw/GPAVASMfvSHFOjL+/SFp6r89HvnnJcQ+yOVNcZf4Ktd1yDH56hiyS
	 8UajjPoTM+TR2cIo3+gS/tTzcXpt4JvqTzPxCkINHZTtzSoe+SI4vf8Uwz5ggZJaD9GDi
	 HWjgc2f4YZFZwZDkC5Ipos/81PfhB1JB8C12BZtmKAJQivkFBfFvoYPp6hP9BbiAC0HuQ
	 9n6xAgfUtvCl8O2QX8uzu+KN4WeaPLqwi15gLYM7Hx2hqaF0mP8pxqTKo+dM8/UHqKp1B
	 miJAH9GrpEr5JBehoJ3WZ/+IcCZVnfyiCeVBbNmNAmQwyI6n5M5hqUTDdPu91xtxmWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29EA01F00893;
	Wed,  2 Dec 2026 10:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796207383;
	bh=JriDCzM1gLcfN1dIvf9g30QAYS8l5gLxhkGQl9Bwf1k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cipFFufkNM0ztYN5op4r5BXaH5yRxEKmtyo5Vcc2FHE12pMV2eIfUmb0vi1uimKzc
	 oKzfDMuYAIR9Wrwi8JvoX/Gtt41pwlLb+ogjCnxR2IAXEUrwBt5TE0bILFmerZ/o1B
	 68V1k12MbVACfwELLJRpYdal0Gdn+u/v+P1kdUVA0GbtMPEezt1gnFlwsFKFPivZRY
	 T6A3egWAf+eyLgXE2FtFM5GAIEUsPpqZrslGgeAHIXbItkKA4F+cr66opRt4Cwqy8B
	 1xT+ate73Jm35lwGTlaWOW8CA0k7JDG2+A+DjD6qN/MTtBfK0mLp/uiSqutV+uJbyD
	 mqQWwaM6upXNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA9714F387;
	Wed,  2 Dec 2026 10:29:29 +0000 (UTC)
From: Manuel Janocha via B4 Relay <devnull+manuel.janocha.amperfied.com@kernel.org>
Date: Wed, 02 Dec 2026 10:29:27 +0000
Subject: [PATCH net v3 1/4] net: netcp: do not disable interrupts in the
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
Message-Id: <20261202-cpsw-ale-lock-v3-1-b40dc361d6b9@amperfied.com>
References: <20261202-cpsw-ale-lock-v3-0-b40dc361d6b9@amperfied.com>
In-Reply-To: <20261202-cpsw-ale-lock-v3-0-b40dc361d6b9@amperfied.com>
To: Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Roger Quadros <rogerq@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-omap@vger.kernel.org, netdev@vger.kernel.org, 
 Kuniyuki Iwashima <kuniyu@google.com>, 
 Manuel Janocha <manuel.janocha@amperfied.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796207368; l=3154;
 i=manuel.janocha@amperfied.com; s=20261127; h=from:subject:message-id;
 bh=We0InfJyE00JG2ueHwBeaRohRfAOwgcrOPZgr8yWPfU=;
 b=ERxxhNxhTYuAiWX6GkpZiRjZh41se6vp4cSTThVmvMbM4p+MfMA0Xv+JXTDehlDJOrbtiR12M
 6djE1yX0NbDBhIEq3gybYjQ+qElt6M16N84i+8MqEVrkpkgTWmWl7B0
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
netcp_set_rx_mode() and does not disable hard interrupts. It is also a
prerequisite for the next patch, which takes a lock in the ALE library
with spin_lock_bh(), so that no caller holds off interrupts while it
scans the table.

Testing: compile-tested only (arm, multi_v7_defconfig with the netcp
drivers enabled, W=1). No hardware with netcp was available.

Tooling: this patch and its changelog were prepared with an AI coding
assistant (Claude).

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


