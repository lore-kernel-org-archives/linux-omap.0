Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412240;
	b=1xbgPi3X/FaV/ed2hQE3lEXLNLs9tyIqzGY1cqWLn5h5oXBQHdrY8q/u+qnFKO2JRXbc
	 aWxTY1UJV+GOAtugLvsYkM59f52ijiaEJugl0b3zeZOZbxJx1fwbuDmhO4iyTWYaRwpZH
	 PddQpnb1PioPGFPa+45Znatq4uqZmHRWN2jYwV6nWXRVeYOhcy3qzkvrWjwQlBQ2BX+RG
	 tKwVhUNgamnF7mi3WqzmNc9snHnFDJJRFa0oQhj5mAQpymVLJ2qYd6Zko9EZtS94ao/zk
	 yPHSa7Y+QPpBUariAfNn98sdaO6gUOhGkABTcPfMuP0mDiT7DG54ZBH0R5XpRq5F/vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412240;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ni+VAT7uJb4ceKtIiyNQjYorid6uy/M3GiXk1HVsxsY=;
	b=P/NqEzBjwpMbngxjtvqe1egTT3qCblaovh7iSY86pc6+uSrmQTfFGpAsyf3127Uq8tNr
	 +P5icuhfHiuSLxSHHd8/7fpUYhd0haxnAh/shiHcORtoiDvqofbr1hmEgg45yNMJRPbjW
	 ksxaKN04i1ayGrjlBKMkNPg8NUC3qBn8fceCfWCBd4lTruzYBLLNWbZ2Do6df05gO4W7o
	 Cb4OHZcguuIhTX0dT1/ImdN71lJAQwDrPiuYf7xlmGZPl5yxGJNf5Y8bMuNv/ARBVzfMm
	 TwJK50J7Au5KVcUl95yPdfI3wc0+ZButRBMFR1UNavfgVHZmoYrwLPwJIvapLKn4+ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i4bL/5/V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A41606A31F;
	Wed, 16 Dec 2026 09:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4bL/5/V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18BB1F01562;
	Wed, 16 Dec 2026 09:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412240;
	bh=ni+VAT7uJb4ceKtIiyNQjYorid6uy/M3GiXk1HVsxsY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=i4bL/5/Vco0w/qaxzZQSL9gSSiv3diGCr0tcEivgwqfLUy1UgZdNK/RPBeoay62hf
	 QuJrQFIK7v3BBO5/Vlvhr/QTTKHyr1q1a60kxFoXppoK0/H3QR1snt3S1AVaFK0Hl5
	 qYcCUuD50wc0mAr8iiK9TU08uMSboi53woPpdqvPzmgRVB1PfagX5j8Zir2M/5lE6m
	 1FGE257VLvCSPeIvaEgXxKOwVglIAJj+h7d2M/JZXhkr5Oa9SlgrCbVabn8r/t2T/U
	 zgOoRiIye6hiRRDCSZUOZmZY+ys4RZg9xdf6FHaaTpRxuG9JMurPCCuGZOQcvIa6VM
	 4TtHbgaADB/6w==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Chrispine Tinega <dev@chrispinetinega.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Jerome Neanne <jerome.neanne@baylibre.com>, 
 Markus Schneider-Pargmann <msp@baylibre.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-omap@vger.kernel.org, mfd@lists.linux.dev
In-Reply-To: <20261202172935.1641341-1-dev@chrispinetinega.com>
References: <20261202172935.1641341-1-dev@chrispinetinega.com>
Subject: Re: [PATCH v3 0/3] mfd: tps65219: Let a board run past the warm
 threshold
Message-Id: <179741223509.26170.13572987733379177074.b4-ty@b4>
Date: Wed, 16 Dec 2026 09:10:35 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Wed, 02 Dec 2026 20:29:32 +0300, Chrispine Tinega wrote:
> The TPS65219 has four die temperature sensors, each with a warm and a
> hot threshold. With a sensor's warm warning unmasked, the PMIC sequences
> all its outputs down at the warm threshold, 110 to 130 C. With all four
> masked, it only reports the warning and powers off at the hot threshold,
> 130 to 150 C. The masks come from NVM, so a board that wants the second
> behaviour has to set them on every boot.
> 
> [...]

Applied, thanks!

[1/3] mfd: tps65219: Correct the MASK_EFFECT field of MASK_CONFIG
      https://git.kernel.org/lee/mfd/c/18a596c2836b
[2/3] regulator: dt-bindings: ti,tps65219: Add ti,no-warm-shutdown
      https://git.kernel.org/lee/mfd/c/8b817562fe08
[3/3] mfd: tps65219: Keep running past the warm threshold when asked
      https://git.kernel.org/lee/mfd/c/c0cd946d91be

--
Lee Jones [李琼斯]

