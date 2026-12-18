Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613810;
	b=Jo/Qd8ww0u+/OP93IJBwa4UyUssUC5tKYQnRtJ1l0MaCj0giOLjo2NCAEIniewzmyPil
	 rRFXQKdmU/tVHDhomZClvXLNHY71sLaPR7gd/JYwQM2B3/7c6tN0IfJlMf+e2In5uL+DY
	 WTDpyYCGqqNmw51AhykKcbPnhYJUEzp1sIoBnKdeD0SRZm5S6k0b+kGc6qoVcAwHG8cLE
	 7O2lXyFYktlcJ6+hJwFSub+oAguOYDFxT2cE869IIyiL2IoY+8xQOgjCDgroKks+4cv/Z
	 1BnpYUYik/TdL7GEYzFauQK3gcLg9aMi+ulFWy2vyjS/ravYoA6as8KtIhaGh92MZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613810;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=i6MnE/tNTpSeErDjeNuQ91GXE1M4px/qx7OLZ3ez6pA=;
	b=kksPzh3zK2XvbllYNtKx6gTd14pT2kkMR3P+YH2w3m0EN66z7t3I06+Chja+TYDedae/
	 NAjTrdajPGVazjfPgRJRVF0AJd45h8EX1iwTTD54PsUPlZXd0jduv+wCy/QV0KcxOQgAj
	 PrqYLFq1GKMXMiG8TPJ+ryLI1EdH8eG3+Jcm/W/RINARpvvgKKMfYyUbvY/4gs2uzTnfI
	 WLcvtjefmC8Z38pdko3fmcOKtc0yVVpLkK7yrJVPP5anihGZEjLj9CgqMRM102Wl8Bmz9
	 MyR+Zhuo9IRQdbS79ZnjR0Z3gQ+n24H6DVG0yYm777Q6NxMrqDv4KsXON7VoL1LAXmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=e1W2UE50;
	arc=none smtp.remote-ip=185.136.65.225
Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DB0606A33A
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 17:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1DB0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=e1W2UE50
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 20261218171005e214ce8f5a000207e9
        for <linux-omap@vger.kernel.org>;
        Fri, 18 Dec 2026 18:10:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=i6MnE/tNTpSeErDjeNuQ91GXE1M4px/qx7OLZ3ez6pA=;
 b=e1W2UE50ccGNMAiptUZcnlXMPuyp5W1jgCNZNoOVJxNxU+8mOKEEQYYMN38CWGsCMbQR8o
 tAL6bu7GqFYRKJRYHNZwfHU2s/U6W6S2Z1rdBFxDy7lQgHZ18DG3GK3WS9b3FnN8v/rDP2vi
 L5mhdqEytaet+YOSmrJq5wqdwXOz8+sShegGIovA9ILvk3PfdRNBcMsrwS1d27JUIP8aNsjE
 c8SbWfk7UInFN9oaAjArnbTxkFVoLN0mnUVA5FcbkWSzqqFcS6Bkaxp8fDPpSW7D8fuWqtje
 MHew6EZf9KPnxhuW/YbV3zsNdkQoTZj8s4q/r1OREnJZQ/mxvd3/TgpQ==;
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
Subject: [PATCH net-next v2 1/2] net: ethernet: ti: cpsw_new: pass unknown VLANs to host in promiscuous mode
Date: Fri, 18 Dec 2026 18:09:58 +0100
Message-ID: <20261218171001.2678600-2-alexander.sverdlin@siemens.com>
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

In dual-MAC mode the ALE is VLAN-aware and every slave port has
ALE_PORT_DROP_UNKNOWN_VLAN (VID_INGRESS_CHECK) set, while the Unknown VLAN
member list is left at its reset value 0. Frames tagged with a VID the ALE
doesn't know are therefore dropped on ingress even if the interface is
promiscuous; ALE_P0_UNI_FLOOD only helps with unknown unicast in known
VLANs.

This breaks DSA switches with VLAN-based tagging protocols, like LAN9303,
which encode the source port in the VID: DSA puts the conduit into
promiscuous mode, but the ALE drops the frames coming from the switch.

Make the Unknown VLAN member list follow the promiscuous ports, so that the
ingress check only lets unknown VLANs in on these, and limit the Unknown
VLAN (un)registered multicast flood masks to the host port in dual-MAC
mode. VID_INGRESS_CHECK stays enabled and non-promiscuous ports keep their
VLAN filtering. If both ports are promiscuous, unknown unicast of unknown
VLANs can be forwarded between them, as the ALE has no flood mask for
unknown unicast; document this.

Reset the Unknown VLAN register on the switch to switch mode, which doesn't
use it, and re-apply the rx mode of the running ports after a switch mode
change, which resets the ALE, so that the promiscuous state isn't lost.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 .../ethernet/ti/cpsw_switchdev.rst            |  6 +++-
 drivers/net/ethernet/ti/cpsw_new.c            | 36 ++++++++++++++++++-
 2 files changed, 40 insertions(+), 2 deletions(-)

diff --git a/Documentation/networking/device_drivers/ethernet/ti/cpsw_switchdev.rst b/Documentation/networking/device_drivers/ethernet/ti/cpsw_switchdev.rst
index 2f3c43a32bfc2..aa5e6ef78e6bf 100644
--- a/Documentation/networking/device_drivers/ethernet/ti/cpsw_switchdev.rst
+++ b/Documentation/networking/device_drivers/ethernet/ti/cpsw_switchdev.rst
@@ -32,7 +32,11 @@ Dual mac mode
    So, Ports in promiscuous mode will keep possibility of mcast and vlan
    filtering, which is provides significant benefits when ports are joined
    to the same bridge, but without enabling "switch" mode, or to different
-   bridges.
+   bridges. Frames of VLANs not known to the ALE are still passed to the
+   Host on ports in promiscuous mode, which is required e.g. by DSA tagging
+   protocols encoding the source port in the VID. If both ports are in
+   promiscuous mode, unknown unicast of such VLANs can be forwarded between
+   them.
  - learning disabled on ports as it make not too much sense for
    segregated ports - no forwarding in HW.
  - enabled basic support for devlink.
diff --git a/drivers/net/ethernet/ti/cpsw_new.c b/drivers/net/ethernet/ti/cpsw_new.c
index 9ea7b6ffc992b..908f418c58720 100644
--- a/drivers/net/ethernet/ti/cpsw_new.c
+++ b/drivers/net/ethernet/ti/cpsw_new.c
@@ -79,6 +79,7 @@ static bool cpsw_is_switch_en(struct cpsw_common *cpsw)
 static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
 {
 	struct cpsw_common *cpsw = ndev_to_cpsw(ndev);
+	u32 unknown_vlan_member = 0;
 	bool enable_uni = false;
 	int i;
 
@@ -91,8 +92,10 @@ static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
 	 */
 	for (i = 0; i < cpsw->data.slaves; i++)
 		if (cpsw->slaves[i].ndev &&
-		    (cpsw->slaves[i].ndev->flags & IFF_PROMISC))
+		    (cpsw->slaves[i].ndev->flags & IFF_PROMISC)) {
 			enable_uni = true;
+			unknown_vlan_member |= BIT(i + 1);
+		}
 
 	if (!enable && enable_uni) {
 		enable = enable_uni;
@@ -104,6 +107,11 @@ static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
 		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
 				     ALE_P0_UNI_FLOOD, 1);
 
+		/* Let frames of unknown VLANs pass the ingress check of
+		 * the promiscuous ports, the flood masks keep them to the host
+		 */
+		unknown_vlan_member |= ALE_PORT_HOST;
+
 		dev_dbg(cpsw->dev, "promiscuity enabled\n");
 	} else {
 		/* Disable unknown unicast */
@@ -111,6 +119,9 @@ static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
 				     ALE_P0_UNI_FLOOD, 0);
 		dev_dbg(cpsw->dev, "promiscuity disabled\n");
 	}
+
+	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
+			     ALE_PORT_UNKNOWN_VLAN_MEMBER, unknown_vlan_member);
 }
 
 /**
@@ -549,6 +560,13 @@ static void cpsw_init_host_port_switch(struct cpsw_common *cpsw)
 	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM, ALE_P0_UNI_FLOOD, 1);
 	dev_dbg(cpsw->dev, "Set P0_UNI_FLOOD\n");
 	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM, ALE_PORT_NOLEARN, 0);
+
+	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
+			     ALE_PORT_UNKNOWN_VLAN_MEMBER, 0);
+	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
+			     ALE_PORT_UNKNOWN_MCAST_FLOOD, 0);
+	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
+			     ALE_PORT_UNKNOWN_REG_MCAST_FLOOD, 0);
 }
 
 static void cpsw_init_host_port_dual_mac(struct cpsw_common *cpsw)
@@ -565,6 +583,14 @@ static void cpsw_init_host_port_dual_mac(struct cpsw_common *cpsw)
 	cpsw_ale_add_vlan(cpsw->ale, vlan, ALE_ALL_PORTS, ALE_ALL_PORTS, 0, 0);
 	/* learning make no sense in dual_mac mode */
 	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM, ALE_PORT_NOLEARN, 1);
+
+	/* Unknown VLANs never reach the slave ports, see cpsw_set_promiscious() */
+	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
+			     ALE_PORT_UNKNOWN_VLAN_MEMBER, 0);
+	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
+			     ALE_PORT_UNKNOWN_MCAST_FLOOD, ALE_PORT_HOST);
+	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
+			     ALE_PORT_UNKNOWN_REG_MCAST_FLOOD, ALE_PORT_HOST);
 }
 
 static void cpsw_init_host_port(struct cpsw_priv *priv)
@@ -1769,6 +1795,14 @@ static int cpsw_dl_switch_mode_set(struct devlink *dl, u32 id,
 		cpsw_ale_control_set(cpsw->ale, 0, ALE_BYPASS, 0);
 		cpsw->data.dual_emac = true;
 	}
+
+	/* The ALE has been reset above, restore the promiscuous state */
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

