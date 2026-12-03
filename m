Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285121;
	b=DgCz6BQ1V9QCEbBqSUHreiMwTay1cjqIH48RIPAtQx0yRsf8uXgVoPis7wxjgC5TmLqV
	 AEEQsY5Y//4D6KAqBSrRq+ErfTO905IqS4oHTdZ27C96Nt3Y5BZdSH7vWBsF2PB3FeSJE
	 6dvcoZNLJjCcysZoSrnLljfEfQ+zD3VUpcwQJ6QJKcwsVbGFaxvLMb3l0FZlJZr1/LQFc
	 nX17n1ktSNk/FN0S0zRS8LHJAkIUk1JXO0aVO5iAceS57/GWJlQdLoCfYv40hMtx4noNQ
	 d0xhodXLre4+HqYlf8PtxkvrL5VoKcr3e3Jrq4OYCLRugE+adbWQPQXhqRbWhswt/vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285121;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Flowmailer-Platform:Feedback-ID;
	bh=8Jr9DEZR86jZL7tMDUW7wMEzyTYi+pVMvN+wobisBBg=;
	b=45at+bqA3u74680zi7kp1en/CS9E2fedj2AX/6EL7FxEWk7bn1OOvjOH8bIXhLRgrbYw
	 ksr23hUk3Fhso/K89L7j1UGcr7lSKak6jn3TEo2QySpmL7j0u3w3rQ3a128P4wSRwo0GL
	 saV8X8gWAwR0JCZL293e6rzP8hg/ZKXMBOGnUCHvoN2EaF+PZFE5w+PjTDeDo5uOJdvts
	 0w/yLRzlphviW/SPPMRl4WyqLlqz0YpUt7S7olKN/5ktbzsnoTQYFY/YEyf9Q5D1W1EtY
	 +e/FRfdRLyqCZmp2I8erFLTYVNEJJd9HEgSY5AyDXK+U3+6o81wkjXKf/nhDN/CeZjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=hsUOYWM3;
	arc=none smtp.remote-ip=185.136.64.228
Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBC8606A338
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 08:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBC8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=hsUOYWM3
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 20261203080518ecfba57c42000207ff
        for <linux-omap@vger.kernel.org>;
        Thu, 03 Dec 2026 09:05:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=8Jr9DEZR86jZL7tMDUW7wMEzyTYi+pVMvN+wobisBBg=;
 b=hsUOYWM3xj3YEnF7C0DzCXLOc+epBTbTojsGSpK/waAuxj4eswWgBncSbSxvHpqB/dZhIE
 cYFtQP6sqydHkCxGJdgifN4xGPSobaxEkDdB9rGlcqCsZPv/zyNbaANqmOLd2EliG/gHvCQm
 VsTKzg9cXn6QVImYrt3Q/D3hCZKUwE012B2OlV/levdlLTHoX8tB6Ur6fu8lHnyfQTZk3U/R
 ZLLfna4UIWhQofKMb8CaTOs6bh3eAcYfyJNN81YDkkkX5GcHBzcwSwu/r8KiHHbAC6olTV7f
 gMvGnHY3QWVhq0HfJlAipeG7fCD5Z+kqq5ViljubPX1tVlh1DhRIax6Q==;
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
	linux-omap@vger.kernel.org
Subject: [PATCH net-next 2/3] net: ethernet: ti: cpsw: forward unknown VLANs in promiscuous switch mode
Date: Thu,  3 Dec 2026 09:05:10 +0100
Message-ID: <20261203080514.577407-3-alexander.sverdlin@siemens.com>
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

In switch mode the ALE is VLAN-aware and the Unknown VLAN register is left
at its reset value, so frames tagged with a VID the ALE doesn't know are
dropped even if the interface is promiscuous.

This breaks DSA switches with VLAN-based tagging protocols, like LAN9303,
which encodes the source port in the VID: DSA puts the conduit into
promiscuous mode, but the ALE drops the frames coming from the switch.

dual_emac mode already bypasses the ALE in promiscuous mode. In switch
mode program the unknown VLAN member list and flood masks to all ports
while promiscuous. The unknown VLAN force untagged egress mask stays 0,
so the tags are preserved.

Fixes: 0cd8f9cc0654 ("drivers: net: cpsw: enable promiscuous mode support")
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
---
 drivers/net/ethernet/ti/cpsw.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/ti/cpsw.c b/drivers/net/ethernet/ti/cpsw.c
index 14350ec5b7d0c..1390bf5ecba8c 100644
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

