Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201438;
	b=DStoZldZOdxCFGzEUqp0FSqbiGYSZEAvv7leS5E2ekQ/qqw4F8MzgZ6lPv6kOpKCViEK
	 s/1ch4VYUSfeg5Mhg+wpG+4pBbUBpy4ID564Q+yHYm5KMXxENkmp5uNhtAgTtjKoxCGPe
	 GBy4TbkxuQumaLNzFG1x3JuA1Y9d4mHbAO6Gyf9CQy6d1X3+w8YHaUhHansrZCE2fomjM
	 BS2vLLVvSy9xiC4Trm5WAhEW05rY+bOxRh64wBuA254/FZSk9c/z6f/P2K1dIoqtM8NOU
	 W2uG14sLW4TdqyHMWJzRu42bpIV2IJ4M0sCJFyhNr2y6G+4gWkDXhiizZ/fpHVNmASQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YhVSX1EOgyKGrVK7ecb05pz0N152mhawKiQo5WsXcBM=;
	b=uqe10HGoiwRR7pd6aNuCfcTuJRs6LLqmkI3HlDvwtvzPlKsMySHknB6wXQjtji/LWJuy
	 CkqGW8/N8tAMQSguui7Ge03o2w5nO4e8cJc9mhMqpmavKaoRpobm/8gAEGqSkfREAiMAB
	 WrWM8XMS+JNGenyYM1nLIyR5l5UsHkDliXDsQXxYSKHWJE01yH1+TBtzDMquYJ0vhCRiZ
	 Nrlusjo/vECMl57dvR7Or7OhLMr0e/INVUqu0VCO8fEHSsN9My5w3iFjApHSS37WHfcO3
	 ehGWZ/ncUwQSXacfOM4qa6GUr3zMsf+6s4NzuWVouUGMn/B4K/IHSGWMXc7E3RDxCyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQ1deFPx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D3C606A69F;
	Wed,  2 Dec 2026 08:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQ1deFPx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEF4D1F00893;
	Wed,  2 Dec 2026 08:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201438;
	bh=YhVSX1EOgyKGrVK7ecb05pz0N152mhawKiQo5WsXcBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cQ1deFPxElrOVb2cVXGFGCwKWranrTR5PXN5Dv4SRyutVK1h/7+S9Jx8bgmeRlW6S
	 wIZ01mW7VJ8qUo7KxB8VSCJ2CCRhMo02AOmMTEcVaccwz5zFAUy7cib2a7jx7/I7wJ
	 w4IBy7N5CCQ3ngHliTITSgR/c011T0prm/69+J8jaPFdLGs+Jx5JiBkLJjBqZzn/8B
	 mDhZJQtbNSLb+PPDlA2/sXhqsr7FApWVQSAzlgPggirJCBtdjl/ntg+UABh4jODmjF
	 Q3+ue8iQ5dmZ2Vmp4YVN94z6N8vR3NhAltBAnd0pYefwPww2L9JLkWsvRpg4epMzSs
	 gOvPybhcMeJ1A==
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
	Brian Masney <masneyb@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Subject: [PATCH v2 1/6] clk: Remove unused clk.dev
Date: Wed,  2 Dec 2026 09:50:10 +0100
Message-ID: <97601ff01620b62b892ebffacfe66a9b6d43b754.1796200822.git.geert+renesas@glider.be>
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

This basically reverts commit efa850487a6b6742 ("clk: Inform the core
about consumer devices").

This commit added a struct device pointer member to struct clk and a
parameter to clk_hw_create_clk(), but the new member was never used
beyond setting.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Brian Masney <masneyb@kernel.org>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
---
v2:
  - Add Reviewed-by, Tested-by.
---
 drivers/clk/clk.c    | 14 +++++---------
 drivers/clk/clk.h    | 11 ++++-------
 drivers/clk/clkdev.c | 14 ++++----------
 3 files changed, 13 insertions(+), 26 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 673eac47450b1e1c..858f4d60ed2d97c4 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -160,7 +160,6 @@ struct clk_core {
 
 struct clk {
 	struct clk_core	*core;
-	struct device *dev;
 	const char *dev_id;
 	const char *con_id;
 	unsigned long min_rate;
@@ -4249,7 +4248,6 @@ static void free_clk(struct clk *clk)
 /**
  * clk_hw_create_clk: Allocate and link a clk consumer to a clk_core given
  * a clk_hw
- * @dev: clk consumer device
  * @hw: clk_hw associated with the clk being consumed
  * @dev_id: string describing device name
  * @con_id: connection ID string on device
@@ -4259,9 +4257,8 @@ static void free_clk(struct clk *clk)
  * consumers. It connects a consumer to the clk_core and clk_hw structures
  * used by the framework and clk provider respectively.
  */
-struct clk *clk_hw_create_clk(struct device *dev, struct clk_hw *hw,
-			      const char *dev_id, const char *con_id,
-			      struct module *owner)
+struct clk *clk_hw_create_clk(struct clk_hw *hw, const char *dev_id,
+			      const char *con_id, struct module *owner)
 {
 	struct clk *clk;
 	struct clk_core *core;
@@ -4274,7 +4271,6 @@ struct clk *clk_hw_create_clk(struct device *dev, struct clk_hw *hw,
 	clk = alloc_clk(core, dev_id, con_id);
 	if (IS_ERR(clk))
 		return clk;
-	clk->dev = dev;
 
 	/*
 	 * Pin the provider module only when the consumer lives in a different
@@ -4303,7 +4299,7 @@ struct clk *__clk_hw_get_clk(struct clk_hw *hw, const char *con_id,
 	struct device *dev = hw->core->dev;
 	const char *name = dev ? dev_name(dev) : NULL;
 
-	return clk_hw_create_clk(dev, hw, name, con_id, owner);
+	return clk_hw_create_clk(hw, name, con_id, owner);
 }
 EXPORT_SYMBOL(__clk_hw_get_clk);
 
@@ -5392,7 +5388,7 @@ struct clk *of_clk_get_from_provider(struct of_phandle_args *clkspec)
 {
 	struct clk_hw *hw = of_clk_get_hw_from_clkspec(clkspec);
 
-	return clk_hw_create_clk(NULL, hw, NULL, __func__, NULL);
+	return clk_hw_create_clk(hw, NULL, __func__, NULL);
 }
 EXPORT_SYMBOL_GPL(of_clk_get_from_provider);
 
@@ -5420,7 +5416,7 @@ static struct clk *__of_clk_get(struct device_node *np,
 {
 	struct clk_hw *hw = of_clk_get_hw(np, index, con_id);
 
-	return clk_hw_create_clk(NULL, hw, dev_id, con_id, NULL);
+	return clk_hw_create_clk(hw, dev_id, con_id, NULL);
 }
 
 struct clk *of_clk_get(struct device_node *np, int index)
diff --git a/drivers/clk/clk.h b/drivers/clk/clk.h
index 5009380863a9dc6f..ba23700149de0445 100644
--- a/drivers/clk/clk.h
+++ b/drivers/clk/clk.h
@@ -5,8 +5,6 @@
  */
 
 struct clk_hw;
-struct device;
-struct of_phandle_args;
 
 #if defined(CONFIG_OF) && defined(CONFIG_COMMON_CLK)
 struct clk_hw *of_clk_get_hw(struct device_node *np,
@@ -22,15 +20,14 @@ static inline struct clk_hw *of_clk_get_hw(struct device_node *np,
 struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id);
 
 #ifdef CONFIG_COMMON_CLK
-struct clk *clk_hw_create_clk(struct device *dev, struct clk_hw *hw,
-			      const char *dev_id, const char *con_id,
-			      struct module *owner);
+struct clk *clk_hw_create_clk(struct clk_hw *hw, const char *dev_id,
+			      const char *con_id, struct module *owner);
 void __clk_put(struct clk *clk);
 #else
 /* All these casts to avoid ifdefs in clkdev... */
 static inline struct clk *
-clk_hw_create_clk(struct device *dev, struct clk_hw *hw, const char *dev_id,
-		  const char *con_id, struct module *owner)
+clk_hw_create_clk(struct clk_hw *hw, const char *dev_id, const char *con_id,
+		  struct module *owner)
 {
 	return (struct clk *)hw;
 }
diff --git a/drivers/clk/clkdev.c b/drivers/clk/clkdev.c
index 919fc680ae4dd6ec..e963f878290564da 100644
--- a/drivers/clk/clkdev.c
+++ b/drivers/clk/clkdev.c
@@ -83,17 +83,11 @@ struct clk_hw *clk_find_hw(const char *dev_id, const char *con_id)
 	return hw;
 }
 
-static struct clk *__clk_get_sys(struct device *dev, const char *dev_id,
-				 const char *con_id)
+struct clk *clk_get_sys(const char *dev_id, const char *con_id)
 {
 	struct clk_hw *hw = clk_find_hw(dev_id, con_id);
 
-	return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
-}
-
-struct clk *clk_get_sys(const char *dev_id, const char *con_id)
-{
-	return __clk_get_sys(NULL, dev_id, con_id);
+	return clk_hw_create_clk(hw, dev_id, con_id, NULL);
 }
 EXPORT_SYMBOL(clk_get_sys);
 
@@ -105,10 +99,10 @@ struct clk *clk_get(struct device *dev, const char *con_id)
 	if (dev && dev->of_node) {
 		hw = of_clk_get_hw(dev->of_node, 0, con_id);
 		if (!IS_ERR(hw) || PTR_ERR(hw) == -EPROBE_DEFER)
-			return clk_hw_create_clk(dev, hw, dev_id, con_id, NULL);
+			return clk_hw_create_clk(hw, dev_id, con_id, NULL);
 	}
 
-	return __clk_get_sys(dev, dev_id, con_id);
+	return clk_get_sys(dev_id, con_id);
 }
 EXPORT_SYMBOL(clk_get);
 
-- 
2.43.0

