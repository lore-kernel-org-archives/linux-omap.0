Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213546;
	b=34ZBYyocNszIhMV7b2SQFz3ByYOWS58KVAcWSyZGGa2XIWtuSBFC4N9IbxJL+5JFTL7d
	 WYidOP3gR2n8oVofgCmo4RDz4aKHt3GtOw+4SOKO6h3c8QkOgTdIHa6rnJjC9vwnL9OuQ
	 NGvxVzLQU6BtHQuyvYXVFubeYb06m9vxBlbn9RQJoNKmUMoV6xas3Fbgfm5FidkszziEv
	 PdP+L7kkPPJJAd8zjeqxpBq9ardY7XxY3iyLi6QUPr/gtf7xRPyeLLXP9ecXr0CKM9bbg
	 oy9VAmpaXkr17/OGq/04OQG9IPmqpfiXELFaM+g9ft2EjY0zDB6D5+YOOeZvxTGR7Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213546;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=662oEa6RhWnMoPXNKVD4te0pofnw2+XC5B5rVy3E8OU=;
	b=OMTU1TSsKMerQVvf675s0k7888F3n0yEsGaXrPblHs8ct3OV51LPgrEvZOVpYCs7xYFb
	 o3sQHahNU49oKhiPZmrS+H2meWMoMRXA9+oQdLziajknnxmaVtUPOJdKnNThWMsnsbpVE
	 7KG1MiC8w17AZnvxbWmvUVAuzvEbj0UolX11n/MR8txL+Gsw8y+9MoN/7TcsEYYbPzmR9
	 aogRqx+pm5CScUNjOCMjPyEwfEutjPjQPZO5PBO7p2R6HjRFaIXHkwCfIAVHELumP6aNy
	 2lmoff4b4EwTnQL5OQhMsxpoI26ONXZ3BjVh8P9VQusY90M6RCzreATJB7kXlpmV4xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=XNAw+ejF;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 373C8606A683
	for <linux-omap@vger.kernel.org>; Wed,  2 Dec 2026 12:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 373C8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=XNAw+ejF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=662oEa6RhWnMoPXNKVD4te0pofnw2+XC5B5rVy3E8OU=; t=1796213545; x=1797423145; 
	b=XNAw+ejFOj8MR2jd2KwkBCfQMBGN86u8dDf025hupzrD/AVpfjifZ4mIrZu8UKoObtq4IEhhy0q
	MBQb2XiJj0S0CEp7GCXjx7e2Aluk6wX5W2RQpgjL1b82Zfmbl0eXNYomCMExq6Pzxovz1u4OSqBNU
	j4WvBdsHsp7Jm28Y/Baq6TVNn8L5qFfsfMwT9T3QI95LC4sxpme2wdC1X8Fnr5qVcaz6FuPkbHGZM
	ReyFSuSF6fLdVVNy7oRHXoSopNiERINjeo/EWuCXq+nYz+5y5YjZXIX0wEr5P9TBFX9dzN3DXPTwC
	18pC/pzzAr0+dehbJiN1P85g4b4qx8igy3mA==;
Date: Wed, 2 Dec 2026 13:12:02 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: aaro.koskinen@iki.fi, khilman@baylibre.com, rogerq@kernel.org,
 tony@atomide.com, lee@kernel.org, gg@slimlogic.co.uk,
 sameo@linux.intel.com, grygorii.strashko@ti.com,
 linux-omap@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: twl6030: Fix potential stale IRQ data on removal
Message-ID: <20261202131202.529b502c@kemnade.info>
In-Reply-To: <20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn>
References: <20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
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

On Wed,  2 Dec 2026 19:30:55 +0800
Guangshuo Li <liguangshuo@mail.sdu.edu.cn> wrote:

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
Can you point to the commit invalidating that note?

Regards,
Andreas
> -		 * child devices will not be deleted during removing of
> -		 * TWL Core driver and they will still contain allocated
> -		 * virt IRQs in their Resources tables.
> -		 * The same prevents us from using devm_request_threaded_irq()
> -		 * in this module.
> -		 */
> +		free_irq(twl6030_irq->twl_irq, twl6030_irq);
> +		for (i = 0; i < TWL6030_NR_IRQS; i++)
> +			irq_dispose_mapping(irq_find_mapping(twl6030_irq->irq_domain, i));
> +		irq_domain_remove(twl6030_irq->irq_domain);
> +		twl6030_irq = NULL;
>  	}
>  }
>  
> 
> base-commit: c787bea172f881c6589d61671840bafee8738488
> 

