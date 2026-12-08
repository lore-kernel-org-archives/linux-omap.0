Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760981;
	b=FOPjMV8vjeHP4bOUuc0vhOijZh5WnW3tZIs/J+CXRNJ+a0IlJEziOcwwDfQhazl/5usc
	 e0un8mBeJOYaH2XkJEUPS8QiDhLqXF8SKyqtV9k6LxwhpxvBGrOiDrEgHcAfHZfzMn/cr
	 mPUeO5MZzexCwO8psiE6CIbj9Yv4UalgwSICII34sI9UyU8YFmvROIa1QUd1nmnz4l5+p
	 EVfT5k9k17tyOngdeP6QMfpOCRgl1fsSZy+XpCl2G0mGTMBUUVB2NatWXWrpgspziQjLy
	 86aAPrEJJiYJ+Ycd6p/q8sPaeAsjM8hXvj0yD9kxIXH9t+y2pNZCXFGldVgSs3cUmnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760981;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zF/hKpN3zJBg4PKQAsPZx0LJwAB5XUfPLfQPTIYP+HA=;
	b=WL3ulpCEPfib61LF/CNu21z1HtByjhrKecYCCZf1RbAZhooJQegLUZSj6v7Ebl92sRac
	 2YJn5df68FmFhd+E/KsfSysAqZBk0VdbcyVlV7wpD/vAoyGgRo2+paYvG9VVtZ7EbelJv
	 qz0ZH8wXLb6lPRrCdyiHfrTaPgJHOG0U4R93RGfrqPEqRSqMkMXHCUSVsC3CYgp0J9qUb
	 zWFTUCmJIzsQTFeotVFCF/X1kHFfnrBHsuBWutKZo0WeCS3f9x62QHN9IZrgjDKH1MimQ
	 UDxrByjkGlTBwGAbbYG/lDXnqsrkwEngONmQRKLnt2L32c9MDRvHCfoZuXe+7PSamPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b="P/uKy61R";
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBBA606A32D;
	Tue,  8 Dec 2026 20:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBBA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=P/uKy61R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=zF/hKpN3zJBg4PKQAsPZx0LJwAB5XUfPLfQPTIYP+HA=; t=1796760980; x=1797970580; 
	b=P/uKy61RCu7tMkKfrjlWfhd+Kr55Xv/g/EZo1fQOFHauAMX0rzJKeh9Ta/KM7GXt3MpDWPyDHPr
	NUUGkuD3t3Z3ErGuvQwpB07ejmDbK7Mc8W/8gl4G0FgNIzXpV9+BWEdKU4hRP9+g3CFpaok1c2LRn
	AY3B56XVDTBd9crawXBklR/5b2cT7jwqvZyfSsmY7iTmbUmY/PnL1gj1oKX7QBrS0cOipqiHIlGXp
	dDNVk5bSNcmZe2l4lgbTW7/PyWNOhbA61v+6pSbYqFxQyMNDhGZSGjvYKb2LtfVL2500CqSzIHKm3
	R5IbyE1bk5T5WYIEUhnq0kzMTnYXQ5hB5SOw==;
Date: Tue, 8 Dec 2026 21:13:56 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>
Cc: linux-i2c@vger.kernel.org, Vignesh R <vigneshr@ti.com>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, Tony
 Lindgren <tony@atomide.com>, Kevin Hilman <khilman@baylibre.com>, Roger
 Quadros <rogerq@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Shubhrajyoti D <shubhrajyoti@ti.com>, Felipe Balbi <balbi@ti.com>, Wolfram
 Sang <wsa@kernel.org>, Alexander Kochetkov <al.kochet@gmail.com>,
 linux-omap@vger.kernel.org, Lukas Stockmann <lukas.stockmann@siemens.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH 2/4] i2c: omap: Never move more bytes than the message
 has
Message-ID: <20261208211356.26114c7a@kemnade.info>
In-Reply-To: <20261203080245.572992-3-alexander.sverdlin@siemens.com>
References: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
	<20261203080245.572992-3-alexander.sverdlin@siemens.com>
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

On Thu,  3 Dec 2026 09:02:38 +0100
"A. Sverdlin" <alexander.sverdlin@siemens.com> wrote:

>  
>  		if (stat & OMAP_I2C_STAT_RRDY) {
>  			u8 num_bytes = 1;
> +			int ret;
>  
>  			if (omap->threshold)
>  				num_bytes = omap->threshold;
>  
> -			omap_i2c_receive_data(omap, num_bytes, false);
> +			ret = omap_i2c_receive_data(omap, num_bytes, false);
> +			if (ret < 0)
> +				break;
> +
>  			omap_i2c_ack_stat(omap, OMAP_I2C_STAT_RRDY);
>  			continue;
>  		}

What is the idea behind not acking it on error?

Regards,
Andreas
