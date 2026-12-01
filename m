Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134995;
	b=EtMg07V467wfknHkqsut3ncyEyJW+T+VskUx/4AmjOf4iTnMG8ByEBSR8Jj7hjcitp2k
	 VZ/hTr6uI9RAlhmRKisBckPNr5GF+rnorkmqLoENb0ItQ6DfbjWn5MSISs4KA3YoiLRgb
	 /oo3kt3oNLzT45DImDbu5f0mPvSzdEre7WvUF9bk80WRws8nx9xwbXfKtnfdVPwKnrPV/
	 B+N0libUzafD1JHK9ySqaEhCU8FvPoCjo/g2GpvhzSI8lUO6XCvsVx0IQ4TXU11jZXUuU
	 SBZi4Kf4Yh+Pnk2tgmsqBmeFw9zzoSi5OOsM7Ks4k7cqddZVLbZSqJffoADHaWv5+pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134995;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9f+a97VU+e0dWjet20Z6Odwc+OhpeRc+ESLLsnQm4dQ=;
	b=h+Y+vVkGOvPZxHqipe8H0AqSnwDfxxscLxWMKkQI8550RkVBM0E3FzM6i3ZnwtW8t3Fb
	 jpbVwBE2JE5xPEs44Q9rlDYvkeueSchF4tf9wEP+xUIVQQnL15S4rFf19KIUUl49+M89U
	 R+M81Eq8AH4lFBiep3aLg5C743hFtEaxt8qUU4wXq1h52uKe4ewVDYW6O9DEzDy2RjciW
	 QeNXrdwsX2MS+59Wmf2OdV3ctN2i+Q1rpGzm0DMhVEzSkszYODtTUGRN25xdi+ECDlXfJ
	 ++sz6Mc7dfvDtjMR59ify4S48PIvGfKp9A6JomITZ5FTTbylJuE7GEoIOxbnKTNJsoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hVPU5JUa;
	arc=none smtp.remote-ip=203.205.221.247
Received: from out203-205-221-247.mail.qq.com (out203-205-221-247.mail.qq.com [203.205.221.247])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B3D606A33B;
	Tue,  1 Dec 2026 14:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18B3D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hVPU5JUa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796134984; bh=9f+a97VU+e0dWjet20Z6Odwc+OhpeRc+ESLLsnQm4dQ=;
	h=From:To:Cc:Subject:Date;
	b=hVPU5JUa8Ls2ocby95T0ShKDM0AXnlRRsOx/csRPuYUYKwa4r/+ovASBYIdsWi2hP
	 KG4cVgwTXcBYudl+XOq+6s0bkyyqlEZBgSImc5qO1p5Meba7y2cW8ChO9bC+GRZMpR
	 dloFTzfDBDym7AXoah/TZc6Y+K4sks6o0jDe0df0=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 5C137697; Tue, 01 Dec 2026 22:23:01 +0800
X-QQ-mid: xmsmtpt1796134981t4c5s9z8b
Message-ID: <tencent_1757DD1E485ECDDE2BF777AD450553E8AB0A@qq.com>
X-QQ-XMAILINFO: NxKoLLhE22aT9qC6WtrsKcnGVRpEqz6DMFDjxpybQI9NA3VoXiZi7aoKXehzuW
	 /Z/PpW0fXE0aI+G2YbuJni3aG/atT3zaJmBB0YfohS3A979YR8UnSaEyeJMO9MuIFuzbsE7Fpmwk
	 w01xGOhmneoq8tPBpLn9pDteRVYALNqSlRVIt28X8Mc/oVIdUOxK8bbIK79/EaLJK+tWy5YGc9qx
	 QQXqpyFJDtobBRLt6o7QJiBTev8AUk8lseXzVsv7NYBc0Mz7SCaHnUmBmuNaRW7unoylJyM5DMxG
	 zVMXxoomoJMLqQImx8f+eUYYxwcsyO3x7SOtRKiJjg1+yINsyjWem8ru9ffgIPCRHRl05GrxowAD
	 p3GVxJL3OWCBu8It0vuwHuZMXAc5NHS5KlKPeuQK4ZsLf8V6C5AWspuKC05AeQpNtde6AZfcfOZC
	 8jmoEKmqb/99Zgu1N2IKa8A9B1vTkyVXiI0VkJZW8BiC22Gy22XQeQGSiQYqKSCB7sZPGzrZ1rdH
	 RgcvFe2IY4SO5vkbTQLuG7eOsJBC9bB9mXmyyZVjK3z1fs6VVV54zEzNwdKgnwxAz507I6Ghmo3J
	 vPj0NV7FAnyJtt8Z0wkGXx6ku09jmouglhAx5HjngiV3nuPO4XofZ2rmxpFf7y/S5xGCuqn3Zn80
	 wm5CY3xTdrjQYqSPApCss3V/fIdZrD7YV6OxX/3iX0n7uc6O5BwW4QxSq1Q12QTz4xxvIpRRm+oo
	 RNu6U3bCVWQmFPMT07aGoiGw+8A5RlTzckeFLBMd0f1d0Z/N430QOQjMLoZVXZ9lZeUaXvOCyTOR
	 CvkIO7SuCKXBsQ3GhWux2Hv4bESAsAmOusNSC7Oe2adqPm68az+BbIva1Ob7r+0JNHHACiba1942
	 taiEOYXTxtwZeYa/jWgXhZ16M2mqKvU7FXaQ8y28xRSL3+ERn6uNllSFbOtfR1nDuot8qmMOXWN4
	 V9dq4XS6epQ6eL2HZe4ChrfLyKKi+/qIip/MEw1dFcqeysQPQevmYfaZ3KzM1/CnkXQlnYq9Y3w3
	 /see1lbInvl37JSGlk
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-USESPAMBG: true
From: Yuwei Chen <2522445001@qq.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jarkko Nikula <jarkko.nikula@bitmer.com>,
	Sen Wang <sen@ti.com>,
	linux-sound@vger.kernel.org,
	linux-omap@vger.kernel.org
Subject: [PATCH] ASoC: ti: omap-abe-twl6040: fix device node leak in probe
Date: Tue,  1 Dec 2026 22:23:01 +0800
X-OQ-MSGID: <20261201142301.944-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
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

omap_abe_probe() always takes a reference on "ti,mcpdm" and, when
the property exists, another on "ti,dmic". Each pointer is stored in
both the CPU and platform components of its link, which is still one
reference per property. A missing mclk frequency returns -EINVAL with
those references held, and the success path never puts them.

Release each node with the device. An absent "ti,dmic" still means one
link and takes no reference.

Fixes: 5ef75e710b49 ("ASoC: omap-abe-twl6040: Add device tree support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuwei Chen <2522445001@qq.com>
---
 sound/soc/ti/omap-abe-twl6040.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/sound/soc/ti/omap-abe-twl6040.c b/sound/soc/ti/omap-abe-twl6040.c
index 8004dd428b08..e5ec7ac69df6 100644
--- a/sound/soc/ti/omap-abe-twl6040.c
+++ b/sound/soc/ti/omap-abe-twl6040.c
@@ -208,6 +208,11 @@ static int omap_abe_dmic_init(struct snd_soc_pcm_runtime *rtd)
 				ARRAY_SIZE(dmic_audio_map));
 }
 
+static void omap_abe_of_node_put(void *np)
+{
+	of_node_put(np);
+}
+
 static int omap_abe_probe(struct platform_device *pdev)
 {
 	struct device_node *node = pdev->dev.of_node;
@@ -248,6 +253,11 @@ static int omap_abe_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
+	ret = devm_add_action_or_reset(&pdev->dev, omap_abe_of_node_put,
+				       dai_node);
+	if (ret)
+		return ret;
+
 	priv->dai_links[0].name = "DMIC";
 	priv->dai_links[0].stream_name = "TWL6040";
 	priv->dai_links[0].cpus = link0_cpus;
@@ -263,6 +273,11 @@ static int omap_abe_probe(struct platform_device *pdev)
 
 	dai_node = of_parse_phandle(node, "ti,dmic", 0);
 	if (dai_node) {
+		ret = devm_add_action_or_reset(&pdev->dev, omap_abe_of_node_put,
+					       dai_node);
+		if (ret)
+			return ret;
+
 		num_links = 2;
 		priv->dai_links[1].name = "TWL6040";
 		priv->dai_links[1].stream_name = "DMIC Capture";

base-commit: 3dbdc13bd4b313b3d94c0f719378a4641a39db46
-- 
2.53.0.windows.2

