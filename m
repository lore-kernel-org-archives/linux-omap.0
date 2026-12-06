Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585883;
	b=iSLW8Bt0QQC1zMRohfzXhcNX/Q6Isz1q/WEcAZQWOo/I/G2T88dfkbn/BNZe5kSP6Wal
	 r0AWchdhd/IjhVJkDCWnjOdNaSh8elbN0GNS7XKrUV/elzn+umPPebb/sWyPb7KwuWO6P
	 VezSr6RbCcY43avnIiYeqKJdnQG7PHsPDV1CgsBZR0h7U5LF4nuNQEsCi9n6EZ/0g9Fes
	 JsQdRAh/+uGQh3N8HXhXvZ5luHnV6xcfRMUR+1AJ660gAn1XROGtFs2Jw+5WWg+l9iE2w
	 opJqTRS+SOUFNEB0acm1LQ1FpHEpjji2077tDcK94oQzv71WeXp6Kzchj0Fzy1YZaJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585883;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yj3TQlQ9K06GKACLs3kM4sm5s4JN2NhPKu1oN2+Wwmc=;
	b=JaFzfqiqRJtgTtHy38NghnCBbrWUbSxsITJUTarlRBHKC/Ebt7FNclq8auQO6ZXKLosd
	 o6IZO88zpcGpYcBO7efz4WL+8Kfb6ki0zIZYiCfSjahewP86ZPcs11UiQU5/eDlGuJ0CF
	 225sa6IOk9jYdIi6knZD6tU9jenxVAv9YSdYrsk8GDbqAYc1IjzJyGT+Fnkk/foVN4KvD
	 AfBHSMbeioRZtuLmVQ9KLW/QNzYX+YVbLSuDrpGh8okZQtsu7WboZG9OxHNIZsyn07F0s
	 iOQZEr52mIYlROoACyiay+kPoDX2sC0A3a9+XWUYLspSDLbzOEoiZey6SaLap4QUPvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=7d60ZhPn;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E20B606A321;
	Sun,  6 Dec 2026 19:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E20B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=7d60ZhPn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=yj3TQlQ9K06GKACLs3kM4sm5s4JN2NhPKu1oN2+Wwmc=; t=1796585882; x=1797795482; 
	b=7d60ZhPnzfJ/Kv1T6dXclxLzSWnUR5k1vrtINhHSF7/IkiHX5GHHCD1oGGXxY9HSmcYC3GELe+t
	mK6l0W3L1w9/EoevPhnSv0AcfTzcWsUbuUcddBeiJ2kNOAgz3bXmfFGREUAmMkx9DmHPZH4LwkJnq
	4H0/dOIFszYuBYdiD4OLgP+NSlBsNgJOpsmpfTb80w7B3WvAL7s8YWPlrg1XAG9C35OI5VJu65Omj
	JVp2wcYmpKNZUo3VblSFU+uT53vM3Kh4Zk/1mNNWNisDbIvFCFSMdGspAJR7IMc3q1kWSodo2TLa/
	i61k2d0UZmm6icNRPEcKASFHIDvg2BhUtVSg==;
Date: Sun, 6 Dec 2026 20:37:37 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Lee Jones <lee@kernel.org>
Cc: Vignesh R <vigneshr@ti.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin
 Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, Tony
 Lindgren <tony@atomide.com>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, Andi
 Shyti <andi.shyti@kernel.org>, Imre Deak <imre.deak@nokia.com>, Juha Yrjola
 <juha.yrjola@solidboot.com>, Syed Khasim <x0khasim@ti.com>, Nishant Menon
 <nm@ti.com>, Wolfram Sang <wsa+renesas@sang-engineering.com>, Shubhrajyoti
 D <shubhrajyoti@ti.com>, Felipe Balbi <balbi@ti.com>,
 linux-omap@vger.kernel.org, linux-i2c@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 04/10] i2c: omap: Check buf_len before buffer accesses
 in data transfer helpers
Message-ID: <20261206203737.7b7c0c1b@kemnade.info>
In-Reply-To: <20261203183214.1939736-5-lee@kernel.org>
References: <20261203183214.1939736-1-lee@kernel.org>
	<20261203183214.1939736-5-lee@kernel.org>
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

On Thu,  3 Dec 2026 18:31:08 +0000
Lee Jones <lee@kernel.org> wrote:

> omap_i2c_receive_data() and omap_i2c_transmit_data() dereference
> omap->buf without checking omap->buf_len.  On controllers with
> OMAP_I2C_FLAG_16BIT_DATA_REG, any odd-length message reads or writes
> one byte past msg->buf and underflows omap->buf_len; FIFO counts
> exceeding omap->buf_len also overflow the message buffer.
> 
> Guard all omap->buf accesses and omap->buf_len decrements against a
> zero remaining length, matching omap_i2c_omap1_isr().
> 
> Fixes: dd74548ddece ("i2c: omap: resize fifos before each message")
> Closes: https://sashiko.dev/#/bug/linux-288ca65a-55c7-4651-8d27-2629e158106e
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

I looked again, seems that 

https://lore.kernel.org/linux-i2c/20261203080245.572992-3-alexander.sverdlin@siemens.com/

also practically fixes a visible problem the problem and touches the same code.

> ---
>  drivers/i2c/busses/i2c-omap.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/i2c/busses/i2c-omap.c b/drivers/i2c/busses/i2c-omap.c
> index 6a577db3cb64..4684e0d64cff 100644
> --- a/drivers/i2c/busses/i2c-omap.c
> +++ b/drivers/i2c/busses/i2c-omap.c
> @@ -1003,14 +1003,17 @@ static void omap_i2c_receive_data(struct omap_i2c_dev *omap, u8 num_bytes,
>  
>  	while (num_bytes--) {
>  		w = omap_i2c_read_reg(omap, OMAP_I2C_DATA_REG);
> -		*omap->buf++ = w;
> -		omap->buf_len--;
> +		if (omap->buf_len) {
> +			*omap->buf++ = w;
> +			omap->buf_len--;
> +		}
>  
>  		/*
>  		 * Data reg in 2430, omap3 and
>  		 * omap4 is 8 bit wide
>  		 */
> -		if (omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) {
> +		if ((omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) &&
> +		    omap->buf_len) {
>  			*omap->buf++ = w >> 8;
>  			omap->buf_len--;
>  		}
> @@ -1023,6 +1026,8 @@ static int omap_i2c_transmit_data(struct omap_i2c_dev *omap, u8 num_bytes,
>  	u16		w;
>  
>  	while (num_bytes--) {
> +		if (!omap->buf_len)
> +			break;
>  		w = *omap->buf++;
>  		omap->buf_len--;
>  
> @@ -1030,7 +1035,8 @@ static int omap_i2c_transmit_data(struct omap_i2c_dev *omap, u8 num_bytes,
>  		 * Data reg in 2430, omap3 and
>  		 * omap4 is 8 bit wide
>  		 */
> -		if (omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) {
> +		if ((omap->flags & OMAP_I2C_FLAG_16BIT_DATA_REG) &&
> +		    omap->buf_len) {
>  			w |= *omap->buf++ << 8;
>  			omap->buf_len--;
>  		}

