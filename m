Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796885877;
	b=ssaMcO7VYgfrZsWRFy0BoeXxp1zO6mZQ/CSZpIMEB5Wzfbfee+ONaZKG7fTRR0ijz/mK
	 CZB++20qBqyIdU1UOV7ptA9MUV7hPLbDrGmdH6hhelMn8iqP3KHBwduTBBcUp4FFvmr8E
	 PVwcOuxXI3PHr2MsBxTuYzSn6wYV+pgeTCLNY86JYTn8JvzYc1bdbrf+xknEIWsYwxqzM
	 SnaPWXLths7PNsC1MPRNRsmh0pTxroyTd4tu0KlbiKwqYQ/B+1vQFK0m9in2x6GvksNZr
	 ch0HZodPEDeQo+kwvKPlyN4KUWgqu5ee+olQCQbY49V14Dp/LGkuvodnBCTmzMg5J8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885877;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nmBAEvsQikbNWe1qu+be0yF6/ZiwIf2IDYoZUhtGz5E=;
	b=iDNAuQbn17ZKChck6yt5CnLxa4QVh8MvGULz55ejcaWKt6R7Rvl507CGlREhzsOjXVK9
	 7C40o59FYJ5tSvjQvfnW/uWUUdUhTlxrC0RTbfVYGrMBndTQJzHI8EIZWGSDQH0uUmozD
	 XudBeQTeIpGkUNoa8MjrSrZ9fxvVgHmwTwy6HcG6x1vB5fbBRks1IOKFOsQNy+ffRa4Vi
	 L9prcd4SOx5eB65ccL4jty7QI4wMu2M40ejOEGLEYsNlPZNdHoiwErKeS3rgyyM6UFmKe
	 8l6KI9DT6Zm9xQUrJjzUAxBk/Df3Vx4GyY39k3FvxzYE93LEr6X8n16BoqGA4H4HCyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Th/wMNq+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9AF606A31D;
	Thu, 10 Dec 2026 06:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Th/wMNq+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796885876;
	b=CpLpfi+/W56uEiiMAuFYNbHMYnUl60aVfBu3bVy5gAlf7hiZJONkFL68TmqQIlRfLiLR
	 exEi/i5/JuO068oIeQCiwDqItO5bn5nAP2TUfB9edNib+gKpXDfQ7lnGdp1bcRdYD0ywC
	 jHl28Flvssbz4TwXFQsdI9OnVsy6WEyet/6XTaCed2AvCkGrC/lrmwk+7wZCErg/g5qwQ
	 9KgVr4h2CknY+ZExMIpyqEZq+DxRuU6bG4raUE3Am+27Se1hLy8a7Ti0o5kndvdjtByyn
	 C1xf6sVzzfAiLm8htuVRCFsg6ouHogLiK8WxznNf85ej6sVXw4Ri7L8IxQRSBDcyVdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796885876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nmBAEvsQikbNWe1qu+be0yF6/ZiwIf2IDYoZUhtGz5E=;
	b=nqxmPslcXZtUecHhMDjs5woqM8oXBFs6kwE/w3C516PW8D+E7pTJR/hsWu5jBPcRlAyB
	 fBAQaJrpZGGW6f7oEiHXzdJLnApHtF/dgld6Ls8qaIh0AFO9wxj6xWD7+HXUK+VHlF7Qf
	 ALIn8hhCf/4xutV8hbGDaK2D0TygjRL5zp6U71y/i2GKhrpj6QXiJKSYLI+YDMxGV+WPC
	 yco9ba8FBpbbtcXEqFBnadWXG7HHmeUVnMv2/tqRMMCGCwvj0eNDL2wYrMNnHWvTS6aWH
	 3TaqnZpVlNDuu5j4uU0MtFcR+YPQsM2n9nTHKk9cHjgNSqzyHJwudcYHkqSRQmFBV6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29F9D1F00936;
	Thu, 10 Dec 2026 06:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885876;
	bh=nmBAEvsQikbNWe1qu+be0yF6/ZiwIf2IDYoZUhtGz5E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Th/wMNq+hc9KomYSbY3C+4G4tO6W1FZS7JdoxEkmHKKC3AITVIgB8Kzt0NSNJ4p9v
	 iaGpn59jBaoSq5oMqbpw9BKY1F9CPC56NzBE2UpCDqt+Gq2AFVkSFMBHGXtRkmZDxY
	 FzNRFh+I3Cko27+j+N06Bg3hu9zBLVPiBV2kw9vD5/lVj8cFbZjA/bs6F/N1RFEwV6
	 A3sMBrbD0ozwsfotgsOUjkiuwFlZjmIXOk/DJpovzEPoI+m4FYJn10xlO5XW8gj1Mi
	 VEXrboP6r0MT/jfMfgIuNEUFsCKT/5OAvYRKEgve3NgzuxaQ6IaUq28GNHCmnnUGJ1
	 l9FtP6ugzfM2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AAAAC51E19;
	Thu, 10 Dec 2026 06:57:55 +0000 (UTC)
From: Mingjie Shen via B4 Relay <devnull+shen497.purdue.edu@kernel.org>
Date: Thu, 10 Dec 2026 01:57:04 -0500
Subject: [PATCH 1/2] clk: ti: clkctrl: Fix the out-of-bounds write in the
 default clkdm name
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
Message-Id: <20261210-clk-ti-clkctrl-clkdm-oob-v1-1-3f06e4b26fa0@purdue.edu>
References: <20261210-clk-ti-clkctrl-clkdm-oob-v1-0-3f06e4b26fa0@purdue.edu>
In-Reply-To: <20261210-clk-ti-clkctrl-clkdm-oob-v1-0-3f06e4b26fa0@purdue.edu>
To: Tero Kristo <kristo@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Tony Lindgren <tony@atomide.com>
Cc: linux-omap@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mingjie Shen <shen497@purdue.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796885875; l=2102;
 i=shen497@purdue.edu; s=20261208; h=from:subject:message-id;
 bh=M5oxxQF/B6dEG4Gc6zOGB/62N1MHixfEdk0L+SNeSY0=;
 b=aaiLq+W9QVy3/9mJgCnciRVQOgnkr772rugU5ZnoQo6rk8shbuzeGotSYu7GM79sXQyMdGltD
 DRX11oW9uVPB/ZGlHrMRRujq7zNlBaYA0hX0YgaE1h3Ug1+ZbgLYFgB
X-Developer-Key: i=shen497@purdue.edu; a=ed25519;
 pk=rs2rPQlpawFh2T+3EKQj3jd+QRFMHIBWwdxiQd1iiCA=
X-Endpoint-Received: by B4 Relay for shen497@purdue.edu/20261208 with
 auth_id=1790
X-Original-From: Mingjie Shen <shen497@purdue.edu>
Reply-To: shen497@purdue.edu
Content-Transfer-Encoding: 7bit

From: Mingjie Shen <shen497@purdue.edu>

A clkctrl node with neither clock-output-names nor a ti,clkctrl-<name>
compatible gets its clkdm name from its node name.
_ti_omap4_clkctrl_setup() replaces the clkctrl suffix of the node name
with clkdm:

	provider->clkdm_name[strlen(provider->clkdm_name) - 7] = 0;
	...
	strcat(provider->clkdm_name, "clkdm");

It does not check that the node name ends with clkctrl. For a node name
shorter than 7 characters, strlen() - 7 wraps around, and the zero byte
is written before the clkdm_name array. strcat() then writes past its
end.

The dm814x and dm816x clkctrl nodes are named clk and have taken this
path since commit 255584b13834 ("clk: ti: Stop using legacy clkctrl
names for omap4 and 5") stopped setting TI_CLK_CLKCTRL_COMPAT for them.
For each of them, the zero lands 4 bytes before the 4-byte buffer, and
strcat() writes 5 bytes past its end. The resulting clkdm name clkclkdm
matches no clockdomain, so their clocks get no clockdomain.

Give a node whose name does not end with clkctrl no clkdm name.
omap2_init_clk_clkdm() skips the clocks without one, so the clocks of
the dm814x and dm816x nodes named clk still get no clockdomain.

Fixes: 255584b13834 ("clk: ti: Stop using legacy clkctrl names for omap4 and 5")
Signed-off-by: Mingjie Shen <shen497@purdue.edu>
---
 drivers/clk/ti/clkctrl.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/ti/clkctrl.c b/drivers/clk/ti/clkctrl.c
index f779906cc8ef..2e4ff9f32803 100644
--- a/drivers/clk/ti/clkctrl.c
+++ b/drivers/clk/ti/clkctrl.c
@@ -622,8 +622,15 @@ static void __init _ti_omap4_clkctrl_setup(struct device_node *node)
 
 		/*
 		 * Create default clkdm name, replace _clkctrl from end of
-		 * node name with _clkdm
+		 * node name with _clkdm. Without the _clkctrl suffix, there
+		 * is no clkdm name.
 		 */
+		if (!strends(provider->clkdm_name, "clkctrl")) {
+			kfree(provider->clkdm_name);
+			provider->clkdm_name = NULL;
+			goto clkdm_found;
+		}
+
 		provider->clkdm_name[strlen(provider->clkdm_name) - 7] = 0;
 	}
 

-- 
2.56.0


