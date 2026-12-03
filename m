Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300060;
	b=luvD/jxiaXc1JJB6+XTHRQx8GQXIhna9+gOcw2AO16ulAkQb6NEi5Kihyq3xYegenGhe
	 YmwiFHPJhlJESJR5K91P+c/otNXZrvdCSYQMYna8yZrKnU7SO+ohxi1Yvcn6KQnLAo71Z
	 DJGQQbSKmXk2X5tL9HJmnD2bUGQeeRMGxUAnnn9OuCwz/VEx4hhh4pLHQ1pN6qden/jyS
	 HN9HUmocYxNmyryX5MOPSxBUVaZw8vgvpTFSSWPsmoe1Dn8KButpL0aX7jdMkvCIu78SK
	 QS30MeMLd0BPa+26BTvo/ES1tWx0OROEehiAqiZgUwVgv3TKslhemM9y3aQapJN9wBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300060;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5HanLDr0tJFXcOTmXejTguEDEte9WV3NPZhkICY/7n4=;
	b=VzrUIksYVcQta/sGhSvVQUxJk5+lGYuV8WyQAp2D3TiGjLvx5ztQlnx8yEDL2sZNShdT
	 odq0Z+ZBNNOpLf+Oerp7MQb1SO4Jfjmp645VCYlcowJ7XtcePMNoB4e+PaiksNy0wWlDV
	 PJomIq7NtPTCoDgce/MDQtWK/YzBO+xual4FWnmXg1vNLpniEi1aKWYs/ri1blpzjNfxd
	 ORB6U8cFriZLh3WOiIJ0BqnAXLrBPwP9KSHfpvwwrP9/ZXWrZGDD0dwSzmpJX9LbNNQ/h
	 fvObLfWwL2h1B8U7ZQZoDUrx6DaLy5dnaNmscvk2KalW9b0OXfFpLsKLuMngq8DB0gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5cORUCW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA287606B1EB;
	Thu,  3 Dec 2026 12:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5cORUCW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796300060;
	b=3slxZ2HFiIIHUjCHCHumpxTFnjebXvRJFPCzg2djZ3l+C8pTG+DZSXJ8bA++Hvd/Wg8W
	 PpYT6YYxQxm14GT9YgEUIR/9LGdPE3Wra8/JJ5VmFXXW2o3vephvT+VNfM3AIc1mU14c7
	 SXcqMmoN6aaOY7rqatuYqhZRAvLMbliKkaHx7yCXy8vzx8wipKUfOPt4WQcHAAS6j0L4m
	 g8cs33EVIA+9ya5EiBEKmzKUNHX/KgHlpuFt4hdcgCrknjV+b6Bot50jF/Ljtewoj0JK0
	 GSe9UQ1XtYFNVJ5Sm377fgt4GSR7KAyHTTZSzS3/E5YWJHWScyOpLvGsXj9CWPBJBUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796300060;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=5HanLDr0tJFXcOTmXejTguEDEte9WV3NPZhkICY/7n4=;
	b=0TlttFjqXUDyrPAs6ug7YxCVgReD4UzE9Oz8u4eBf9UKCbWcAwoctAODMSeB6JHBQf5Q
	 LcjcL5wsV3q80WMeJ/oGzJKgLu8+cAEdmS9FC3XySDAdSf5oZC/yNTnt+UfliGjYEM0Sj
	 AYsDFtDH8eFTFEvcSOtyAp0ChPwSjsi+R5GCqBxCv9BBqcxV8qFaFh5nvDzJ59WhXrEhD
	 Vx7UuJ/QdU7NtZkMUPdhpyp1kM8T9Y4I9XeBmbwcKeH1EzK+/w3fAJqVxVWzsaWk15uar
	 HDkJR6d1IhwHeNzbBd3nJe+YypQJDWcSfVTZ5YXoQODFE73FvHpU/AXAMckSBgyno8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 346C01F00A21;
	Thu,  3 Dec 2026 12:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300060;
	bh=5HanLDr0tJFXcOTmXejTguEDEte9WV3NPZhkICY/7n4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h5cORUCW/aDfrx/KeYkx41Dav1+zFXq3XSL3+/L14tpSad9rS8R7gk+MyoeAhg2EW
	 SxMvtDDXi61Rex/A86FXfISn1vE733O7OF4bI8WGtLgnQdb9OJK4A0ijL29TY0Npjx
	 L0litnMmisu11CZEIpsTiAzucUv/tmNNco6bexSpGeIlgN5XlJ1O++fz5ioxuQtB64
	 TJ22Bt0VruRvyumQyB8qf67CWWPK31Z71ECMwJ9Mx9ZrR7+TbmRmdQ2ngYK5VyOqei
	 3W1rfqazVPjcsH0iB96hVbeLy1B95qo8mpVFO3ABdUcqjRmP6EGe+pqMJUhHuQ30AZ
	 bzJK8y32Za0Sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B747D4F977;
	Thu,  3 Dec 2026 12:14:18 +0000 (UTC)
From: Manuel Janocha via B4 Relay <devnull+manuel.janocha.amperfied.com@kernel.org>
Date: Thu, 03 Dec 2026 12:14:17 +0000
Subject: [PATCH net v4 3/4] net: ethernet: ti: cpsw_ale: serialize control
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
Message-Id: <20261203-cpsw-ale-lock-v4-3-4ecfbc4bb042@amperfied.com>
References: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
In-Reply-To: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
To: Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Roger Quadros <rogerq@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-omap@vger.kernel.org, netdev@vger.kernel.org, 
 Kuniyuki Iwashima <kuniyu@google.com>, 
 Manuel Janocha <manuel.janocha@amperfied.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796300057; l=3326;
 i=manuel.janocha@amperfied.com; s=20261127; h=from:subject:message-id;
 bh=ISXi6sXAFgWfCp3m6WQNXR3S/IwjHpK6u9jNTuoE1lQ=;
 b=C8P7rj1RZD3q+LJu6AWvuLI0MC9mYnF/Bs9rnAUCXKeT2kJ4F9ab1k4tr7iS2nTfnAriLZOS/
 m8w+eMlrnZtD6ub79g7JBXoTDLlhhwff9SmdWaClktt5nEr8yURTMxM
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
 drivers/net/ethernet/ti/cpsw_ale.h | 5 +++--
 2 files changed, 5 insertions(+), 2 deletions(-)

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
index 7276c47ede52..28c1fa8e38a3 100644
--- a/drivers/net/ethernet/ti/cpsw_ale.h
+++ b/drivers/net/ethernet/ti/cpsw_ale.h
@@ -97,8 +97,9 @@ struct cpsw_ale {
 	unsigned long		*p0_untag_vid_mask;
 	const struct ale_entry_fld *vlan_entry_tbl;
 	/* serializes access to the ALE table (index and data registers),
-	 * the VLAN mask mux registers and the writers of p0_untag_vid_mask
-	 * (the RX path reads it without the lock)
+	 * the VLAN mask mux registers, the writers of p0_untag_vid_mask (the
+	 * RX path reads it without the lock) and the control registers
+	 * written by cpsw_ale_control_set()
 	 */
 	spinlock_t		lock;
 };

-- 
2.34.1


