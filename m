Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743269;
	b=dUJvH+/2CThjYaOPPtyCAF7lxhJgAtTzVOiQgLj6/2JtVg0iAvlpX0o98AjgYlgeA+6h
	 kneT9HcP6YaPOPtQJciWrevl8LY87IOMgD0a8oPnd0z3tuSq0qEaxGUsvZHeWPC5txbX9
	 +i1jCzGElUBriueRFFSS3RMBuwKCDiYvu4ewazRRctX6tk+u09VbkhVbchyxL8JTlRaHv
	 T9vp1vL4GKuHpryARDi3eIiSdUyx7TDbLvJoyx64/Y45QElGu7NzZ6JMHPmHyXNXzAZOl
	 56daYmSyivOADeRsCY0YSqd1AeePEVaaiXai5e+wYhaIb5ZFiKwNRJKWx3hUX1ue3sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743269;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GVV2W3/Ng6kt2895pG2WRbCULWRAA5QmSkDwSyOycog=;
	b=TZvL5g9WcaxJbv76Nz9613Z2Bm87v/6qpmR7q3owkCF8U2l2k2N4dq4hrocaR6dyfvxd
	 LzSYNTS3y1FFD1BNbmdYKC9PWc60el9d1EUwuRKQRsELU5oEErqXN4PXa7RjeXr8Abjtq
	 +BjbfJkQhuOs0MnjH+SSjvrdvWj2D8UDdKUKoAAHV9Ths4t6gmUx99Q2dzjS2XdJo2f68
	 2lzjY7zNXwLIQPkU2OCwRUOPX0EKKetbwSQwgvPjIerXm1jBqs4dKI5z20YCfaEJx/5Cb
	 CEHT4TvcHydYH9MCUu56oJvHgn89aJ48Bu1VSSArvJK0b6gu2c2+9qYaqa0iUR5IP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fc6nrjb+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 563F7606A333;
	Tue,  8 Dec 2026 15:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fc6nrjb+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38D901F00A04;
	Tue,  8 Dec 2026 15:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743268;
	bh=GVV2W3/Ng6kt2895pG2WRbCULWRAA5QmSkDwSyOycog=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fc6nrjb+PXKuIgYDfUsnsKlBBHsqmFF5B4JGDKVFfV/JXYaAKcfOnJbrnoV6u7iro
	 2edBM3uS+mwvDi+RydLvYME1ppwnmj4hXUzcoxGGYlhIReeAJUwIwkdJIT++Azj4gT
	 I+CK6sdWsawy0G1Hw5KCetkIwuop0iOBrGoycTYs+pXgTI/OBe2IGgUAGhrbhXcQrU
	 peiljhU2TCMd7+anpjraU/aBzRXWxVusOseIge1XmuJPDmnySTwU21ZcF0SfE+JF6z
	 m7H66FbXI27AILs0QNPub5c+CpXrejig79t8SDxDj+0E2FLauO1Fkk3ls8Bx3tuz/S
	 w8h2CfRoCMw0w==
From: Mark Brown <broonie@kernel.org>
To: Jarkko Nikula <jarkko.nikula@bitmer.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Joseph Telaak <joseph@telaak.dev>
Cc: linux-sound@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261203-omap-mcbsp-tdm-slot-v4-0-08985f4284f9@telaak.dev>
References: <20261203-omap-mcbsp-tdm-slot-v4-0-08985f4284f9@telaak.dev>
Subject: Re: [PATCH v4 0/2] ASoC: ti: omap-mcbsp: TDM slots for generic
 cards
Message-Id: <179673301588.6344.2661618863349884113.b4-ty@b4>
Date: Tue, 08 Dec 2026 12:30:15 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1564; i=broonie@kernel.org;
 h=from:subject:message-id; bh=DVJE0+34Gd9Zp49LXvns4nH+yyvZg2/YICKMNRev4p8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlFBIteszM2y0fnXicxLpCVnZfZPSkPbEr3jXU7lz6J
 mszx4brHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiIfRYjw/wtk416jvUYc7PU
 8FSmxV9XcTyxitn/2RKHfr0oxt1ynQx/RdksG6tPckQ89hLTid67bsFx3gzBAj3N40le6ufqerU
 YAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 03 Dec 2026 22:13:15 -0500, Joseph Telaak wrote:
> ASoC: ti: omap-mcbsp: TDM slots for generic cards
> 
> With simple-audio-card or audio-graph-card, McBSP as clock provider runs
> its bit clock at the full SRG input, since only a machine driver can set
> its divider. Patch 2 adds set_tdm_slot() so these cards can ask for a
> frame of slots x slot_width bit clocks; patch 1 lets the divider use all
> 8 bits of CLKGDV.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: ti: omap-mcbsp: Use all 8 bits of CLKGDV
      https://git.kernel.org/broonie/sound/c/313b4535416a
[2/2] ASoC: ti: omap-mcbsp: Implement set_tdm_slot
      https://git.kernel.org/broonie/sound/c/81cc0254cecd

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

