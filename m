Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532625;
	b=edHThZ2HwnZvPaRmqGBTvWagLkE97s+2UnUySBjApdib1zCSE8I2SwjjrYPSwtnueaCJ
	 kboqLg24MR1Gg3JSE1vmMeqYzfzn7Bz6VG7EN6lf984j5Nu77L3+ZQD6oYLhkTqIfr1t+
	 UPK+d0cvHtmyv8a8aa5mRGKFZqjKudClsyK/X8Df7x70F2ERudN/R+rU4HGYQ1LnUb2fe
	 /+V8dVXrYHrYtwqDyuKGYAZMWl+T4QWlMgEi3LPyYnDV7lnKyabI48cmcPmN2kceJAmUB
	 EfZatY9mqi5iW6rEWYxlSgbF4ODVKS0wwEqbiBLko+sWrqUy+BT23LQ8Ds2c3s4+YXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532625;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WIh+/1kHyeQJyldKb7exLg855H0i1jojyylg3lol0Xc=;
	b=wAWoGN9YubEUzvhbqJaTBVcZtUtCO4qwgwdT7zt+WQoZyntTstu05LDWv+NLIlpofHGs
	 ucvZt4RoYJY733TK070UxKL8+1tX1NuvAGWVsKKGFlW786m3MazlUfTKxLhtUgVFaH7P3
	 uPnyjvp+5z/kS7bzB+3hBP0CK774cBLIVkVfSfrHZJJDUJBueWOEOTRH1XYrHFdtZlpHA
	 rd7Vpkjsv5KFZkIEhNwbEE0A1IL+wcwFaIKJ+RBKMiTcFrUiROFgilzk2KxP6E0JfPgVv
	 u1vPiAy5QZT+hpLuTFwQ/xNnDKTqCeo/FNkXl51p//POux7fkzbaUv/hLxnNQLuzkgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTkQnREX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7CE606A31F;
	Tue, 29 Dec 2026 08:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTkQnREX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B39431F000D9;
	Tue, 29 Dec 2026 08:23:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798532624;
	bh=WIh+/1kHyeQJyldKb7exLg855H0i1jojyylg3lol0Xc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QTkQnREXqfGT7kAYH8dQoZKq4L1yMDy31du7KFqlRhHzgZSS8gWQ+NMklKNBqrZ/g
	 GNxQ7xQFXhUah6RPmy2m/kaADfjO0pgp7mnvEy0HAuCqQgcei5ZOhHhys+DrepGaJ7
	 odrApFpneljHn90XkY1EuoYzyO7CXA6c+HZO/mM+F4wVTPTsGo7bXx8XvvCESI+ivc
	 qTcA5foiINXVI23QzAaE7EPtyt30/bTHfzzSMMuyg1XP/M5kFIzHh2DcFamQj6e3PQ
	 snPxEbvaFOO80q6660dsMEXIm2xLBBaiHXS5hkON5EAi7qE5kDvkHj9wSIQVspU808
	 /1uHNpOW04E/A==
Date: Tue, 29 Dec 2026 09:23:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, hns@goldelico.com, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 01/11] dt-bindings: display: panel: Add panel for
 Epson Moverio BT-200
Message-ID: <20261229-hairy-blue-seagull-af8556@quoll>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>

On Mon, Dec 28, 2026 at 12:09:54PM +0100, Andreas Kemnade wrote:
> The Epson Moverio BT200 has two DPI panels with SPI control
> input in its glasses. The chip is unknown and not feasible to
> non-destructively find out more, so just add a more generic
> compatible.
> 
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> ---
>  .../bindings/display/panel/epson,panel-bt200.yaml  | 52 ++++++++++++++++++++++
>  1 file changed, 52 insertions(+)
> 

Feedback from Sashiko looks reasonable and I do not see it being
responded to. Dropping from DT Patchwork.

Best regards,
Krzysztof

