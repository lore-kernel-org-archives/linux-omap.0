Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030029;
	b=cwlm9X1oSgfs0ygLpOC+hY+kI5Mb4gkL6n2lPGsOnAHHZUI3eBy7MRrREpa8ID8i+T5+
	 NtIdv/BREI4Aw0iJRgbdki18/VDIcrYunF9sUqTxfk/2lEIccrrM7hEOs3sT6YJataKmy
	 gMi32QlQXncg5uK4DlmsJRQN5f+ZxSggvV03/mnB7wYLBTXUdf28Da/rUVRHOEk/ZxQa6
	 hfx9RqPIcLjyhbFTzIPZrDlve7x5uWM/lYyp2gO7GtvTL+HxZa+BUHdI+UNe/KyFuNLI/
	 xvGZO20bhs5xfV7g1/xRmQZLdia9kQgRJquM36mx0agyPqMTQd+t/KF/C6ckuWuUy2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030029;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jGT9yrY6ewZSswFdhTBqewUuqD7iccrnmgrpnc10l8Q=;
	b=dIEtZ5Gcpa9ol18kF5oQA84nW4Q9JtWTONGrYu8pBXrtXUwUkGxNZNe6OAMUds4tTIkt
	 Mdz3742frVjpi0zNwlHAoiFR+/MSIWilPp44e9rFvStomT+7YgBRQrMUPpwZOve1DgeNK
	 oGU14Av+2xkGaXg83BLQbTfKlgGLUxKgsVxLWcID9/TsvXYEFYie6cWpHi9u52WdFMGY5
	 MtbVk20BTVQoH+dcc0YS/sWQcSBP8tJ7ThVR8xCjhEwtbpRL76h+uR19eIoo5QDjxTbY5
	 BhYAFmRvgJv/BXGmHha5s7QcBNQ0xOVyVzAGxOke6bOEttnUYFcxoIryrnXLlgThCuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIqMb3YD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC66606A31A;
	Fri, 11 Dec 2026 23:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIqMb3YD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A031D1F01562;
	Fri, 11 Dec 2026 23:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030029;
	bh=jGT9yrY6ewZSswFdhTBqewUuqD7iccrnmgrpnc10l8Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kIqMb3YDhNBmVg1pecqJspEHN7aqkzBjf8HbWVgvABpsDvggHCJWTHf2ylckBHjWx
	 pthsB++qj/4wcWxtBh71JAqqVxq5HhT8vJxlek4ojBUj6MydhGCg3z3a9i948WvQeW
	 0rq7ekzq6BnNZ5Ycj4edhlkUjW2u+JFYroE71f4I3Xwx28XaKbJfoZL51Zh/TfHIDO
	 m2bwcV6ouWTg55i46ga46em5SbctPOhZvFMBTatIP9pT8JqFMCq0vx+n2ORPZzPaCD
	 0WhJHWsO0D+Pqo+n5UCc6vc6jH8dAlfSTglG5AbtVO6cjpJuUO6AwXAEqFMp13ju50
	 ykYcxgohJXCvA==
Date: Sat, 12 Dec 2026 00:00:26 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Antoni Pokusinski <apokusinski01@gmail.com>
Cc: vigneshr@ti.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, aaro.koskinen@iki.fi, andreas@kemnade.info, khilman@baylibre.com, 
	rogerq@kernel.org, tony@atomide.com, jmkrzyszt@gmail.com, sumit.semwal@linaro.org, 
	christian.koenig@amd.com, phasta@kernel.org, linux-omap@vger.kernel.org, 
	linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH v4 0/3] i2c: omap: add support for DMA
Message-ID: <axyAd8qmIWdjGEGZ@zenone.zhora.eu>
References: <20261125184750.57866-1-apokusinski01@gmail.com>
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
In-Reply-To: <20261125184750.57866-1-apokusinski01@gmail.com>

Hi Antoni,

> Antoni Pokusinski (3):
>   dt-bindings: i2c: ti,omap4-i2c: Add DMA properties
>   ARM: dts: am33xx-l4: Add missing DMAs for I2C controllers
>   i2c: omap: add DMA support

pushed to i2c/i2c-2.

Thanks,
Andi
