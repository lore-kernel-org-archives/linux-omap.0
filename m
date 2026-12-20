Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727970;
	b=DsMqwXBpLdBV0RrlI8UTlK2eVBp0VUFIrpn7mouuox3YmliJZ1bHhp3KoynJYFMrJW8q
	 I8i20zmtVCwnb53IO5WWg9+Wk5ItiSNmoXckWJRffuCB20LfYDgUEcxWWFkc8M+NJ+zo7
	 qdp+XJ+H5YqPg9hNxQhjk1dmO8LZGRvS3hy+nZTQgdOnS1syijbAe16LCKxFlW1sysvMH
	 N6hLRSXBpdmAQZnN+MaeBGzp/WRPpDMh8uHJjTDH5z4BrM++Kbr3OJ73UB/YWM3Oao4lE
	 /QHsmHJb/8luuVIGA7nHQg2XwC3nXRQA6liRNuQZIVMctKC0CKeYkKRiY734HiueTfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727970;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2qWZhaRKfOYk8OZL3maaCkbvMmKBr4RNtmVLvw44BZA=;
	b=kwta6q92U67TpPAzKjxh5zZghq8kd1aQNzpEUWLzd+mqfuPQGXbfRP9IXIMHf7syaxne
	 GJn7tUSz2N+IzwMpoICNEdJOHNEaGLO2dy9cWyYQXokWfDYf6YBxoVj7t0wFS7WW8dclu
	 j1KL9UkOBls8ha0im6CmenmZ2N1iCKO+OsYSQjCuK9+unLkD35kqhjLyOZR92avXiGZdf
	 PnIRnEAXS3XMKX5utUp8SWYQhVxwfWYYfbbTFgubg9B1h510+Hopu22hwHKZ5Y9AORuyp
	 iLxkekCOgyNuBBv5dCCNOwIrajZHHyJm6aZpX85HHwbVidXLBX6i/DaNoakRDhveMfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkmijM6m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72940606A334;
	Sun, 20 Dec 2026 00:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkmijM6m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AD5F1F000DB;
	Sun, 20 Dec 2026 00:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727970;
	bh=2qWZhaRKfOYk8OZL3maaCkbvMmKBr4RNtmVLvw44BZA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VkmijM6mXPfSLwRt1+ihbFkFvcCuHvFUD9hMixXPW68LQVrHoK7v+ovmMUDzLqWoI
	 J/aWcbOOqI+zRv5hei/uIzikWuk285wU6VJXNYzyDucHV8UGMRMnSJbdl/1O9Lx4fN
	 YwHD2IXBW1zGoV9OEwPg0cGZDz2/2YHRwxxYo6NuDBHW6UUB3L8LCZ//oc3E+tOC0C
	 NfPu3g3GyRXUplt1fiKDWr7uzfMnhXD7XAjS1ilGEP2Gz53RRI36F/s/vtF0cQaf7Y
	 dJINNcB8hm8tK5aTSIBXLxbodr0YYWKv3/7J/ZVK+jgFW0L2hZIRcs1Wxw7aC4Mulq
	 YtY2XNELPwbxg==
Subject: Re: [PATCH net-next v2 2/2] net: ethernet: ti: cpsw: forward unknown
 VLANs in promiscuous switch mode
From: netdev-bot+sashiko@kernel.org
To: alexander.sverdlin@siemens.com
Cc: netdev@vger.kernel.org, s-vadapalli@ti.com, rogerq@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, kmehltretter@gmail.com,
 haokexin@gmail.com, lgs201920130244@gmail.com, aleksandr.loktionov@intel.com,
 ilias.apalodimas@linaro.org, m-karicheri2@ti.com, grygorii.strashko@ti.com,
 mugunthanvnm@ti.com, linux-omap@vger.kernel.org, linux-doc@vger.kernel.org
Date: Sun, 20 Dec 2026 00:52:48 +0000
Message-ID: <179772796875.3147.12588154467802619005@kernel.org>
In-Reply-To: <20261218171001.2678600-3-alexander.sverdlin@siemens.com>
References: <20261218171001.2678600-3-alexander.sverdlin@siemens.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After suspend/resume, the unknown-VLAN programming this patch
  relies on is never re-applied.
- [Medium] In switch mode, turning on host promiscuous mode now also
  changes forwarding between the external slave ports.
- [Low] The commit message presents the change as a fix for a user-
  visible failure: "This breaks DSA switches with VLAN-based tagging…

--

net: ethernet: ti: cpsw: forward unknown VLANs in promiscuous switch mode

In switch mode the CPSW ALE is VLAN-aware. It drops frames whose VID has
no ALE entry, because the Unknown VLAN register stays at its reset value
of 0. This patch sets the unknown VLAN member list and the (un)registered
multicast flood masks to all ports while the interface is promiscuous and
clears them when promiscuous mode is turned off.

> This breaks DSA switches with VLAN-based tagging protocols, like LAN9303,
> which encodes the source port in the VID: DSA puts the conduit into
> promiscuous mode, but the ALE drops the frames coming from the switch.

[Severity: Low]
This paragraph describes a breakage users can see, but the only trailer
on the commit is Signed-off-by. Should it also have a Fixes: tag, and
perhaps a stable Cc?

The drop comes from cpsw_init_host_port(). It turns on ALE_VLAN_AWARE but
never programs ALE_UNKNOWNVLAN:

	/* switch to vlan aware mode */
	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM, ALE_VLAN_AWARE,
			     CPSW_ALE_VLAN_AWARE);

git blame traces this to commit 3b72c2fe0c6b ("drivers: net:ethernet:
cpsw: add support for VLAN"). The companion commit "net: ethernet: ti:
cpsw_new: pass unknown VLANs to host in promiscuous mode" has no Fixes:
tag either.

The patch also changes forwarding behaviour, so could the message say
whether a backport is intended? If this is net-next enablement rather
than a fix, could the message say that instead of calling the current
behaviour broken?

> diff --git a/drivers/net/ethernet/ti/cpsw.c b/drivers/net/ethernet/ti/cpsw.c
> index 898f2b747739d..3c800de791a99 100644
> --- a/drivers/net/ethernet/ti/cpsw.c
> +++ b/drivers/net/ethernet/ti/cpsw.c
> @@ -150,11 +150,27 @@ static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
>  
>  			/* Flood All Unicast Packets to Host port */
>  			cpsw_ale_control_set(ale, 0, ALE_P0_UNI_FLOOD, 1);
> +
> +			/* Forward packets of VLANs unknown to the ALE */
> +			cpsw_ale_control_set(ale, 0, ALE_PORT_UNKNOWN_VLAN_MEMBER,
> +					     ALE_ALL_PORTS);
> +			cpsw_ale_control_set(ale, 0, ALE_PORT_UNKNOWN_MCAST_FLOOD,
> +					     ALE_ALL_PORTS);
> +			cpsw_ale_control_set(ale, 0,
> +					     ALE_PORT_UNKNOWN_REG_MCAST_FLOOD,
> +					     ALE_ALL_PORTS);

[Severity: Medium]
Does setting these three fields to ALE_ALL_PORTS also forward traffic
between the slave ports for every VID the host has never configured?

The member list and both flood masks now cover slave ports 1 and 2, and
the force untagged mask stays 0. A tagged frame with an unknown VID that
arrives on one slave port is therefore switched to the other slave port
with its tag intact. Before this patch those frames were dropped.

Any privileged local action that sets IFF_PROMISC opens this path, for
example ip link set promisc on, or tcpdump on a packet socket:

cpsw_ndo_set_rx_mode()
  cpsw_ndo_set_rx_mode_work()
    cpsw_set_promiscious(ndev, true)

The commit message points out that known VLANs already span all ports in
switch mode (cpsw_add_default_vlan(), cpsw_add_vlan_ale_entry()). That
only covers VIDs the host has configured, though.

The companion commit "net: ethernet: ti: cpsw_new: pass unknown VLANs to
host in promiscuous mode" keeps the flood masks at the host port in
cpsw_init_host_port_dual_mac():

	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
			     ALE_PORT_UNKNOWN_MCAST_FLOOD, ALE_PORT_HOST);
	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
			     ALE_PORT_UNKNOWN_REG_MCAST_FLOOD, ALE_PORT_HOST);

Would a narrower setting still get the LAN9303 tagged frames to the host
without bridging unknown VLANs between the external ports? One option is
ALE_PORT_HOST for the flood masks, and possibly for the member list too.
Whether that works depends on hardware behaviour that hasn't been
verified.

[Severity: Medium]
Is this programming restored after system resume?

In cpsw.c, cpsw_set_promiscious() is the only function that writes the
unknown VLAN fields. It is only reached from cpsw_ndo_set_rx_mode_work().

On suspend, cpsw_suspend() calls cpsw_ndo_stop(), which calls
cpsw_ale_stop(). On resume, the driver calls cpsw_ndo_open() directly
instead of going through dev_open(), so ndo_set_rx_mode is never called:

drivers/net/ethernet/ti/cpsw.c:cpsw_resume() {
    ...
	for (i = 0; i < cpsw->data.slaves; i++)
		if (cpsw->slaves[i].ndev)
			if (netif_running(cpsw->slaves[i].ndev))
				cpsw_ndo_open(cpsw->slaves[i].ndev);
    ...
}

cpsw_ndo_open() then soft resets the controller and restarts the ALE:

drivers/net/ethernet/ti/cpsw.c:cpsw_init_host_port() {
    ...
	/* soft reset the controller and initialize ale */
	cpsw_soft_reset("cpsw", &cpsw->regs->soft_reset);
	cpsw_ale_start(cpsw->ale);
    ...
}

After that, cpsw_restore() replays only VLANs, MQPRIO and CBS.

ALE_UNKNOWNVLAN might be back at its reset value of 0 after resume, either
from the soft reset or from loss of power domain context. In that case,
won't the DSA conduit keep IFF_PROMISC set while the ALE drops the
unknown-VID frames again? That would last until something else triggers
set_rx_mode.

The code alone doesn't show whether the register actually loses its
value. That depends on what the soft reset covers and on the power
domain.

The companion cpsw_new commit re-applies rx_mode after a switch-mode
change that resets the ALE. ALE_P0_UNI_FLOOD and the NOLEARN settings
already have the same gap on resume. Would replaying the rx_mode or
promiscuous programming in cpsw_resume() cover all of them?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218171001.2678600-1-alexander.sverdlin%40siemens.com
