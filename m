Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213292;
	b=EcxS0brvHEaiEDW9XlIEh/whbZnSKN0pIExB2i7F87s4Qm2FNidncqvTyOjEM1uudcLS
	 trRcV+a/zzugBHykxAfBXRk47uDVqDoddB5JPA5RxdjyWFDTu896WGcxIxoufb0blh/25
	 eG11HK+Z/NposfcP9A82pWdzoW5nOMOV+gvshwQyWJl5l5XX78MBXabf+wBaFU5U90RFf
	 wR51HpS2tpvBQjSFbNkqvjpk8PQf++LqQP1TWyrJTG6POjS9my9fNQrhq2J0BRMWUxWhN
	 UCTeoWU5LRkk3y4xX+m6zLkY3qXVt82mXPiuw2mZbDcqfhaIqhOCGYMJk4bssr4gLuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213292;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-AI-Review-Draft;
	bh=SLhuPJHwfuSx/viTm+3V3T7m/N40Yn9bemNME0HK3qY=;
	b=Y2WWWJrvj2PQ8XnmyWvPtb60OT6ScRaMjOryLTzJZViAT70qbnuxC11xtavSFnsorEan
	 d0/G+xVn0DrNIadb+DvFMG+nEk2milYVCnAuAR0dma2mtgO9/iQo2y3LszbN/frB2+Pdf
	 ngUrQUGoBY6CfYwTDVAl0dxQEt6+CHE6Bel0II4k8Rz3QbHeygqYnPRO/70NPYD5SCg83
	 dVMkYyH+D6N2qcpN7l5m9Y1hCmy0jgo912kENcE61/oipOh6LToH8Y9wFtLaSjEhPRm2P
	 /jYQrjJy9j8UjgUQzkwcMRLQj3S6tTy5O5KMd/VHE90sLEm3ahmKduLmLVXR19h0a3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5TSy6lR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B45606A336;
	Wed,  2 Dec 2026 12:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5TSy6lR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F8931F00893;
	Wed,  2 Dec 2026 12:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796213291;
	bh=SLhuPJHwfuSx/viTm+3V3T7m/N40Yn9bemNME0HK3qY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N5TSy6lRAVJNEU9M5mCjUS0I9PmrE5XapsLUWr7QNF7/mQS34toWZjIvINDOoffAC
	 Ca3A6v3oPsBZpgRKuQwJgjF1mGaa5oLWaOf75v/LsU25LPEptfRjdQrggi0HEhzhcf
	 d61cmytwYD71vHlxVyzcz8qSjwtvU1pHFHwSRMGFnKuuxgfxElO2lcoD9E8Y5qubxn
	 3WOqo97ia/wk/6cgazsDY/CbxAi/sSB9eUOT4r/+AQCWGlT79z51hjfckxy/cadMnH
	 RnfQZwSWyGV4G1Zrdr7XAv+oJNH4eWhzOjJ3DXBSUxmFLaRYmbZf6aGeLSlv/2bsfA
	 3VcE5RcvBaDpQ==
Date: Wed, 2 Dec 2026 12:08:04 +0000
From: Lee Jones <lee@kernel.org>
To: Chrispine Tinega <dev@chrispinetinega.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, aaro.koskinen@iki.fi,
	andreas@kemnade.info, khilman@baylibre.com, rogerq@kernel.org,
	tony@atomide.com, jerome.neanne@baylibre.com,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-omap@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v2 3/3] mfd: tps65219: Keep running past the warm
 threshold when asked
Message-ID: <179510272267.63755.3004065732984227012@kernel.org>
References: <20261116185811.1907811-1-dev@chrispinetinega.com>
 <20261116185811.1907811-4-dev@chrispinetinega.com>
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
In-Reply-To: <20261116185811.1907811-4-dev@chrispinetinega.com>
X-AI-Review-Draft: <20261116185811.1907811-4-dev@chrispinetinega.com>

On Mon, 16 Nov 2026, Chrispine Tinega wrote:

> When the devicetree sets ti,no-warm-shutdown on a TPS65219, set the
> four SENSOR_x_WARM_MASK bits in MASK_CONFIG at probe. The PMIC then
> reports a warm die instead of powering the board down, and powers off
> only at its hot threshold.
>
> The masks are loaded from the PMIC's NVM at every power-up, so they are
> set on every probe.
>
> Signed-off-by: Chrispine Tinega <dev@chrispinetinega.com>
> ---
> Changes in v2:
> - None.
>
>  drivers/mfd/tps65219.c       | 15 +++++++++++++++
>  include/linux/mfd/tps65219.h |  6 +++++-
>  2 files changed, 20 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/mfd/tps65219.c b/drivers/mfd/tps65219.c
> index e52fbf148..d8e352f35 100644
> --- a/drivers/mfd/tps65219.c
> +++ b/drivers/mfd/tps65219.c
> @@ -507,6 +507,21 @@ static int tps65219_probe(struct i2c_client *client)
>  		}
>  	}
>
> +	/*
> +	 * The warm masks are loaded from NVM at every power-up, so they are set
> +	 * again on every probe. With a sensor unmasked, the PMIC powers down at
> +	 * the warm threshold; with all masked, only at the hot threshold.
> +	 */
> +	if (chip_id == TPS65219 &&
> +	    of_property_read_bool(tps->dev->of_node, "ti,no-warm-shutdown")) {
> +		ret = regmap_set_bits(tps->regmap, TPS65219_REG_MASK_CONFIG,
> +				      TPS65219_REG_MASK_SENSOR_WARM_MASK);
> +		if (ret) {
> +			dev_err(tps->dev, "Failed to mask warm shutdown: %d\n", ret);
> +			return ret;
> +		}

This should be dev_err_probe(), right?

> +	}
> +
>  	ret = devm_regmap_add_irq_chip(tps->dev, tps->regmap, client->irq,
>  				       IRQF_ONESHOT, 0, pmic->irq_chip,
>  				       &tps->irq_data);
> diff --git a/include/linux/mfd/tps65219.h b/include/linux/mfd/tps65219.h
> index 5a6be84e2..688173044 100644
> --- a/include/linux/mfd/tps65219.h
> +++ b/include/linux/mfd/tps65219.h
> @@ -196,7 +196,11 @@ enum pmic_id {
>  #define TPS65219_REG_MASK_UV_BUCK3_UV_MASK		BIT(6)
>  #define TPS65219_REG_MASK_UV_RETRY_MASK			BIT(7)
>  /* MASK Config */
> -// SENSOR_N_WARM_MASK already defined in Thermal
> +#define TPS65219_REG_MASK_SENSOR_3_WARM_MASK		BIT(0)
> +#define TPS65219_REG_MASK_SENSOR_2_WARM_MASK		BIT(1)
> +#define TPS65219_REG_MASK_SENSOR_1_WARM_MASK		BIT(2)
> +#define TPS65219_REG_MASK_SENSOR_0_WARM_MASK		BIT(3)
> +#define TPS65219_REG_MASK_SENSOR_WARM_MASK		GENMASK(3, 0)
>  #define TPS65219_REG_MASK_INT_FOR_RV_MASK		BIT(4)
>  #define TPS65219_REG_MASK_EFFECT_MASK			GENMASK(6, 5)
>  #define TPS65219_REG_MASK_INT_FOR_PB_MASK		BIT(7)
> -- 
> 2.53.0
>

-- 
Lee Jones
