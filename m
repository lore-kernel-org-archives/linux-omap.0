Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965223;
	b=BtjDk+eciauSlqpFYQnscnGe9bo63eR9tTmeY2AQbbzkXo9yMIXvO0M5WtTjnuy4t7b9
	 lmu6786aYgnqvU6RiuzgEw4zGo/XOTBidih1qlyVpDcJIMwbXzzoZDHwzzOKNbP+iRnNU
	 67uljVR0eMpGXkpH6fQKGUHACBqinpl2FbdzsyNlMkXkkPStoMHXfznD3Eo0vWyQF0rzR
	 LA99MK+Rbh/CUnvd9Dal58xEAoKbXJ/zoHzKHLEOgxtAnK28ZEb5hBhC+vVFUe/0Es+rd
	 30E7Ec1ZlWk65BE2/8qllEytZ/WdoLxxybl4A1OkZTNq6J80Vk/UlhW2Eznv4p56Cdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965223;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=kWLNaYsyLeCNkOFzxigfL636GJd8jaw/mUO73+lOOys=;
	b=sfCES4PXxvj8PnvT+qoeaS9DW1z8ApLFMLAA7gyVZ6PRz3hFAa2WPXE1QLLqnrTTYIIj
	 X8/rmfryzTnefyiq3ZxQMAKe5iDeDlciKs0jhQixGEUaPcCisCJhdtDRRB9pLeu4dDz+J
	 QZcFN2YXSPjL9xUDJdOr3ezlASATHm7xUO+0rvtV2SVve0V2tl4FLieUsBq9ZtjNgC3Dd
	 v8z8k8XdcTnl8goiQSSvMLn38cEV8d8gKhcVMZginXGtlmpQ5v1xb1YpjAW+bdhZXFMKC
	 Ey6tT+wL0yLh/oiA1Equj9KBmu9/tE6ob9m19HF9TqkQ9nW2+QRfPAuD417rWmM0A7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ljgmag8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0788A60A2626;
	Fri, 11 Dec 2026 05:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ljgmag8C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9761F00A07;
	Fri, 11 Dec 2026 05:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965222;
	bh=kWLNaYsyLeCNkOFzxigfL636GJd8jaw/mUO73+lOOys=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Ljgmag8CdgMb0wO15+EQBi7uCxT+dxyITQyd0xjPbQeTMvUWhTJKqGkxEPKyk48aO
	 cIQjxK9rjv7DxT2UleSEUSjY7Y3de6e8v9V6zEBv41U8Qp7YMVAS3PS7a6A1cylF59
	 aWoILkg4HEcvxcJpmqPRIy3GHWc3SPNcXuILuB4EjJBk51YOHTA8FaCwO1ATEFkfxN
	 cm6m81fvGGK1M8SLcapY9jYRa4PmUi98P6m7OPOpBwrdm95nZP+Afb2iOmAA0qfiMq
	 QKUd7tSj2ScsS0kKNKWw0JVwnU3u8NdwrvvVMz3y2dOQ+soL22bFTvuq4d3250lIQ8
	 iKQ6YTdtJ0T2A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96D053800449;
	Fri, 11 Dec 2026 05:00:22 +0000 (UTC)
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
Subject: Re: [PATCH net] net: ethernet: ti: am65-cpsw: check the ALE context
 allocation
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696522115.4077431.11844666660411795414.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 05:00:21 +0000
References: <20261204-am65-ale-context-nomem-v1-1-da25799409c5@amperfied.com>
In-Reply-To: <20261204-am65-ale-context-nomem-v1-1-da25799409c5@amperfied.com>
To: Manuel Janocha <manuel.janocha@amperfied.com>
Cc: s-vadapalli@ti.com, rogerq@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 vigneshr@ti.com, linux-omap@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 04 Dec 2026 13:21:43 +0000 you wrote:
> From: Manuel Janocha <manuel.janocha@amperfied.com>
> 
> am65_cpsw_nuss_probe() allocates the buffer for the ALE table that
> suspend saves and resume restores, but does not check the result. If
> the allocation fails, probe succeeds and the next system suspend
> writes the ALE table through a NULL pointer in cpsw_ale_dump(), and
> resume reads it back through the same pointer in cpsw_ale_restore().
> 
> [...]

Here is the summary with links:
  - [net] net: ethernet: ti: am65-cpsw: check the ALE context allocation
    https://git.kernel.org/netdev/net-next/c/8065d6f14712

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


