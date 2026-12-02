Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201468;
	b=bKp/gIF8Xsx1f0DCzx18tdGKvSWjCZr06TwryA4XNFOohwLhzFQR9O/qmihDthdF76tb
	 h+nQb9T++oJIyoKwNxiUO77wqtRNEziiArxpsLP57jeU1j7pm1pAWG6hO+OZmk/9zieOM
	 m1mU2Btgn1BkTDj/sr3G9RsGmWB0JrGZqJ8L1mUftNd60XZCfmQyGAwZb8vEi0vlpK4fz
	 GtbpKOqeNRJNm0c4sVH/0BgDCYOtsidnb7JAMYt2O8EdHl1lJVQ4+YZKp5VYwCnACJVKr
	 ZduuPFnPSPvdnKOjO/uDDsFyio5qPMVOdKHeN8S5Jr8+mVguej0N9zM25T2mEgNi9Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EzyHOVH5bpBLDKEhidLyWwRB6dGjvAWsPFXGpOkPP1Q=;
	b=spAg2oe8o0aoapFZPRkHWrGfEE+3tcUKP9uTmf/FfegiN+OM3BQl/3KteDv0keU9zm1g
	 /io34XzWrBDLGMBX3pdW15a9Zqxx9RQ276/KSE4jEHCcpgK6A2gN1kZbsX/of+8aAiS0q
	 XJjC0yxvevT08fG8Up4jYo6iW5pWbLY6cA7jqz0DlY4d0JEe0S28b+aj/enA9twnJN6c6
	 qikX2tMyyYbgiYs/HcEiEdnjcfujMi9BEtqqJJLWxXZu9ooakZ4Ov1CeDaqYamxBZr59b
	 JXJ84ROqgAqg9tkljGIvBRyX+31WiMNR4m8BnA5OhLgAna8fSHwUt9Wuu563tWZrHtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6PauUJu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C7B606A6BC;
	Wed,  2 Dec 2026 08:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6PauUJu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12FE21F00A18;
	Wed,  2 Dec 2026 08:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201468;
	bh=EzyHOVH5bpBLDKEhidLyWwRB6dGjvAWsPFXGpOkPP1Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P6PauUJuvunsllbCdhSgi1D3ZLZnU60cROVgghN0yZKnrdUfY9nVIbUBWQJwoepUA
	 6MDiS6L3JR8fBtFxTh5gXxXxfpib7SsdcPGvkOVgu30OeKPD7ltZ1sycuKbe32M8ID
	 xX6qna8zIfNkjRGsFXX+o64pbBMFxpy4y3IdEWbJ9EZAv/wTD7MiHOgkTzT5AJonFo
	 3eVUXGxE3+21wQd4/j2PyTFGQ94vaqe6jS24or2OgbDyNhIJime8EF2xGNB3/svYK5
	 h1ExNxU+xvviw2cSTrAD/TcUxjkom3bSvqaase0PaUGe7q7c1AtVXLoR4QKTcYCp3U
	 HhfsAD+pj6Lcg==
From: Geert Uytterhoeven <geert@kernel.org>
To: Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Russell King <linux@armlinux.org.uk>,
	Paul Walmsley <paul@pwsan.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Sandy Huang <hjc@rock-chips.com>,
	=?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-clk@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	linux-pm@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH v2 6/6] [RFC] pmdomain: renesas: r8a78000: Convert to of_dev_clk_get_from_provider()
Date: Wed,  2 Dec 2026 09:50:15 +0100
Message-ID: <189a3a467ed0aaaf8671afc7fddc9a165b49af8d.1796200822.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796200822.git.geert+renesas@glider.be>
References: <cover.1796200822.git.geert+renesas@glider.be>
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

The R-Car X5H clock domain callback uses of_clk_get_from_provider() to
obtain clocks used for power management, so the latter show up as
"deviceless" in the consumer column of the clk_summary file in debugfs.

Fix this by using of_dev_clk_get_from_provider() instead, letting us
pass the consumer device, too.

Sample clk_summary change snippet on R-Car X5H Ironhide:
    - hscif0 1 1 0 0 0 0 50000 Y deviceless      of_clk_get_from_provider
    + hscif0 1 1 0 0 0 0 50000 Y c0710000.serial of_dev_clk_get_from_provider

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
---
This depends on "[PATCH v7 13/14] pmdomain: renesas: r8a78000: Add SCMI
remapping support"
https://lore.kernel.org/080405b489d4fc780ad319cd09692ca33e039260.1796043912.git.geert+renesas@glider.be/

v2:
  - Add Reviewed-by, Tested-by,
  - Add "of_"-prefix,
  - Fix clk_summary change snippet,
  - Update dependency.
---
 drivers/pmdomain/renesas/r8a78000-mdlc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/renesas/r8a78000-mdlc.c b/drivers/pmdomain/renesas/r8a78000-mdlc.c
index 66192afb627d4ee0..8f65b9511d4bf044 100644
--- a/drivers/pmdomain/renesas/r8a78000-mdlc.c
+++ b/drivers/pmdomain/renesas/r8a78000-mdlc.c
@@ -232,7 +232,7 @@ static struct clk *scmi_get_clk(struct device *dev, struct device_node *np,
 	if (fw_id < 0)
 		return NULL;
 
-	clk = of_clk_get_from_provider(&scmi_spec);
+	clk = of_dev_clk_get_from_provider(dev, &scmi_spec);
 	if (IS_ERR(clk))
 		dev_err(dev, "Cannot get SCMI clock %d: %pe\n", fw_id, clk);
 	else
-- 
2.43.0

