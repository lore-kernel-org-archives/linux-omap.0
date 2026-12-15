Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337395;
	b=SzNu2VhLfIt0MVV4uLXazamut0ZOTXjiNumXT5+q38RipHV6gaLYxurjWwdfqAPbpHpI
	 kufNoL+QWZ7XPdE8WbYuaqIwWw4fzGFil3kWFAY74IHRNIxUwCVaVzShwvc7HavUH6/50
	 mx1SbX9KEgDCf9+wxwxhrhC8VEz2Ipn+i0DMXgQTH40CNKbkQsWl+eAhqK/UnpnlaVM/U
	 /dKPM9kRiAytXR68fHdA/EJpNS0cgqK82E33XDhOGGS0hN5dxwOb/oXl9t00SU/S7pzc7
	 5i7VZwboJhez/8mSiP2R2ce5bx+Q6uAa+1CfgayWMjaRoN7LL38UFY+DTFBZEJkf3Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337395;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=92Yqu+2TlFpcQz6kGa6y1WywHeWIPK0NmcrEn9FvxEA=;
	b=dmuAj6gneIXeaxc2GBS6Byz9e4p043KdoaP30hZLx7/GK0DtN8NKT+vhPgY5ayc/dgRH
	 yVoQs35ic+aichGPS9bzj6X8stpvxfOq2eQj+liT5EkaQUjd8NZfyPg7KafgJ/p/cK4xI
	 9Em5ic0fcJ3rCDi6k6WasrR82gteQGX7wfKakbXfg2ZHuI0N2WQYv4Gu/m1kEd93BPpby
	 lmM/UC3ykD/jLEwA5cpNX+RDMdwtDUCW2WfKhxZyfPCLPlx0TX897xwwnnW9HAepvUq4y
	 FxP/VxF8lHxIsCieg2nRaXR9ulPYsZT+zfR5Mvzhfdixj49zlysBBDRffQ4hWdrqKyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+uaZcBT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012CA606A31D;
	Tue, 15 Dec 2026 12:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+uaZcBT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61A241F00936;
	Tue, 15 Dec 2026 12:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337394;
	bh=92Yqu+2TlFpcQz6kGa6y1WywHeWIPK0NmcrEn9FvxEA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y+uaZcBTdbnWviUEKX2rV9DndkNSmUzRZLHE1V8paQofW2IuAQoFX9dDkD98SJcLo
	 H/XukJaDw4Z4vFbURhc2djGSzUtaXYN0Tjo2pBfd9PXor4yZ2V6ANMQE5587ILDAwy
	 DprSzCEub71XJi6YzhWiQR3i7teVcYJUId+l6MTmeg/MHuhBTpauGSa5QRIFOBTcIK
	 VHhX9BccAA0DkwcuWUqBn5bGOGtTlUUDALHd/N0hndlf3izMv2laIRWGeoCd+jBLaq
	 xoi96YhJ5rN7k0/bhE+tC1dLKiGDa6HLrCOUvv95d3fipfULHAxjHFR59o4uDpRpY4
	 rvrHu5EedfUEA==
Date: Tue, 15 Dec 2026 12:23:08 +0000
From: Lee Jones <lee@kernel.org>
To: Chrispine Tinega <dev@chrispinetinega.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
	Jerome Neanne <jerome.neanne@baylibre.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-omap@vger.kernel.org, mfd@lists.linux.dev,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 2/3] regulator: dt-bindings: ti,tps65219: Add
 ti,no-warm-shutdown
Message-ID: <20261215122308.GZ4353@kernel.org>
References: <20261202172935.1641341-1-dev@chrispinetinega.com>
 <20261202172935.1641341-3-dev@chrispinetinega.com>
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
In-Reply-To: <20261202172935.1641341-3-dev@chrispinetinega.com>

Mark,

Can I just take this with no PR?

If not, may I suggest that you take it in via your tree?

No PR required on my end if you just apply it.

> The TPS65219 has four die temperature sensors, each with a warm and a
> hot threshold. A sensor whose warm warning is not masked makes the PMIC
> sequence all its outputs down at the warm threshold, 110 to 130 C.
> Masked, the warning is only reported, and the PMIC powers off at the hot
> threshold, 130 to 150 C. Whether a board can run past the warm threshold
> depends on its thermal design, so the board's devicetree has to say so.
> 
> Add ti,no-warm-shutdown for that. It is allowed on the TPS65219 only:
> the masks are not described here for the TPS65214 and TPS65215.
> 
> Signed-off-by: Chrispine Tinega <dev@chrispinetinega.com>
> Reviewed-by: Mark Brown <broonie@kernel.org>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
> Changes in v3:
> - Drop unnecessary '|' on description. (Krzysztof)
> - Add Krzysztof's Reviewed-by.
> 
> Changes in v2:
> - Drop the sentence saying the operating system decides how to react.
> - Add Mark's Reviewed-by.
> 
>  .../devicetree/bindings/regulator/ti,tps65219.yaml     | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/regulator/ti,tps65219.yaml b/Documentation/devicetree/bindings/regulator/ti,tps65219.yaml
> index 7c64e588a8b5..124b2e0f1490 100644
> --- a/Documentation/devicetree/bindings/regulator/ti,tps65219.yaml
> +++ b/Documentation/devicetree/bindings/regulator/ti,tps65219.yaml
> @@ -62,6 +62,15 @@ properties:
>        where the board has a button wired to the pin and triggers
>        an interrupt on pressing it.
>  
> +  ti,no-warm-shutdown:
> +    type: boolean
> +    description:
> +      Keep the PMIC running when one of its die temperature sensors passes
> +      its warm threshold. By default, a sensor whose warm warning is not
> +      masked makes the PMIC sequence all its outputs down at that
> +      threshold. With this property the warning is only reported, and the
> +      PMIC powers off at its hot threshold instead.
> +
>    regulators:
>      type: object
>      description: |
> @@ -111,6 +120,7 @@ allOf:
>                - ti,tps65215
>      then:
>        properties:
> +        ti,no-warm-shutdown: false
>          regulators:
>            patternProperties:
>              "^ldo[3-4]$": false
> -- 
> 2.53.0
> 

-- 
Lee Jones
