Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312861;
	b=ZyBpCVSDSKUJcfNc5i/9DgIQo4GqieFOgu09wytsS7CbphECvEsB+AQvUbt45N4WYj32
	 RBVwGBFQay8vJqVd3prFlql1K/RjBI58u8rRK/rPpgPDfrEtA/RUTQHeu7pOrSVjoOxPX
	 ufW+u3O4KWoIKAkLRXelQONfkbZ6ZvuS0zbBOKfr1g2geh2ou6Iu2mBULV+26xKqZNHQY
	 dLiEYKx9mNRm5ThBbMCLWCFHNi8NGW9GZdl12Zg8FY+G6sAwxEjS0F2WuKPS8ApYiqv7O
	 jTFI9OjDll/kAbx+9YUTvNKuGL95wY3CA0mOM6fEvAT+qvAlZTVRYojKlh6gcFARIng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312861;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MELeGSXpfLylp9KrVaOSnTovf0O21zgKsZKDAB7tUEw=;
	b=h67BrT7gX8SmE+mAPd48R2PCl7yV1qZbabrrdqREhsu7wcW9i4hZsZFwJxvn3yLyC/Ff
	 j/DsYXg0Fkcr2rdE7RdtYmT504ai4Ygh5+9NRybchRNoyywN9RPI07hyolR6xoT2lEqIb
	 jr1gedMoy4t01G0bQ7JXusG0+LTYzeUh8g5FWlru635ZEwji9i77dpnH6DGzhy2e3T0O+
	 BOe6tLc4vsHhkIUNQ4qXqyT5PzEinK8z3uQLxTKBnYyI8KNZ3qc45f6NSfEex6zwpoR9l
	 5TXPfRyG7roCfVLEVcUzAXUxfb59gW8axWzn0q+OIm/YbjglrwJzoU49rmd0n+31d6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxqV0hmV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D6D606A31D;
	Tue, 15 Dec 2026 05:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxqV0hmV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433C11F00936;
	Tue, 15 Dec 2026 05:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312861;
	bh=MELeGSXpfLylp9KrVaOSnTovf0O21zgKsZKDAB7tUEw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TxqV0hmVsYwx8+jolcjSOX028aD5s626r9+SUpCq/TUxWyky+RIc45wADmCeGCAym
	 SBjlwUbsB5rtZPA/aMKfq46u/OnYJZgrfBM5B0HxeQBZR6eiyVmBluwnLu1HAiY7SD
	 ZHG0uMyJLu40ENOfeA/AFtG4BIkP3Zx+zTwt5lktmJFjH9GUFE9YczjHVoEZ4Zh8qc
	 LU/AmSyJzRVUWZRQfpvgOF+ElTy0yRDX0n4etgJUuvskNRnwk/Mg46cV8AV6Ly0vyU
	 9oYFKaCohzdqeV6UEoHiF2AcGJA0UE57iT8M4/mRMuIJIwionLvOMgAHPhG8/lRM4V
	 E6GQfX1RIXwRA==
Date: Tue, 15 Dec 2026 06:34:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Mark Jackson <mpfj@newflow.co.uk>, 
	Andreas Kemnade <andreas@kemnade.info>, Tony Lindgren <tony@atomide.com>, devicetree@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v3 5/9] dt-bindings: arm: omap: document missing OMAP3,
 AM35, and OMAP5 boards
Message-ID: <20261215-foamy-tuscan-ferret-f8f1be@quoll>
References: <20261214-ti-omap-dts-fix-v3-0-9d26a909f619@gmail.com>
 <20261214-ti-omap-dts-fix-v3-5-9d26a909f619@gmail.com>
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
In-Reply-To: <20261214-ti-omap-dts-fix-v3-5-9d26a909f619@gmail.com>


On Mon, 14 Dec 2026 00:45:46 +0530, Bhargav Joshi wrote:
> Several in-tree OMAP3, AM3517, and OMAP5 devicetrees fail dtbs_check
> root node validation because their compatible tuples are missing or
> incomplete in omap.yaml.
> - Add missing "ti,omap3" const to the Gumstix Overo block.
> - Document the IGEP OMAP3630 boards.
> - Document CompuLab (SBC-T3530, SBC-T3730, CM-T3517, SBC-T54),
>   TechNexion TAO3530 and Incostartec LILLY-A83X based platforms.
> 
> Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/ti/omap.yaml | 47 ++++++++++++++++++++++
>  1 file changed, 47 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




