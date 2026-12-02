Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201432;
	b=Yv/vQmEgja2jOeSm2Gefr2L3t501TPL8kvuxmkpFAq9CNhvR8wQUGhHruIbeJEslpNbL
	 Gv1InJ25UJFsnSI4yxZv4kRSF7O4lOSRQiuBjfvCnhZgZ8IgNI/9u8mlAPcAxAxl9uQAb
	 V0aAov4g0BrDm0T9fGkwp1OU2fZSWTu34ds+BKnGtNn3jdWkEb+qtQuLhM+/bcs6zThss
	 5pMsJGXx+XeKOJmkqKDib/OV3/X+JgSjeooVE6B6hr4RlUdSj9Bog4yVPsepEjLRnUiil
	 WhKoGhx29LAPYPrOIe5WerEYWwah/EFJZ58Z2TJsEdfkmXwF6X9pKjfXK0DuysXJo2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JFutTJgoRMkKBUuvJHsnylJYLxHouBB1aIwRxMdkBpo=;
	b=GyMgvxCDZmdF969WI9cszce+ubvBuOU6c3T6xN/YSE8PEkgIXfzEnT8oKrJNzo0jByf0
	 n7R8FURiF+tXLAZGWAht53UkF0X+jp2ClBGoq7IBiLnvFHThl3WSvR/pavH+zSe2Z3nrW
	 rHP7eOCVhB4EJS0aje4NAkHrQ0XsEC3O3Ksofne7bbMunR+se/2fcmer8mr6TiK8xXhXU
	 yYX6r8hWriAN/LZZiUd359pdk1vTLoMvQi9RgatLuw1kZaaTsZ/DbUzLVPx/Y4H7h67RR
	 ihQMlv2PN+xdYzwPx55D9ScDLnLckwOr1V3nE11aWiTTcxuRzNwhO0tTPI2ae3CDYCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oF2UlzqN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB83F606A337;
	Wed,  2 Dec 2026 08:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oF2UlzqN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD7781F0089F;
	Wed,  2 Dec 2026 08:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201431;
	bh=JFutTJgoRMkKBUuvJHsnylJYLxHouBB1aIwRxMdkBpo=;
	h=From:To:Cc:Subject:Date;
	b=oF2UlzqNQXzZ8UMTD31wHT89+OTdkXlhQPF01CxkEqr1JSzI1A2TNzfpycw/kFp2I
	 skF+UcAXT0BMyFMjMPeZmddu7FfZu7b35tNXEB/7wiDpmIhYzzrZBrqrsW00BziuIb
	 cLuM1mXFf4NYIgkNSMmumYcGSfwCKbzsB6LZfd3UPgHhlmXSGcbDrA0PrNT7RDfv+H
	 EoZN3jik1UP2kv3AcfybEfsP3Bm7qPlo85j009/5MmOrkLXzOYwZYLELmaWz1EJXL2
	 uv8Juj+i3USyMimaY17dhg2l+0bHdSiPrgzsocY6Sig3aolO8fdirK0rPM/l5Bra1H
	 7xP4iBRuHJTQw==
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
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH v2 0/6] clk: Improve consumer field in debugfs clk_summary
Date: Wed,  2 Dec 2026 09:50:09 +0100
Message-ID: <cover.1796200822.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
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

	Hi all,

When a driver uses of_clk_get_from_provider() to obtain clocks, the
latter show up as "deviceless" in the consumer column of the clk_summary
file in debugfs.

This patch series aims to improve that, by introducing a new variant
of_dev_clk_get_from_provider() that also takes a consumer device.
When callers provide it, the consumer's name will be shown in the
clk_summary output.

Sample clk_summary change snippet on R-Car H1 Marzen:
    - sata 1 1 0 62500000 0 0 50000 Y deviceless    of_clk_get_from_provider
    + sata 1 1 0 62500000 0 0 50000 Y fc600000.sata of_dev_clk_get_from_provider

Overview:
  - The first patch removes the unused "dev" member from struct clk and
    the "dev" parameter from clk_hw_create_clk(): it felt wrong to add
    yet another user of clk_hw_create_clk() passing a useless device
    pointer,
  - The second patch introduces the new of_dev_clk_get_from_provider()
    function,
  - Patches 3-6 convert users to the new helper:
      - The Renesas clock patch was tested on a variety of Renesas SoCs,
      - The Rockchip HDMI patch was only compile-tested, but is probably
	fine, too,
      - The OMAP2+ patch definitely needs testing,
      - The Renesas pmdomain patch depends on submitted patches.

Changes compared to v1:
  - Add Reviewed-by, Tested-by,
  - Add "of_"-prefix,
  - Add missing "the",
  - Fix R-Car X5H clk_summary change snippet,
  - Update dependency.

I plan to queue the first tree patches in renesas-clk for v7.5.
The other patches can be postponed until they have been tested, or
until their dependencies have landed.

Thanks for your comments!

Geert Uytterhoeven (6):
  clk: Remove unused clk.dev
  clk: Add of_dev_clk_get_from_provider()
  clk: renesas: Convert to of_dev_clk_get_from_provider()
  [RFT] drm/rockchip: dw_hdmi: Convert to of_dev_clk_get_from_provider()
  [RFT] ARM: OMAP2+: Convert to of_dev_clk_get_from_provider()
  [RFC] pmdomain: renesas: r8a78000: Convert to
    of_dev_clk_get_from_provider()

 arch/arm/mach-omap2/omap_device.c           |  2 +-
 arch/arm/mach-omap2/omap_hwmod.c            |  3 ++-
 drivers/clk/clk.c                           | 23 ++++++++++-----------
 drivers/clk/clk.h                           | 11 ++++------
 drivers/clk/clkdev.c                        | 14 ++++---------
 drivers/clk/renesas/clk-mstp.c              |  2 +-
 drivers/clk/renesas/r9a06g032-clocks.c      |  2 +-
 drivers/clk/renesas/renesas-cpg-mssr.c      |  2 +-
 drivers/clk/renesas/rzg2l-cpg.c             |  2 +-
 drivers/clk/renesas/rzv2h-cpg.c             |  2 +-
 drivers/gpu/drm/rockchip/dw_hdmi-rockchip.c |  3 ++-
 drivers/pmdomain/renesas/r8a78000-mdlc.c    |  2 +-
 include/linux/clk.h                         | 10 +++++++--
 13 files changed, 38 insertions(+), 40 deletions(-)

-- 
2.43.0

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds
