Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893410;
	b=W93qU+r/9X8DRAOIQX351ztAFvSXjkX92uToPKfmSGdQNz6RJyryj4uEcTF1XVOEVdL4
	 gN/NBJF5Awi2bPm1ypCgjeyxn2T6B6peooI10QFKRduIYP0df9S1ADncgDzbM+oCcE5Si
	 JxGLl2VAhYfWThZsIrQ6oB2xaf5rJ9H/HnL3oNT4ITW+6wO4Byv2ZimBvnCRmayf5Fywp
	 CQ8gTbnkUUgHRh+MQ2ZgMVZXZSM6nyKhQkBsN4rI3yzZwjgQ7P3InTfshO5AIQ2amPp5K
	 wkEOyaAMdX7b58Rn1Xr8CtB74hYclaKjm13JJJVybbGGaA1XTQqoIYvd+JJzxcXkVGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893410;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xO0aK7XLgKvdnELwuc8pCGdL+TvP3Eiwtnhuil16DQQ=;
	b=njAvGhTNMUbzMOXHeNa+3UJ90QXe38F8rUAz9vSn57W2x+TV4hNinmAD+ZreVcwrBYeE
	 jT3xOhPHQAYWi/AdbI5xSNSqboOnhPLGVpqeTjI+E2gj9+AXVofkYQMLMGSU8ltlRE5/P
	 2Sr87me04wiLuQno78iNbk2HWJU29MHbPOvw6q5eizmyKvKLiF4BCKLtW0IItaszNZBKk
	 qgYJ6ZzFpUnWUOg3mPlDkabSTRXWUfpGgY02W53Lj1poOk2pZJrVxr77us8TcZ+It8Ao8
	 VaKgo3u8OeBNCfSBoXGsYFRKH4R9fUG+McYifppXxLKcZgdarWwg9c3eTzZUrocGsjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChywECJd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC1C606A31A;
	Thu, 10 Dec 2026 09:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChywECJd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3F3F1F0092B;
	Thu, 10 Dec 2026 09:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893409;
	bh=xO0aK7XLgKvdnELwuc8pCGdL+TvP3Eiwtnhuil16DQQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ChywECJdK+4yNgcQL+6izWmRYF53zFtD4v1rZosde1gS8UP3i+B5Foeu5jB7swAcK
	 uyWssU7PeHw9+OutIW5DTwfKykhK1iw/TPgohzeEzReoefWpuqH3nxh79njH6Tazym
	 UPO4EDcY0ca5X7QmPHMYZgy046z9lQaPOzIzlCJ4LPH7DQsSwlIYr6DXY8RTgT3vOe
	 /k5PomGcYlM+eVXxALmKU1gXu+iyvxcMdydioPIPpV1aHObz8sLp7Va0cTs8FXwpz+
	 92t8ADgWMzcy+RRoMaQ4M7BnedFZjsz3WHcykDN2wtkV9kCyGfaXe/GzB3CwjnWgGG
	 /HKr3cBgfIoTQ==
Date: Thu, 10 Dec 2026 10:03:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, Mark Jackson <mpfj@newflow.co.uk>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org
Subject: Re: [PATCH v2 2/8] dt-bindings: arm: ti: omap: add EETS PDU001 and
 Newflow NanoBone
Message-ID: <20261210-victorious-hyrax-from-wonderland-c610cd@quoll>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
 <20261210-ti-omap-dts-fix-v2-2-4b0904c4688b@gmail.com>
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
In-Reply-To: <20261210-ti-omap-dts-fix-v2-2-4b0904c4688b@gmail.com>

On Thu, Dec 10, 2026 at 02:45:09AM +0530, Bhargav Joshi wrote:
> am335x-pdu001.dts and am335x-nano.dts are in tree, but their root
> compatible only lists the SoC compatible "ti,am33xx", so it does not
> identify the board. Document "eets,pdu001" and
> "newflow,am335x-nanobone".

So basically you "Document compatibles for existing boards foo and bar,
which lacked the front compatible so far."

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

