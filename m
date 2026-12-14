Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239281;
	b=HVLuWrQhRELoMEa2blmhutCI5jMqhlc6Oi+LcYBeiZAVIcc5j5PC+Whd6FcN2Gdl9tC/
	 5jJn7SMv6pl5kbkwZDPDHSnKla641qzfIyn+NPA0xshQvZJafnkrP8/OXZztXsIVbtSRQ
	 F+dIk1ebQhyQ20wvNm7Yq47jlmBMYunwRdxCXfF+M7kQMl1AgWUsDF3rOtXp+wg2PuQmI
	 YiwazLlvDiZM3B3CskHzZ0nSOXyqNoBh1g0+aRZkLLzAs+cUZ6gJ4LIxOZ8PYVFueYVIQ
	 oEfhOc37f5CTiZqY4LYm0JRyr6oqzpIK50dOsKnutA9SnxX0j4Lk5yOKDODH2cFGjnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=THObr/mg8dNXxXVfH9H64ZPRYK2CXsW3AR0e/pZId4Y=;
	b=1mee+bd5YlTPrl6Ka4rcG0VT4jRS8UjR0j6OxoZleJnu/hi08QUuQA3hyzWwxxd5Xdgu
	 q4AA4VdEYYLeQFgw2fCEy4YG9TqEEDBcmaHe0nr/OuqBGaqhiSsPJ068e360qIYBKfEax
	 k4sxJQL3HwAmKo6/DAXMgEfpPDE+5bDrcMve7ZgyxuKOfLGKU/v6vjbkqM3CX8H1Qn1Vp
	 zfHU/D0LO7OJwdtIb9sEfHwD3TiOq+hsWPp570y3eRwU5F92tDtOLfcSTtVwD8JpGQlE6
	 yS95HDALOZ7gEqdqarSR2RuIkUS9yP+9wRdM2YW5jlAST0DfBKK20C2pHQNktCQicrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjKYIScN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67266070409;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjKYIScN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23A5D1F01579;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239280;
	bh=THObr/mg8dNXxXVfH9H64ZPRYK2CXsW3AR0e/pZId4Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QjKYIScNcApQV/FN7zTJ9+fe7acuEwX9dDSYX9XkUcb2/WlDJ1JiFU5NPGFFyP0wl
	 /EZ7IVnYSGbECHsNtmTiMnj1KJRCYRFgPcxVIHFBJG6lXKTryz42nXgVM6Bp0+rOOk
	 20fSPvk5a+TdMdAVwRxrhgWI4sItlkuk8P3siTa1xyPAc7W6j1muvm7EnuPhnMbhp6
	 /7N31o89OT9hK5f0H981Kq7UCvNAgay51ctkk+fCX5baR9hJUznoR1EAzQ6EYOe++C
	 9RNtrZUNyDnuTKANbWdUeDKsENJezcVci7Mu732X03Iy5kr1GjoXOSBj41K1NrSYmy
	 wrRm5lDWtGpvg==
Date: Mon, 14 Dec 2026 10:07:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, linux-omap@vger.kernel.org, 
	netdev@vger.kernel.org, Roger Quadros <rogerq@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, 
	linux-kernel@vger.kernel.org, Siddharth Vadapalli <s-vadapalli@ti.com>, 
	Eric Dumazet <edumazet@kernel.org>
Subject: Re: [PATCH net] net: davinci_emac: unregister the netdev before DMA
 teardown
Message-ID: <20261214-furious-copperhead-of-wonder-d9eca4@quoll>
References: <20261212093129.2754599-1-haojiang@stu.pku.edu.cn>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212093129.2754599-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:31:29 +0800, Hao Jiang wrote:
> davinci_emac_remove() destroys priv->txchan and priv->rxchan, destroys the
> CPDMA controller, and only then calls unregister_netdev().  The net device
> is still registered and up while its DMA channels are gone, so a packet
> transmitted in that window reaches emac_dev_xmit() (ndo_start_xmit) and
> cpdma_chan_submit(priv->txchan) takes the lock of a freed struct
> cpdma_chan.  priv->txchan is not cleared and cpdma_chan_destroy() frees the
> channel immediately with devm_kfree(), so the access is a use-after-free.
> 
> The driver is only usable on DaVinci/OMAP3 ARM platforms
> (CONFIG_COMPILE_TEST builds it elsewhere but does not run it), and the
> window requires a transmit to overlap an unbind, so ordinary testing does
> not hit it.  Found by a static analysis of device removal ordering in
> network drivers and validated by reproducing the use-after-free in QEMU on
> 7.4-rc6 with the unmodified driver.  The kernel is not modified: the driver
> is bound to a fake platform device created by a loadable module, and the
> remove path is held open after cpdma_ctlr_destroy() from the test
> environment so that the network stack can transmit inside that window.
> 
> Call unregister_netdev() before the DMA channels and the controller are
> destroyed.  unregister_netdev() closes the device synchronously:
> dev_deactivate_many() stops the qdisc and synchronizes with outstanding
> transmits, ndo_stop() stops the queues and frees the IRQs, and IFF_UP is
> cleared before it returns.  After that no path can reach ndo_start_xmit()
> and the channels can be destroyed.  The change only moves one statement,
> adds no locking, and remove() runs in process context.
> 
> Fixes: 3ef0fdb2342c ("net: davinci_emac: switch to new cpdma layer")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y) with a
> fake davinci_emac platform device that supplies an MMIO window, a fixed
> clock, one fake IRQ and a zero-descriptor CPDMA pool; the driver source and
> the module under test were not changed, only the test environment was.  The
> remove() path was held open after cpdma_ctlr_destroy() by a kretprobe in
> the test environment only, and one packet was queued through
> dev_queue_xmit() from another CPU inside that window.  Without this patch
> the KASAN report below appears in 3 of 3 boots.  With the patch the same
> run completes with no report in 2 of 2 boots: the netdev is already down
> when the window opens (flags 0x1002) and dev_queue_xmit() returns
> NET_XMIT_DROP without entering emac_dev_xmit().  A reproducer is available
> privately on request.
> 
> Frames marked [test_env] in the reports below are from the test helper
> module that models the missing hardware; they are not part of the driver
> under test.
> 
> [    9.051143] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
> [    9.051161] Read of size 1 at addr ffff88800a6d6c90 by task repro/83
> [...]
> [    9.051430]  cpdma_chan_submit+0x97/0x120 [ti_cpsw_common]
> [    9.051563]  emac_dev_xmit+0xde/0x2f0 [davinci_emac]
> [    9.051587]  dev_hard_start_xmit+0xd0/0x3a0
> [    9.051607]  sch_direct_xmit+0x199/0x490
> [    9.051706]  __dev_queue_xmit+0xabc/0x1ce0
> [    9.051944]  trigger_fn+0x327/0x350 [test_env]
> [    9.052538]  cpdma_chan_destroy+0xa6/0x100 [ti_cpsw_common]
> [    9.052566]  davinci_emac_remove+0x61/0xe0 [davinci_emac]
> 
>  drivers/net/ethernet/ti/davinci_emac.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




