Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655384;
	b=GuFS1TocwZC7GJn1L+P/gRUbC/9hbWa0g9pPqwDxNVqD6Ip+nWy1r5SyAIYDg91XBMZD
	 OLr5rOqsgii8uMBhaQDoRZnADOI+jjGqOUIrEeKMMQ4VSt1/dvJeqGwjsLlI302+aVymp
	 PQJIGq2xDnJM2TX5fZ30TwfUpFauN7Of0uvu4PlP6gKX/YyGclS1tnju0OcGLsLDYdqay
	 DDICUH1YaxhkzkzaMx8HrcY1UDtprEvJ4uhl28V1nFVsJUzGU+nRAvxl39dAefFckMX1q
	 VtrlVfpRUdMMzsvKX+i1Zpi6nXslWABPkjwlIvFNaDkURgWwrC8yHC1O4iohZWmmL3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655384;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gkaBr7Q8R1yEN7cPrcNeR/Wj4MPl6LtYv+J/36OGbQc=;
	b=nrGNpTLzJcgjpuDqiAu8+A6Pzief3Dbs5Jty8AVkr6unR+rt/Yotb01XxmekdIHoKWb5
	 DaKNyen1RQa1e5I3fYFDmmqMF6O/HLxs6IQtxooqltJsrK92rE/ctTGbjcpWYJh7ZdR3b
	 TLT8mHpxpy1oqNC3c9akbu5nSDPwkTtD2dHWqmhNc39fqJqGvv9X5YnjVahZdA/7mCgPG
	 cAPv3Yi/PlZS14wpSmuIKGQ0LGNrAl8qlXpXe8tt5DQjk2FoWruUIJPqyFpLY8YZnbkgv
	 BkmE4uzCDC3EM70eQ8wCiNJhG/PVVpmd7ravea5Lz+Agr7c3Azng78KooA7s4S+N89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXrd1y0j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EED606A69A;
	Mon,  7 Dec 2026 14:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXrd1y0j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C6BB1F00A11;
	Mon,  7 Dec 2026 14:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655384;
	bh=gkaBr7Q8R1yEN7cPrcNeR/Wj4MPl6LtYv+J/36OGbQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VXrd1y0jSEv3zPGAKKe0OSnvc4QGN191QiF/faRfBMlYpdV8vU4YrkOk4VdzKjd2h
	 88fj+iJoEDmDDxk0XSZPWqtiiM1AfAVd/3kfHBQf2AloVhSx/nP5evQycXv+EnFX1T
	 C2kWUln3pG5Gjp4dceiFuWwwHcpWi0ZYl4XmdVfN3DRySzGNPTn66lnCivGwK0epkl
	 3RBwaMgNWed2vglJ1WJmeehiT7ciQixznJNEy5emum04miuNPWfeduvqE8yPVX/SJ/
	 Hw9+YsV+QFWCSJWWCCgCzIu5Fb/X5I8OcqtNHMeFwbYDA6TvXI0M+Y0VT69umt0Efy
	 Jr9zYbGHl3OKQ==
Date: Mon, 7 Dec 2026 08:56:22 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: linux-leds@vger.kernel.org, Russell King <linux@armlinux.org.uk>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Takashi Iwai <tiwai@suse.com>, Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>, Helge Deller <deller@gmx.de>,
	Jarkko Nikula <jarkko.nikula@bitmer.com>,
	Roger Quadros <rogerq@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	letux-kernel@openphoenux.org,
	Andreas Kemnade <andreas@kemnade.info>,
	Aaro Koskinen <aaro.koskinen@iki.fi>, linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-omap@vger.kernel.org,
	kernel@pyra-handheld.com, linux-arm-kernel@lists.infradead.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Linus Walleij <linus.walleij@linaro.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	dri-devel@lists.freedesktop.org,
	Daniel Thompson <danielt@kernel.org>, linux-sound@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>, Pavel Machek <pavel@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Simona Vetter <simona@ffwll.ch>, linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>,
	Jingoo Han <jingoohan1@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
	Tony Lindgren <tony@atomide.com>, linux-gpio@vger.kernel.org,
	Peter Ujfalusi <peter.ujfalusi@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v2 04/20] dt-bindings: sound: pcm1754: Describe PCM1773
Message-ID: <179665538211.4057124.15037905143912863929.robh@kernel.org>
References: <cover.1795505160.git.hns@goldelico.com>
 <a92d44c4ba920358003d475d4cac7541af037f41.1795505160.git.hns@goldelico.com>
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
In-Reply-To: <a92d44c4ba920358003d475d4cac7541af037f41.1795505160.git.hns@goldelico.com>


On Tue, 24 Nov 2026 08:25:44 +0100, H. Nikolaus Schaller wrote:
> Extend the PCM1754 device tree binding to describe the related
> PCM1773 stereo DAC.
> 
> Add the ti,pcm1773 compatible string and an optional enable-gpios
> property for the PCM1773 power-down input. The format-gpios property
> selects the hardware audio format.
> 
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
> ---
> 
> Notes:
>     Changes against V1:
>     - The standalone PCM1773 binding from V1 was replaced by an
>       extension of the existing PCM1754 binding. Address Krzysztof
>       Kozlowski's request to use current bindings and validate the
>       schema, as well as the DT validation failures reported by
>       Rob Herring's bot.
>     - Add the rationale for the compatible and optional enable GPIO to
>       the commit message.
>     - Commit-message review assisted by ChatGPT.
> 
>  .../devicetree/bindings/sound/ti,pcm1754.yaml          | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

