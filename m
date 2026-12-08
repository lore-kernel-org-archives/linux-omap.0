Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757231;
	b=EEcLBUsIPitRJfFnuyAZD4WDUnKc0cCQ8c1a+v0ElkUzYIpZyJFDWjBQXZ6ncoj8uoWh
	 Jwx/ETivgbPFUTm2HgvyyqqhSjVBcqZCP4ZHC2ZHtApU4iv7Cq73WamEtPxMQ/d9MAqbp
	 4TPX5UhPg1gn2w07uopSJCZ6Ak0A44/ISMMjopTfgykj4llV5DmdLqSj7EbyqCBaFCtqf
	 Cgpw8UCCTtV2Bq2YvctGrST0CACp8bVeMSyqxw023a4lWhgu2lh34osZ+fFaYw1ng/up3
	 tL8p0TGUc9j+lS3p8CItd3ARKLxaSrBcuouOZSjFygVHz3hSjPmtyy+tkRTJlvu9cdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757231;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9y5WHTSH3Fz6yfycfrH2r9qF2Wo6htJMlq1FRAYt3Fc=;
	b=GnEOdq/0h17a0KowjuJkfm5DlTUvgE3SAyAtRYolC44SUbXkgBq0YZZVZUTqtdb0QpCA
	 cTNBi8wWmaPXUZcEIqCV42l8/t3ouJYrGybAFNkQgLrKhzQkiYQvx2hL9/1+F9BKRYNCK
	 sFf8gNMSjQr4f/hA1j7z8sTvjld7UQQssbfGQcOg71p5A71ViIn5Qv7Il5iqnwlRA6UPN
	 DwIlzFzlH/NTGp4j+elyeqCu01GP3piAlEuPbbcLYzsyKP3hNMlht3vxY8QXj1LtiKTsf
	 RnoTpCWGmqb2cPFDojl1ke17puXg+13h3ic17Af+ESomsoKmbxYrwdiHv97I1p2kXgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VjR/boPS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBD2606A32F;
	Tue,  8 Dec 2026 19:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjR/boPS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDE171F0092B;
	Tue,  8 Dec 2026 19:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757230;
	bh=9y5WHTSH3Fz6yfycfrH2r9qF2Wo6htJMlq1FRAYt3Fc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VjR/boPSEuyPK4d89uBtNwEEr7tb4mZSth8t/98D0W1SlF80zhjy7kuvPaBfrCVTQ
	 RtRwFb5e1Rw4UF+8d4oz4BQUccuilKGDg2LWqutl3+Q5b30KTsE0Xre4nyZMqep4Dn
	 v49cUb9XHnBxtawPwCN45pSKn53xLJFbmTMxm3j0LG/1lPLK5JL/kFSXvD4JJlAwxe
	 ScwbpTrpOMBF/xcdLkstYdBTHS4YBkk9jnvxrz9FGaJPh2V8DucETJl818rUXZWghs
	 X4jBQU1B7UqOAbQdvA6XZ3QmRYTcHvetIuZ/r+NLxhmUU8Nb093K+cwDYInwpaLcM9
	 OaUM2IV1rfoVg==
Date: Tue, 8 Dec 2026 19:13:46 +0000
From: Lee Jones <lee@kernel.org>
To: shao.mingyin@zte.com.cn
Cc: mfd@lists.linux.dev, tony@atomide.com, linux-omap@vger.kernel.org,
	support.opensource@diasemi.com, patches@opensource.cirrus.com,
	ckeepax@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] mfd: arizona: Free only registered diagnostic IRQs
Message-ID: <20261208191346.GB12361@kernel.org>
References: <20261127121734430rp7P_HaHukJyZYs7OMQjx@zte.com.cn>
 <20261127121738923LHjBUaCxdDRPGTYPDZBDV@zte.com.cn>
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
In-Reply-To: <20261127121738923LHjBUaCxdDRPGTYPDZBDV@zte.com.cn>

On Fri, 27 Nov 2026, shao.mingyin@zte.com.cn wrote:

> arizona_dev_init() requests three diagnostic IRQs before adding MFD
> children. If adding the children fails after any of those requests
> succeed, the probe error path tears down the IRQ mappings while the
> diagnostic IRQ actions are still registered.
> 
> Record which requests succeed and free those IRQs before IRQ teardown
> on probe failure and on removal. Diagnostic IRQs remain optional, and
> a failed request never leads to a call to free its action.
> 
> Fixes: 3cc729869475 ("mfd: arizona: Core driver")
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
> Changes in v2:
> - Record successful IRQ requests and share cleanup between probe
>   failure and removal.
> 
> Previous version: https://lore.kernel.org/all/20261107162122461AuQ94DzIh_R4gD8FWdVlC@zte.com.cn/
> 
> Build-tested on Linux-next next-20261118 with GCC 13.3.0 for x86_64.
> 
>  drivers/mfd/arizona-core.c       | 49 ++++++++++++++++++++++++++------
>  include/linux/mfd/arizona/core.h |  1 +
>  2 files changed, 41 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/mfd/arizona-core.c b/drivers/mfd/arizona-core.c
> index 91975536d14d..8e5b8a75e773 100644
> --- a/drivers/mfd/arizona-core.c
> +++ b/drivers/mfd/arizona-core.c
> @@ -231,6 +231,43 @@ static irqreturn_t arizona_overclocked(int irq, void *data)
>  	return IRQ_HANDLED;
>  }
>  
> +static const struct {
> +	int irq;
> +	char *name;
> +	irq_handler_t handler;
> +} arizona_info_irqs[] = {

Please separate the struct definition from the variable declaration.

I know it's valid, but it's not common in the kernel.

> +	{ ARIZONA_IRQ_CLKGEN_ERR, "CLKGEN error", arizona_clkgen_err },
> +	{ ARIZONA_IRQ_OVERCLOCKED, "Overclocked", arizona_overclocked },
> +	{ ARIZONA_IRQ_UNDERCLOCKED, "Underclocked", arizona_underclocked },
> +};
> +
> +static void arizona_request_info_irqs(struct arizona *arizona)
> +{
> +	unsigned int i;
> +	int ret;
> +
> +	for (i = 0; i < ARRAY_SIZE(arizona_info_irqs); i++) {

Nit: New for() loops should declare the variable inside, like:

for (int i = 0; ...

> +		ret = arizona_request_irq(arizona, arizona_info_irqs[i].irq,
> +					  arizona_info_irqs[i].name,
> +					  arizona_info_irqs[i].handler,
> +					  arizona);
> +		if (!ret)
> +			arizona->info_irq_mask |= BIT(i);
> +	}
> +}
> +
> +static void arizona_free_info_irqs(struct arizona *arizona)
> +{
> +	int i;
> +
> +	for (i = ARRAY_SIZE(arizona_info_irqs) - 1; i >= 0; i--)
> +		if (arizona->info_irq_mask & BIT(i))
> +			arizona_free_irq(arizona, arizona_info_irqs[i].irq,
> +					 arizona);
> +
> +	arizona->info_irq_mask = 0;
> +}
> +
>  #define ARIZONA_REG_POLL_DELAY_US 7500
>  
>  static inline bool arizona_poll_reg_delay(ktime_t timeout)
> @@ -1355,12 +1392,7 @@ int arizona_dev_init(struct arizona *arizona)
>  	pm_runtime_set_autosuspend_delay(arizona->dev, 100);
>  	pm_runtime_use_autosuspend(arizona->dev);
>  
> -	arizona_request_irq(arizona, ARIZONA_IRQ_CLKGEN_ERR, "CLKGEN error",
> -			    arizona_clkgen_err, arizona);
> -	arizona_request_irq(arizona, ARIZONA_IRQ_OVERCLOCKED, "Overclocked",
> -			    arizona_overclocked, arizona);
> -	arizona_request_irq(arizona, ARIZONA_IRQ_UNDERCLOCKED, "Underclocked",
> -			    arizona_underclocked, arizona);
> +	arizona_request_info_irqs(arizona);
>  
>  	ret = mfd_add_devices(arizona->dev, PLATFORM_DEVID_NONE,
>  			      subdevs, n_subdevs, NULL, 0, NULL);
> @@ -1373,6 +1405,7 @@ int arizona_dev_init(struct arizona *arizona)
>  	return 0;
>  
>  err_irq:
> +	arizona_free_info_irqs(arizona);
>  	arizona_irq_exit(arizona);
>  err_pm:
>  	pm_runtime_disable(arizona->dev);
> @@ -1417,9 +1450,7 @@ int arizona_dev_exit(struct arizona *arizona)
>  	}
>  
>  	mfd_remove_devices(arizona->dev);
> -	arizona_free_irq(arizona, ARIZONA_IRQ_UNDERCLOCKED, arizona);
> -	arizona_free_irq(arizona, ARIZONA_IRQ_OVERCLOCKED, arizona);
> -	arizona_free_irq(arizona, ARIZONA_IRQ_CLKGEN_ERR, arizona);
> +	arizona_free_info_irqs(arizona);
>  	arizona_irq_exit(arizona);
>  	arizona_enable_reset(arizona);
>  
> diff --git a/include/linux/mfd/arizona/core.h b/include/linux/mfd/arizona/core.h
> index 6d6f96b2b29f..3a9881a1c0c9 100644
> --- a/include/linux/mfd/arizona/core.h
> +++ b/include/linux/mfd/arizona/core.h
> @@ -136,6 +136,7 @@ struct arizona {
>  	struct irq_domain *virq;
>  	struct regmap_irq_chip_data *aod_irq_chip;
>  	struct regmap_irq_chip_data *irq_chip;
> +	unsigned int info_irq_mask;
>  
>  	bool hpdet_clamp;
>  	unsigned int hp_ena;
> 
> base-commit: e8017d29067fd1310a65c3494ce1a1b492adbac6
> -- 
> 2.43.0

-- 
Lee Jones
