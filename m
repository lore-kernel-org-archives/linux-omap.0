Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903471;
	b=Jq7qak7od3vjxmz1hvEjRK0vfe/iIkEghkuFkVgaJoTjW0+mD0YMB4dV7or4XrtKujQf
	 tDw9HhVU+SwmB96+Bw/4MjNQit+tnCty3JnQJPBRiaDhMXfzydJ8LparU0udR/w2Mfk+L
	 OTgRQXMXVyZDx1Gba5qMoFuPQ6eKsz1pkeBRZiTXKEF7weGxmtZ1xCEuVY7tigs/xo9dA
	 iEvGLpFGN/KH9rOKQqierAmJqF24ZIM6bXiqD2QIztCoit8u2w40UnraIHs/Spb13cPdR
	 loy0FEJScxpUswMmwGfXBFbPyEVmN0oKkbifP3WwNb5mVT/gE42aoVSMu5ySbomMcbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903471;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=6ogjIL/zSOnUT+X36Tf1wrVa/VbuwGk+a0nYi8UXTII=;
	b=Pn5ptQti9kQza2nnHXAYMzKbYshAgdADCiGpS9SjVT7hu9DhUtKD378KarEXRhwpKidP
	 x2sdazuKqqfydjzpuaeepvBTexE5WrJ2Ga7gkvSAHQ3a3APOnxVSUGQvxbuvntIS2lXgS
	 LVgTY83zLlNe4h9CtTp/Mxv3TJffyD8uhVN34G9g6tJvurOiIW7y6wVmplWRcGNpFUFZ3
	 nM/eXEwAPJ3gAYCKSMQRSzugas7IPpoMbz5VyhQLea6GVw9UAsrxKVli38PPobjgI5/lv
	 KLOwmnmhxLOFV91/pS2Qy0BSSn0ITQ8HM1zlHBEcrcs0cBZdf38app/U7CrOWTO2kLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7jfo3F5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63866606A31D;
	Thu, 10 Dec 2026 11:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7jfo3F5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090B11F00A06;
	Thu, 10 Dec 2026 11:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903471;
	bh=6ogjIL/zSOnUT+X36Tf1wrVa/VbuwGk+a0nYi8UXTII=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=G7jfo3F5dS9f/QB41KmOoiXHCiH8IXkBggRtq8Ut8qwWD13BQ1LApupz+xWirQmAk
	 dpDUjn49vEX6mpHn9gR9WgLeV83Qk7QBfb76fcSliM145JKavZdqetQF9fZFtUeC+R
	 3PbxrBJT1O01VEIySvcgy8NiarlxHESacsnTA6c3+Nubux8B+vpnpjtLX1nXJu9v98
	 tBk+Y2xlDx8iPUvI0B/sY0Q2HkG+Klpx2eyqkUM25E0fGO6DFsGPnSTWPm0pUPOv4P
	 0cUGRRMbDXbpfdp+egiuy5cMKv+t2WdM4/ALTl9iXcW2E4VXMuH/TjIIlZTHFZwpO7
	 nEi3uMWi5wC2A==
From: Mark Brown <broonie@kernel.org>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Laxman Dewangan <ldewangan@nvidia.com>, 
 Jerome Berclaz <jerome.berclaz@proton.me>
Cc: linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Svyatoslav Ryhel <clamor95@gmail.com>, linux-tegra@vger.kernel.org
In-Reply-To: <20261122-tps65910-shutdown-ext-control-v1-1-e86b284e8c6c@proton.me>
References: <20261122-tps65910-shutdown-ext-control-v1-1-e86b284e8c6c@proton.me>
Subject: Re: [PATCH] regulator: tps65910: keep external control of
 always-on rails at shutdown
Message-Id: <179685953578.65207.15736390983358654931.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:38:55 +0000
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
X-Mailer: b4 0.17-dev

On Sun, 22 Nov 2026 09:50:09 -0800, Jerome Berclaz wrote:
> regulator: tps65910: keep external control of always-on rails at shutdown

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: tps65910: keep external control of always-on rails at shutdown
      https://git.kernel.org/broonie/regulator/c/f9060b7b867b

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

