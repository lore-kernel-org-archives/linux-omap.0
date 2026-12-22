Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975615;
	b=KWPtVP1OeilpyZBV7M1WKMDjzNRTWRMPmOu//xjR5MGgjZhSPJ+/rkrNDqBfofm2ne4M
	 RGhhYctkZQ53JTz3aipZCTamUUPi+7r8Rm0s35c+KflCFql4NAFYlurhIEH50Dd26UnlL
	 GIXaeb/buOpnHMDAyabngu3tDfcUgIBWD/gK5DhO+n9Vba6xvexCr+Sm2SSpVlwurrOu5
	 3y1yBlMl1l7qSOAIJt9bpkM6iDj8BgYQ4U3Jrg0JlUq8+68h2JvVDZoi0V6cXROKlHnjP
	 AhNBeJVp4jrfkkUREyHWxmAatSvcmPhHqLaelnIP6n3DxCXJN/GduhoDbQqDAa7ZE+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975615;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=pSZGoYstnx7wvDgGKpXafkZhmS8RyfcXEJJi7yaLQmw=;
	b=ZQ/58kfYbfDTgYUuRFKrN4kBLLH4AAfSlzQ+DOYJGzHqB8L6Vy+PljzN+uxtTzLoAMTy
	 9FaY+tUTC4HZv1RfUIsoKmLDDXlzZD56oefsx3sEwFdTIlkZoIPo/MFzhjCPdck259fPa
	 TwkubBDHuJynMlNLpPOhMTXrxhnUiPHDMYeme/Lo04I7QZ6fNJD5Fo+TaBxaPGy5UYdWv
	 XDFDseL9PVE0Gl77ggTFk17ZsK4ajTzOh58FDGvnuVspJLju6vQEvefyBtyWavO8dh2kB
	 69Z8DIGycL0R+jF/QOkRB8A09Hxko0cr/EhNWA6SeaYFplHUrLDKx60MeI48i8fP1qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hruEaZhX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D89E606A68F;
	Tue, 22 Dec 2026 21:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hruEaZhX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31911F000D9;
	Tue, 22 Dec 2026 21:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975615;
	bh=pSZGoYstnx7wvDgGKpXafkZhmS8RyfcXEJJi7yaLQmw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hruEaZhXTJMLDhSebSale4zrjB2F3VI9C+wevGaM7gPaZvhXBJzsrYcZGSzw+NtkQ
	 JrNIYyt1rlT7XnktBlzNhm7P+OY5iCRLPt8S8yFeKhVOzOEfyrA65ZeuctUBn9sawN
	 P3W390hB4IJlf0AixUNpSlDQ5l2tAY4eebewaCQQmRI2BwynqVrlyJE89UGWwt+5Rl
	 5lPu8kFNwXC8+Wk28zpQP0ZMcNJiiZMsWqSnJkHSKvEhl8XwQdvhULajoYcOxQw9s2
	 dvHxqFcwBE/UW9yq9OOW/Z/VGVYD+C7h4nuANQTPQlHujQ5BT5OrWkQdpfl9Jfv9vb
	 H2Cy6tqC9P4ag==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D1E3808236;
	Tue, 22 Dec 2026 21:40:14 +0000 (UTC)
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
Subject: Re: [PATCH net] net: davinci_emac: unregister the netdev before DMA
 teardown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797561349.1300017.4671516514963939484.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:40:13 +0000
References: <20261212093129.2754599-1-haojiang@stu.pku.edu.cn>
In-Reply-To: <20261212093129.2754599-1-haojiang@stu.pku.edu.cn>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: s-vadapalli@ti.com, rogerq@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 yuanfuxie@stu.pku.edu.cn, linux-omap@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 12 Dec 2026 17:31:29 +0800 you wrote:
> davinci_emac_remove() destroys priv->txchan and priv->rxchan, destroys the
> CPDMA controller, and only then calls unregister_netdev().  The net device
> is still registered and up while its DMA channels are gone, so a packet
> transmitted in that window reaches emac_dev_xmit() (ndo_start_xmit) and
> cpdma_chan_submit(priv->txchan) takes the lock of a freed struct
> cpdma_chan.  priv->txchan is not cleared and cpdma_chan_destroy() frees the
> channel immediately with devm_kfree(), so the access is a use-after-free.
> 
> [...]

Here is the summary with links:
  - [net] net: davinci_emac: unregister the netdev before DMA teardown
    https://git.kernel.org/netdev/net/c/f543ae5fe2a2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


