Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816895;
	b=2J5j4JicW92yyTP38vQt3E98SgQaJXWtRvuaimO/lrVdfGhxVioQQ6vhcZGHwslX6uH3
	 tbv3m8kdw1w7aL6e/Ku+IT4YFZUJCGxQ3r3W8zx0A6f5J+2XCIh8xJeY0rkXfY3Gi6TRj
	 8yMw1NbILjY5zoh3qiE3zD6YwzQl4ZAY8o0xrl2iyBy6HYOZ/7z/DUG6GxcyZb0LsXXf2
	 nhJ2CShqPggXxebDoPFN4dr6HOcAnxbIU08am9dauRcYBM8uauZV/BPd4/ROjvZh8qnMR
	 eAGIkEdcBOWhpng3XjJ7Gp2mexxi7ypOqLokE/ul77jrLvsO2Ds8OJ3XeZ6yKevdyrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816895;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=lC/Bw6qjTqsRU5tBlQoJaS8Vi6i3Mn3vJoAwH8tWWiI=;
	b=NrYzZGbOYoTg/WG+xivH+8Hb/eqsUE4NOq/g9W9SYx0r/9cEIsCeBajqMBVaHRcSbUVs
	 i6XugqNeYOZ27USP21YbC1iPq/HUtu8gqeOWQLIgw+0T8MLoN4qLvlNtYdfsqz0TK1uVT
	 q7S2Z1xJw0ts2U87FLu27AuWgWh7aTZHL7OfH6SXjyLg+2vAiyMylt2qUg1KdLH31ZkSa
	 2v7ENb+16KNX69H+zG8RK8021sLM2+02tbIMdPupU6aldK7kbPXxETMpLeOShxxd/f80c
	 tMpwoBWdIeoBi+4B0AhNtv0/uv0fC6cnavTE3PBddq/dABb1+1s23lwgLgy7SCfWAiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAx1V3rh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FF9606A32F;
	Wed,  9 Dec 2026 11:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAx1V3rh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816895;
	b=FinFXuoG5btk5lNeTtvs5yFHdp1IHOImYVZ30xhqPFBldIRHFwrI68gESbWuYtc5XGAV
	 iyeFan+fsZW7ltrtOF0UwbkSSgQxtJEKrjyJgyc1rpkBBiGH3pTOoHRdhCaIbBmYA3UTZ
	 r5Mz1rJaNHAhq1o+riyIoIayL4sAApiIB8McXtO+9AVx8pqT+IbdnlG6FPDGPOWB9glSP
	 3hGZkr0RmXLFJ4pc//J8anPk1szjKjIrzUwrPSx+AcjuwM/q32AOv51SZvR0RiOB6Jdn/
	 6xuENvfG4hc3u9Gy9VPWSFXlpRmBpvxYYK2JS9D9rjWUoipSCG5gD4M9NnlduTPXttQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816895;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lC/Bw6qjTqsRU5tBlQoJaS8Vi6i3Mn3vJoAwH8tWWiI=;
	b=oJb9783PUheiZqgqWsr+mG9XPrvPkBLCvvezyKdk2boBheXla6v10jJB1umGeUhIWVHF
	 FX4rTTverUzKVCOFJVWmkOXQqooRkSd/UTZZS0t2tjNzW05UbRezUBVi57vC9flJHjM4p
	 8Xlhg2qhDUHpH31EyKH3fcxprAuPrXAn9AA3TWdYQtR1DiMl6sMiPJodkFrOT86uY2PJR
	 EdEGV0sKg1QVivrAn2T+c9Gi93owEdvh0j+RVSmDauhcOF+P4iG595p6n5LR6RiN1jPbC
	 ErAtToMd8MDWTn8IuBpmO9BY6mZgOEj8K/oS0wO2YHrX3Q6PLt820CQN6VifAsP++HQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B96731F00936;
	Wed,  9 Dec 2026 11:48:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816895;
	bh=lC/Bw6qjTqsRU5tBlQoJaS8Vi6i3Mn3vJoAwH8tWWiI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EAx1V3rh1437tKgxX3j/ifTzGdlvkzDXzPEr2v8MLq592eY2TnDiOuTsH6lpXYiZm
	 XRq2koOokc7IEyvGxT74s6yGk6ngFowyKaI2Uuu41BZu2Qllxi2fhU0OxxKJq8/ZBR
	 StCF9BhdAr2gDMb76zyYDmTgUdioXowQFHf5NjjRQp6JkJtu+W+ph4Ii0dhMJ2TWBH
	 NapH9nU+GmKDAll+e0X2gKY/VLhXTY/MZHt/eb9mGFSLjZCUT2or3Bu/nE7/BUvgn4
	 7w6R5SBqrok+ArmcJD3ZrdhlZVAICaR0fVjAw5jvJSrpTJYEGvj0TJybC03ns4Nbxs
	 i/Pwt9x0o0TIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1FAF751886;
	Wed,  9 Dec 2026 11:48:14 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 11:48:13 +0000
Subject: [PATCH net] net: cpsw: don't disable NAPI on early open errors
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-cpsw-open-v1-1-f73f2d064cae@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPw/GWsC/yWMwQqDMBAFf0Xe2cCaoNL+SvGg6VbXQwxZtQXx3
 5va4wzDHFBOwop7cSDxLipLyFCVBfzUh5GNPDPDkm0qSzfjo77NEjmYtnbkrCOioUHuY+KXfK7
 XA4FXdH+p2zCzX38XnOcX5mGzZnIAAAA=
X-Change-ID: 20261209-cpsw-open-7530323000b6
To: davem@davemloft.net, edumazet@kernel.org, andrew+netdev@lunn.ch, 
 kuba@kernel.org, pabeni@redhat.com
Cc: shaozhengchao@huawei.com, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, netdev@vger.kernel.org, s-vadapalli@ti.com, 
 rogerq@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816893; l=2116;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=skIHn40LqhlRT0k96HOoxTbKZvM7sH8uyoQd3rzvKHY=;
 b=7Vpdi0qAicnnY5oHzYx20sJ5lFcM8mg0OpREjiGqx3qjuTptzwtsA2Hohlk7IGe7fiUjOv0Ux
 MQ8dIamPMpAD8PMyL+tqkYN0p/OzJRPfescOMq0e5brsGRtXYIlIbJi
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

cpsw_ndo_open() sets the real number of TX and RX queues first. If
either call fails, it jumps to err_cleanup. When no other port is open
(cpsw->usage_count is 0), err_cleanup does:

	napi_disable(&cpsw->napi_rx);
	napi_disable(&cpsw->napi_tx);

But NAPI is only enabled further down in cpsw_ndo_open(). At this point
both NAPI instances are still disabled, so napi_disable() waits forever
for NAPI_STATE_SCHED to clear and the open hangs.

These failures happen before this open initializes the ports or enables
the shared NAPI instances. Skip the later cleanup and only release the
runtime PM reference, as cpsw_new.c already does for the same two
errors.

Found with a static analysis tool and checked by hand. I haven't hit this
on hardware; it comes from reading the code.

Fixes: 6d47b53fb3f3 ("net: cpsw: disable napi in cpsw_ndo_open()")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on x86_64 (W=1). I don't have the hardware.
---
 drivers/net/ethernet/ti/cpsw.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/ti/cpsw.c b/drivers/net/ethernet/ti/cpsw.c
index 14350ec5b7d0..898f2b747739 100644
--- a/drivers/net/ethernet/ti/cpsw.c
+++ b/drivers/net/ethernet/ti/cpsw.c
@@ -793,13 +793,13 @@ static int cpsw_ndo_open(struct net_device *ndev)
 	ret = netif_set_real_num_tx_queues(ndev, cpsw->tx_ch_num);
 	if (ret) {
 		dev_err(priv->dev, "cannot set real number of tx queues\n");
-		goto err_cleanup;
+		goto pm_cleanup;
 	}
 
 	ret = netif_set_real_num_rx_queues(ndev, cpsw->rx_ch_num);
 	if (ret) {
 		dev_err(priv->dev, "cannot set real number of rx queues\n");
-		goto err_cleanup;
+		goto pm_cleanup;
 	}
 
 	reg = cpsw->version;
@@ -888,6 +888,7 @@ static int cpsw_ndo_open(struct net_device *ndev)
 	}
 
 	for_each_slave(priv, cpsw_slave_stop, cpsw);
+pm_cleanup:
 	pm_runtime_put_sync(cpsw->dev);
 	netif_carrier_off(priv->ndev);
 	return ret;




