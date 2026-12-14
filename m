Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270346;
	b=Rgr2CN2Kbizf/YRELOFpNdF/FHv1R4gxaeJHmFz42SlyjM7R6uk8KCVLrKi1ZVMJCSOZ
	 Uqxm5fjJfNlSCHXKcrQ/1HNH9gPnewouOTkhnMfZW+3tZUaaGmizVKqQn6r9LQEXEiXWK
	 RMn5a1ltxfKcSBGPde1FbEQB/wA7LeKH/jRt9Bf0YlUq/mcyVyK3ihSy7lrrpHQnle8jb
	 s1f5fIXkhsVRtibLOzs6fEfMCa1ov3zhCnPGEd0bSWSVu3fRxmAz6ARdgBye5S4ctN4gA
	 h1i/iIPk892XlHc9TMaNEeEVcDS5c+liREJ8q7acg5jkx4pDYlYoNlU/lqGU/Gs+5sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270346;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/PAM7+uXr813Fly4PGzd4XEI+7L7JXSNamKMS0jP9CI=;
	b=T+FLuXzyZNimsbgh1tFHY5n2K8DAuFubKLKjLp456WSrZxyqzdxyq9FxNecQAvEOS+kW
	 DwtHIOE2MsXEGygalHPdMm9RNMA24VIyqmQ+tS1lJBJzEl424pMkW9XxJ2839ytBSNFte
	 AGg/MI+1MG0mCbgw/kAM8eEAC1UaGA7LhqpyKjb24ONfzh2JSgL5hh6FKJPjFuaM3R5ME
	 xbtu/i3bHULB0mFL6jTdCotG5Iy4/b7JDYS+kcwhTdQpppJVHQ4xiCQSDNE4prV5PrVZP
	 M/IIMivfGinKB9lU1nsiZ7S5XvnLf+5IiMuGqyIBrFh33ioGG0Mh8RXQzzszW8zu0tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxzBTkg3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FB5606A326;
	Mon, 14 Dec 2026 17:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kxzBTkg3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C48B1F01566;
	Mon, 14 Dec 2026 17:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270346;
	bh=/PAM7+uXr813Fly4PGzd4XEI+7L7JXSNamKMS0jP9CI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=kxzBTkg3Y5miVrdDaOC34Dn7Y+B99B1zJvyXMRH3jVcn+QPQ7f1EWFLKIwWTTHZon
	 0ZLLwn1JJvedmZlmwlr+gkYFHv7KJ0XWkZ4bzN/09/bg1FC+gC0UMNFjb82UcA0Ju7
	 1K3k+zubZn+nfPX4R64YJHcH5C2GUiO32AB/WSldUpF8Ygi/n+IEBqTdYWt948d1lW
	 C8poOCRJ0eAYP7ABiDtA+GQ6OUzVAevoOOvI2YCyA/kGiQr/KKIXH1pQ3zv9gj0aj/
	 9sgX7PpRpkAbUsqTKB+TpcwaoRDwN3WKhG6E5AxJtcS25tFNFPk9miq9055fX8HmiH
	 c3qq2qS3pVcbQ==
From: Mark Brown <broonie@kernel.org>
To: Markus Klotzbuecher <mk@mkio.de>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Vignesh Raghavendra <vigneshr@ti.com>, 
 stable@vger.kernel.org
In-Reply-To: <20261214114728.1410496-1-mk@mkio.de>
References: <20261214114728.1410496-1-mk@mkio.de>
Subject: Re: [PATCH] spi: omap2-mcspi: align the K3 DMA transfer limit
Message-Id: <179726510250.34690.4066426528432145968.b4-ty@b4>
Date: Mon, 14 Dec 2026 16:18:22 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1119; i=broonie@kernel.org;
 h=from:subject:message-id; bh=29vojL1eQPwPwy6/gvBHGKdB5Jz3TKGpR3oi+kg1GWU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVtN1fCn9VELHcubhEeMHKK6+9d5QrZn+4t1rmoMWh7
 Zv1kzUTOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCReB1Ghh3at2/Lf92ypbzK
 ctOEeWZVwm53L3K9M/qoOCt/BlfcCx9Ghv9CrRbnd2R4tf/ZNO1YQWnAZempi6KfM5xuqDh/7vi
 JGh4A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 14 Dec 2026 12:47:28 +0100, Markus Klotzbuecher wrote:
> spi: omap2-mcspi: align the K3 DMA transfer limit

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.4

Thanks!

[1/1] spi: omap2-mcspi: align the K3 DMA transfer limit
      https://git.kernel.org/broonie/spi/c/2b28314c89e8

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

