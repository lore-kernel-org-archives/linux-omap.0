Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896589;
	b=3vP9K5BUNtVzvubyMrliDjj7Kqyv5YrVZ5vyvxQlwlFG/+udc47eDhclJfixBB2x7TL0
	 t50Rp9VH1+kri/K8OrV2tR3agh0MxmfAwA+VjyxNGP+A/QedXvNA0veBoPFD8I21YA4jC
	 IA7A5i0yHB33mgqlLZ3I6e0MKNV6Ictj9inprM0r7T7rYppIchj1TkkIrDt4b/RW1Zh2k
	 FSEqJmXsyn0VUQ+Lz/uFaBdy9hUBvn5Ouq6KwK3sFjOnA73plbwuaHvGUmLuGjGn3idEn
	 Q0GfS8Vjlf1aOpPkOoibeNGgsm1xY2mZ66feSbJhwWbfVHZJ7a6tshjU/+bnEK4woaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896589;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Eu+qc6+L9cTo9QAv0QRDiRaF5Qhs0uTA5AZWNJXpJaI=;
	b=RKTNXYcmeMzPb7qDpmydcw0E5dtsBLHbyqeVuK+OWYxo/Kqj1vc4BC6abifYi1sIqrqz
	 vuIRfkvTxpnoGPSXAR3ODJEQNYQ5x5Vd2JSbvnQpNFZAOVPrDcctEt5Oj3BgR8XUUw7Zy
	 +7T5nRIt5EgdVDaBfeboRGPKTNDMdxRynv/hQ+OhIusSSKG0my120/+d8JmV69Dx/5vlG
	 h3k9NtNK3bc67PSVJYREeEJmuiJ3hLue0imGSyV9Lp+f/C4s9avLGTTYEOJnE1tb/kxb+
	 ls36Jpi0pWcbp6qg7kA5Qzir/AKhuXrDKPPsE/H80XJKW3t9MHPtfed2O34SP7pHwHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQlDj4xB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14909606A31A;
	Thu, 10 Dec 2026 09:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQlDj4xB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC7601F0092B;
	Thu, 10 Dec 2026 09:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896588;
	bh=Eu+qc6+L9cTo9QAv0QRDiRaF5Qhs0uTA5AZWNJXpJaI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kQlDj4xBAUPy7xOxcGgRLuWqas3yv8Xzz2QN4v66aSwZxrCqAN1dc4+CdNtfD+Ivt
	 i1YHkA8/421NBrRnb42Ep1EMZqM7Vm2y/8BAs8VtNExZNnb+W8u9bF19TtCmE++iD7
	 1DSaVSxXM3hbco1mMv4BoXt3rjRBqaBaJXCo61sxrHHWEyux4m9dTCnEqVo4kbTotg
	 cFS7pHMZyHl1wbOsSffucHFu4OXIKWnkli061uzfSWnWgzy5u8VpWeGFtCCyF+dANM
	 gJuDJBeHq+2t+A9Mgg1xRehe/BMCajdwjP7E24VaKeKmvGZ+9yhNK3AAcyR+LsPl7M
	 EgITg7XBxDNGA==
Date: Thu, 10 Dec 2026 09:56:24 +0000
From: Lee Jones <lee@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: aaro.koskinen@iki.fi, andreas@kemnade.info, khilman@baylibre.com,
	rogerq@kernel.org, tony@atomide.com, gg@slimlogic.co.uk,
	sameo@linux.intel.com, grygorii.strashko@ti.com,
	linux-omap@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: twl6030: Fix potential stale IRQ data on removal
Message-ID: <20261210095624.GB12361@kernel.org>
References: <20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn>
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
In-Reply-To: <20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn>

On Wed, 02 Dec 2026, Guangshuo Li wrote:

> The TWL6030 IRQ domain remains registered after its managed data is
> freed. The parent IRQ is also freed with a different dev_id from the one
> used at registration, leaving its handler installed.
> 
> Free the parent handler with the matching dev_id, dispose of the child
> IRQ mappings, and remove the domain after the children have been removed.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 0aa8c6853121 ("mfd: twl6030-irq: Create struct twl6030_irq")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/mfd/twl6030-irq.c | 17 +++++++----------
>  1 file changed, 7 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/mfd/twl6030-irq.c b/drivers/mfd/twl6030-irq.c
> index 502b1542186b..ffe1b5d750e9 100644
> --- a/drivers/mfd/twl6030-irq.c
> +++ b/drivers/mfd/twl6030-irq.c
> @@ -364,18 +364,15 @@ int twl6030_init_irq(struct device *dev, int irq_num)
>  
>  void twl6030_exit_irq(void)
>  {
> +	unsigned int i;
> +
>  	if (twl6030_irq && twl6030_irq->twl_irq) {
>  		unregister_pm_notifier(&twl6030_irq->pm_nb);
> -		free_irq(twl6030_irq->twl_irq, NULL);
> -		/*
> -		 * TODO: IRQ domain and allocated nested IRQ descriptors
> -		 * should be freed somehow here. Now It can't be done, because
> -		 * child devices will not be deleted during removing of
> -		 * TWL Core driver and they will still contain allocated
> -		 * virt IRQs in their Resources tables.
> -		 * The same prevents us from using devm_request_threaded_irq()
> -		 * in this module.
> -		 */
> +		free_irq(twl6030_irq->twl_irq, twl6030_irq);
> +		for (i = 0; i < TWL6030_NR_IRQS; i++)

Nit: New for() loops should look like this:

for (int i = 0; ...

> +			irq_dispose_mapping(irq_find_mapping(twl6030_irq->irq_domain, i));
> +		irq_domain_remove(twl6030_irq->irq_domain);
> +		twl6030_irq = NULL;
>  	}
>  }
>  
> 
> base-commit: c787bea172f881c6589d61671840bafee8738488

-- 
Lee Jones
