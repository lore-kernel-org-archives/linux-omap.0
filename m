Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798599606;
	b=0bw5xdw4Jc6saaBVPGZpqvPB76n0gQ6vvvIE2o36vbb6EKoyFddYukQJc791SbpugQNg
	 uXhC8HjAeoL6ufdjgJug6L19vFlPpHn3hugImfj2xS+FUMWhcoc/RULZ6JskNLvT94Xft
	 WgV7o/GUgrf3rjKn6w3oI/6xRcnhiTiKcGLSpGrCxknfzt+7VNQQUDTLQis6KOFMZgRs2
	 IvLhI8aWhAbjuUQxTvoQMx6MrKFn/be50VSmVAM6DD2qO6lS9GaKcMmQAyk4ePQncUIDB
	 TCaptkMWJFd7hE8IeFr6a3PZmU5Htr1dPuDitE1D8Oy+4wXsbbBiw4KTc8Wd5dpFVjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599606;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=E7WQd3TiRrMWDZTOPPL3MGBEtfPCJ2XGXA0y7r/FUkw=;
	b=P1XVR7SKmX3WW7KlHlrqmEfHxa/eJtQLk1685PtCwzLT8SUjNVP/rdtad2WR9b+MrSaz
	 uldt03+GAj6zhdPdklqABymsxzhuYmGcxRV7z/snzo7dPhVT/BAav/ARrqf4x3ooB0KIe
	 sl5/M2+4fzLFg8Zo3jBRVL7vIPDf3fJ6qCpEuCwQNB3Y+UjRvphDgaBw63/S7SLCGfGp3
	 I/0y/qh2a+HdOIJpZcYLcQUA9LwrIeSk76RaANqySkvvfm5kMgLRfduY68m1Qez742nq1
	 2d3LtJV47rjjVbUGQ3XD9etFa6QD02FvDkaY5TmwmtNlacL5AH0IS9uVjnnoetTjMsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F26ocLyo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F13C606A686;
	Wed, 30 Dec 2026 03:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F26ocLyo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 100E61F000DA;
	Wed, 30 Dec 2026 03:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798599606;
	bh=E7WQd3TiRrMWDZTOPPL3MGBEtfPCJ2XGXA0y7r/FUkw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=F26ocLyoZ95sPheIqk/mVDz+jvI0ypTTKgRgofS6jORKH+lMie9WpS+l7fYV3LVmz
	 o74420kN8LMYt8mZPUOS5mhNj2wxfYFmBksommAAFpsquZLABhV+VJrAoq+BXMUIwK
	 XuAe2oYOIlf5SCQkyqM20mjkq8sV+Dv+U5EIaXKxKiMFyowWEFowBTY273tqKEldaQ
	 N3/t7dj8chmarqgjQDdyIqDrIUdGfx3EJpLyLJ71F1MU2of69O1MwLeoIJ1B2zhMkr
	 CPwiglnNs0a18+RA14x61kHSS+ozgHwajNRPScDJYdnV9AKtyf06+OTgVTvTgLJ4AC
	 zR51gBxUax2kQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3C90380820F;
	Wed, 30 Dec 2026 03:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net: davinci_emac: do not return NETDEV_TX_BUSY after
 a failed pad
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859960479.3248781.2347206345440998709.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 03:00:04 +0000
References: <20261223-kbug-l3935-v1-1-93078973a892@illinois.edu>
In-Reply-To: <20261223-kbug-l3935-v1-1-93078973a892@illinois.edu>
To: Weidong Wang <weidongw@illinois.edu>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, s-vadapalli@ti.com, rogerq@kernel.org,
 linux-omap@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 12:15:42 -0600 you wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> When skb_put_padto() fails it has already freed the skb, but
> emac_dev_xmit() jumps to fail_tx and returns NETDEV_TX_BUSY, so the
> core requeues the freed skb: a use-after-free and later a double free.
> Count the drop and return NETDEV_TX_OK instead.
> 
> [...]

Here is the summary with links:
  - [net] net: davinci_emac: do not return NETDEV_TX_BUSY after a failed pad
    https://git.kernel.org/netdev/net/c/583bc7fd5af4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


