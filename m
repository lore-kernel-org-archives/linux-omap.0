Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927133;
	b=LHJPIBce+fmkkA5YTq+G/mRClfpGYG0TKCo2GPxzgJ74uZQ3noFUPmT4IAVjHuyFMsuv
	 ivNw69hNPZeDDepjAcJM8rq4QH3zwbaSjXegJErAWbNL7YYbdFTxcwX1qAAegWd6k3LbT
	 6PMKlJ5puU58y7wDrqaGJDcgveNNUrbx2SR8V3A8a8gYwjNAhEOXP0ASsTTQsRn8Hdt8+
	 l/3wi5riobxQnxdZFfM6vFuS18FQiZXXKQEr7bX5Lfjeyc5xtti+13n77zD4DENTGvxFd
	 nSpMxsQaUswntp2/A0y3FuKJevtfukyl5lCkrBz/H/bL2grkt9ermyPlCeabMQFesSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927133;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cdvgxAZhv3SiA03+KirwcM5jOvkoFuXmD7bpnuDBj3Y=;
	b=k75z07T6Mc7HDAcmrRfL/v7V6oVyFeWq33Xbt3vhTvLq1mrEloyMBlGOMi0/66zUgK2V
	 YIZHeJqApu2p0L7SU+8c7zmGiwI1GHVvpnaYtbxkLuGI2nE9lLF+U0c9+CLpLslHapGSF
	 S7Jdy+XUQCS3jF+XvCOwxyQIMmXLGsepMrAyyFTRSxgrES3MpYbgncCZJNV9HRkuzOLez
	 hB1BrZHn/Uvo/DcVipLf6HprSUlQ1CNClQ5h8T/mGov3KeKCN0xei9PYuyAAhE+3plyHG
	 /fm5gY6j/WZgYxvOi9g5beUIyJ80su2v1wpUs88HqwUYXoZrKmK1clTf/jGk2CXHxgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bs+8Dd2Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C241606A31D;
	Thu, 10 Dec 2026 18:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bs+8Dd2Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ADCF1F00A04;
	Thu, 10 Dec 2026 18:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927133;
	bh=cdvgxAZhv3SiA03+KirwcM5jOvkoFuXmD7bpnuDBj3Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bs+8Dd2Zxxgp8JmCBT3D7j+cWk57Vm1vtROHfHmB0JAKoAVAIJQWvjLxofii8Nos0
	 L7SlaVJbBHtTIjR//CswTZkAKaA4QfCe1u3Ru8nE2Wo4/B2kLiqUrsB22qwPczOAFL
	 afNNengHaako+P5USv33Gex3z61zEA+rRS5ufT6B+QduZv3b7H+FJ1NBYpjYeow9l1
	 WlIkfuUWAI/yYzOTbg2NHaw0f4y81i5Ls8TUUIC3x2pQB0EbBt51+Db8vnlQG6Muux
	 jFsOoMGg1HlxUc2HFmp+oklOT2JSK1SzARbGtsKqLkh0cAWaxsIwzX6XL0sMYqy4HQ
	 sxTRkm7nSmQzg==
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
Subject: Re: [PATCH v2 0/9] regulator: Fix locking, OOB read, lifetime, and
 global state bugs (batch 2)
From: Mark Brown <broonie@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Alexey Charkov <alchark@flipper.net>, 
 Andreas Kemnade <andreas@kemnade.info>, 
 Corentin Labbe <clabbe@baylibre.com>, 
 Douglas Anderson <dianders@chromium.org>, 
 Eduardo Candelaria <jedu@slimlogic.co.uk>, 
 Esteban Blanc <eblanc@baylibre.com>, Graeme Gregory <gg@slimlogic.co.uk>, 
 Gyungoh Yoo <jack.yoo@maxim-ic.com>, Jerome Neanne <jneanne@baylibre.com>, 
 Jin Park <jinyoungp@nvidia.com>, Kevin Hilman <khilman@baylibre.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 linux-omap@vger.kernel.org, Mal Nadar <m.nirmaladevi@ltts.com>, 
 Mark Brown <broonie@kernel.org>, 
 Markus Schneider-Pargmann <msp@baylibre.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, Rajendra Nayak <rnayak@ti.com>, 
 Roger Quadros <rogerq@kernel.org>, Samuel Ortiz <sameo@linux.intel.com>, 
 Stephen Warren <swarren@nvidia.com>, Tony Lindgren <tony@atomide.com>
In-Reply-To: <20261210145513.2606807-1-lee@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
Date: Thu, 10 Dec 2026 18:25:25 +0000
Message-Id: <179692712516.176092.5077743597174008568.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=863; i=broonie@kernel.org;
 h=from:subject:message-id; bh=X9k3TScUnr3UK+GImunO1TSPZGZInvaMUunEjfYKqLo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKl3k1jUdCW7VwjlfZ/u1C1yb8FbskRJQ9ZF2nEJ+aLT
 4iUyrvVUcrCIMbFICumyBKXxf2yvuT1Gr6DC9tg5rAygQxh4OIUgIn0TmBkeL9hZRp31ostGc5R
 Mjo1aavfb/636d6jjDenVvAcY9pVEsfIMCNykc5l59SkvUZTziUcirh9aFpblVKG0+tla+df4nj
 2iQUA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> These issues were reported by Sashiko.

> This series (batch 2) addresses nine Critical and High severity reports
> across regulator core, OF helpers, and regulator drivers, rebased onto
> linux-next.  The fixes cover event-forwarding teardown and deferred
> supply cleanup in regulator_register(), supply disable locking on
> enable failure, NULL device_node validation in
> of_regulator_bulk_get_all(), per-device state duplication in max8907
> and aat2870, tps65910 external sleep config OOB bounds, and tps6594
> external regulator IRQ handling and child platform device binding.

I am not seeing any benefit in throwing a pile of unrelated changes into
a series, it's not like these are similar fixes in different places or
anything.  It does nothing to help review and means everyone gets more
mail.

-- 
Mark Brown <broonie@kernel.org>
