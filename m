Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727968;
	b=nYwc1oT+m+6xFx4bFD/rymM3DcLc4ObTAhCgRayl1yruC7mX7LhCKcSi6+QkWZYdZM9p
	 J/eVwufxv1F2fpalqdHI806RDvSr+5TeWlAD2hghuKPL2VDheeV0LpCA83k47fwaJ007n
	 NxNHvV7BD8Oo1mkfqMNyNLikOIJ46xFyz0VSumYPQN+LdWCa3lcBQKYhgFmaJ2grT5reJ
	 swOFtAY7mBLIpICKeUZqJO4a92ivg81UrQIrJsOAD5k40leo80GdbeEuKBlJJIauPBD2e
	 pkTH2K8hsDYjr4UnzPERi9CaEpFigXHMpwzxAYjjxVH6ZnIlC6FepgzFqKDVvOjrTFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727968;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Rx3XITn+VPeIjiybd1UU86BRkU2SiGTU77pJ9UYF3+4=;
	b=ZzgPUcUhSVEndvPvISVigjmfQNVvea4u1ne3HkUA+vsFAPgrwT8boKcyho+eLuvH1NNW
	 /wsMFf8JVybCOqe5LxdcivhZrrKrbt0C3tqVNlkNchORvoE38Rzow7r1WzSacvwCAW8vw
	 7iBZNNST7J3L0D1vwW+5RQB/FV11tQ7pTNdSKmk9QPbe29RsbHu+YPH18ey2TB7p6e8xX
	 btKMi0GXEcG7MJ7FCKpTj3jycJWRPIFMMupORomqeiCTbvtZy0Hoqva2yevjtTY3nbgmy
	 6vJnb+q9x2Gpl3deCOt6V4EIxzmvYkH1jFPntd3yIhQcscxlUDU2DUQD3Sr5WdvFGkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9iKlF7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4414606A332;
	Sun, 20 Dec 2026 00:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9iKlF7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8078B1F000DA;
	Sun, 20 Dec 2026 00:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727968;
	bh=Rx3XITn+VPeIjiybd1UU86BRkU2SiGTU77pJ9UYF3+4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=m9iKlF7h1A53PHegkOp8t48MeSthlQMihAN4rvAQrCD0XgYwgH4JyFh/APOSAAIB+
	 ec/G/06tgSaP9d4eNNpNaeyXYWHM0M3Qjglh7I7aUH/aD2EZVG+1CPTPLoqG4gs7K3
	 6B+SgNi7gvJIglhBraKVTPEEP5zWsazzzW/m05Nqqn7oYapS8IlD3BHNEfcW626MXu
	 xRk72RumQPwXw/ZNXzPZuhPR2Vp6MQdleYs66KgHphLN8PP+24HpN7nxqgwk9JezRG
	 SQMftWJiJ1OnsHYdTfznRo0K67UlIGYml2xqxg14aCN8rLpsBuDSiStZjwdmtCkxfg
	 LymQQ66JBEQJg==
Subject: Re: [PATCH net-next v2 1/2] net: ethernet: ti: cpsw_new: pass unknown
 VLANs to host in promiscuous mode
From: netdev-bot+sashiko@kernel.org
To: alexander.sverdlin@siemens.com
Cc: netdev@vger.kernel.org, s-vadapalli@ti.com, rogerq@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, kmehltretter@gmail.com,
 haokexin@gmail.com, lgs201920130244@gmail.com, aleksandr.loktionov@intel.com,
 ilias.apalodimas@linaro.org, m-karicheri2@ti.com, grygorii.strashko@ti.com,
 mugunthanvnm@ti.com, linux-omap@vger.kernel.org, linux-doc@vger.kernel.org
Date: Sun, 20 Dec 2026 00:52:47 +0000
Message-ID: <179772796706.3147.11821781796429475636@kernel.org>
In-Reply-To: <20261218171001.2678600-2-alexander.sverdlin@siemens.com>
References: <20261218171001.2678600-2-alexander.sverdlin@siemens.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new Unknown VLAN member state is lost after suspend/resume.
- [High] The patch breaks the hardware port isolation of dual-MAC mode.
- [Medium] The commit message names LAN9303 as the motivating case, but
  the patch only helps VIDs that have no ALE VLAN entry.
- [Medium] Speculative, needs TRM confirmation.
- [Low] The commit message describes a user-visible breakage ("This
  breaks DSA switches with VLAN-based tagging protocols ...") but has no…
- [Low] The new comments contradict the documentation added by the same
  patch: - cpsw_init_host_port_dual_mac() says "Unknown VLANs never…

--

net: ethernet: ti: cpsw_new: pass unknown VLANs to host in promiscuous mode

In dual-MAC mode, this patch makes the ALE Unknown VLAN member list follow
the promiscuous slave ports. Frames with VIDs unknown to the ALE then reach
the host, which DSA taggers such as LAN9303 rely on. It also limits the
Unknown VLAN multicast flood masks to the host port, clears these registers
in switch mode, and re-applies rx mode after a devlink switch mode change.

> diff --git a/Documentation/networking/device_drivers/ethernet/ti/cpsw_switchdev.rst b/Documentation/networking/device_drivers/ethernet/ti/cpsw_switchdev.rst
> index 2f3c43a32bfc2..aa5e6ef78e6bf 100644
> --- a/Documentation/networking/device_drivers/ethernet/ti/cpsw_switchdev.rst
> +++ b/Documentation/networking/device_drivers/ethernet/ti/cpsw_switchdev.rst
> @@ -32,7 +32,11 @@ Dual mac mode
>     So, Ports in promiscuous mode will keep possibility of mcast and vlan
>     filtering, which is provides significant benefits when ports are joined
>     to the same bridge, but without enabling "switch" mode, or to different
> -   bridges.
> +   bridges. Frames of VLANs not known to the ALE are still passed to the
> +   Host on ports in promiscuous mode, which is required e.g. by DSA tagging
> +   protocols encoding the source port in the VID. If both ports are in
> +   promiscuous mode, unknown unicast of such VLANs can be forwarded between
> +   them.

[Severity: Medium]
Does this work for LAN9303 on most boards? lan9303_rcv() in
net/dsa/tag_lan9303.c takes the source port from VID bits 0-1. Frames from
the switch therefore carry VID 1 or 2, optionally with BIT(3) or BIT(4)
set.

In dual-MAC mode, cpsw_port_add_dual_emac_def_ale_entries() makes each
slave's port_vlan a known VLAN. Its members are the host plus that slave,
and the host is in the untag list:

    cpsw_ale_add_vlan(cpsw->ale, slave->port_vlan, port_mask,
                      port_mask, port_mask, 0);

port_vlan comes from ti,dual-emac-pvid. Without that property,
cpsw_probe_dt() falls back to port_id, which is 1 or 2. Most in-tree
am335x/am437x/dra7 board DTs that use ti,cpsw-switch set pvids 1 and 2.

If the VID equals the other slave's pvid, the VLAN is known and the conduit
port is not a member. VID_INGRESS_CHECK still drops the frame, because the
Unknown VLAN member list doesn't apply to known VLANs.

If the VID equals the conduit's own pvid, the frame is accepted. However,
cpsw_rx_vlan_encap() sees p0_untag set for that VID and strips the tag
without setting a hwaccel tag, so lan9303_rcv() can't recover the source
port.

The same applies to any VID that becomes known through ndo_vlan_rx_add_vid
on the other slave.

Should the documentation and the commit message say that the dual-EMAC
reserved VLANs must not collide with the VIDs used by the tagger?

>   - learning disabled on ports as it make not too much sense for
>     segregated ports - no forwarding in HW.
>   - enabled basic support for devlink.
> diff --git a/drivers/net/ethernet/ti/cpsw_new.c b/drivers/net/ethernet/ti/cpsw_new.c
> index 9ea7b6ffc992b..908f418c58720 100644
> --- a/drivers/net/ethernet/ti/cpsw_new.c
> +++ b/drivers/net/ethernet/ti/cpsw_new.c

[ ... ]

> @@ -91,8 +92,10 @@ static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
>  	 */
>  	for (i = 0; i < cpsw->data.slaves; i++)
>  		if (cpsw->slaves[i].ndev &&
> -		    (cpsw->slaves[i].ndev->flags & IFF_PROMISC))
> +		    (cpsw->slaves[i].ndev->flags & IFF_PROMISC)) {
>  			enable_uni = true;
> +			unknown_vlan_member |= BIT(i + 1);
> +		}

[Severity: High]
With both slaves in IFF_PROMISC, the Unknown VLAN member list becomes 0x7
(host plus both slave ports). Can this create a hardware forwarding path
between the two slave ports?

cpsw_init_host_port_dual_mac() limits only the unregistered and registered
multicast flood masks to ALE_PORT_HOST, and the ALE has no unknown-unicast
flood mask. Learning is disabled, and unicast entries are tied to the
reserved VLANs.

So a unicast frame that arrives on one port with any VID unknown to the ALE
passes VID_INGRESS_CHECK and is flooded in hardware to the other slave.
ALE_PORT_UNTAGGED_EGRESS stays 0, so the frame leaves with the sender's
802.1Q tag.

Both slaves are usually promiscuous in the setups cpsw_switchdev.rst
recommends dual-MAC mode for:

  - both ports in one bridge without switch mode
  - each port in its own bridge
  - both ports used as DSA conduits
  - tcpdump running on both ports

In that case, could an L2-adjacent sender on one segment inject tagged
frames into the other segment without the host seeing them? That would
bypass netfilter, ebtables and bridge VLAN filtering.

With both ports in one bridge, the host also receives a copy because
P0_UNI_FLOOD=1, and it may forward that copy again, so frames get
duplicated.

Hardware forwarding also ignores the bridge's STP port state, so a
redundant link isn't blocked for these frames. Learning never makes them
known, so can they loop indefinitely?

Before this patch the member list was 0 and these frames were dropped. The
new documentation mentions this in one sentence, but the same section still
says "segregated ports - no forwarding in HW", and users can't opt in or
out.

Is it intended that dual-MAC mode loses port isolation whenever both ports
are promiscuous?

>  
>  	if (!enable && enable_uni) {
>  		enable = enable_uni;
> @@ -104,6 +107,11 @@ static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
>  		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
>  				     ALE_P0_UNI_FLOOD, 1);
>  
> +		/* Let frames of unknown VLANs pass the ingress check of
> +		 * the promiscuous ports, the flood masks keep them to the host
> +		 */

[Severity: Low]
This isn't a bug, but this comment and the one added to
cpsw_init_host_port_dual_mac() contradict the documentation and commit
message from the same patch:

    /* Unknown VLANs never reach the slave ports, see cpsw_set_promiscious() */

The documentation and commit message both say unknown unicast of unknown
VLANs can be forwarded between two promiscuous ports. Only the multicast
flood masks are limited to the host, and unknown_vlan_member includes every
IFF_PROMISC slave port.

The unchanged "segregated ports - no forwarding in HW" line in
cpsw_switchdev.rst also stops being true in that case.

Could these comments and that line be updated?

> +		unknown_vlan_member |= ALE_PORT_HOST;
> +
>  		dev_dbg(cpsw->dev, "promiscuity enabled\n");
>  	} else {
>  		/* Disable unknown unicast */
> @@ -111,6 +119,9 @@ static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
>  				     ALE_P0_UNI_FLOOD, 0);
>  		dev_dbg(cpsw->dev, "promiscuity disabled\n");
>  	}
> +
> +	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
> +			     ALE_PORT_UNKNOWN_VLAN_MEMBER, unknown_vlan_member);

[Severity: Medium]
This needs checking against the TRM: does the ALE_VLAN_AWARE bit interact
with this register? cpsw_init_host_port() always sets it:

	cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM, ALE_VLAN_AWARE,
			     CPSW_ALE_VLAN_AWARE);

Some CPSW TRMs describe ALE_CONTROL bit 2 roughly as the action taken when
a VLAN is not found: 0 = flood, 1 = drop.

Suppose the hardware applies that drop before, or independently of, the
Unknown VLAN member list and VID_INGRESS_CHECK. Would setting
ALE_PORT_UNKNOWN_VLAN_MEMBER here still let unknown-VID frames reach the
host?

The only other in-tree user of these registers, netcp_ethss.c, programs the
unknown-VLAN fields without setting ALE_VLAN_AWARE, so it doesn't answer
the question. The commit message blames the drop only on VID_INGRESS_CHECK
with a zero member list.

Was this tested on AM335x/AM437x/DRA7 with ALE_VLAN_AWARE set?

>  }
>  
>  /**

[ ... ]

> @@ -1769,6 +1795,14 @@ static int cpsw_dl_switch_mode_set(struct devlink *dl, u32 id,
>  		cpsw_ale_control_set(cpsw->ale, 0, ALE_BYPASS, 0);
>  		cpsw->data.dual_emac = true;
>  	}
> +
> +	/* The ALE has been reset above, restore the promiscuous state */
> +	for (i = 0; i < cpsw->data.slaves; i++) {
> +		struct net_device *sl_ndev = cpsw->slaves[i].ndev;
> +
> +		if (sl_ndev && netif_running(sl_ndev))
> +			cpsw_ndo_set_rx_mode(sl_ndev);
> +	}

[Severity: High]
This restores the promiscuous state after a devlink mode switch. Does the
suspend/resume path need the same restore?

cpsw_suspend() calls cpsw_ndo_stop() for every running ndev, so
usage_count drops to 0. cpsw_resume() then calls cpsw_ndo_open() directly
instead of dev_open(), so dev_set_rx_mode() never runs:

cpsw_resume()
  cpsw_ndo_open()
    cpsw_init_host_port()            /* !cpsw->usage_count */
      cpsw_init_host_port_dual_mac()
        ALE_PORT_UNKNOWN_VLAN_MEMBER = 0
        ALE_P0_UNI_FLOOD = 0
    cpsw_restore()                   /* vlans, mqprio, cbs, flower only */

cpsw_port_add_dual_emac_def_ale_entries() sets ALE_PORT_DROP_UNKNOWN_VLAN
on the slave again. A conduit that is still IFF_PROMISC, such as a LAN9303
DSA conduit, would then drop every unknown-VID frame after resume. This
lasts until something else triggers ndo_set_rx_mode.

P0_UNI_FLOOD was already lost on this path before the patch, and the new
Unknown VLAN member state is lost the same way.

Should rx mode also be re-applied on the resume/open path after
cpsw_init_host_port()?

[Severity: Low]
This isn't a bug, but the commit message describes user-visible breakage
("This breaks DSA switches with VLAN-based tagging protocols ...") and has
no Fixes: tag.

This loop also fixes an older issue that the message doesn't mention.
Before this patch, a devlink switch to dual-MAC transition ran ALE_CLEAR and
then cpsw_init_host_port_dual_mac(), which forces ALE_P0_UNI_FLOOD to 0.
Nothing re-applied rx mode afterwards, so a running IFF_PROMISC port
silently lost unknown-unicast flooding.

Should this carry Fixes: tags, and should the commit message mention the
rx mode restore as a fix, so that stable backporters and the choice
between net and net-next are clear?

>  exit:
>  	rtnl_unlock();
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218171001.2678600-1-alexander.sverdlin%40siemens.com
