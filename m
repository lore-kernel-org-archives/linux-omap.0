Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390526;
	b=0eY72NPTY9IHUV+24iL2/JF/20JXeZpD+UVoCLKFC2R2Nr9tcgtotkLeMBGpq1uCDk2F
	 LlueRSA7hjwAptIzevO9eWtYIw59U7uMU56Cgy9L0cr9U7zbzEvrz2ogTIA+xgQ1TZtn0
	 FxCLAJ3EtYsRH/+E2Pk7P6NoIgkTIXEwdnn927JOGt/DJ7ZNhTJMbWSyFuZxoAf85SZHi
	 vfnC5HKtUkHWVwHovxQXdKfeahE3UQQaVNGJYVf5UkbpVjvIyBnvUjkATjlrjXn04AQfk
	 Asz755XdoX/Gu/Wj8DtH39WgMhqHz3M8IFk50IVFYWmLOMZYvu+RF1tiWxPRJHBLhQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390526;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3TcwdsO9bkiUbwPbAriSmvMR7qvVAX5/kKsLJm73QQ8=;
	b=gS7OBH80Te3i5BzUTrJmMNTWYhX39X4A1UyJtLVdrUoAL1vNMDKGU13ydeHDBigT1SjV
	 6VokNIf/Nea8Lvo3Y9rGmXrUT9Z0Y1uIGC4GNefyGjyHDlqAwHOyBQdS8mP3aaDB4uCes
	 y4ok5xhpaOazOkwiZub5dQNFiCn+yLjmOON1zSfIO558geMBV/TvLCsG+hd9jkDHlVBFg
	 CMP73qiVswKoFPkbbvVAnSdn8Rcidsu9xBE4ioNiUI6f0DxgncRw953qBVpgAlNBn6rE/
	 m+vPCJ1ZVl0heEBFgnsEMP8tvDT1ISZ0qCNVDKdovlTxkgwp3VfluCniRxwrixrU/7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hlm54PvN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AE8606A32C;
	Fri,  4 Dec 2026 13:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hlm54PvN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796390526;
	b=sRgpGEJVSTD/IJoCLNXPHtpk82UGta5Fx5AVHGHyYGy/Y0PR97i2zXp+4V8xoTbTMVjl
	 OvkI+ClqPQO4I1FirPPe77+Yy31LOi/OjbfoG7ECqwEs/FNIUC9E7d1/uH1wdMqcSE3VN
	 dwsTD1LmxoGUpryrO3E13KD18qfPXASpO70JVUVl4dJy7QxJ8YtpVwRomHWh3+MVistrn
	 VKsTzOdjtJ2hSr+nAbNdP3vAmVvF6Nyq2Gy88vhQ51uvwxiUzIVaj5xuwB6PI/8Ba/Bb0
	 vgHwEdGuCAIlT9rlmehv4PWyYg+V/4a8IVXJT9BdsDumM8O/TvjcWXoOhSds07RziKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796390526;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3TcwdsO9bkiUbwPbAriSmvMR7qvVAX5/kKsLJm73QQ8=;
	b=xOsNT3CUUprUBf71CqwQIDiawyU1lj68u4nNMkfWUlcCV8jRZku3FvALUUpM90vDLhPv
	 6gqpzjln2w8DeHTc3bcC8XgjWXBi0jMWCNYfSttaKMf2CBFVPcbeslEi6X3X/SmyMsg4t
	 efcpNdTnnIwnYrHuJhJxcE61qYV9u+DPbis2I4mzb6zbhoxCLDOTwNBprfvBriAlltAax
	 JdwkdRRth+AgavLVGQ+z0i+WGRR+SOmFYuJdU+zk6DWwiUK0HAURtODY5aOClGxv+Gane
	 WUWa7yvExeNScQAs5wsBJV4FLb6/2/VMEcUbYYRSrGMUqKAQnANyTh0vxdOyxUgkkHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA0CA1F00931;
	Fri,  4 Dec 2026 13:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390525;
	bh=3TcwdsO9bkiUbwPbAriSmvMR7qvVAX5/kKsLJm73QQ8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Hlm54PvNASipvetqQ8bGJPHCsPCAmb3i0iimFKBq4zBZXU/BxXCDcnY5ZfB6LjmWh
	 mv1/n8LHyoc0utpisZ3i6IXwvp8EOnLD/LS57b31CK0easpOKhp/xAJPxKKpwWwdYR
	 JdOkqaQ9NRObFTCvo33fzSc3Biy8r4X8XnmJm5uQ6z5/AXOcmzxIzoGKGJkeWDhfE0
	 Xx+RdvHEqbAw5axamwLip16wyneoMY1sSHRFaMdy0h6fiI3pPqSavG8u/nwRQ6UPMY
	 pndcICXq8f+uN32TIhJGCJZzIkyA6vkeK4xXryoTvbX8yp5YSV+rp76P0XhWcIqYLd
	 JotEpPw0RcbnQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A1FD4DACF;
	Fri,  4 Dec 2026 13:21:45 +0000 (UTC)
From: Manuel Janocha via B4 Relay <devnull+manuel.janocha.amperfied.com@kernel.org>
Date: Fri, 04 Dec 2026 13:21:43 +0000
Subject: [PATCH net] net: ethernet: ti: am65-cpsw: check the ALE context
 allocation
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
Message-Id: <20261204-am65-ale-context-nomem-v1-1-da25799409c5@amperfied.com>
X-B4-Tracking: v=1; b=H4sIAGa+EmsC/yWMQQrCMBQFr1L+2g9tNFG8inSRpK8aMT+SRCmU3
 t2oyxmYWakgBxQ6dytlvEMJSRoMu478zcoVHKbGpHplBtUf2Eaj2T7APknFUllSROQZ+uSOTk/
 G7qnFz4w5LL/xhQSVxr8sL3eHr98lbdsHnMZbGn8AAAA=
X-Change-ID: 20261204-am65-ale-context-nomem-fe58b7b5d6a3
To: Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Roger Quadros <rogerq@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-omap@vger.kernel.org, netdev@vger.kernel.org, 
 Manuel Janocha <manuel.janocha@amperfied.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796390505; l=1544;
 i=manuel.janocha@amperfied.com; s=20261127; h=from:subject:message-id;
 bh=FnWAFH3D8QfYyFHfkLT5FiBmHObmaUCcsBSm4TrN40U=;
 b=K/B82jpqRARP1FLmMIDxb3ljiOUrdODkzQauKQjgcn9whPyNNalfElnp/vKIoQ3LuajvzWcbO
 kHJXkpbkydJAiZ/RSGMZP6rza7hAIoWVMPWy3l2Qt77DDpFIBHyl5Y4
X-Developer-Key: i=manuel.janocha@amperfied.com; a=ed25519;
 pk=DEqXiAa78UfHuuvMWJsylc0F41gl8N+i7WtqrDb4xCQ=
X-Endpoint-Received: by B4 Relay for manuel.janocha@amperfied.com/20261127
 with auth_id=1666
X-Original-From: Manuel Janocha <manuel.janocha@amperfied.com>
Reply-To: manuel.janocha@amperfied.com
Content-Transfer-Encoding: 7bit

From: Manuel Janocha <manuel.janocha@amperfied.com>

am65_cpsw_nuss_probe() allocates the buffer for the ALE table that
suspend saves and resume restores, but does not check the result. If
the allocation fails, probe succeeds and the next system suspend
writes the ALE table through a NULL pointer in cpsw_ale_dump(), and
resume reads it back through the same pointer in cpsw_ale_restore().

Fail the probe with -ENOMEM instead.

Testing: compile-tested only (arm64, W=1).

Tooling: this patch was prepared with an AI coding assistant (Claude).

Fixes: 020b232f79e9 ("net: ethernet: ti: am65-cpsw: Fix hardware switch mode on suspend/resume")
Signed-off-by: Manuel Janocha <manuel.janocha@amperfied.com>
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index 0ad614582244..08fa397b10ab 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -3639,6 +3639,11 @@ static int am65_cpsw_nuss_probe(struct platform_device *pdev)
 	common->ale_context = devm_kzalloc(dev,
 					   ale_entries * ALE_ENTRY_WORDS * sizeof(u32),
 					   GFP_KERNEL);
+	if (!common->ale_context) {
+		ret = -ENOMEM;
+		goto err_of_clear;
+	}
+
 	ret = am65_cpsw_init_cpts(common);
 	if (ret)
 		goto err_of_clear;

---
base-commit: 3c8881ee98069d3c8a1a0ad1fd6efd726e466297
change-id: 20261204-am65-ale-context-nomem-fe58b7b5d6a3

Best regards,
--  
Manuel Janocha <manuel.janocha@amperfied.com>


