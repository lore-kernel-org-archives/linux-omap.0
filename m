Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785016;
	b=uQQJ65eCpkjNJ/8dDTCH+jcdsEC4ihK7e8Djn0wv+0cf/gM2gjWHeadb82bmt64lLuE6
	 fVgtuAnz7AyZno4WCFvr6W/VxHx1wOuqyz6+dDjkOSwkqxEIAPWwdozHxa1GRCjQS3mY1
	 XD8dwVoH1mYdObHucLITh5LB8dvE3fE9JND/NMkfCBjTVTOahxpuDl7NUojWPOMxjcamt
	 v4hg+olqQxZJSa13a2XBa3E8PouZGvFo6897LwX0t6f+I+3myz0NgV5sfbVzEKtYSAmht
	 5fWhMP/m345UlqlwiFrO0v4Gtad3k93+SlOixPNRKVptXbeV6OxtW747VrfHYDdR5RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785016;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/hQYzV2gHkx8px8haL5ezrbDU5LtMCuywPrP/h1GJzI=;
	b=d5wklpKALkGW7FSBC50H/NmUIwxNP7Gi/Dvw51Tapg4bFgwrYoOQsRRMqRQPc62fAUeM
	 4plMJ5bCG1N9bT1yx4i0tMn56Kpru4aSRoZaEszoNQHpYQ+bUjeF6/V4hj9OPaxIUCTzY
	 HkX6Kd1suk+UBZdIRs0uTaBb+FQRMgR/zFXj3zBchNQ8aDnNX1rlrCyO1jBJqqpNoka0o
	 5uLFO0SOl/vX8HDM5XDZKtiOij61uQzeD2ODySJpcgt8Uc67MCNHaatXEZGZtYF/DflWI
	 zswnyCXwmRFdc9O7EXDCbDj6ZM/9hdVV55eHzkx3QoDSfWgYMKyb8KAZfhmZ5nFh/Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAS5QBal;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3882606A31A;
	Sun, 20 Dec 2026 16:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAS5QBal
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157141F000D9;
	Sun, 20 Dec 2026 16:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785016;
	bh=/hQYzV2gHkx8px8haL5ezrbDU5LtMCuywPrP/h1GJzI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GAS5QBal5uzFm89jpiTsmqtI9NHCsOmcH4YSZ2Hc+gYFOFZOLaw+YyCbzbTU7GXG5
	 bYW/CgnnkpT+bbqG1OEV5s5E+K8fayH4PkiewNoxrSBp5YMypSaWu+4UNXupf0dCYs
	 3+i7/GlZ2C1gNUMEqxvoj4KyCqn9ZHX7WLN+QdbZE1pSFRERh2cVe7lEJMAhLt8M75
	 usRQ7dfooxFCNdM2OTCSao2b2JDcqYI/xG0jKPIVF9Cw813NCGoapCdbCO4pIq2t8r
	 VuY8aAgXC04HXsVwSy3zf1v5U/s63fwuqfLF+j0vSupj2yY5j9I3pCbARU6LGOPtXU
	 J7gcHuFnjKp2Q==
Date: Sun, 20 Dec 2026 08:43:35 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>
Cc: netdev@vger.kernel.org, Siddharth Vadapalli <s-vadapalli@ti.com>, Roger
 Quadros <rogerq@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Karl
 Mehltretter <kmehltretter@gmail.com>, Kevin Hao <haokexin@gmail.com>,
 Guangshuo Li <lgs201920130244@gmail.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Murali Karicheri <m-karicheri2@ti.com>,
 Grygorii Strashko <grygorii.strashko@ti.com>, Mugunthan V N
 <mugunthanvnm@ti.com>, linux-omap@vger.kernel.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v2 0/2] net: ethernet: ti: cpsw: Support
 cascaded switches
Message-ID: <20261220084335.750dbbc5@kernel.org>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 18:09:57 +0100 A. Sverdlin wrote:
> A DSA switch with a VLAN-based tagging protocol, like LAN9303, doesn't work
> behind CPSW: the tagger encodes the source port in the VID, but the
> VLAN-aware ALE drops frames with VIDs it doesn't know, even on a
> promiscuous interface.

Sorry but this series didn't make it to the tree in time for the 7.5
pull request. Please resend in 3 weeks (after net-next reopens).
-- 
pw-bot: defer
