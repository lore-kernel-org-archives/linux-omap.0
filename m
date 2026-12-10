Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927141;
	b=po1C2/H+uhzTwDbV6+SajzAUbEDxopCcFiXBR9DJB0sim+5MkcuX3KlGjWpJnqqhCpxS
	 SeELES8dTWQYbG1rUwOBWPC6h8DJKlUXsP8ivazOSOYINxMtMJ1OL88cWZGbiBZYW5vAH
	 nvKqn8XNpfLPj5tAjb2kuCIfCKRCj+YgDWCV23Semiy5opE2KQsi/EIgw3w9l76/pVBeF
	 KZkEkg+2WHUcPhptUSXYmyoKfTZczMwhJQHtVa0Wl+SE2t20UdNwwaxprHtQ/mxm+wXmz
	 mFLx+3I3RJMalHSPg6B7/lcHNjA0qd4tniQf7FtpHUDm6PDhDyHQ/dklW/iuFfZPI1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927141;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TKZPW8cNNwDAgTHaStY+QU9r3fTZR/2Glf5GZrsgTdQ=;
	b=kcjT4y9fiRzatqd8RwB6QfUzdTJGLH5MdvOWiOTDArLXjqsaapqJsEkM6yXq1V6WCWDT
	 h1RkeUiRfmigUkNJgekopbWDownC4Fpdg9CL0vKh1ay0D8iKIzZsf04TuSLR+VpYs0sUV
	 O3WIfv6v+nxQKKeFnbAy7i+U3MOmVXdvrVwlVjAqh/ziBvGxnBnm9f/glnuWOk17MZxiA
	 WaQbdViLdoB8MMA0MSP5+LMTgMsKScRrBFHjsGegtKoXNw1QSZ4m2lGHNrzzDcVY3UJqM
	 DG3mdNkqzZBHC99p6yR0GsB43Z8eaJfxQEYxoiTffgfaOsRGd4wpyL5Cy7TFwHVaA/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRgRCJaP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91DB606A33E;
	Thu, 10 Dec 2026 18:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRgRCJaP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1553C1F00A15;
	Thu, 10 Dec 2026 18:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927141;
	bh=TKZPW8cNNwDAgTHaStY+QU9r3fTZR/2Glf5GZrsgTdQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kRgRCJaP4mHhm1SpnCR+kO/7aVmc2DofYfZwdmWnHa00Y0GrQXQhywei1vM39/d0C
	 j3ufEThixOqWtO4xfXZ6Bw4bg8rIZErrDWHibxsxo8FmQLsHcCqtIIIIj2vf1twJnD
	 SrdI4Em8pJ0RAN/JxxH308ZfN0RcMFwRFqmX2oAqmq86f3+RtJjeYeyRiQI+2N3PpV
	 BUhAd76KjA+AsjGtob7btMjM/8HoRh7tJaQfYvalMQYL3znxIKTA7FW1h4rAiOKn2i
	 Hd8BB8dHon4essVUlBvE9kq9m/bFTnn/PiSnyfc8LrhRm6nu8NHpnGtp3CaCdlpftJ
	 qvvhloDYsyhpA==
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 5/9] regulator: tps65910: Fix OOB read and bit shift
 in external sleep config
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Graeme Gregory <gg@slimlogic.co.uk>, 
 Eduardo Candelaria <jedu@slimlogic.co.uk>, 
 Markus Schneider-Pargmann <msp@baylibre.com>, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261210145513.2606807-6-lee@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
 <20261210145513.2606807-6-lee@kernel.org>
Date: Thu, 10 Dec 2026 18:25:25 +0000
Message-Id: <179692712518.176092.5527357974438801090.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1383; i=broonie@kernel.org;
 h=from:subject:message-id; bh=SksoJWWkKKmKSAeGZO7wxz4OGFy8A/MOgCvgZqzrzKE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl3k17Pa9jd37z6WMc+0VfHJHVOZUSmSkUbFK5oPl3m
 1xVD49NRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACailsnIsPn6San7UzfO3Ww5
 p/a0sUkJd/n1pd2Zr87bP54f1mTH3c7wv/jSwT6D8o1nrG8u/aq94ODLPRGfs35xXdqsu/WPya4
 1eTwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> tps65910_regs contains 14 regulators including VBB at index 13, whereas
> tps65910_ext_sleep_control has only 13 elements.  Both tps65910_probe()
> and tps65910_shutdown() iterate up to pmic->num_regulators and index
> pmic->ext_sleep_control[id] out of bounds for VBB.
> 
> In addition, unsupported rails such as VRTC use 0, which collides with
> VMMC and LDO6 (offset 0, bit 0), and computing
> (1 << pmic->ext_sleep_control[id] & 0xFF) shifts by more than 31 bits
> whenever regs_offs is non-zero because << binds tighter than &.
> 
> Introduce EXT_CONTROL_REG_NONE as a distinct sentinel for rails without
> external sleep control (VRTC and VBB), add BUILD_BUG_ON() array-size
> checks, return early in tps65910_set_ext_sleep_config() for unsupported
> rails, and use BIT(pmic->ext_sleep_control[id] & 0xFF) for bit_pos.

> @@ -822,10 +824,16 @@ static int tps65910_set_ext_sleep_config(struct tps65910_reg *pmic,
>  		int id, int ext_sleep_config)
>  {
>  	struct tps65910 *mfd = pmic->mfd;
> -	u8 regoffs = (pmic->ext_sleep_control[id] >> 8) & 0xFF;
> -	u8 bit_pos = (1 << pmic->ext_sleep_control[id] & 0xFF);
> +	u8 regoffs;
> +	u8 bit_pos;
>  	int ret;
>  
> +	if (pmic->ext_sleep_control[id] == EXT_CONTROL_REG_NONE)
> +		return 0;

This silently accepts invalid DTs rather than complaining about them.

-- 
Mark Brown <broonie@kernel.org>
