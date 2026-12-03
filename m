Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285119;
	b=JVkVJdQoLcwvxNPOOhzO2+cU12A+2y8xfagLpGHcL8plOv6WzBTfRmdmy0BIFU1F4tUe
	 rFQgL1X0BO/0CuYhykM44awL9xL9peyhnRsV7rKyIBh8TDzw+VRcHXozFZ6B2pH+F2ri+
	 lm7VUqi5RPKssKy0iFmWSvQY7Gq3zy/4C5oTyDAklOQt8AI1b0czAS8aP+D4yDXFXeDg3
	 dMbfvad8/yFG72cBnERNuKCebbQEyQeSmoaEyQ3/jgfVlQIIglSkSGNvGXVJVNJO7EbAJ
	 WjBKdLZ40G1nJ5ZLVX39eKQxbQl2nMlLbsnbhjvU5p2czqVF0GmY2jSoBR2TlLm/6PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285119;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=H8F4UDWUbPAfnePfnxq3Hkote/Obrl4KMDriQYTLuVU=;
	b=5TALArWGAqzoflAw9T4pQSd9iNgiQyih6+SHku1mkwUXMieRNdrnVIfFHEsYGkwjH2mX
	 29nSx5CVxaPQK5C1vBWnELQi7jSJaE2DxLsXpJ1gY/LKQotVjs02sJjs1xyQhdcCvPSVS
	 aTsuE0ROHoEYHNv0gS6rniUaRgwO9PulrfksjT2xuetCtpYc2QnQNR4ppwKt4Kia0qkJd
	 XMfQxwXOUmIkicxLXZGF908kNgROExVbT7CFHA3WChi+DQAXbPjTlrxQnTszaF7TRrlh9
	 s9xJ+++ff8dsT2hDwU/aZGZEfqc4ysuyRpI/xY4k5sU35+CGq++6Pry+7uGlvvWvE2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=KFoymC31;
	arc=none smtp.remote-ip=185.136.65.225
Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 410C9606A32C
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 08:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 410C9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=KFoymC31
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 2026120308051738dda0891e00020745
        for <linux-omap@vger.kernel.org>;
        Thu, 03 Dec 2026 09:05:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=H8F4UDWUbPAfnePfnxq3Hkote/Obrl4KMDriQYTLuVU=;
 b=KFoymC31Xs9OMYLOLo3p/PI6jMO3FCuVN+YkzdRP8Nm6wBdmoc6993ukwimYCynMQEW6oX
 Ebw5DnF8R3F6XgFbROBCBQ0TfQHsuZ4Gd54kz3z9piHIi+x2B1r/9nTJ6wX+hFaGgQuNvDfm
 5EnOC7fDm08ZQ1oi1sCcjDK3L7fF9K03+61lFaiSgCFFv+qLiO+ZPvosOH68kzZyFa/5TBYf
 SLllRb5W+MDHS94JZr2hE7W6kRgPQeTp38FVkRz3QTu4CQptlYaHO5IxIsRQyrIn4BxokHtd
 E2n7rgOwl26K45tLhWJiCwpEEhrg/CqbvekveIKekYsRft1OeqwnXU+w==;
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
Subject: [PATCH net-next 0/3] net: ethernet: ti: cpsw: Support cascaded switches
Date: Thu,  3 Dec 2026 09:05:08 +0100
Message-ID: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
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

A LAN9303 DSA switch connected to one CPSW port doesn't work: its
tagging protocol encodes the source port in the VLAN tag, but the
VLAN-aware ALE drops frames with VIDs it doesn't know even on a
promiscuous interface, and the host port's untagged-egress handling
strips the tag before DSA can decode it.

Make promiscuous mode deliver all frames unmodified to the host in
both cpsw drivers (patches 1 and 2) and keep the VLAN tag intact on a
DSA conduit (patch 3), so VLAN-tagging DSA switches work behind CPSW.

Tested on AM335x with a LAN9303 behind one CPSW port in dual-MAC mode.

Alexander Sverdlin (3):
  net: ethernet: ti: cpsw_new: bypass ALE in promiscuous mode
  net: ethernet: ti: cpsw: forward unknown VLANs in promiscuous switch
    mode
  net: ethernet: ti: cpsw: don't untag frames on DSA conduit

 drivers/net/ethernet/ti/cpsw.c      | 16 ++++++++++++++++
 drivers/net/ethernet/ti/cpsw_new.c  | 18 ++++++++++++------
 drivers/net/ethernet/ti/cpsw_priv.c |  5 +++++
 3 files changed, 33 insertions(+), 6 deletions(-)

-- 
2.56.1

