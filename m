Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901500;
	b=yM4/VC4xGuLQhJCpax9BzMrMXMOcM4tiHxXTGplzY9Fi44Trk4dFvqFIcnJ9pe1VMoiQ
	 4zjTqoq/BOC4B2YTpN21u242Lhq+eHB/GngIUC/60EzWDHfZg8bgVA+AylO9cQCEC07CK
	 41Usx5aiXB3FwB32Pycw8d6jrowtSFjPEaSqR0pvH4C5PIeDrMMBaXXeHcpN2GCj3AdV1
	 ljRCz42HNxx0t0GxT+arIDQoX/fHSPNqcD7heOkwiuvoU0mKzhoxHnB6z+k+MwAbNLc2I
	 9tM+mDBoc+noKG6TkB1gt4c9hM9U1scl9cMz2i2J3Ht/IEaAnU0djdwbgC5C/t8CjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901500;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wVeSbk0gYyUu15cVU13oO09nzPb9Y130EepXkvrPz9E=;
	b=19HfjhXLRBKM97s62w0kr7Bh3ALAyquIP0tr99ye+o3fDCfJuWtMN99AYiHZ3Y6+1x1Z
	 lFjtfB84kF2wl/UuHMI6xnINS7dJo/ESXUY7ycOLwZHkM+wZ/JS28PbJJYlu1UUpp7AAr
	 Sw7/BUklfzsVWmbw0Y0w2BpPA9Y9IUfz4E7NxqjU6H2H0UsCDRfQYKqfKcPQfpBsAhDkm
	 969/GPREJh3WverjWKKnQ9BKarneKMkxxbiaS6WtkpFTxOmgmiZfo1ghDG6K75awILcMp
	 k45ba1yRzO1l4ZOQGkjduZmOvWj3t7+ObRNMktahpqEzMyr/ZU1Ru+E+/9dkumP6eIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=FFQ744Gi;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1486606A31A;
	Thu, 10 Dec 2026 11:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1486606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=FFQ744Gi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796901499; x=1828437499;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bv1dF6soJbOT7vzrYT8vVntHtSFIXfa6NhpJ91aKCRw=;
  b=FFQ744GiXSlBWR1Z0UAL4Hs8mPfIc2CXHpTmBcFKeOIhAWWS9mJJkXTw
   XA8LIBepQEJ3uMcse+m5BDzjdnOUhczSTJg66/Pmf/e6H+7KBh3vd/wqg
   9b/F7T5p8fA28ImkZ16nuTxiJ4cX5G0xwPv+yyCKpv1EloW60blbGmF5W
   8C4P5Mqhm/3JxAtisSG7dtM0lI8SStiX3V74ukN2VmTpxJXbwKCAWOzR4
   UNTMq4LSIYYDUhiZUb73hMA24oetBlOTT3bvsb05q6hoO277yuyLfnvSj
   zvfmyeWwurDZzhVP23t2NbbEUjMOlkJ75uk21sWkElwzZXR2o0BjqFrll
   w==;
X-CSE-ConnectionGUID: hwhVZBXTQKCGvDGy2FHJjA==
X-CSE-MsgGUID: +aFG7BPCTt28MtKQQ+JZvg==
X-IronPort-AV: E=Sophos;i="6.29,89,1794898800"; 
   d="scan'208";a="234740111"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:18:18 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 04:18:18 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 04:18:15 -0700
Date: Thu, 10 Dec 2026 12:18:14 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, <g@DEN-DL-M70577>
CC: <netdev@vger.kernel.org>, <s-vadapalli@ti.com>, <rogerq@kernel.org>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <r-gunasekaran@ti.com>,
	<linux-omap@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] net: ethernet: ti: davinci_mdio: Fix potential MDIO
 bus leak on probe failure
Message-ID: <20261210111814.zu7ev5jledxyokx7@DEN-DL-M70577>
References: <20261208105718.2841615-1-liguangshuo@mail.sdu.edu.cn>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261208105718.2841615-1-liguangshuo@mail.sdu.edu.cn>

> In manual mode, alloc_mdio_bitbang() allocates the bus and takes a
> module reference. If of_mdiobus_register() fails, the error path
> disables runtime PM and returns without freeing the bus. Earlier
> probe failures after allocation can also leak it.
> 
> Manage the bitbang bus with a cleanup action so probe failure and
> normal removal both release it.
> 
> This issue was found by our static analysis tool under development.
> Table VII of the APISpecGen paper previously reported the same leak.
> 
> I checked the error path in the source and built davinci_mdio.o on arm64
> with W=1 under allyesconfig and allmodconfig. I did not trigger the
> failure on hardware or run networking selftests.
> 
> Fixes: d04807b80691 ("net: ethernet: ti: davinci_mdio: Add workaround for errata i2329")
> Link: https://www.ndss-symposium.org/wp-content/uploads/2025-2001-paper.pdf#page=16
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/net/ethernet/ti/davinci_mdio.c | 18 ++++++++++++------
>  1 file changed, 12 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/ethernet/ti/davinci_mdio.c b/drivers/net/ethernet/ti/davinci_mdio.c
> index c413887657e9..9215a7d09f98 100644
> --- a/drivers/net/ethernet/ti/davinci_mdio.c
> +++ b/drivers/net/ethernet/ti/davinci_mdio.c
> @@ -534,6 +534,11 @@ static const struct mdiobb_ops davinci_mdiobb_ops = {
>  	.get_mdio_data = davinci_get_mdio_data,
>  };
>  
> +static void davinci_mdio_free_bitbang(void *bus)
> +{
> +	free_mdio_bitbang(bus);
> +}
> +
>  static int davinci_mdio_probe(struct platform_device *pdev)
>  {
>  	struct mdio_platform_data *pdata = dev_get_platdata(&pdev->dev);
> @@ -573,6 +578,12 @@ static int davinci_mdio_probe(struct platform_device *pdev)
>  		return -ENOMEM;
>  	}
>  
> +	if (data->manual_mode) {
> +		ret = devm_add_action_or_reset(dev, davinci_mdio_free_bitbang, data->bus);

Looks like this file sticks to <80 chars - maybe this change should too.

> +		if (ret)
> +			return ret;
> +	}
> +
>  	if (IS_ENABLED(CONFIG_OF) && dev->of_node) {
>  		const struct davinci_mdio_of_param *of_mdio_data;
>  
> @@ -662,12 +673,7 @@ static void davinci_mdio_remove(struct platform_device *pdev)
>  {
>  	struct davinci_mdio_data *data = platform_get_drvdata(pdev);
>  
> -	if (data->bus) {
> -		mdiobus_unregister(data->bus);
> -
> -		if (data->manual_mode)
> -			free_mdio_bitbang(data->bus);
> -	}
> +	mdiobus_unregister(data->bus);
>  
>  	pm_runtime_dont_use_autosuspend(&pdev->dev);
>  	pm_runtime_disable(&pdev->dev);
> 
> base-commit: d7125270506fc835861b11c289d2202fea9fc777



