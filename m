Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853654;
	b=f8NlT+vziF+nnR82PQojQ/sGAvyam6iABAFziJhpR21oiMXR/EC9MGl80E5mvIPnrJdW
	 +L1sr0TS8ZVGqpSDTz9ZfkCQHXqQFdLyErZeYkGPImb+gOPI4wllrPBAYlH8QYhs6e1y4
	 elZK/RrhxAVPwFDayktt2kN/ePHlLm5Ch+KEvfA9vaok0dMW6gfdC/EsdnZdXG8S2x/ow
	 egVZfAYltpHaZBD+ftNA346ijZX2iYITc6SjH4o6sjHNRobX+T9/PeJePSfBCg29cPmw2
	 t4Jwg1n/KL/KhuTSryu4ImXUKJIjFNHb8HDWbk1jT5s5tYAyAR6P/8rVjb2Jttd9EVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853654;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=k5es15/wJlwIxMDHcF26gtqbJnd9yMWkl04XIYrywg8=;
	b=eWHbrcj38DzIzlxZMxYkbnp9GPFkS/y8b9ZOu3qT+CUTnqGpSMC+EPmI1Gg2RGzdPfxp
	 Pg3LrmQJrcDpHuRw4zIqe+h/s//3F07VUdPgQVU3XpwP3+1OPjgsnWrpm3kC1JISzqc/N
	 hbc/4dICI4w+tjALlnoZC7uuc2zgm1bJmvo9Wgko7LR/W6FX/DX9kFbWxi2pHCz9I+mJB
	 OCLK5FN1ZGt17qK+VIw4WMzJslqot3WSWvp0mtV2jmOcrRwYSvfFn5Q7lInvZ6LvCpsj5
	 YoDXcpTFuBHNE5XRLo2ys4jDsZCMdFAcVZm5arZYqT1Prw0DHl4bceHNHLjX1Sb1KoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b="S3UQ/BhS";
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFD2606A31A;
	Wed,  9 Dec 2026 22:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=S3UQ/BhS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=k5es15/wJlwIxMDHcF26gtqbJnd9yMWkl04XIYrywg8=; t=1796853653; x=1798063253; 
	b=S3UQ/BhSQNskXu0CxQhIeU/WsySR1a25dyCYnmfHPz58sT8F8YY1YtudHxJw2mzOadlB37YxGeS
	xXdLuOAbNwPkD8BkFnm5EBnp8D/UhsYa046dimj0waqhFUnv84tsUogDwZGFeTujn7x2Mr+fxpjj9
	MefrLQHhdKwiPozwc4t8TSEL8BXNA1CydZpZxnKueKXI5SdqzFeMi0jQyXaYHgVkK74Jx8IcJ8eye
	Eno52A6LBPVO9OdRYfhVkoJiDUQBJXigPtZqTEQPJGgf114voQKdZEvrzuW0AyjPNVooGy1EfRu0U
	DabT8E76Pda4Yc1ID4++WfMYirGClHTBJwkQ==;
Date: Wed, 9 Dec 2026 23:00:35 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Antoni Pokusinski <apokusinski01@gmail.com>
Cc: vigneshr@ti.com, andi.shyti@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, aaro.koskinen@iki.fi,
 khilman@baylibre.com, rogerq@kernel.org, tony@atomide.com,
 jmkrzyszt@gmail.com, sumit.semwal@linaro.org, christian.koenig@amd.com,
 phasta@kernel.org, linux-omap@vger.kernel.org, linux-i2c@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH v4 0/3] i2c: omap: add support for DMA
Message-ID: <20261209230035.432d7ade@kemnade.info>
In-Reply-To: <20261125184750.57866-1-apokusinski01@gmail.com>
References: <20261125184750.57866-1-apokusinski01@gmail.com>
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

On Wed, 25 Nov 2026 19:47:45 +0100
Antoni Pokusinski <apokusinski01@gmail.com> wrote:

> Hello,
> This patchset introduces support for the TX & RX DMA transfers in the
> am335x/omap I2C controller. I tested this implementation on AM335x 
> (Beaglebone Black) and things seem to work fine.
> 
This creates no havoc on OMAP4/3 in PIO mode.
so:

Tested-by: Andreas Kemnade <andreas@kemnade.info> # OMAP3/4

> Kind regards,
> Antoni Pokusinski
> ---
> Changes since v3:
> Some minor changes to fix the issues reported by sashiko:
> * resize_fifo: changed type of the `size` argument from u8 to u16
> * xfer_msg: fixed style of the REVISIT comment
> * xfer_msg: implemented fallback to PIO if DMA transfer setup fails
> * xfer_msg: disable the DMA request as the first step of the cleanup
>             (instead of the last step)
> * probe: introduced intermediate `dma` variable
> * probe: all DMA init errors except EPROBE_DEFER are now treated the
>          same way: dev_warn() + fallback to PIO
> 
> Changes since v2:
> * dropped patch "i2c: omap: remove unused is_rdr and is_xdr function arguments"
> * added `omap_i2c_disable/enable_pio_irqs()` helper functions
> * probe: added `if (omap->dma)` before the DMA free
> * xfer_data: signal DMA completion in the case of NACK interrupt
> * complete_cmd: signal DMA completion in the case of bus error (e.g. AL)
> * xfer_msg: removed incorrect checks `if (!omap->cmd_err)`
> * xfer_msg: added handling of DMA/IRQ cleanup in the `b_hw && stop` path
> 
> Changes since v1:
> * new patch "i2c: omap: remove unused is_rdr and is_xdr ..."
> * probe: added `goto err_dma_free` instead of `return`
>          in the case of failed `i2c_add_numbered_adapter()`
> * changes in XRDY/RRDY, XDR/RDR interrupts management:
>   - init: do not enable the above-mentioned intrerupts
>   - xfer_msg: enable the interrupts before any non-DMA transfer
>   - xfer_msg: disable the interrupts after any non-DMA transfer
> * xfer_msg: added checks on `omap->cmd_err` to catch
>             NACK or AL error occured during DMA transfers
> * general: moved scheme-related macros to the top of the file
> 
> 
> Antoni Pokusinski (3):
>   dt-bindings: i2c: ti,omap4-i2c: Add DMA properties
>   ARM: dts: am33xx-l4: Add missing DMAs for I2C controllers
>   i2c: omap: add DMA support
> 
>  .../devicetree/bindings/i2c/ti,omap4-i2c.yaml |  12 +
>  arch/arm/boot/dts/ti/omap/am33xx-l4.dtsi      |   4 +
>  drivers/i2c/busses/i2c-omap.c                 | 377 ++++++++++++++++--
>  3 files changed, 370 insertions(+), 23 deletions(-)
> 

