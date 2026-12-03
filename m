Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303624;
	b=tQ5wyq2xkTEsq+G7yrFlK3oC5/WwKAqDsDY+LISClILPTUG/dLesE2CDrKy6CcNzXIEJ
	 xJD54aGWkOSqxY4bXahVxjEFkCRVL0Pr6L2JUxc31KxFQUi51Zj9+uQPxYDlF6YWsGzOu
	 y0KTG60juIYEPWJG2Thn+uHYmyWnM6Io6DSCdv9ELR/OX2s9rFbh8ALctiLPEzVyukXC3
	 JAZYOqcJ9l1yYvMdtLsSwsVVyg76gfvEdJuG595+wZy07K5NaunPIMjMl69XZOj0hdyu6
	 Zjv4tODaZl5Ehmxefi9o1d5aVpyBFi3hrX1hIJMIyHduSIcDusDCH3MNJIPLrzOmMdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303624;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=1E8dX+SyJtazSdqijB0SlfB5BpPW/yGu+X/ED0tBA4g=;
	b=xmg+boU7oMZT07iJgXT11CEcbaVYnU7dRIKeq+MuJFQMJd6v+Te+fV/WF5oz4FVojFqs
	 xUdmKcLZ2MunSlmHFCSWUjawugiafjpTs7e0B7wCej7ot1+syj8ahDAeLsOfGOaFe4vT7
	 UPazHjSEIMl7kSymTUJJhYNobrjJUxSNa6hv/EaohK9tlMkl6AB0WI5GqLATilj0+IHkJ
	 ulcFejH/zj4jHRuLOcepD/ZJamfH5JaBhzZLyAGSptLFHjPdcyvFjG93XuVE/mkPOsNxg
	 pp7MPg9JlQx5nywyv1C/6WfUnyWDA4iNWez3WEHWoR4P0MhCMgXBppMfAhv2O7sl4ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Dpvstu3h;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB32606A32C;
	Thu,  3 Dec 2026 13:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB32606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Dpvstu3h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=1E8dX+SyJtazSdqijB0SlfB5BpPW/yGu+X/ED0tBA4g=; b=Dpvstu3hvPQ8w8WFItuTNn4/VZ
	x3JNNNUutHm712NMD4os91gSvfAk0M9BleZm1BD1j6XsrV7Lcb34My3+tjJ3cuUBKKktpM8ll5FVF
	/jpH0Uoq0aXCfjF+JmDNwcqaE7y7awOPeg7Y7eG7bmHz9pGEiaJGXfhQoVHebwOP+tss=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xZ6cv-0031qv-1t; Thu, 03 Dec 2026 14:13:33 +0100
Date: Thu, 3 Dec 2026 14:13:33 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
Cc: "Stockmann, Lukas" <lukas.stockmann@siemens.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"lgs201920130244@gmail.com" <lgs201920130244@gmail.com>,
	"davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>,
	"s-vadapalli@ti.com" <s-vadapalli@ti.com>,
	"kmehltretter@gmail.com" <kmehltretter@gmail.com>,
	"haokexin@gmail.com" <haokexin@gmail.com>,
	"kuba@kernel.org" <kuba@kernel.org>,
	"ilias.apalodimas@linaro.org" <ilias.apalodimas@linaro.org>,
	"m-karicheri2@ti.com" <m-karicheri2@ti.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>,
	"mugunthanvnm@ti.com" <mugunthanvnm@ti.com>,
	"grygorii.strashko@ti.com" <grygorii.strashko@ti.com>,
	"rogerq@kernel.org" <rogerq@kernel.org>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>
Subject: Re: [PATCH net-next 1/3] net: ethernet: ti: cpsw_new: bypass ALE in
 promiscuous mode
Message-ID: <a062afbd-548e-4c44-ab95-01b0da16c135@lunn.ch>
References: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
 <20261203080514.577407-2-alexander.sverdlin@siemens.com>
 <6d84a817-7abf-41a0-9080-8e7d622fae44@lunn.ch>
 <1d86ace0ea023139665a7d78e5359fc983e49361.camel@siemens.com>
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
In-Reply-To: <1d86ace0ea023139665a7d78e5359fc983e49361.camel@siemens.com>

> > > Fixes: ed3525eda4c4 ("net: ethernet: ti: introduce cpsw switchdev based driver part 1 - dual-emac")
> > 
> > Is this a regression? Did it ever work?
> 
> I would not be able to tell, how it should worked before.
> No, I don't consider it a regression.
> And I dropped Cc: stable@ right before submitting.
> 
> > I think this is net-next material.
> 
> Which I tagged correctly, I believe.
> Do you mean I shall drop Fixes: tag in v2+?

Yes. That can trigger the backport, even without Cc: stable.

     Andrew
