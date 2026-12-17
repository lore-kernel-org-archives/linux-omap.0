Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476411;
	b=dNSaWV7MP+FyktQZv/l8mHUbRhDF7zAp2wr+p4ZQPnusSNZJUlgRRffnDQrp0wDJhtZu
	 3bqJPXmFosE3diNVAl3TZcxH6F6p+5XEOW4AoPUJj7j2ugZayVwZTIC/pO7aN+5FTgvo/
	 PuDIPm6xqlAfI9dNoWrBmU1Iln+LwGmC8T7azG6BqMQ29WLsvTDs/E4XfQYHRBUjVQ41I
	 xpKDug/MsSzkLm0rwm99JzybshhaPYcUbv032PCz+3VSzNNj1/cDkz8m9uGol7rneBP4h
	 PptUw/sAVXL1U78Vd2uZslFiSu3lK0Jd5K5+6yT4IX/taxZc3kjFvi1i21TBVJ0VI+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476411;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7ePOdwIQNCtDHjQzl6qNm6CelEpKi23hC9WwJtK5ATY=;
	b=tXTUO60FxwIdDF6UGpUU/R7XDnGmoHHZMVGpnTe+I3N/ZJPHuT8PYuvChK4A1dzm+L2W
	 V/MoXk0M0zV+1jtpMrZOwl92mpS8YYZI3ZNZntMbNv3NN7JlqoEUyCPHaH3OjZYD83uC8
	 MWiGqIbt/xslipHspAZkTNKQs7P+lgYtQ0xvT+11/wxXjT0ILTnWWLlwaiPb47h8Ug+Ho
	 Ujp9ut390DI1R9FI7WConRy1m0yMkEXjilFGo9bISR6ZHLM3RjLafs+oCovT5bERGrETJ
	 q6+VLL8kk2gUTqM5N53HxxG4Fv68ev4yLXmoJlCjkGw38DiUjDDATwZu4/ULmqbZ37Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmfdTTfm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAFB606A327;
	Thu, 17 Dec 2026 03:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmfdTTfm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEB481F01564;
	Thu, 17 Dec 2026 03:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797476410;
	bh=7ePOdwIQNCtDHjQzl6qNm6CelEpKi23hC9WwJtK5ATY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mmfdTTfm9aOMDTrX+n8mdQJYOnDPmz/gFBFNe53soyfwV+L6R6ABdc2S8Ct3Z282Y
	 vWpNl2ScBX5V9QRN3K8J43iTZw6yYatgd8hymCoEc92Et+kZE47VVm8jtJYoaTtNOA
	 8c8uiq4nrHsD3ul3QbkRmZ1KdEpHjE3oCW1fWQfEQFaS0zsRuA1d4cdKnGWXZ+LI47
	 kTggc+NbtGtRHAxBOWDJN8FMk662ravsvOi/NKU8+6eKGsT6K/35GdnDiSROmP67pJ
	 a7VGLTX+KN7baGdBqH5c1dRCpYoNo341sW8FK1xLnGx7EftomtdANe+EBvP+RqmlV/
	 8/fgprWq7rcoA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3E183808236;
	Thu, 17 Dec 2026 03:00:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] net: ethernet: ti: davinci_mdio: Fix potential
 MDIO
 bus leak on probe failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747640940.2081116.12738499377859311545.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 03:00:09 +0000
References: <20261210125219.181745-1-liguangshuo@mail.sdu.edu.cn>
In-Reply-To: <20261210125219.181745-1-liguangshuo@mail.sdu.edu.cn>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: netdev@vger.kernel.org, s-vadapalli@ti.com, rogerq@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, r-gunasekaran@ti.com,
 linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org,
 daniel.machon@microchip.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 20:52:19 +0800 you wrote:
> In manual mode, alloc_mdio_bitbang() allocates the bus and takes a
> module reference. If of_mdiobus_register() fails, the error path
> disables runtime PM and returns without freeing the bus. Earlier
> probe failures after allocation can also leak it.
> 
> Manage the bitbang bus with a cleanup action so probe failure and
> normal removal both release it.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: ethernet: ti: davinci_mdio: Fix potential MDIO bus leak on probe failure
    https://git.kernel.org/netdev/net-next/c/df8066d33c9d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


