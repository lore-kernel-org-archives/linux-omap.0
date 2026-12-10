Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894041;
	b=4097xzMPHDpdtq3dLVHR+s+aVW9x8WMe1NngkFFhlTzSRd/CQU7QD8EbBOYaLJR9mhYz
	 pM0UWkEACwaWQdDiLSwDDfCKWZOgod0z33tnFrw1SyvoMvHCIwLBsrs9MfRmCnRCgevB3
	 9+AI4tStqKV7bfUylGoFz6CEmoK1vXnjUuoBm4BltGnx/zTReQKPCwI5kwqZXMpPxOo62
	 JeUMnSlbw/diPFI3oCiRRS5tWRX8thLjK4et3hEubquFdYC4SsZs2glW9rGSo+kREETYZ
	 cWF+Akb1cWLMUgOdxz5qNpuphEYIXYrJw+RGMwuUtk5I2LlCkv+BMdDrf8HabLfV34Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894041;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vC+a2jR81ocKvrXKGntXJ3seWwbhuEVUeUiKYh3FSQM=;
	b=kia1Jm1mNQx+O38IKjnoyUzYDznjwe4jWRQ8xa3T8WJRyhAOsUGeiE1ffSh3tGs4iAo+
	 ga6eTEJdpZxa++CkkM1dPIWQb4s9K68JyAizZ0Ar3239MG8OXZWvFwFmzsSRODThlwpoD
	 N6EBLLVWNEuayraJJvQaIA+2mw2J8YfqduSITt7yjqjFV0KTWLA0ci+xeDSrdplhpmbTW
	 skikppjf+pBgFoD8xr1W2kIzamICnUT4C4FYRqqU05+aB8Z1lRNCzddTZkCsHf7inM2bE
	 Q3PrO6ZKRy0Hd1RhUnIFoPChIvpMV6Dn3X5gYFB8n1BU9Clb+gVs6rz/kOz9u5cuIPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lo9kAxtL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F01606A6A3;
	Thu, 10 Dec 2026 09:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lo9kAxtL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E7BD1F0092B;
	Thu, 10 Dec 2026 09:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894041;
	bh=vC+a2jR81ocKvrXKGntXJ3seWwbhuEVUeUiKYh3FSQM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Lo9kAxtLdY/EwcEHmsmSHzfD6s+usuLkgQ22SJyH/disjcn1DxnEeBfDNmp/576qC
	 CcuZ7utG1XQ7MH5FSc46NriV5QtLQ9BHrDS1edswLo89grYWUt9R429hIkq70pjfqI
	 Hj7EtGzAbR2g6Wp4bAyU719qfRTxoeRSoo1PGQg5SFerPbSOwWXwj/d/DtH7q5MhCC
	 oPBStEspTXY7CJmIidinAeBvezCqacCgWeP3V10Urf37Hx7mViPTf2oIUE9qJ6O9DZ
	 oi5I0pq2O34fPIjlsBoGbOzyJyRX2A/rukf0RJv/XzAgFpwQEHAuK2mMu4h09EYNJN
	 /JdArYxlqCPuA==
Date: Thu, 10 Dec 2026 10:13:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, Mark Jackson <mpfj@newflow.co.uk>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org
Subject: Re: [PATCH v2 5/8] dt-bindings: arm: omap: document missing OMAP3,
 AM35, and OMAP5 boards
Message-ID: <20261210-healthy-tricky-loris-fdc2fc@quoll>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
 <20261210-ti-omap-dts-fix-v2-5-4b0904c4688b@gmail.com>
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
In-Reply-To: <20261210-ti-omap-dts-fix-v2-5-4b0904c4688b@gmail.com>

On Thu, Dec 10, 2026 at 02:45:12AM +0530, Bhargav Joshi wrote:
> +      - description: Incostartec board variants based on TI OMAP3630
> +        items:
> +          - enum:
> +              - incostartec,omap3-lilly-dbb056
> +          - const: incostartec,omap3-lilly-a83x
> +          - const: ti,omap3630
> +          - const: ti,omap3
> +
>        - description: TI AM35 SoC based platforms
>          items:
>            - enum:
> -              - compulab,omap3-sbc-t3517 # CompuLab SBC-T3517 with CM-T3517

This should be separate change with its own explanation.

> +              - compulab,omap3-cm-t3517
>                - teejet,mt_ventoux
>                - ti,am3517-craneboard     # TI AM3517 CraneBoard (TMDSEVM3517)
>                - ti,am3517-evm            # TI AM3517 EVM (AM3517/05 TMDSEVM3517)
>            - const: ti,am3517
>            - const: ti,omap3
>  
> +      - description: Compulab board variants based on TI AM35
> +        items:
> +          - enum:
> +              - compulab,omap3-sbc-t3517
> +          - const: compulab,omap3-cm-t3517

Best regards,
Krzysztof

