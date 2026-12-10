Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893512;
	b=UYIdGrA1uiPu6nK/rNFqLxHjIk2E40r5+dDj1aX8qh9VFlHVSCUvnIYm6CCqyv1bKUXh
	 kbMovZ6Z8+MZwlx3YNPMZmprVH2pZUy30wRsLYP1DSpbuS8SBPQ5s9h0ROFjsMSojaj8p
	 OxgOt3aE1lQQc41KWsGUiyNjebTeE8AfsV5srlf38A/46abM/Ur3fdlF0LTIMrH0zgyK9
	 sERBE9+V8C4L3sZXC5BzwcLnTj95LNYCHbdW+FKO0TROjZaIbQDa4L3d+7rUE0OxHB4rW
	 WET1vp4mRTng7buPG/KnX11JYquJ+QzXdkiybs5TPSKxqSZfVwo5G2elxAtepa1XZ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893512;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yzrYeNPhZOnk9tq3bmdUq7WTB62pnuWAaWQCkr8bPrc=;
	b=foAnnFD/+TCtKzf96zdR2T1lw7MH8CNYgK1GYBFGEwnzJ814Lm90weMS4HcqvoHwB3u0
	 LwWXHe/E88q8PNu2vS4gvaJQofl/vmcFpKHwI7Na1lfL2G1HcZfxAf0Dos7XLbzde37bY
	 8xcrUo59KqbL+12/9QrwbBhHH2Zat300sdPP/LGkTtoFsuqU8OdU36bPL5tyB1zh8Znlx
	 +fnLzzOcXXrCNNzl7XRZJslVmkmtGHz28AI40/STICfs9+K2vj26dsyKpu5/s/sTE9juV
	 ZBpgZL4QdacZ+oe4TgEKJama71EZA//cK1qZ5mQkcGiJKhcn7tz8cZylaPlxcZ+vKbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7PRRBJa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9AE606A33C;
	Thu, 10 Dec 2026 09:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7PRRBJa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A91F1F00A06;
	Thu, 10 Dec 2026 09:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893512;
	bh=yzrYeNPhZOnk9tq3bmdUq7WTB62pnuWAaWQCkr8bPrc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y7PRRBJaWZ+EXc8xjFclf8KKXrL6LkL7h/b4n07vzVcaosR9qdEMrD+ofMNTLdJ/y
	 Sqwo7eE4rFIqLtxMBAxUrogUElx/DijTFNMxdD8JaYaqPvH9JxPoyPPclI+qS3f10v
	 rwop+zmJW6P01t6S9BcEy2qW3t8zIcyKrwcU3A3N+XeIITMpYDIeCHyaOzAZJdO1Q8
	 3lSyz3S+YlISWBo0wo2q80p5vaK4bPyP+k2sXIyS6qSt8ov/81IvQqLvaV3dvO/SMl
	 yPQHuF9qH9GrXOjB4p158RJ0vYqaaa5lJczqCGIcOioKzxyZGVLe5V5uW2Sh2piyZ7
	 bJsDzy1P4TZmQ==
Date: Thu, 10 Dec 2026 10:05:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, Mark Jackson <mpfj@newflow.co.uk>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org
Subject: Re: [PATCH v2 3/8] dt-bindings: arm: omap: document missing AM33xx
 boards and SoMs
Message-ID: <20261210-positive-cyan-macaque-ae9f0e@quoll>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
 <20261210-ti-omap-dts-fix-v2-3-4b0904c4688b@gmail.com>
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
In-Reply-To: <20261210-ti-omap-dts-fix-v2-3-4b0904c4688b@gmail.com>

On Thu, Dec 10, 2026 at 02:45:10AM +0530, Bhargav Joshi wrote:
> Several AM33xx devicetrees trigger dtbs_check warnings because their
> compatibles are missing from omap.yaml.
> 
> Document the missing AM33xx compatibles (Bosch Guardian, Gumstix Pepper,
> Moxa UC-2101, TCL SL50, BeagleBone Blue, AM335x EVM-SK, and VScom
> OnRISC), and for boards based on the MYiR MYC-AM335X and Grinn ChiliSOM
> modules.
> 
> Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/ti/omap.yaml | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

