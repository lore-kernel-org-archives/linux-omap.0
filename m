Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278500;
	b=hE1pNJyxe8BdavDeE5lXsv3lggi1OPEer/jodg2lvXQ43XGARX1peRP8fo5Ki77O4B08
	 WYwpItpl6Ez/XE/ikGOEmharE9NQm7BGNWCz02CO01vml37paVHT9d7fmDj8155m34WQt
	 awJfB4lW9P+SwSOwTtclVuEJHoYdOypnRKuJcM+9GCBL2wALaEj7TdaAhaA0Vz1Ox00Gb
	 oYP3wZtmt7ncgFNm2o7twJ9Xm42XUhvA52RGakJm3giIWUSi3KtUPyVkFPc2va9fvQCkI
	 IL7WqMNmtoTSyOUgk4uF3VKg3UGCe0hwb7KFWMWzNn2YvH2HjS4CbErDTEsRmPN8vBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278500;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BxSG2jO1YcuX2Z6nchPrsx0ahZvUJCo3vZ9L+1/xe5Q=;
	b=IeX5LqHhddmp9wegJV6a5bURj8VtsWB8nlaoqVp4Nl6vZFE7LM0NOF2gFLlktFxSTVOd
	 ksc0OWEIUCT9fYAt4ffvw+ljFFrsLZiilMsa9Ns2Fz82XHJ33W3zqUWh/vs1wAwPN9rfb
	 SOsngZRRt1VaH6shdI6gTVVujZ6sXMfs6S+D3lHwcAWiMWMwDmAQCeNeSeV7Lr1utsjwj
	 66sEt6JHGVaJqbFlmKkJjLQIZZJ5HNOu0CyOlNzTE+8RfNMPUMxwLwujHV7NQ72krSH92
	 GqTpV6axkLPEesgg2FX7bILWKmY16fE7KbCjTN5192fIFRiiS7Nlq8O6EyZChkHjH9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZAtzG0H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1747E606A31D;
	Mon, 14 Dec 2026 20:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZAtzG0H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 054851F01564;
	Mon, 14 Dec 2026 20:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278499;
	bh=BxSG2jO1YcuX2Z6nchPrsx0ahZvUJCo3vZ9L+1/xe5Q=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=nZAtzG0Hl1za8Q5uiZDlm7uCe3Qfx+caGnuh+cir5wEAKZI2tjgF94++U2hGmapCr
	 g3cj1BjYPAh1bBFwuXKb8Pjzf5NX4aLHkXDMhjx1N/bhGp3MGysQRdrzVS5YC+yxAW
	 +sQqYTmCz+xv+sTOHwwQH7PuRWe2h+AkSin/V7+QvjspU6Dfz17IJ7oyF9kJj+nhmI
	 SDJjEwF+5O43i6JQNQJ3vv/3Deo3WSQi5J0+YQzBQpWBskWwyJb6b//Cw18KcKu+99
	 tJWI0GdbZlJ5dNYyK1Hab6ENfefK/uscRH1IkBRcTWYhFedPhnoBaje0tG+ZZfwMvd
	 G1x7AEj1u7+Hg==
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
Subject: Re: [PATCH v3] regulator: tps65910: Fix OOB read and bit shift in
 external sleep config
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Graeme Gregory <gg@slimlogic.co.uk>, 
 Eduardo Candelaria <jedu@slimlogic.co.uk>, 
 Markus Schneider-Pargmann <msp@baylibre.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261213174258.3583965-1-lee@kernel.org>
References: <20261213174258.3583965-1-lee@kernel.org>
Date: Mon, 14 Dec 2026 20:00:03 +0000
Message-Id: <179727840379.34690.324617898007295864.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=691; i=broonie@kernel.org;
 h=from:subject:message-id; bh=v609GJF5TNfPpudKq/anVCWZsjBP/dXe2GKRAav1HxU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVvOW1lur9W3IuNq9/5+fymJKDK1qr0z32/Vwqf7za9
 2EIf0FFRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACby+xgjQ4/UoQD2459c/7/6
 t2qBjKBilSO3A8+dU57JMa/sJ0TtSGdkuJd8onZT1/bqiR5BtZ9mi/woX5qak2gnvXxp37pHUf/
 NWQE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> tps65910_regs contains 14 regulators including VBB at index 13, whereas
> tps65910_ext_sleep_control has only 13 elements.  Both tps65910_probe()
> and tps65910_shutdown() iterate up to pmic->num_regulators and index
> pmic->ext_sleep_control[id] out of bounds for VBB.

> +	if (pmic->ext_sleep_control[id] == EXT_CONTROL_REG_NONE) {
> +		if (!ext_sleep_config)
> +			return 0;
> +
> +		dev_err(mfd->dev,
> +			"External sleep control not supported for regulator %s\n",
> +			pmic->info[id]->name);
> +		return -EINVAL;

This will reject vrtc and vbb with ti,regulator-ext-sleep-control
configured, the schema accepts that as valid.

-- 
Mark Brown <broonie@kernel.org>
