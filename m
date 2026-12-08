Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757318;
	b=46617RuzZq/S9di/Sz2ckyxxH9pHD+NZrMpocBWYLC4wpta0NSB0xZHi53Rx9Q+r0Cjg
	 oSoLk6N4uY8WfXZlppxifKAX4oylIx8DN9PG2SSVulheQvkPGN67Pd+pmsuFT8R7zrftv
	 3yFalGyYJFfWR+2d7K8Ao9CBVWYtAwAA9edptIKx5FWEPvGY0oOLVRu3AK1m/tBlcEDDa
	 Act0mRxfBvH9vUy8SPEkcQ2mX51T4DHzW5/psKEgOPdbvb+OrnQP8xW3lCkv5cCCyakVN
	 qBXx1zuGbtgXjM5exj+UULTphXmo/LEAwjFCEQA3z/CTq8zWXCnmTo1p6pQ2gPXYtlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757318;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5/v7h9CMc/qEWq93q8XBhgOW5tnl9q8wma8xeHYmDgM=;
	b=pYzoMs4s4m3CUpUocBCIrNJ8Ax3Zs+B83w3vLM7LY5qYz4iPOpY59ni5NdqJ68HWa6GT
	 dXuyQBfkEZzY3OiQjzRV4TEmxzlkRhXyoH8HngRqZSYkKdW06S23w+YZL5HmlSrdreGez
	 ir2fMpvGpiEIrz4e3dtMySoJKpRlnSPQCxBpQ2JIwQfpX6Ovzu7mj5ksy6a8yFPeMIMaO
	 VCIFvR7I+1fY+tI1ZYW6Kru6cRIFH5Cew0TsENhhOAYQ+ZQRH4g8VlGuXqXvdeCPdtUUH
	 dRAavUjbY9f/VlNPnLs2GG4InJ3v9zI2Bg8/uyS1ge9HV6nz1LWV4J7H45ChYMAjuUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8N0nobv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899CE606A33E;
	Tue,  8 Dec 2026 19:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8N0nobv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC9591F00936;
	Tue,  8 Dec 2026 19:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796757318;
	bh=5/v7h9CMc/qEWq93q8XBhgOW5tnl9q8wma8xeHYmDgM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=g8N0nobvGQ1lQYKyyJXawgulalWUtzHJsHn6vQG/NpY2hoB5BfyRow9b+5aDvAgAn
	 jJFQT9AVXDNeN+jj2x/KtYEdSXaahLUhNtAVh8ATEq0CzEblcsWktBH1/FbAuVgrJ9
	 bN2YkGd6DzTwcTuZFnDtH4U50v0ltCW+rXl9bu1ZpdwQ5MweLC1IdhcfhxESnKtS13
	 ug6WdUa2JRIOR1wIk99Y98Vdv4zkdnlrbJYntwTxRmV3VDnqKYHikLECuuvuBC7hoR
	 f0GRxt2tMTyz584lEMM2SFVymHqJYxKNKhRNbGOjYFsLFfrRNBmduzsPNcstRAS3O1
	 kOrw4azAhnEkA==
Date: Tue, 8 Dec 2026 19:15:14 +0000
From: Lee Jones <lee@kernel.org>
To: shao.mingyin@zte.com.cn
Cc: mfd@lists.linux.dev, tony@atomide.com, linux-omap@vger.kernel.org,
	support.opensource@diasemi.com, patches@opensource.cirrus.com,
	ckeepax@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] mfd: da9052: Balance the parent IRQ wake reference
Message-ID: <20261208191514.GC12361@kernel.org>
References: <20261127121734430rp7P_HaHukJyZYs7OMQjx@zte.com.cn>
 <20261127121741073W2BoV0DVn2BMW3wTrqImO@zte.com.cn>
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
In-Reply-To: <20261127121741073W2BoV0DVn2BMW3wTrqImO@zte.com.cn>

On Fri, 27 Nov 2026, shao.mingyin@zte.com.cn wrote:

> da9052_irq_init() enables wake on the chip IRQ before requesting ADC_EOM.
> The error path and da9052_irq_exit() leave a successful wake enable
> unbalanced, so the IRQ retains its wake reference after probe failure
> or device removal.
> 
> Enable wake after requesting ADC_EOM, and record whether the enable
> succeeded. Drop that reference before tearing down the parent IRQ
> chip. The device can still probe when wake is unavailable.
> 
> Fixes: ed05be56643e ("mfd: da9052: Register ability of device to cause a wake-up interrupt")
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
> Changes in v2:
> - Enable wake after requesting ADC_EOM and keep the conditional
>   disable for irqchips that reject wake enable.
> 
> Previous version: https://lore.kernel.org/all/20261107162123768WcPgulYo-5-EuCbXTrwwH@zte.com.cn/
> 
> Build-tested on Linux-next next-20261118 with GCC 13.3.0 for x86_64.
> 
>  drivers/mfd/da9052-irq.c          | 7 +++++--
>  include/linux/mfd/da9052/da9052.h | 1 +
>  2 files changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mfd/da9052-irq.c b/drivers/mfd/da9052-irq.c
> index abbdbf0337e2..0fbf274a8fd2 100644
> --- a/drivers/mfd/da9052-irq.c
> +++ b/drivers/mfd/da9052-irq.c
> @@ -259,8 +259,6 @@ int da9052_irq_init(struct da9052 *da9052)
>  		goto regmap_err;
>  	}
>  
> -	enable_irq_wake(da9052->chip_irq);
> -
>  	ret = da9052_request_irq(da9052, DA9052_IRQ_ADC_EOM, "adc-irq",
>  			    da9052_auxadc_irq, da9052);
>  
> @@ -269,6 +267,9 @@ int da9052_irq_init(struct da9052 *da9052)
>  		goto request_irq_err;
>  	}
>  
> +	ret = enable_irq_wake(da9052->chip_irq);
> +	da9052->irq_wake_enabled = !ret;

Suggest da9052->irq_wake_enabled = !enable_irq_wake(da9052->chip_irq);

With a supporting comment perhaps.

>  	return 0;
>  
>  request_irq_err:
> @@ -281,6 +282,8 @@ int da9052_irq_init(struct da9052 *da9052)
>  int da9052_irq_exit(struct da9052 *da9052)
>  {
>  	da9052_free_irq(da9052, DA9052_IRQ_ADC_EOM, da9052);
> +	if (da9052->irq_wake_enabled)
> +		disable_irq_wake(da9052->chip_irq);

-NOSQUISH - pop a new line here please.

>  	regmap_del_irq_chip(da9052->chip_irq, da9052->irq_data);
>  
>  	return 0;
> diff --git a/include/linux/mfd/da9052/da9052.h b/include/linux/mfd/da9052/da9052.h
> index 9cb2fc2938ce..ba155de6bf24 100644
> --- a/include/linux/mfd/da9052/da9052.h
> +++ b/include/linux/mfd/da9052/da9052.h
> @@ -92,6 +92,7 @@ struct da9052 {
>  	u8 chip_id;
>  
>  	int chip_irq;
> +	bool irq_wake_enabled;
>  
>  	int fault_log;
>  
> 
> base-commit: e8017d29067fd1310a65c3494ce1a1b492adbac6
> -- 
> 2.43.0

-- 
Lee Jones
