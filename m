Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798049742;
	b=oy0PgE6xZtvdatjlsthwyaTI5kd4sTZ342jKffmcU4Hp/5lHFlk5odm9Sb7oAr2+/v36
	 hn31TS1XwxTtb6xc/5mF2vjYS3AFy7ofRxQ19FRU0ZyqhrMBQsOcGRvt1Y1NE1OcLAtlW
	 7cKzDaXfaXJOD5J3CbAEIhxHqtDc/wZMUNdOaGxPF7hafXe+Bgql48zEwsv4QEjodIvV7
	 WTlYvxMU50O4VyJLowK5GPw34DRug+4GAz7dvZn5JrkI31dcnVi572yWhADW7eU94tJLi
	 5OWkL4Kz4oY4ozb/xhS7aFwCyYTcylm5DHeyGOQrw2Bnr+pl5lCdDW7ha03Zo5lFWTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049742;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7KASeMqH7OzBLQX/0l12v6zYrz1P1VgaSBAat1OMzsU=;
	b=Gqyqv3WvpZj8yyF8MCR/cMHYm5YlQ1gbutuejT9A9BGpSSY3G+ueGuESjqwl5V9OWrKP
	 Pa5MRMdBCrFWB1KA4CDqU85gQomKq5++icRM2yK8BvcANV1gjTtxIhJq4xTgxEiMo9EIc
	 MlUuckUhP+lzaqT7NibpJfgJowFZTBVgadwFv4QHuQpuEMxFBki5BDl4hkPC4wOl8xN4L
	 ZQb/3RogcSwuW1mQd7ieWaauHF0IDsgb0NjFqVqQRdKuJkdsWbphDZDNCmmWCXHj/2tXq
	 MiZA8Nqd7zdgEFZpfREJehYj1Ih/9a28zoYpcAQjBM/g/RKRmMa2cUWyCn1/MJp0ilA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PE0XAn6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F5A606A338;
	Wed, 23 Dec 2026 18:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PE0XAn6o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798049742;
	b=KDs51NkVJn9b8JRcspLhrhvbG/DmJ6VjXFaADkJxi9wlcGQHrxREdvHKI8ptYO9ri+ad
	 xk1tShgrA2fP4Bk3+xI+FDOyyTwj+KnE8j09skkMpTelZIhRCkeZowHPAGMU11DA1vjVz
	 urqhNYaItL9mBbV/fHQ0gKeL5f2lcqqqJdMkv+M2B7bP1+OU8oEgVrLyG07jJsAhtpRmM
	 9Zzb7KnsGPHCg8kgUiV9kKacbAWjbbGWSDKVRxy3XnRR7i3Tpiy2tjP/oA3zWB9JtEMeU
	 Wb/qTsJsv+St8gB1mg0I9vL3XPtaxGAEj41VZ6swRi64MNXO4vlGA9BWS1RT9sskSsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798049742;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7KASeMqH7OzBLQX/0l12v6zYrz1P1VgaSBAat1OMzsU=;
	b=kdIlV8nqeS3Qfgx9y0ikCBu7A0FIQnoBw+WBfaW1fWnmrcffvXqZJBDIJcSvnV+VCo1O
	 JC9IUPFrcvPUHD0ccGvCc+GNRc9Itvu8NmAgG6Z7kWLi6ZudOQKj33MmyJoSM93+/Oc5R
	 PoiW94ZCJPwcd/xGWcXFWr3CI/7RsujRHYB/WncBzHnKQu0OxHI5cxqJREwNPY/kJDNX7
	 PBZwY+pR9leBqmku8CDPm3mNCG1NzPWTJt7ETlbHJDA//O/zYnbe6+I1GzchlBBwITgmo
	 bxh2D63SJJ+9U7zKXEYkk1UisfxikhYh+EWMhkeHZ9IVZn7ObokqbWjWZ8YZjGy750Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 05D371F000D9;
	Wed, 23 Dec 2026 18:15:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049742;
	bh=7KASeMqH7OzBLQX/0l12v6zYrz1P1VgaSBAat1OMzsU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PE0XAn6oDQcf22MrUvOlDQZCB49iepwDydli7pbRQOOZ0Q3jm6R/gDEMLIn5hnMAS
	 Mc7e04EjCHIcOSOY1RvX+qQyWMhXc3D6rz2D7btB+L9x8amKdq1m1f2RlG2BPdocTu
	 +sxgs+IRJ30cNFZSE/cADqytCXh+dRnUBpwHkZV99c3zui0zb72yPdJAEc7kywu44X
	 y7zN50jlxsMoS2LyylfaQWNH7EiYptaWwN1GrlflpikD+OLZJw9Qxd5xEBjryk6Fyd
	 I/JrCCGOyjsWnYwVUoR0a6X4xrmdJc5F7v195rHBblH0aVyUjRjB8RSwZdrxX++G0x
	 5fVgK/Ax269bA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 860C4570D9;
	Wed, 23 Dec 2026 18:15:41 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 12:15:42 -0600
Subject: [PATCH net] net: davinci_emac: do not return NETDEV_TX_BUSY after
 a failed pad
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
Message-Id: <20261223-kbug-l3935-v1-1-93078973a892@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAM0PLGsC/yWMTQqDMBQGryLfugFNrD+9irhI9KlPJUqipSDe3
 VSXMzBzwJNj8vhEBxx92fNiAySvCM2gbU+C28CQscwSKZWYzN6LWZXqLUqVat3lpi1yjRCsjjr
 +3bMKljbUj/S7GanZ/huc5wUcN+ZBcwAAAA==
X-Change-ID: 20261223-kbug-l3935-934aaf7bd87a
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Roger Quadros <rogerq@kernel.org>, linux-omap@vger.kernel.org, 
 netdev@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798049741; l=1584;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=MDD9t+SJy4snFTQ5atrhkFDiXDuyHYqDcdZMhedvLl0=;
 b=P3C2iPCQUmqb49nGwzoNw+cSDWPixBP/1/dIE72CzwI8MQT4mbwgJXnNKcSJiRFwvucu73MYc
 KfZe9j43u9KAy3z5rGpXwTDUfeZVT19Gc3qMegopAF2Jqq5QK/SSZ8R
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

When skb_put_padto() fails it has already freed the skb, but
emac_dev_xmit() jumps to fail_tx and returns NETDEV_TX_BUSY, so the
core requeues the freed skb: a use-after-free and later a double free.
Count the drop and return NETDEV_TX_OK instead.

Found by a static analysis tool.

Fixes: 3ef0fdb2342c ("net: davinci_emac: switch to new cpdma layer")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/ethernet/ti/davinci_emac.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/ethernet/ti/davinci_emac.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/ti/davinci_emac.c b/drivers/net/ethernet/ti/davinci_emac.c
index 379f2ef98b0a..f4d7e0b0f28a 100644
--- a/drivers/net/ethernet/ti/davinci_emac.c
+++ b/drivers/net/ethernet/ti/davinci_emac.c
@@ -964,7 +964,8 @@ static netdev_tx_t emac_dev_xmit(struct sk_buff *skb, struct net_device *ndev)
 	if (unlikely(ret_code < 0)) {
 		if (netif_msg_tx_err(priv) && net_ratelimit())
 			dev_err(emac_dev, "DaVinci EMAC: packet pad failed");
-		goto fail_tx;
+		ndev->stats.tx_dropped++;
+		return NETDEV_TX_OK;
 	}
 
 	skb_tx_timestamp(skb);

---
base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
change-id: 20261223-kbug-l3935-934aaf7bd87a

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


