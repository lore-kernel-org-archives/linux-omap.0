Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648204;
	b=gs8R82Hd9Fgs5fQ8SzzobMkbfTp+RVHR+1t0hmkQimjyXkeARI6RgBOzbNu0T86FHVJP
	 heJzPkPMnG7XhL7J73u6rfOSCNEcseTmSQZirI0i4lRd8T8yVGrFYHrt9DjcXd8K2KkVK
	 G5AEuOBUrmHRrXK/8c6yoSscAprQKrCfEfnN7xVm1VcRLTqCBKR83JCBMwTTDXqzJGycs
	 YPXKYLdnfhVlgKRgJ5p2PTmgpBQQmBmu8w2pAAeyKeAwLfKWnJzFqWjy5AjHlYz1svNjf
	 e8P+TEg1LbX6GTImzw2m84No43kT2kPWOvP7rcNPMql+/DBSzlJr2Plfm4Gu6Tk0fnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648204;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BSU2ZzWKt2MXyYYjqIhTJ8vLWmK7gUh0jixIa6zdUio=;
	b=W0zRrYfNnZNKgzy5GMIIiSOfqWI54lhAVRYqjPqS8KixbGwA81KUv0/cfIPZP4gCZxuM
	 UI0+byJmL3ZpKzmCMzw2L/QiQv0+UlIlH7YJIM6dFq3YGGk6pxmeVU+VXyPlHxkoGAaS3
	 43EMYXea30bHPICESIYahd+ib/SDBMAP0wX5T/27L9Jyg1fBELT25IpnpLnwxBIUCG69a
	 ZqH7KaPuuG5G4YuMOkmpLXJW0OhPZ/jDnMInTIeF/7dbKN5qyRNcLWVDAaKeEU3vYNFBB
	 e3sF4ffUaHluc69tGtMexOb09olrK63MFg9Bvo+ElAzQ1051TadNp7KCdG05bCJcx+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaFEYDiY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDA2606A336;
	Mon,  7 Dec 2026 12:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaFEYDiY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6EFB1F00A07;
	Mon,  7 Dec 2026 12:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648204;
	bh=BSU2ZzWKt2MXyYYjqIhTJ8vLWmK7gUh0jixIa6zdUio=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=UaFEYDiYXLNo10RmTFJhh/VBQZjtQr1eKYPqSnU+eAqZUefq8q5k3rcaYtY13F54m
	 9gE9dtnBxLNPelqbPNdlXxvpwzttMxlOrmaqTjapolHurJGY3RtWO/4xrmYPDxwmR7
	 lDYIlhKu9GmyvDJUQM+ChZPZSt4HFAHEUXys288JlLur75/rQQTv1S6emPiMc7UCky
	 35xXoT9ndXiXzSl+fD1RdmnaKl7DTw+1zbHz6/UEB2E382gfFT4HH4f+6n2OhIlyw+
	 HGRsMBXacszUAejj0zYH791VmORe3TA7mxoIi3L+poNY3msBG5zjzb9N8gZy9rap0w
	 3yEmPzEJYrIPw==
From: Mark Brown <broonie@kernel.org>
To: Markus Klotzbuecher <mk@mkio.de>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Vignesh Raghavendra <vigneshr@ti.com>, 
 dmaengine@vger.kernel.org, Peter Ujfalusi <peter.ujfalusi@gmail.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>
In-Reply-To: <20261127080949.1997223-1-mk@mkio.de>
References: <20261127080949.1997223-1-mk@mkio.de>
Subject: Re: [PATCH v2] spi: omap2-mcspi: skip the TX drain wait in duplex
Message-Id: <179641102243.164407.5668220957139795700.b4-ty@b4>
Date: Fri, 04 Dec 2026 19:03:42 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1121; i=broonie@kernel.org;
 h=from:subject:message-id; bh=RDicgSBi/dKxjE9J5l6T4O1Y/94hA/ugA3rBER3OSnE=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1nLuFFt5nyNy3tkiY1+/XBdlqfqvfBtY7i5RfLjn5
 J7QTP6zHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiIjR8jQ7fqX3WW/dONw/hs
 +vvY056vu3ftomzlrhVKR9mz1W8tWMrIsL3Mvr6rkc+6bJd67ZS6IxFuYRoLnumr3rUJz22+6+7
 JCQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 27 Nov 2026 09:09:49 +0100, Markus Klotzbuecher wrote:
> spi: omap2-mcspi: skip the TX drain wait in duplex

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: omap2-mcspi: skip the TX drain wait in duplex
      https://git.kernel.org/broonie/spi/c/51b26a2199f7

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

