Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355555;
	b=ct7AfdXLntrAkHzDyS7u4KchWG681Ij15h9iojPKvCvv1WCuOh+wrjNGEXmLhOiS+8IH
	 13PVLUiHVto3Od+Q1d+XE+RniLuPaT3XGOdmbe6JcsBMr/X8ALftWHgQtP6/9NBydnt0W
	 9Cu+pRSOuBRUriszOiLVj430i2QC7bbW9FpnXyuR853OMwv4XJNzu10BfDkcX6Y++ESIF
	 mxO+JBvX47ejkWb604UbyH6ae0adXqa7FsLTDLy42LXPOkLbMy8EwID/0KQAm4tLqXloh
	 PtMigDcouB30ykAXbNeDElJ52HWzgZikq1OPnFPpGm88skCOulbXhGXPcyWqSyALbSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355555;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=OdW+nnwIJRU7boaBtobAqZ+wuRCYfTR6/2faMqHGnFg=;
	b=PRn6FVlkr9OOMhVNzI6/BGNFd8OQjFsDXQn1EPW/8ZBCDzhXcM4oaoX5VKvOs0MSH7Im
	 IchBRTghXppayncfrHgqtLiJQ3IEIPYjA1DcpWy6JiiCltz7se4xBVaYIVM7gGbIxtv5V
	 6Y1OXiWqqzr9HtKsIsb6l7ZSc6E5boPb19lyp13oxTkLBoCcOQ8SzkgE8CuA/s9vOudt/
	 E+jNidnbX+8FRMeuWXuE2LFPyzi+rdL/KcvBzIzlDneYXPkG9rvTlpopk1NeSO/sC0PGV
	 ZpNM+LAHGR3IqU7oobcm18RGUncDre7vRwPq/kC00cmCFp1k3UdWW5r4kazYKXufQLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Je/Zj9Yw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DA9606A31D;
	Tue, 15 Dec 2026 17:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Je/Zj9Yw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68F9F1F00936;
	Tue, 15 Dec 2026 17:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355555;
	bh=OdW+nnwIJRU7boaBtobAqZ+wuRCYfTR6/2faMqHGnFg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Je/Zj9YwfOF2IGmZdpvBuRBmSgsE/ro47ZTiAwoZR9V3U1dD6VCEo6IfVdoPIkdvG
	 e8/N8fJiGe6uOQoYWca09k1EEsSjICczRDG1mxc/7Q6eA0fMpZQoJz7+YaSJQw/g66
	 6F7HTfBwSdfnxkbK3zq2zMjiv9lcdQiWYPn2IsYXThtlfulXTx36TVAe2iQ/YQzJT7
	 CwLQgYNFoUm07B7uvtCA7Ol9z4/0JDWdRTOI1HWcBEv4cB+IpDAIMT3ikOyJxyy4Zk
	 FdZllxAP0DavzDNlLb/TCAw4uWM+MR1Xeb2hRliYr/anwfLFF+GQXqN1/rcbWs3fji
	 kZ8PI4H124uYA==
From: Mark Brown <broonie@kernel.org>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Graeme Gregory <gg@slimlogic.co.uk>, 
 Eduardo Candelaria <jedu@slimlogic.co.uk>, 
 Markus Schneider-Pargmann <msp@baylibre.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Lee Jones <lee@kernel.org>
Cc: stable@vger.kernel.org
In-Reply-To: <20261213174258.3583965-1-lee@kernel.org>
References: <20261213174258.3583965-1-lee@kernel.org>
Subject: Re: [PATCH v3] regulator: tps65910: Fix OOB read and bit shift in
 external sleep config
Message-Id: <179727868471.34690.10297018807437620157.b4-ty@b4>
Date: Mon, 14 Dec 2026 20:04:44 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1167; i=broonie@kernel.org;
 h=from:subject:message-id; bh=30dqP+jembVOrkF8QfIgyEJjZn/I6AZon3vCoO+P/SM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVK+QULf1fvnc9kHJ76ofah9eL3NYcbYmd+29p4e78i
 iwxu/pbHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIdFFGhlmHZijnNs+zUng2
 Y+8G5tb/jTPi5f9fVDz76VXH1cY8hoeMDEcWMegm3o9/b3btaf6p7V8Vlt1o0mj+Mz9nb2eaKNf
 xQG4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 13 Dec 2026 17:42:47 +0000, Lee Jones wrote:
> regulator: tps65910: Fix OOB read and bit shift in external sleep config

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-7.5

Thanks!

[1/1] regulator: tps65910: Fix OOB read and bit shift in external sleep config
      https://git.kernel.org/broonie/regulator/c/be612bdccf35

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

