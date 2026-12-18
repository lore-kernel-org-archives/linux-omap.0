Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613810;
	b=hMechpdV/mIx8z8UDdMSH1PGyox7i93CJD64HhOOnAEAwFL64we1xed7o5KISooSAyX2
	 FIZTC5O1IxRUr2KwP8wSHFrdCnkkorP+5/U5o2jeYSfcqLltK1V1YP0QctA7haVIzRSFN
	 N+YE+AcLAmTeTx1/9G63Sd2WapVImE+Zq/9s09WwnIkjZVv/HTkxfqmfO5BNYdaUK0pvH
	 tErEGcMt13rk14ErwkRQMAJWIouyHcaEp0++1MyK0MHV4cA0uvWjypwFSYNpt8205HUhT
	 OB5swGcFUAsJRD6oRJw3DWovEiCF7wtyaVYTV4M2Tie5VVQW44IoePqcPlZr317gN7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613810;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=qjm61ZBd4KAX3nQfwOMHfbEpt+zji73PXkKdhYW0yts=;
	b=mRshdBTkR1c8kNbvB8QZe3ZfgP8atibfcZ85gYzNIhRXjsiUQMT6BNfsNIGI6kMYYL/U
	 mTN3wk+AKVE/a/tQeJB4/belIr/KfB5rsGdQIgIy3pJBrp0wXR+yGQxpuBN/yBnlzYWDU
	 v3DjdsSRmL0ycaYbPCU4IkIXJvGWGdWWQ8i0CWgQtudEDut6vQnZ0w0faTk823lYnraV5
	 tper7K7mwqMnketeUrZP1fTnDcrBz8RzmqHPNfJOmptygoYl9Yo/hVikIgxbidogqon1g
	 B0BQNDzJDl2HNng98XIF0g9RWaFs39fCMT5EHqjFVhe3i0A8Ndr85SsBTmTzu+NHGVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b="HLmCS/lK";
	arc=none smtp.remote-ip=185.136.64.228
Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC81606A32E
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 17:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFC81606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=HLmCS/lK
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 202612181710050e4dee60e300020711
        for <linux-omap@vger.kernel.org>;
        Fri, 18 Dec 2026 18:10:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=qjm61ZBd4KAX3nQfwOMHfbEpt+zji73PXkKdhYW0yts=;
 b=HLmCS/lKe6PInItK0DdHbgoflbuuUp5hYYj3+DcEK5Os7/FUxFDYXYErEIH8b6Vjz24UFb
 loMRW7pMcC27LQI5zdP+7UGVXXt4Qh1L0uqDcKqE7wjvj6rMJMWC4Pt1O90FaKPP4fA7GpUA
 jVrzmV3pBCNEPfuwpbr6TxqU84hCDSKR+jAxVhQAddcu+pjUeat0f3YSdMqboMUX0rc7KDj7
 agZbwk54Hlr8HkUfJJygCnKhRS7tJ/wocXwcR5CYh/cLRQg5e2y5cgn0XNULJaLmrLG0HsZU
 1Hgh2N3IZnTGUtc8k1nfxZ0/x3mgVx+xILNrqvz1ZOwO/sa96n7QlBxQ==;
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
Subject: [PATCH net-next v2 0/2] net: ethernet: ti: cpsw: Support cascaded switches
Date: Fri, 18 Dec 2026 18:09:57 +0100
Message-ID: <20261218171001.2678600-1-alexander.sverdlin@siemens.com>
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

A DSA switch with a VLAN-based tagging protocol, like LAN9303, doesn't work
behind CPSW: the tagger encodes the source port in the VID, but the
VLAN-aware ALE drops frames with VIDs it doesn't know, even on a
promiscuous interface.

Let promiscuous ports receive frames of unknown VLANs in the cpsw_new
driver in dual-MAC mode (patch 1) and in the legacy cpsw driver in switch
mode (patch 2). The legacy driver already bypasses the ALE in promiscuous
dual_emac mode.

Tested on AM3352 with one CPSW port connected to the CPU port of a LAN9303;
the other CPSW port is disabled:

- cpsw_new in dual-MAC mode, with ti,dual-emac-pvid set to a VID not used
  by the LAN9303 tagger;
- legacy cpsw in switch mode with a single slave.

In both setups net/dsa/local_termination.sh on the LAN9303 user ports
passes, except for two tests which already failed with v1:

  VLAN over vlan_filtering=1 bridged port: Unicast IPv4 to unknown MAC address
  VLAN over vlan_filtering=1 bridged port: Unicast IPv4 to unknown MAC address, allmulti

My understanding is that the above failures cannot be solved in this series
and are rooted somewhere in net core.

Changes in v2:
- Dropped v1 patch 3
  ("net: ethernet: ti: cpsw: don't untag frames on DSA conduit"): the
  LAN9303 needs a ti,dual-emac-pvid which doesn't collide with the VIDs of
  its tagger anyway, and then the patch isn't needed.
- Patch 1: replaced ALE_BYPASS with an Unknown VLAN member list following
  the promiscuous ports, keeping VID_INGRESS_CHECK, so the port separation,
  the VLAN filtering of non-promiscuous ports and the devlink ale_bypass
  parameter stay untouched (Sashiko). Only clearing
  ALE_PORT_DROP_UNKNOWN_VLAN on the promiscuous port, as suggested by
  Siddharth, doesn't pass any traffic, as the member list stays empty.
  Documented the behaviour in cpsw_switchdev.rst.
- Patch 2: reworded the commit message to explain from the TRM why the
  Unknown VLAN register applies with ALE_VLAN_AWARE set, and documented the
  forwarding of unknown VLANs between slave ports (Sashiko).
- Dropped the Fixes: tags (Andrew).

v1: https://lore.kernel.org/netdev/20261203080514.577407-1-alexander.sverdlin@siemens.com/

Alexander Sverdlin (2):
  net: ethernet: ti: cpsw_new: pass unknown VLANs to host in promiscuous
    mode
  net: ethernet: ti: cpsw: forward unknown VLANs in promiscuous switch
    mode

 .../ethernet/ti/cpsw_switchdev.rst            |  6 +++-
 drivers/net/ethernet/ti/cpsw.c                | 16 +++++++++
 drivers/net/ethernet/ti/cpsw_new.c            | 36 ++++++++++++++++++-
 3 files changed, 56 insertions(+), 2 deletions(-)

-- 
2.56.1

