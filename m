Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756975;
	b=RMJrvK6t3vHibmY6UfdJpfNBeSwYaXyfrzwWE02c8IJ+iYcP6BHt2Kp6ruVGDcV++zuG
	 VSC+BWNewIjkw1x1quqzkT40/hVX8RqwzHUKDjxmbH1zC8hms//J6zAyIwwiajN0Oqyku
	 sM0n6uI+KqhxNX19abvIZVxVDDCYsKFuzcolvB3Rb0QUrSMo5q2SABRdm8Jre0BE/0gZs
	 BZ37NxP7Jg73pf6tmq4HE4HLG42PTS+8aFPeuOcHCbN3Rw4gmX0D9ESwzRPWEsHMXF4rP
	 TZm5a4USXgSVHSwI+i4JZU2qxOklulhe+SITGmZZdTMhirxZwBJAeuzuPxKDTTrlcqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756975;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dlkD069PYPafm8pzXA5YpbQBpg+7ksU5i0DP/Cl4vrQ=;
	b=3CYgLRkpA+OJ7l2pelpbckl6t7x7fopaLCRATML040ZCuVjTWiEz4zr3LuBOsO9bWPbh
	 sl/RuYuWZtJAki4Hj6/q4MOHDJShJjFi5XT49ewMuzIj3DM1YU52uwpHJC0Kd2ZqFqH75
	 /G7xldMe2xskT0hLS4aB90BnaZ4nZd0FMR7LvUEIHDRB43UQkB0McQ2giJGYxKWudtHxg
	 5K1sqPR8ruAWY51O1NwEjZhYwrw93aZ7jSmpu4vveNM2KBO7/5G9eOovh8FeGOuMUdq5r
	 Eaa/nPdTs8fmSSlS13yt6lCbuLCd3mYyd/A4wrYnuPvbheR1J0YWV0HFRr5pwTVj9yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiqoiN+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3109E606A32D;
	Tue,  8 Dec 2026 19:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiqoiN+0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26ADD1F0092B;
	Tue,  8 Dec 2026 19:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756974;
	bh=dlkD069PYPafm8pzXA5YpbQBpg+7ksU5i0DP/Cl4vrQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eiqoiN+0nD5UZXD+jcexiKzzriWQtoi7o/FQ9vxxhv3b5NcWXnArOFuFZ/XMwVhcl
	 yYH9qaXhZm6j/xnL7Qrg11kBBrArU1IsEMZM6YiRgKX58FOyVD689B8P2JF/V29K90
	 zmLpuehzMVs+Tnzqrebkq42aJxSZqxbC+8QLS2yO3ZWm3LE5Ifo1lnggW2/8BHPwx3
	 NpdMlpFBNae3MfEo7UX9XXKJJe+4kqKygWvaS80pGilzPhFzZKJyIXS4uZ93mADvMq
	 N4KxP2tOoflEvAtRUcBomVN3tb6Xx/golVBUxv5txTS7s/MxruzI71az4G+6kd/H6C
	 scjSRLkKo2omQ==
Date: Tue, 8 Dec 2026 19:09:30 +0000
From: Lee Jones <lee@kernel.org>
To: shao.mingyin@zte.com.cn
Cc: mfd@lists.linux.dev, tony@atomide.com, linux-omap@vger.kernel.org,
	support.opensource@diasemi.com, patches@opensource.cirrus.com,
	ckeepax@opensource.cirrus.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] mfd: tps65219: Fix the TPS65214 main IRQ bit
 mapping
Message-ID: <20261208190930.GA12361@kernel.org>
References: <20261127121734430rp7P_HaHukJyZYs7OMQjx@zte.com.cn>
 <202611271217367487h3LD_GuX64e0UExSRdAR@zte.com.cn>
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
In-Reply-To: <202611271217367487h3LD_GuX64e0UExSRdAR@zte.com.cn>

On Fri, 27 Nov 2026, shao.mingyin@zte.com.cn wrote:

> The TPS65214 sub-IRQ table has seven entries because INT_SOURCE bit 6
> is reserved. Regmap IRQ indexes the table by bit number, so the power
> button status on bit 7 accesses the table past its end.
> 
> Initialize each entry at its hardware bit index. Bit 6 is implicitly
> zero-initialized, so regmap IRQ skips it without reading a status
> register.
> 
> Fixes: 7947219ab1a2 ("mfd: tps65219: Add support for TI TPS65214 PMIC")
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
> Changes in v2:
> - Use designated initializers for the hardware bit indices.
> 
> Previous version: https://lore.kernel.org/all/20261107162119836VR3jHjgaOF-Np7Cmm0nl3@zte.com.cn/
> 
> Build-tested on Linux-next next-20261118 with GCC 13.3.0 for x86_64.
> 
>  drivers/mfd/tps65219.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/mfd/tps65219.c b/drivers/mfd/tps65219.c
> index 69cf52a595d6..f65fda6acc74 100644
> --- a/drivers/mfd/tps65219.c
> +++ b/drivers/mfd/tps65219.c
> @@ -262,13 +262,13 @@ static const struct regmap_irq_sub_irq_map tps65215_sub_irq_offsets[] = {
>  };
>  
>  static const struct regmap_irq_sub_irq_map tps65214_sub_irq_offsets[] = {
> -	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit0_offsets),
> -	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit1_offsets),
> -	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit2_offsets),
> -	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit3_offsets),
> -	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit4_offsets),
> -	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit5_offsets),
> -	REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit7_offsets),
> +	[0] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit0_offsets),
> +	[1] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit1_offsets),
> +	[2] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit2_offsets),
> +	[3] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit3_offsets),
> +	[4] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit4_offsets),
> +	[5] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit5_offsets),

Maybe a comment here.

> +	[7] = REGMAP_IRQ_MAIN_REG_OFFSET(tps65214_bit7_offsets),
>  };
>  
>  #define TPS65219_REGMAP_IRQ_REG(int_name, register_position) \
> 
> base-commit: e8017d29067fd1310a65c3494ce1a1b492adbac6
> -- 
> 2.43.0

-- 
Lee Jones
