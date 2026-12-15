Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312908;
	b=glmi03csstIOAvaonRp5IyxIMRHza0UOsUkKOZ+ootBAWbkb4Aj6pB2SeB37U30b4mfi
	 8N3NFQaL9D0xIioNJFMw3R31vZtpsX7O3DFJmLjnHl8Gc0cKml0c0mzyhnSavk/JqH9qq
	 /q0cwIbw7O6MRI9Nrc7/7IfndR+ATvavq9iS3400JoDFxJMQriopBw5KYbgRT6tPLFArv
	 S/lWClK/h4kPs6ANr0u/JFU+RbLv370HGpCFWdDhZfkGOsQsyGFFqp9qvhW365c0l5hrF
	 x3nEsYICXGHid4ktajJgJbqEe5hFcn2QyyMrTEs9lZc9m8Q5KaEqrk88o1S9F4XRxuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312908;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U0kbDQ2DfavA66iV73QjOgDFGwNZG5NpMnDT4wr6lP0=;
	b=euVP9Bgr2CLDcWla2gk4oHZ2V7xhai41wBoxhLh7tvtQMAOfBxJJragu/NzwvAK++2XA
	 Gj0GODrj7bFzBh0FJg5BLJFFXpeQ7kWNxi/G/mCHFFLhhHM5O1pZXENyRSSbrfV7jFakA
	 MJgnaBS2chBDRRyu2juTykz5C31E6voRfaB3dRZs2glbv3WATX8nJILoQzhKW8TzTU77z
	 ox5S4EpZos7cpETOr2wgDLQVtsx8CfMcckb1pRuR8uj8Sx/z6JtPD50YVjylWopQn9E99
	 l/WU21kYvuWnHoaF1X4ClnIhFiQG/MswRMWd603CeT9dzWddzl+VGVTEat+rwu4UMSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2y+TeaU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC009606A31D;
	Tue, 15 Dec 2026 05:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2y+TeaU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5E6D1F00936;
	Tue, 15 Dec 2026 05:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312907;
	bh=U0kbDQ2DfavA66iV73QjOgDFGwNZG5NpMnDT4wr6lP0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M2y+TeaUnG6EU5d9dT2kHL1PXgi8NbmYbfsE2CwZge7VuX11Ck1Ihw8knirb7Ut/Z
	 iNCDJT38DrxWq4bwT+9t5JorzQz5xw2BioXjgX+umQuEHN4ZBAhFXGD6V/Mua3UpF3
	 7CUchDiPF21eHNH/fvGkVeRNhcui37Afnr60039T2HWFtPHP3FA42KAM5NzCQNEWlT
	 G6d3lY4WAlFHvUtM3mhaDnjK7ICU6ejI1PxspLl0NOJGfSaOkl4FWcy/G2LnbZ9oQk
	 rKHMQ61jWVzO3v3SKrfnA9VX1dFX71sUfAxd/UnokjYVXAVDMhCT7fG2ywKyiym8cl
	 gK4bomWvXSdNg==
Date: Tue, 15 Dec 2026 06:35:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: Tony Lindgren <tony@atomide.com>, Conor Dooley <conor+dt@kernel.org>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, Mark Jackson <mpfj@newflow.co.uk>, 
	Andreas Kemnade <andreas@kemnade.info>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-omap@vger.kernel.org, Kevin Hilman <khilman@baylibre.com>
Subject: Re: [PATCH v3 6/9] dt-bindings: arm: omap: fix CompuLab SBC-T3517
 compatible
Message-ID: <20261215-victorious-super-pelican-a1cdef@quoll>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
 <20261214-ti-omap-dts-fix-v3-6-9d26a909f619@gmail.com>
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
In-Reply-To: <20261214-ti-omap-dts-fix-v3-6-9d26a909f619@gmail.com>


On Mon, 14 Dec 2026 00:45:47 +0530, Bhargav Joshi wrote:
> omap.yaml lists "compulab,omap3-sbc-t3517" as a plain AM35 board, but
> omap3-sbc-t3517.dts uses "compulab,omap3-sbc-t3517",
> "compulab,omap3-cm-t3517", "ti,am3517", "ti,omap3", so dtbs_check
> fails on it.
> 
> Drop it from the AM35 list and give it its own entry with the CM-T3517
> fallback, like the existing SBC-T335 entry.
> 
> Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/ti/omap.yaml | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




