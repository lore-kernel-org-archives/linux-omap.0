Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654878;
	b=xbDxUdXzZPbeFg9UdchCHGcBE6TVLzi1X20aZAxYDzJ0E6stPLpfCfmfmHPyNqyZtgKp
	 30rJmKF00aML51DQTLKk/cruEdtZM83qCDks2LcwV7Gxc9jUVCiUp8JSa4pb2v9v1IKk9
	 9FCulLB+wh3bn37K9+95Ot9e+TeCso64OhhvbnfGkYAcuvxt1XBC3+fttW/+/c0iajbcM
	 UHIf2d9SCTK2hTNC8YK0Ki0O1uzqgZKkuf50lRT+hB5XOxPa4qbMTHS+rCYQ+UWVMTW2N
	 k7fiaulwYkR8y3Gx75rORUQaWo32HpVX+Rg0c4yCDVBw/41cUpFP1WJFDtCOLGR5bgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654878;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GdD/G/KoqC2oL5Pcqxs+IYaBu9rTN+gLUYuz0Xyknvg=;
	b=J2ehB/c1+jVWcbS1kgQAQe/yGkNjOHjZeBwg+eZYk6omhMeOyMuPwLz3Wz24aXc3DWO0
	 +ef6r3GwvdsqJWsVOV8dDk5nV77/3MJQFocquC8wpuoPWkS1tHo4SJQnXhRUQlUEOhvOF
	 JeiMYyYfWeiDomMuJM79N8dIzSpuow1bOsQrWcDNy9VsL7AQoihZY4vP4+64nl03Y10kU
	 D/tm4s1CM7FjssXbtKiT9EyK8UUJnMjJLkReDglAgBXdbEugEM2fOI7fAwRAhnaC3/zyv
	 jZMFlwHcJ8ynhDOd9VMiqPcz5Yn66bEAEItQ69QaBpk/n0fUk4WRulIBDVkxs11nJlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZQIj2xG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA274606A31D;
	Mon,  7 Dec 2026 14:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZQIj2xG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD181F00A11;
	Mon,  7 Dec 2026 14:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654877;
	bh=GdD/G/KoqC2oL5Pcqxs+IYaBu9rTN+gLUYuz0Xyknvg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=VZQIj2xG2VBSb0odcE8o0GaXElMRGHL3z7YsrGcUO5x6KuRktFmcxVaSCPonlIqXx
	 yVKubfAJbDufDMftwF4VXz4Fv/EhIZkm/SMPApyVxIlG7jBCKCPgItL8CX6zbv5rwf
	 KbE9g7RWvUFBp+LSkqcCmkfYlpdlEJGx2HErMf7klvrKmDjAgH9pN5xDG/lzHhW5hC
	 7IUVJ+MOouT/t14eBHFIoga0n1TDHSP++oBKCATUg4c6iKwUR5km74qW9HEQPN3i7/
	 HvYNy5bqkmc6/YlWXlhk/BVw+lkrXyYRoW9MpR75hWtXyHFrlDJ1LjW3/sNHaxnlkV
	 ao2OcK2qFBynw==
From: Mark Brown <broonie@kernel.org>
To: Yuwei Chen <2522445001@qq.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, 
 Jarkko Nikula <jarkko.nikula@bitmer.com>, Sen Wang <sen@ti.com>, 
 linux-sound@vger.kernel.org, linux-omap@vger.kernel.org
In-Reply-To: <tencent_1757DD1E485ECDDE2BF777AD450553E8AB0A@qq.com>
References: <tencent_1757DD1E485ECDDE2BF777AD450553E8AB0A@qq.com>
Subject: Re: [PATCH] ASoC: ti: omap-abe-twl6040: fix device node leak in
 probe
Message-Id: <179665118947.222727.5454792605573061424.b4-ty@b4>
Date: Mon, 07 Dec 2026 13:46:29 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1130; i=broonie@kernel.org;
 h=from:subject:message-id; bh=k+SCbm2JgMryzwXJ7hhMj9kUa46F1OqQKNGTMUKLL78=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLFjksFXNErKrlpb/J+3hXDt7G7J12WuROY0tK678r98
 8dunfNj6yhlYRDjYpAVU2SJy+J+WV/yeg3fwYVtMHNYmUCGMHBxCsBEfA4yMsyPqav8/dGfXW3u
 H03d1PPmvdUJ28Xubp362/hjz4p+hUJGhj2Bri23a08dtVu1/siORke50D9rv51QNA9nuJvouzN
 nKTsA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 22:23:01 +0800, Yuwei Chen wrote:
> ASoC: ti: omap-abe-twl6040: fix device node leak in probe

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: ti: omap-abe-twl6040: fix device node leak in probe
      https://git.kernel.org/broonie/sound/c/402674aa42b0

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

