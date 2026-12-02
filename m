Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201456;
	b=ca0+sQj/tEw/zICBNAD6KV+eJCQXCFgujAOEiThauxil7EqcuUZP4fmw9Au8yGNWbO4q
	 rTsR5DA92C+tAZtOUikadpLL6IvNqKUYkVd4CR/8XpFglJPH9SEZjnWmWsIXeBPGQ6wyj
	 k4Zss15gZ9zkZGmZulH35dl/48GO3Wydb5uGdzkZE8nCxU6lyVRJ7sZQVaO6gscxAKSCk
	 UNYT1Zrb87PYPPFm8Hn1ZFhwbB9ZRsVAy8fydp9ms8+bBIVZI31Pxc2tpfl7be2NMBn9Q
	 tSTSqopK/tXDGA056/tTaH1OSYcZ25LNh2Zuzs2tgYszOybiz3wVLqA5V+wE1V65gXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v1/dh1Ccg5fLqeeJep9Vh4FZE/jELzwQOP1xB4c265U=;
	b=G0G9Nku23v2DUOcZ39V/5HSDB76g00+Iv0Evp0z/RxSGQ5wYJ1D6+QAxqvCqMejQ6b2L
	 Gza605LhdjNUV5nLK4A9rFbIJ8r8wxgB8aZitnQB+4NkmgW1IIc+LjIR8NoGNflqUNWtu
	 r1Pe8N3IweU0qcf8n8cbiV+MUhtMZbCRo8ttM+CIkiervT/ThHynIyOdINzyeuVMDbLSA
	 /Qlcr7jFhVZ86hw8RxprHsfmbC6CWm/dbtPxO+G63SLOoCbzO5+LKZh8ZFogZ+JvPk+jC
	 QUs1cP3hVoWGnCtOS7Jc70cVBbATautqKaRLEEIeb++ym0osQFxxMlNdoRsj3TcbDOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQqtvNBU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8660606A32C;
	Wed,  2 Dec 2026 08:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HQqtvNBU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1671F00935;
	Wed,  2 Dec 2026 08:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201456;
	bh=v1/dh1Ccg5fLqeeJep9Vh4FZE/jELzwQOP1xB4c265U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HQqtvNBUwaUOXDX1VtT6uEWzUggI4px/Yixy05i2pe3CoVCtPe3q1rd6cKEGXgqYO
	 i8j4CtB3RMvIhUyfHJqgORICUqWnM8F8wGlzb0I5zDOkOP30cCrTUciWkdXnIirQ+R
	 G0pDD8n1oxE2NIDI8pVdiYYmNFkAXzhtxOmUs8awpEssOzyVL8BvsP4eRzTnpS302m
	 /HHASB9EF4tja/TFUzjp379gMWcjf2qA8znRiGC+SfYQkeePqPsAA+3Fz+1UOOZ5nn
	 SzMxk1Mx5z52TrOZ/EkPQl0elc31WFO1Ve+4gXjhWhTZYh7AJNDaC0sJbgcDFRQOeH
	 F+6VQatQu5waQ==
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
	Brian Masney <masneyb@kernel.org>
Subject: [PATCH v2 5/6] [RFT] drm/rockchip: dw_hdmi: Convert to of_dev_clk_get_from_provider()
Date: Wed,  2 Dec 2026 09:50:13 +0100
Message-ID: <ccc6bb4c5513cfe02409599163e99f629ee912b6.1796200822.git.geert+renesas@glider.be>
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

The Rockchip Designware HDMI driver uses of_clk_get_from_provider() to
obtain the clock for the HDMI PHY, so the latter shows up as
"deviceless" in the consumer column of the clk_summary file in debugfs.

Fix this by using of_dev_clk_get_from_provider() instead, letting us
pass the consumer device, too.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Brian Masney <masneyb@kernel.org>
---
Compile-tested only.

v2:
  - Add Reviewed-by,
  - Add "of_"-prefix.
---
 drivers/gpu/drm/rockchip/dw_hdmi-rockchip.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/rockchip/dw_hdmi-rockchip.c b/drivers/gpu/drm/rockchip/dw_hdmi-rockchip.c
index b6e154c35e7c290e..82e1cc3a965fc001 100644
--- a/drivers/gpu/drm/rockchip/dw_hdmi-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw_hdmi-rockchip.c
@@ -633,7 +633,8 @@ static int dw_hdmi_rockchip_bind(struct device *dev, struct device *master,
 
 		if (!of_parse_phandle_with_args(np, "phys", "#phy-cells", index,
 						&clkspec)) {
-			hdmi->hdmiphy_clk = of_clk_get_from_provider(&clkspec);
+			hdmi->hdmiphy_clk = of_dev_clk_get_from_provider(dev,
+									 &clkspec);
 			of_node_put(clkspec.np);
 			if (IS_ERR(hdmi->hdmiphy_clk))
 				hdmi->hdmiphy_clk = NULL;
-- 
2.43.0

