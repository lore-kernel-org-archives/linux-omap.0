Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303187;
	b=HT4bYn1RvJOmIVuSPa3/9AeI95cwbdZ7Oh2NWzrylIY1zSRAochfJ/l1qGftF9yffPJ9
	 mPf4vtArUxdmRcJlr7tTnbI/BTYIqPVm/Bdddg6wGFcPftcGVBFM55sPmKTPWNfk1JFq5
	 ygbhm93/KEVxmfMxT7kiGfr/LkfK+4wFOnXmlCmkwlcByTaKcihER87wab/v7kpGYgKn7
	 sSIy0Ej29/asFNMGOfrb4U1GycJ23UqNGY5poKcSiOSFlbPY6kppVXmMqySUYnnrkiJlk
	 AcnNbXi/gAsEVsrDu2rGVLMndo+FRpgXEXhm/BdpTjcqx5A9MJfLOI9Wa+fuonwrgqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303187;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=fKWjxtSSi9v7ty+rstSWMrkZaVuCOS5VvB75i4i85MU=;
	b=NfzB04C92hmWpPhdxrWKb7KodG3UgnDYAnOVFGruZkEtBkE1bwY+nvSR8E3bUeigr0jr
	 +9P7ciszS95FyLv60KqTZEIVaecYVSnbQZZacvDOsa8VTq0ywhzycOvaDgZv0hIgRwp+P
	 DViBbZODb/KukS9XDy1ViF5VDE1YYk4AbqzWtv28HTTBgZLrwgII7kfuKWJXxWfkHAraX
	 sXQfESITd6nWwjdzM1MBs6eCRYBedI800wfrwXeIqIWnA5fGRQ7PepQerdgA5lo+mT3HU
	 jb86OU73+zz9/Kxpi8WK4V4xkB8YrE6KOMmIi2IXo/YQ33vlLlBvT7mWeIMeHz//aqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=SNQg4soj;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFB4606A338;
	Thu,  3 Dec 2026 13:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DFB4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=SNQg4soj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=fKWjxtSSi9v7ty+rstSWMrkZaVuCOS5VvB75i4i85MU=; b=SNQg4sojz8xObO1pu9cNfpaW2t
	GD8BVGN4OD7Gc65OfXrlVbPjn9+phmhnqAlHuf09tVwZbQYwso/B6OoiSMTNU3MAFf+YvvnipeL1D
	zhkBM6xeqKzDR92ERTawf/hjVhIORQyBvL01jdO1cWXaPGHFhF8yYLVMP9XS8uSfT/Tw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZ6Vs-0031kg-2M; Thu, 03 Dec 2026 14:06:16 +0100
Date: Thu, 3 Dec 2026 14:06:16 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>
Cc: netdev@vger.kernel.org, Siddharth Vadapalli <s-vadapalli@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Kevin Hao <haokexin@gmail.com>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Murali Karicheri <m-karicheri2@ti.com>,
	Grygorii Strashko <grygorii.strashko@ti.com>,
	Mugunthan V N <mugunthanvnm@ti.com>, linux-omap@vger.kernel.org,
	Lukas Stockmann <lukas.stockmann@siemens.com>
Subject: Re: [PATCH net-next 1/3] net: ethernet: ti: cpsw_new: bypass ALE in
 promiscuous mode
Message-ID: <6d84a817-7abf-41a0-9080-8e7d622fae44@lunn.ch>
References: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
 <20261203080514.577407-2-alexander.sverdlin@siemens.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203080514.577407-2-alexander.sverdlin@siemens.com>

On Thu, Dec 03, 2026 at 09:05:09AM +0100, A. Sverdlin wrote:
> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> 
> In dual-MAC mode the ALE is VLAN-aware and the Unknown VLAN register is
> left at its reset value, so frames tagged with a VID the ALE doesn't know
> are dropped even if the interface is promiscuous. ALE_P0_UNI_FLOOD only
> helps with unknown unicast in known VLANs.
> 
> This breaks DSA switches with VLAN-based tagging protocols, like LAN9303,
> which encodes the source port in the VID: DSA puts the conduit into
> promiscuous mode, but the ALE drops the frames coming from the switch.
> 
> Bypass the ALE in promiscuous mode, as the legacy cpsw driver does in
> dual_emac mode. In dual-MAC mode the ALE never forwards between external
> ports and bypass delivers all received frames to the host port only, so
> the port separation is preserved. When leaving promiscuous mode restore
> the bypass setting configured via devlink.
> 
> Switch mode changes reset ALE_BYPASS, re-apply the rx mode of the running
> ports afterwards so that the promiscuous state isn't lost.
> 
> Fixes: ed3525eda4c4 ("net: ethernet: ti: introduce cpsw switchdev based driver part 1 - dual-emac")

Is this a regression? Did it ever work?

I think this is net-next material.

  Andrew
