Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893354;
	b=WayeKwJeJYEm3G1yYrQVvBogQnQniAFMpXKeA9L1G3gD+uEG6NZR/MbbqGILu80sPcpU
	 p7x2LsZFnbq6zqtSyzHXRRsDoHCeG/P6CDef/2fXrG4EXNOzhZ9YZywwoGuX9NUZGlKXj
	 +uAb9YBJ/D3FACtURevH+M9gpORQ52TyLGvB92GMXEjoboVCd3+yI8voaH9EgsP44QI61
	 1ajsUV7tAsIksS7ga2xT8HPTkhY3IjTFeYEaUpJS6w1No9gZAey5v/9xkek/56tMJcMqN
	 AiDIZXgOh8SIoLE6NSnKZVwGkzUi+VXHa7MPZg3EbJTw5lO9B+UAsSpn3gRiwZB7QZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893354;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hHUHiKDTiGyBQavEBul7IP4L5dsKTui9SB6bW8Oqm9k=;
	b=APBX6sbF8b38F6qt5tgECsJZ1ruJfiW7ZWo9fTx7X43D0gMt8O6UpY0haUr2gsECBvvG
	 fFlB3l+kQ/a/ve+Wnflhas7y4tD2D59PYPeAB89ASFI7hkXs9LDc8sWpKO8EUKR6EtnzT
	 tAdje7eibCumFGYJ0+PLm75hmEeqAyn24uCUaZb6mW4MX1VFebwPr9iRfKgaM8l8pwqT0
	 WahrbOPvEYPpw+Hn+g8t2QPwqqyhuzia5HUCFpFB3+BFa0Pzb9616gRFhjQZlejJ8kl2g
	 LRrKyxoLrQlR15nq10tvnwdOWWbRMYOPWAOGNDwR/cRB+2R7z+uMhbuDap7p2cH1WnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVDlJOVz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C55606A680;
	Thu, 10 Dec 2026 09:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iVDlJOVz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 699AC1F00A1A;
	Thu, 10 Dec 2026 09:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893354;
	bh=hHUHiKDTiGyBQavEBul7IP4L5dsKTui9SB6bW8Oqm9k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iVDlJOVzn4vZS7B3EmbxFs9PSsxRt5wf/jW+AuLawJ1n8IUmowwBtUSy8yo78fHgt
	 aBieZaznr22xC2IuP43PEpANdEn8WdHd4OMl25uKDYtsmuU8rBj78rfi13muoNPxaY
	 RTvMfMYjF1WFFmR8zeTlPZMJj7J3hSIhGYASaizr3bq6YQbdHvPyRuc/92voPN7Tvs
	 eH4Lp4ivEc8YdFkGdAQ0VM0D4IPkOwMfC61dvGjjJQ7ogO9YsfMXwvCg4gqqv1s6tg
	 1FMKPojL2TWyctHpg2QyL9Vh6bHc0jPZwG5hHQ0Aa1/3ydV7OzA8EkoLhAl2TpACbD
	 DaF/t4oyHO+3Q==
Date: Thu, 10 Dec 2026 10:02:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, Mark Jackson <mpfj@newflow.co.uk>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org
Subject: Re: [PATCH v2 1/8] dt-bindings: vendor-prefixes: add eets and newflow
Message-ID: <20261210-favorite-liberal-scallop-77c52c@quoll>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
 <20261210-ti-omap-dts-fix-v2-1-4b0904c4688b@gmail.com>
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
In-Reply-To: <20261210-ti-omap-dts-fix-v2-1-4b0904c4688b@gmail.com>

On Thu, Dec 10, 2026 at 02:45:08AM +0530, Bhargav Joshi wrote:
> Add vendor prefixes for EETS GmbH ("eets") and Newflow Ltd ("newflow").
> Both vendors have boards in tree but neither has a board specific
> compatible only a SoC fallback. These prefixes are needed to document
> the compatibles for the in-tree AM335x PDU001 and AM335x NanoBone
> boards.
> 
> Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 4 ++++
>  1 file changed, 4 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

