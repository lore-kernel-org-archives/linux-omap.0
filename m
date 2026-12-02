Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796207384;
	b=yJxhG8sqsOF6PeojFA2DFQ1rYk1047v9rm8AK9ZXAZVTESlCxEpqLgBJu7PAZ8zSkbZV
	 n9Ll4zVDv7TLwTK5jScOQ0EBBggnf5QUi/bMgNL1rrycKHAsRsfdK5wscebNURLZQjMNn
	 sEjd0cqW6fQQkneLz/bsw/eKEhO7s34wkFqtGuzWUY18A/rMliF5ujL/x/8LuO+onkwTL
	 Wj8CEAZxolJd2SgFnv518p7XVCqZF+XVO6BzYFT+V+PXbpDq3k1XVzhUUqKjxbf69NleV
	 EFt9MxryiHIwXwALwqNDaosZyKLtbu7Pz9qFqGaZWbAXfJPpIxTbzpkumLtJEJEX2Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207384;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6yeYeXrw2a/5t8PS0CuStl0dnGxGe9a2qGqtej1IdZU=;
	b=c8Lvx7O1BosAhCQGKaPABstE/F0SN7m3GXSuCMwElE6tFi3n9iJ7XDev+h3m17+17RIe
	 km2uYfVgrBKujPgmnwQMyaEqMUoEW3AgF29UmDUp4TshVTuQ5hF4t60D8HdfeotBSYTSo
	 T6yCmXB3b1FgvOVXEFh1gBCkkYg7NhEyjt0Zld7JjOKkt5utdLeiZsPUw+Opy78n5hFC/
	 x0rWRg5VI+JgEsZ7ZQ6iCDcVp5OFvV3I7k74SQvlRUobr068IPlxRPOJmSMTJzK01uDZM
	 tTa5iWKTDU5IzfvM2LvT4MYUY41Eksclcdx4tzyZd33SDhlnkacyXPNRTO0HpZJ3hSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYWbha1Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F022606A330;
	Wed,  2 Dec 2026 10:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYWbha1Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796207384;
	b=dBi0Idh6Ou9buWiuChR++IPA4M+YooL33PLv4TeYvdfvItZB+OBGPhkOS1jABa7m1tUD
	 8lsMDQKlXnOHEpsDIOVWAJXwq0PqPfLl6tFqEQ0KnWpJJkRKlVlwTKV/f4DQRnkQ+UFow
	 28HE/skyeq/1TfqLGM5IZ59mg4hHP8Z++UOA+OtqmoSjA973lLo4V1dReik3tE+2peYIo
	 r5kFb1WfP3dpdXICiNR4m5cPNGFUCWheS/uhBa4B1oDmK9yyh4dDFLyc2w+eKalWEqd59
	 /k7/wDo8VxfSTPlhP9CLQiELLQ+5c5Zt02ziQa9u3un7t7wA4sVjAAaP9lAWxPhs3Bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207384;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6yeYeXrw2a/5t8PS0CuStl0dnGxGe9a2qGqtej1IdZU=;
	b=EOE6ISVZ4hOm/vo/OEv/W/KD0CVmfcR5YcXDXn4aW2/ri6zIZTSlnj7LQI3btdA4J2Xx
	 2Fs/gERZj+Lb25VRx5f9N5h63C1xBwj5faLnu2Vef3DGpBLuQozIQ/4PpKW6Uf828ENP/
	 cfbaNro2JEg8LsFzk/G1hRWUL/rG15+rgqz2G3WFKudRMExQtXkyLgmX0ZC9eF6Rg5T7f
	 d0lH0Yx3CLRoN5NwGE7jSNiotqoGJ6m55ll61Wb8q+VDG91lEk43xPuPXJn8HBrgl0/jr
	 fJCR7ZfFs/Vxd56hwIAKsfGo2cOz+p31VCsd/yvyKzrH1/kx24iV0egHObeUCzhl9Gg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BB1F1F0089C;
	Wed,  2 Dec 2026 10:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796207384;
	bh=6yeYeXrw2a/5t8PS0CuStl0dnGxGe9a2qGqtej1IdZU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eYWbha1Y5+FIX9IK/18qyadTkqdkPgeZo5tUqs+WufaCQFlvba33m47Xvuv2srXLy
	 IAlFn2sFGPf4w8T0Vi00Ih+oxCxKIh5gKJyxtuL70eyKbY7DN2OmnvzJ2kOCGsvKsj
	 1H8z7ZZzVPiZ04C5HuvzMhSl6MmDxPsrPhhUlP8BvLACu1F3byCa4GujiE2vOMauBK
	 qEvylaOhqxp3+MAnRvvJiQOhVB0v4j4oCivlR0d5s5nnmMJetL5B2cVxFQO71fRgNE
	 ign6Gk4QeTwlMLRhEeYgoqqiE7iYaOj2vI9Kcwh14+HUZ6p4CeUvTGGhsoCyyknhc3
	 WXhgJ0M/tlpIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EDA5E4F394;
	Wed,  2 Dec 2026 10:29:29 +0000 (UTC)
From: Manuel Janocha via B4 Relay <devnull+manuel.janocha.amperfied.com@kernel.org>
Date: Wed, 02 Dec 2026 10:29:29 +0000
Subject: [PATCH net v3 3/4] net: ethernet: ti: cpsw_ale: serialize control
 register updates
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
Message-Id: <20261202-cpsw-ale-lock-v3-3-b40dc361d6b9@amperfied.com>
References: <20261202-cpsw-ale-lock-v3-0-b40dc361d6b9@amperfied.com>
In-Reply-To: <20261202-cpsw-ale-lock-v3-0-b40dc361d6b9@amperfied.com>
To: Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Roger Quadros <rogerq@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-omap@vger.kernel.org, netdev@vger.kernel.org, 
 Kuniyuki Iwashima <kuniyu@google.com>, 
 Manuel Janocha <manuel.janocha@amperfied.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796207368; l=3201;
 i=manuel.janocha@amperfied.com; s=20261127; h=from:subject:message-id;
 bh=bKLSQY+AgtPmXXM4eWrAf5moDzIke6in43vGWjuXfyk=;
 b=lhUdbygAMnkvf5KqoFGxQ42TM6EkpnjXby10sSv794RYz8ebRv4g0zdysoGgKn6Khzc7pDxLT
 p7lMYs/TGz4ATsGpZjGHdUylsjhoYJIECEgD0VTesQyS4Lo3K1DLvFm
X-Developer-Key: i=manuel.janocha@amperfied.com; a=ed25519;
 pk=DEqXiAa78UfHuuvMWJsylc0F41gl8N+i7WtqrDb4xCQ=
X-Endpoint-Received: by B4 Relay for manuel.janocha@amperfied.com/20261127
 with auth_id=1666
X-Original-From: Manuel Janocha <manuel.janocha@amperfied.com>
Reply-To: manuel.janocha@amperfied.com
Content-Transfer-Encoding: 7bit

From: Manuel Janocha <manuel.janocha@amperfied.com>

cpsw_ale_control_set() updates a control field with an unlocked
read-modify-write of a register that holds other fields as well. Two
concurrent updates of fields in the same register can lose each other's
change.

ALE_PORTCTL holds several fields of one port in a single word. The
am65-cpsw rx_mode path clears ALE_PORT_MACONLY_CAF and can overwrite an
ALE_PORT_STATE write from phylink mac_link_up()/mac_link_down() or from
STP, or the other way round. In the same way cpsw_ale_timer() sets
ALE_AGEOUT in ALE_CONTROL and can overwrite a concurrent update of the
bypass or flood bits in the same register.

This does not depend on the RTNL change named in the previous patch.
The ageout timer runs in softirq context and phylink mac_link_up() and
mac_link_down() are not called under RTNL either, so these updates were
never serialized against each other. The problem was not observed on
hardware, it was found by review while adding the lock for the table
accesses.

Take the ALE lock around the read-modify-write in
cpsw_ale_control_set(). The lock is only taken with spin_lock_bh() and
does not nest with the table functions, none of which calls
cpsw_ale_control_set() with the lock held. All callers run in process
or softirq context with interrupts enabled. cpsw_ale_control_get() stays
unlocked, as it is a single read. The policer index registers are
separate and left alone.

Testing: compile-tested only (arm64 and arm, W=1). The race was not
reproduced.

Tooling: this patch and its changelog were prepared with an AI coding
assistant (Claude).

Fixes: db82173f23c5 ("netdev: driver: ethernet: add cpsw address lookup engine support")
Cc: stable@vger.kernel.org
Signed-off-by: Manuel Janocha <manuel.janocha@amperfied.com>
---
 drivers/net/ethernet/ti/cpsw_ale.c | 2 ++
 drivers/net/ethernet/ti/cpsw_ale.h | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/ti/cpsw_ale.c b/drivers/net/ethernet/ti/cpsw_ale.c
index dc550142ed82..69861d451ce4 100644
--- a/drivers/net/ethernet/ti/cpsw_ale.c
+++ b/drivers/net/ethernet/ti/cpsw_ale.c
@@ -1205,9 +1205,11 @@ int cpsw_ale_control_set(struct cpsw_ale *ale, int port, int control,
 	offset = info->offset + (port * info->port_offset);
 	shift  = info->shift  + (port * info->port_shift);
 
+	spin_lock_bh(&ale->lock);
 	tmp = readl_relaxed(ale->params.ale_regs + offset);
 	tmp = (tmp & ~(mask << shift)) | (value << shift);
 	writel_relaxed(tmp, ale->params.ale_regs + offset);
+	spin_unlock_bh(&ale->lock);
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/ti/cpsw_ale.h b/drivers/net/ethernet/ti/cpsw_ale.h
index f72db771bfa9..8510f1783dc6 100644
--- a/drivers/net/ethernet/ti/cpsw_ale.h
+++ b/drivers/net/ethernet/ti/cpsw_ale.h
@@ -97,7 +97,8 @@ struct cpsw_ale {
 	unsigned long		*p0_untag_vid_mask;
 	const struct ale_entry_fld *vlan_entry_tbl;
 	/* serializes access to the ALE table (index and data registers),
-	 * the VLAN mask mux registers and p0_untag_vid_mask
+	 * the VLAN mask mux registers, p0_untag_vid_mask and the control
+	 * registers written by cpsw_ale_control_set()
 	 */
 	spinlock_t		lock;
 };

-- 
2.34.1


