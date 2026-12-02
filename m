Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201463;
	b=T7Z8+CF29sZ/nV48ogudNn7hCcrkE28HfKucv8uWhflj/VKpNzbLEUtTD2HaeaV11CEY
	 52y+Z3wbUvXBnGzQdEX0tqPPbITGmjLTFR7UtAC3euvvIi5mSnjbQJTiydhe/7fAHMIBP
	 5b5xrisXPYhvctU314rBBd4F1qQ8WNiZCV4l6Ua0SXJkMk/zq9UQOwCgJJ3TiAxA6LA3y
	 qwt2qGoS5nyjhiQJImH/An1HiDOeCCbEIpnd3RhUbF83dGmknoLdwA/CYU4rEyXiSKtL/
	 PF98TVp7zKDsznBb/JA4iw+HZ7inDN92K+R4LM+RODF+La7NuE4XEfkjG4e286SKxaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CzbQZyrzcYgiuugQn8VsXHWmGpTGL8U95ZUlKel91NY=;
	b=stlW0yZsQMdfkPGjlQm9i67UfvsWDUM58xNot4eNv2CyQb5oN/TKDeWIK90BBhqFsgrx
	 CtAgMrZ3s/g73hjZnrIpg45USa6iSSE9iD0PUiyFXO25/01Fxl1TjNXKZ0KmdG7vRFzzi
	 VeeAoYMlLlrPQDjW3FvGtRjQfoSyEbqKA8UTxjnlFjX6X5CVgYxTfe5ZP50wqrUYUULQP
	 74M39ROkLmUpDPN1ZgE7yxYkem3GUj6D+2av6CTumqrIYHrT3WlEpTVUVH5m6IDjRf07Y
	 yxDe/xxZYeqdl4FN5PRulsj3fkUEwLp+TiTeUF/aQfHmc8K6h5H8ZgPfW213p9IClaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJbMbsCt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26360606A33C;
	Wed,  2 Dec 2026 08:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJbMbsCt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6805E1F00931;
	Wed,  2 Dec 2026 08:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201462;
	bh=CzbQZyrzcYgiuugQn8VsXHWmGpTGL8U95ZUlKel91NY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hJbMbsCt7gBdflWNVlOlhnSEP4BrlSqUbH/12TJTXQmhcK6dkmgM8M/oFKw5vQWk0
	 r58O2TC5QJdJpFT4nQaHnAX8to+sIqGnJeQwabhlGVtTUlJ8U1u6H2904a44bxFkZG
	 PVf8UIf3yvp+LG6P21G5vRg4pJRg660rMDKGj6anuLo0JOd3WrjfrQ40Ux4PmUo58H
	 TYkTskBzZuSq0nUWJN1Nnnh0LRfuASEYqogv+cmQTR8zbpgfjqdivs93YvQCnpa8qH
	 JwM6/8tjmuCMIOm/Jy6bgWkiWYAx8S1zBwrR4+0GLLNusXP6WexqDYTJMXXVYPSneZ
	 c3KR9QXnZW/mw==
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
Subject: [PATCH v2 4/6] [RFT] ARM: OMAP2+: Convert to of_dev_clk_get_from_provider()
Date: Wed,  2 Dec 2026 09:50:14 +0100
Message-ID: <36ab47047517636e06b3711c728e041032a321de.1796200822.git.geert+renesas@glider.be>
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

OMAP2+ clock handling uses of_clk_get_from_provider() to obtain clocks
used for power management, so the latter show up as "deviceless" in the
consumer column of the clk_summary file in debugfs.

Fix this by using of_dev_clk_get_from_provider() instead, letting us
pass the consumer device, too.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Brian Masney <masneyb@kernel.org>
---
Compile-tested only.

The first change is probably OK.  The second change may fail if anything
in the oh->od->pdev->dev chain is not available yet at this point.

v2:
  - Add Reviewed-by,
  - Add "of_"-prefix.
---
 arch/arm/mach-omap2/omap_device.c | 2 +-
 arch/arm/mach-omap2/omap_hwmod.c  | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mach-omap2/omap_device.c b/arch/arm/mach-omap2/omap_device.c
index 77a75b0b9ae69c85..b090f078a4e28a55 100644
--- a/arch/arm/mach-omap2/omap_device.c
+++ b/arch/arm/mach-omap2/omap_device.c
@@ -73,7 +73,7 @@ static void _add_clkdev(struct omap_device *od, const char *clk_alias,
 
 		clkspec.np = of_find_node_by_name(NULL, clk_name);
 
-		r = of_clk_get_from_provider(&clkspec);
+		r = of_dev_clk_get_from_provider(&od->pdev->dev, &clkspec);
 
 		rc = clk_register_clkdev(r, clk_alias,
 					 dev_name(&od->pdev->dev));
diff --git a/arch/arm/mach-omap2/omap_hwmod.c b/arch/arm/mach-omap2/omap_hwmod.c
index cde357acf038844d..a3c87effa276e897 100644
--- a/arch/arm/mach-omap2/omap_hwmod.c
+++ b/arch/arm/mach-omap2/omap_hwmod.c
@@ -147,6 +147,7 @@
 #include <asm/system_misc.h>
 
 #include "clock.h"
+#include "omap_device.h"
 #include "omap_hwmod.h"
 
 #include "soc.h"
@@ -794,7 +795,7 @@ static struct clk *_lookup_clkctrl_clk(struct omap_hwmod *oh)
 				clkspec.args[0] = addr - provider->addr[0];
 				clkspec.args[1] = 0;
 
-				clk = of_clk_get_from_provider(&clkspec);
+				clk = of_dev_clk_get_from_provider(&oh->od->pdev->dev, &clkspec);
 
 				pr_debug("%s: %s got %p (offset=%x, provider=%pOF)\n",
 					 __func__, oh->name, clk,
-- 
2.43.0

