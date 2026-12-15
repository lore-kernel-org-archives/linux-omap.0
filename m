Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308890;
	b=j0nnMdTKCIpjHzjrp9DE/9UHqI5XeBIDN+MQm9R5C7cFsgBFR6uNGgeHDCTxJSyIF6bP
	 vxNc3maOeiNf7/QQ3iBbpDoqI9kxAX6xuhd21A3cFEsp2HB0YSglkKIjnUyT6Oil0G1fQ
	 46XOdrvkqnavWi83TBy1bvtNogUTayggMF35ORlc4tqcMQVFd22xrq8k6Elq8+44evHNc
	 30/iizEJXx8p87HLc0+L27VpvxKDyn/uHR4fl9WHmuRKjPV9XmGV4ln6gs4uY2oZ95/FA
	 GYL6tWCGIOoGlNazuef8LGL52EE2dxCGb/qKmKgAiVg10Ead5vUQaHturZ6+TdnNzgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308890;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=EkUa/J+I5O1zFStTsMh8R+PXHNhRxCQtWTg9owgsbI4=;
	b=rqpEya3uQIHsIdMvs5ATsea2F9MCPy9QD5zkqNQRQwqT0KZy3e2oPeXJaWRnq0IMG7pR
	 /yUPJqMNqgPWPVOcmRGqXr1ekbCao3Nn+loB2SSqemiaOU8LHJIM/l2aPQMSTjMapKNf6
	 mO8YQvf50QdDq3DULZ1xgOo13RcUFInumPQyJm08jryGLhiwXMSwXFjrhC6r7Sd9HZV0Q
	 oDGWeLNw7Q1em1KAQEB56ZYoxcqJ+1S5vqKw+MNYPOPtnxSJnC3R8XkzmM1FTQYjihN6/
	 GD2Ass/zq4v9hj5t/5MWHOn0CU4DF7HHWYbqJz3RC7CQoOzhFSL7DRv4LdgArpesycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUyAV0ih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95051606A687;
	Tue, 15 Dec 2026 04:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUyAV0ih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 676011F0156B;
	Tue, 15 Dec 2026 04:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308890;
	bh=EkUa/J+I5O1zFStTsMh8R+PXHNhRxCQtWTg9owgsbI4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DUyAV0ihZeeRM485gVB3hstmu+281V6w0PsjJMTG8L9ibhTJ/wq4fYE9TLJRYrcQs
	 uWpgXbAao611ybyH/pAtoJLz1apQwL2aVZUARtSlGnZ6ZgD8qw92FE0KWwPMnn95//
	 feNbNVVMb1RaQmln+SypNddh6EAuzc0RYt/8r+OH0XlFHbOq1VvFCvErBCxi4wJZdu
	 M2cl1KUVpA/NtVqDowAtVNjrkG6HyK9mWtcytNLU8iSA+PJkY3rUFUWAaZ1JPAQzr4
	 BDbBb9A6Qw6dkNRWaXTuajCOCs6UIge0GDzELmFmMW+Yy7EW7zNF0TIZE64Prz6g2P
	 xCIyP4DfV5Zrg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A9C3805CF3;
	Tue, 15 Dec 2026 04:28:10 +0000 (UTC)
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
Subject: Re: [PATCH net] net: cpsw: don't disable NAPI on early open errors
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730888890.3852554.2655615248512077050.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 04:28:08 +0000
References: <20261209-cpsw-open-v1-1-f73f2d064cae@gmail.com>
In-Reply-To: <20261209-cpsw-open-v1-1-f73f2d064cae@gmail.com>
To: Wong Steve <shyckless@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, andrew+netdev@lunn.ch,
 kuba@kernel.org, pabeni@redhat.com, shaozhengchao@huawei.com,
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org,
 netdev@vger.kernel.org, s-vadapalli@ti.com, rogerq@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 09 Dec 2026 11:48:13 +0000 you wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> cpsw_ndo_open() sets the real number of TX and RX queues first. If
> either call fails, it jumps to err_cleanup. When no other port is open
> (cpsw->usage_count is 0), err_cleanup does:
> 
> 	napi_disable(&cpsw->napi_rx);
> 	napi_disable(&cpsw->napi_tx);
> 
> [...]

Here is the summary with links:
  - [net] net: cpsw: don't disable NAPI on early open errors
    https://git.kernel.org/netdev/net-next/c/078098e3d3c7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


