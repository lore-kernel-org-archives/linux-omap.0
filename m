Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269174;
	b=uICZjYV6AQc4vhdgV//7ewa7k7tMOGbUgP0Xe49E0yekdWQezkSS7DtiDxuWEDwC7jTe
	 aA0/wC9ZubRaTr13ml7JqjhU0ocSuo6O6PgBcjK0A3+qPph6lFZnv/ngWMkpWnimTxDjS
	 hDJ0zp7XGlgGQ13XkFG2XYik7oHDlYa4NkITo2RlnCtiJGJwiP+jxdVfwtdOaTQSqJXwy
	 Zv0g7p9GazgMOtQ4hYn+D2VFiapdjPA1Iqryb1p4b4M/+ohN2P0apL5WooyR9ffcf6pYA
	 c0kcV1+9zCFUIvqppQFShzgFhRizkRWnUpfOij85xYTLwl6nvIH3ZzQMG4Cc1gxP7Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269174;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8ZIdBKy6V4I+htHKmhP13Vpo68IHJnN471vxjYV8ujw=;
	b=RJdPuZPIrRSspbeKL4O2RFwlz/jrqxUWnVJG4RvdM4f+FZCmIFLVil5QDqfO31wl6Afr
	 TZjkGKZqYDZmh0keswImBkzc/FcSPa54QndkygwJ5qSZfU1xwCWFHcAc/T3h52GBq+fjE
	 OjPVTRgjmgDw5Tx7+28Mzzid2cgkO6DWTfFDBi7ef9GArzp0sbtRtpgwdd4JJWS49ERF9
	 qwsFI80JH8BlKcNXbp9gc40LtqDI5R2x6uZikMBRO7ZE4e5YbeuQ5E5mEXGrkdAjnu5KN
	 +pbFt9HHZdoDNmBfA05P03MSBJI5ClJ02pB2nzX81ySeWf00912F4LGjwR8sI+1D67g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I7CGl5/9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6572606A327;
	Mon, 14 Dec 2026 17:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7CGl5/9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850201F0156F;
	Mon, 14 Dec 2026 17:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269174;
	bh=8ZIdBKy6V4I+htHKmhP13Vpo68IHJnN471vxjYV8ujw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=I7CGl5/9rsLZbRxs5SUjiilLj3TaqqzANK1eE1tuoTRJKwKVjGYeqpI80ljs+jo3L
	 WsZupqIq8415jUHcW6sYKgNPgeCVnsTx25fiLj9dBnCfyI3QDBMxhD7t/jyZ01ODYi
	 8qr3hLDPdeL1rqbjHEsmgdhIpTPetaOY5v9+Bx5aP7r6YBggbn4JqZ1BEmn1EzlFTz
	 Vl50loXaizKQklUuBJbjhYS8UVXT+oW7nyV25o26lqt38r0bmSIC5Oud/gcoQpzmhs
	 DeSxIwIAVADV4cfrRH5PTtYUbALs3Vsl0pBc8CgIwjnGdnl2kW64F8uzJ6i7bGuMTs
	 GoNgq3clU5c9A==
From: Mark Brown <broonie@kernel.org>
To: jarkko.nikula@bitmer.com, lgirdwood@gmail.com, perex@perex.cz, 
 tiwai@suse.com, linux-sound@vger.kernel.org, linux-omap@vger.kernel.org, 
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: sen@ti.com, tony@atomide.com, stable@vger.kernel.org
In-Reply-To: <20261212043949.2933745-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212043949.2933745-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] ASoC: ti: omap-mcbsp-st: init st_data before exposing
 st_taps
Message-Id: <179725646862.34690.6471976760716775458.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:54:28 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138; i=broonie@kernel.org;
 h=from:subject:message-id; bh=r+BVMWvKqkKroYWlwoUcmEnPtYCmYz9HAI6cQxJnbww=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV1Dbxmco+OnXsvJ3/rD4fC3fpdYHJ0x1yfnB28qdNU
 V6wJfdrRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZy5z0jw5zeOV83xrBm7L5y
 74cRz3zOypqX20XuC5YeWqh98eV0oUZGhvkGDaej1/otvrKiouo/B7+k4uQwPq3zZ2/wPst73nX
 lKxcA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sat, 12 Dec 2026 12:39:48 +0800, Yuanfu Xie wrote:
> ASoC: ti: omap-mcbsp-st: init st_data before exposing st_taps

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: ti: omap-mcbsp-st: init st_data before exposing st_taps
      https://git.kernel.org/broonie/sound/c/3b6a9679f942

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

