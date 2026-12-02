Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201445;
	b=5PF6LuG/3kBBqrhL/E3sRJz7+VuUy/7m388pAuhIBcW+Du2eLKryrJegJQLcOwHlFRqA
	 dKatgIuPuFB/ANemAeMnM3v0B+caAXb8VtzSgexVYX+Z3IahKBvp+/j8HI6+jxqxKn02G
	 Of7yhgG5aXcgwd905tAHzKtjw1fHJiwYPaaWMlcKRv3w0shIjUyPUQFu5kpMRXimC6xTm
	 qukgilrhWDEtjTw+Ngr8hYFuUxV1ek8N5PMXxg85vtPF2Q+nybP039087lwMee/CZKC6h
	 9qC4y3M345Ef55cy55lm+LmYu4Ur+W1veetodw/IjCXpCUDNgsVMzyXfQdBzGHS5aNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201445;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2B0Gwrdjd46aq0KsyQQb/6ljPXgFvBnPY5Ul7Awx3hA=;
	b=MH/76whEXJ9SAtVsboc+tcNW8svYX6zWJFNp7nv/xHnDsYO/gcABzVAmCskemLu5zPvx
	 tX0yGmL1Q6nIOfsryGlvfLAzuKVRP2POJZ6x7ZUZ0no1HBb+TMeae4zeEAUPfPDdrkBpm
	 wCP1yXq5xSGbchdSHLho5w/bIy4BYFh0Cw+7/GEdpZRkEPmFzP0YD3Lo8IoYsZeQ86Eou
	 xHN/W3qx4vKKfbk667Ucm+BKFnn7QmI+BOAIFxS9DlfzhECn9HdoDIo221leNgCjMnRdc
	 bsRm0f+TAjft4AqpU0bGg6Yf6jDZW2PSnV4ywrG67K7XvQQEZiIH/VaT0F3BB9brzDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMlTCkj1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EEA606A698;
	Wed,  2 Dec 2026 08:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BMlTCkj1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C8981F00919;
	Wed,  2 Dec 2026 08:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201444;
	bh=2B0Gwrdjd46aq0KsyQQb/6ljPXgFvBnPY5Ul7Awx3hA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BMlTCkj1sKWdhzzvvjFlAYlXio65k21FZ3eRV1YF3qcMHOd8+DRIzPevxHmwue6mP
	 rcfo04ff/IXh8vHu5cJak9LVlq+DkzWz3njF0b9MEwELPgSS2dYF9/2KfFCcIO/Txs
	 j+A4zQKoSo1OMVLFvz4a14EpsUwx2UuWctelpOJbuSH97+Q95UpujkipimVo6zCj/V
	 5VRfk6kq3KrgjFB4a6ETUnnnBDnG1XAnStLvRAYWl+qpsb0k36aQ+JbyMllQO8ZzyI
	 aF+ZrM/BAHu54C+uKHIzSkaW76+a/dWxqKIhumPxxN1w0KsFkNn4y9NuRqpRuNI8s5
	 pk47xB9AKEhuw==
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
Subject: [PATCH v2 2/6] clk: Add of_dev_clk_get_from_provider()
Date: Wed,  2 Dec 2026 09:50:11 +0100
Message-ID: <cab6f09500fb22ae4540e19e35675261feea6697.1796200822.git.geert+renesas@glider.be>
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

Clocks obtained through of_clk_get_from_provider() show up as
"deviceless" in the consumer column of the clk_summary file in debugfs.
Add a new variant of_dev_clk_get_from_provider() that also takes a
consumer device, so callers can provide it, and the consumer's name will
be shown in the clk_summary output.

Reimplement of_clk_get_from_provider() on top of
of_dev_clk_get_from_provider().

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Brian Masney <masneyb@kernel.org>
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
---
v2:
  - Add Reviewed-by, Tested-by,
  - Add "of_"-prefix,
  - Add missing "the".
---
 drivers/clk/clk.c   | 11 +++++++----
 include/linux/clk.h | 10 ++++++++--
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 858f4d60ed2d97c4..4f63967250573046 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -5377,20 +5377,23 @@ of_clk_get_hw_from_clkspec(struct of_phandle_args *clkspec)
 }
 
 /**
- * of_clk_get_from_provider() - Lookup a clock from a clock provider
+ * of_dev_clk_get_from_provider() - Lookup a clock from a clock provider
+ * @dev: clk consumer device
  * @clkspec: pointer to a clock specifier data structure
  *
  * This function looks up a struct clk from the registered list of clock
  * providers, an input is a clock specifier data structure as returned
  * from the OF phandle parser.
  */
-struct clk *of_clk_get_from_provider(struct of_phandle_args *clkspec)
+struct clk *of_dev_clk_get_from_provider(struct device *dev,
+					 struct of_phandle_args *clkspec)
 {
 	struct clk_hw *hw = of_clk_get_hw_from_clkspec(clkspec);
+	const char *name = dev ? dev_name(dev) : NULL;
 
-	return clk_hw_create_clk(hw, NULL, __func__, NULL);
+	return clk_hw_create_clk(hw, name, __func__, NULL);
 }
-EXPORT_SYMBOL_GPL(of_clk_get_from_provider);
+EXPORT_SYMBOL_GPL(of_dev_clk_get_from_provider);
 
 struct clk_hw *of_clk_get_hw(struct device_node *np, int index,
 			     const char *con_id)
diff --git a/include/linux/clk.h b/include/linux/clk.h
index db9cf184fd999b85..c4c55c91cb8316a5 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -1261,7 +1261,8 @@ static inline struct clk *clk_get_optional(struct device *dev, const char *id)
 #if defined(CONFIG_OF) && defined(CONFIG_COMMON_CLK)
 struct clk *of_clk_get(struct device_node *np, int index);
 struct clk *of_clk_get_by_name(struct device_node *np, const char *name);
-struct clk *of_clk_get_from_provider(struct of_phandle_args *clkspec);
+struct clk *of_dev_clk_get_from_provider(struct device *dev,
+					 struct of_phandle_args *clkspec);
 #else
 static inline struct clk *of_clk_get(struct device_node *np, int index)
 {
@@ -1272,10 +1273,15 @@ static inline struct clk *of_clk_get_by_name(struct device_node *np,
 {
 	return ERR_PTR(-ENOENT);
 }
-static inline struct clk *of_clk_get_from_provider(struct of_phandle_args *clkspec)
+static inline struct clk *of_dev_clk_get_from_provider(struct device *dev,
+						       struct of_phandle_args *clkspec)
 {
 	return ERR_PTR(-ENOENT);
 }
 #endif
+static inline struct clk *of_clk_get_from_provider(struct of_phandle_args *clkspec)
+{
+	return of_dev_clk_get_from_provider(NULL, clkspec);
+}
 
 #endif
-- 
2.43.0

