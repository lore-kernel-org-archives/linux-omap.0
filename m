Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328300;
	b=M6TrspnxxlmXbxWObdTEZxmaTc4x49KgpK9NNx+FytK8PmDcHiyalPiJpQNfRx+fNivx
	 EGvWBGMVt2pPNUVu6t5um7ZicKUyXpHZhxeyhmbOfVlLNQ4qpVpugVIK7XQgzf4l5sSci
	 4AJIjBAylgVX7LxvA4mGXjc913iCAIygQPH7Y8Ks1c44XFDhkSDlKk46l9iqA9ewIrq7P
	 8BReYdBOB/ciBuno6P0t5Zq65RId2NNZfApz/OvvFheghrRZ/sffhD0XvVcv2eDFRXJZh
	 He5os1DN9jn+yTg/zAB8bKchO9n9Wh1rFLOcwdMk2NmMI367EikQPVgPwPFuTfwL3Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328300;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cV87XjG3221VNvxsQ8fxboJ1q33KzmOj3B5aVcg9LVQ=;
	b=0wCBRGHdUd7mc0pyxlxh4vQYr3eW7VnMYdd0pP3LjIyoakeAuhn+u/QusgtsIY6sziAu
	 XZN3OYHRhyEGMvUiwitNGbWPpVvjkdsFmXmKNAbHgY5POsutrh8l532fMzFYnxOHxAxW5
	 RMMWz941+U1YSbajB9fdN4x4GQLlmexlAXJZnO8NPC6RNcmVTiToUZVp75z3wNabuNb1M
	 6LPPn2ikAgubaxPPWmXn+53Ey2wXs1vs619sfb3z5SlbYCt9PSUZLE5Roq7cTsoIIMJq5
	 zTGjDS61BCtzIxRHLnZ0tRQ/WXyq7uJLL3KOHdYfrqXJhq8dUatWMgWHw41RsbxqP/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBdcbJXO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206FE606A31D;
	Tue, 15 Dec 2026 09:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBdcbJXO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1353E1F01564;
	Tue, 15 Dec 2026 09:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328299;
	bh=cV87XjG3221VNvxsQ8fxboJ1q33KzmOj3B5aVcg9LVQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZBdcbJXOfjps3T83FKCr0cfhple/SX7sWZZwBaQJC9OvInxQjWMCxfGGINVRZHL3v
	 t8SUAQ11d+hnVmD/m2k/ZI059gxq61h/LlJKQ7FBt7Ln9KmHQS2VALr3f8H4ZqriP+
	 rMb2HAe59nEBEk3PxcksI+Zl4TXLpq4tOTxmsJBZiYnUqZRJGJ5/A96yi/aK4GeOmq
	 T3irwsmPOFImFr6oI/GgB6Rd6qgS67k6M1g5WO66K15e4XspsuHatAFX2VCA/y4K12
	 PMKP2tbQdB7C8XJ67MWuxciMwswNYHVdN9VSsAnXn3bE6QrtYGoezudsuAkt0U7rIS
	 XJVpZd5UO+/4g==
Date: Tue, 15 Dec 2026 09:51:34 +0000
From: Lee Jones <lee@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Graeme Gregory <gg@slimlogic.co.uk>,
	Eduardo Candelaria <jedu@slimlogic.co.uk>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Laxman Dewangan <ldewangan@nvidia.com>, linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] regulator: tps65910: Fix OOB read and bit shift in
 external sleep config
Message-ID: <20261215095134.GV4353@kernel.org>
References: <20261213174258.3583965-1-lee@kernel.org>
 <179727840379.34690.324617898007295864.b4-review@b4>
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
In-Reply-To: <179727840379.34690.324617898007295864.b4-review@b4>

On Mon, 14 Dec 2026, Mark Brown wrote:

> > tps65910_regs contains 14 regulators including VBB at index 13, whereas
> > tps65910_ext_sleep_control has only 13 elements.  Both tps65910_probe()
> > and tps65910_shutdown() iterate up to pmic->num_regulators and index
> > pmic->ext_sleep_control[id] out of bounds for VBB.
> 
> > +	if (pmic->ext_sleep_control[id] == EXT_CONTROL_REG_NONE) {
> > +		if (!ext_sleep_config)
> > +			return 0;
> > +
> > +		dev_err(mfd->dev,
> > +			"External sleep control not supported for regulator %s\n",
> > +			pmic->info[id]->name);
> > +		return -EINVAL;
> 
> This will reject vrtc and vbb with ti,regulator-ext-sleep-control
> configured, the schema accepts that as valid.

Thanks Mark.  I'll look into this.

-- 
Lee Jones
