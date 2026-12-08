Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743915;
	b=yAgTe3qswSBFzY3+aBvpsKa5Jus7ZxIIxxWadX2tjf5O40XNZ/byvKSBzCtCQ9la9Xhg
	 XtMIHSzxExi1qMF0wOFzW5GtX0EhbC3sXvmQFdCyuBXiwiiPHtl+hrCXtPb8zqqTj3j7y
	 xnm4A7BMlbgIJlQrvbojOPmKVrsj90XuXBN9QF2fqmhVhN6g+LzBjGa25X7cZ2sxKbJPO
	 X5BPInvOFdFXRn/TGmIuE30n49clZD6KYtibpEXvDXOWrH1GkpnWAwmCrGPq19Rz8SJtR
	 d9IpJffc2Rio/fzRprC0YnG3CnmbJMjcQ1nYDKguOftCEGyLzCxGuSdap2u1NcwRkMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dBXrwOsiFinPDQjHLxdAsuFrMkK6uSPKpXupWQffCuQ=;
	b=bcMMCwyYvN1DZZlNMwVc13RPbNWg9f0tItoueuxDXyfuGiGFSSUPIgX14lFzi7cFRNar
	 sx5jfeV8fzk0TcJhrX/pspjnEt/C/wEeMxiprkftQFvU31fpCMaX5SVrwCwMFSS5qoEMa
	 KKhINKkxZxG+RK/TEQ2xG4HnHdq2E1Y1Mx/aYcMTj1J8c6QWHnBxRxJfiuzOL//zP8pWp
	 /3xxVunNlIjb0P2C9KiakWo81R6M59e9oynoFUa40tNGiWNHEmljGTDJFquUvTvGRsJbq
	 tQ1YrVa66KWiOmZS7CBAGtVP8aFwSQX2/O152tTwj55Ro8gbCWw9ohIPVS058pP6GRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF3diF+G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4483606A31D;
	Tue,  8 Dec 2026 15:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF3diF+G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C8B1F0092B;
	Tue,  8 Dec 2026 15:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743914;
	bh=dBXrwOsiFinPDQjHLxdAsuFrMkK6uSPKpXupWQffCuQ=;
	h=From:To:Cc:Subject:Date;
	b=JF3diF+GfqBfj/bB6TjsWSzL2Sbsj49hgf6rNaS7egrC9+pApE5tGtP/j8H2Qujn4
	 hmEK4BnUNy4JYDN8YqzY0074sRAJH1tXSys5Y0CyPU2QGF/pAzZI8apgRCumtAlKYH
	 Lsw97wG1LE201g4cZfmcvRZ68q8ts5LY/mxFlLgfidcswAF1mDSkjs5h9/0fJ/EitM
	 mQ3sLDQqYvBbuXq6QkS1g+K9gRxV8WLxHUUQlNESmro12wsiV7M4sFZ0xFnAY0NIWo
	 +HQSMHqVnuFGxKzhhTy/65Kri8o4GNONOpcO605Sc6oepQ+AEPhVITB7gWTcAZU6F/
	 rxtoItAEbF9PQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	"Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	Dmitry Osipenko <digetx@gmail.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Gary Bisson <gary.bisson@boundarydevices.com>,
	Gregory Bean <gbean@codeaurora.org>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>,
	imx@lists.linux.dev,
	Jacky Bai <ping.bai@nxp.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-tegra@vger.kernel.org,
	Lokesh Vutla <lokeshvutla@ti.com>,
	Mark Gross <mgross@linux.intel.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Nishanth Menon <nm@ti.com>,
	NXP S32 Linux Team <s32@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Shawn Guo <shawn.guo@linaro.org>,
	Sowjanya D <lakshmi.sowjanya.d@intel.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>
Subject: [PATCH v2 00/11] pinctrl: Fix 11 critical and high bugs across pinctrl drivers (batch 3)
Date: Tue,  8 Dec 2026 15:30:14 +0000
Message-ID: <20261208153145.1241156-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

v1 => v2:
 - Rebase onto next-20261207
 - Drop pinctrl: sunxi patch to avoid conflicting with Yang Siyuan's earlier in-flight submission
 - Rework pinctrl: imx group parse error handling to preserve non-fatal malformed DT behaviour while preventing uninitialised group_desc insertion
 - Clarify why pinctrl: stm32 must retain pctl->irqmux_lock with hwspin_lock_timeout_in_atomic()
 - Collect Reviewed-by tags from Antonio Borneo, Bartosz Golaszewski, Frank Li, Ju Nan, and Neil Armstrong

Cc: "Uwe Kleine-König (The Capable Hub)" <u.kleine-koenig@baylibre.com>
Cc: "Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>
Cc: Alexander Sverdlin <alex@sverdlin.org>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Antonio Borneo <antonio.borneo@foss.st.com>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Dong Aisheng <aisheng.dong@nxp.com>
Cc: Fabien Dessenne <fabien.dessenne@foss.st.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Gary Bisson <gary.bisson@boundarydevices.com>
Cc: Gregory Bean <gbean@codeaurora.org>
Cc: Haojian Zhuang <haojian.zhuang@linaro.org>
Cc: Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>
Cc: imx@lists.linux.dev
Cc: Jacky Bai <ping.bai@nxp.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Kees Cook <kees+treewide@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-gpio@vger.kernel.org
Cc: linux-omap@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-tegra@vger.kernel.org
Cc: Lokesh Vutla <lokeshvutla@ti.com>
Cc: Mark Gross <mgross@linux.intel.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Nishanth Menon <nm@ti.com>
Cc: NXP S32 Linux Team <s32@nxp.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Shan-Chun Hung <schung@nuvoton.com>
Cc: Shawn Guo <shawn.guo@linaro.org>
Cc: Sowjanya D <lakshmi.sowjanya.d@intel.com>
Cc: Sowjanya Komatineni <skomatineni@nvidia.com>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>

Lee Jones (11):
  pinctrl: stm32: Validate npins against STM32_GPIO_PINS_PER_BANK
  pinctrl: imx: Validate pin_id in imx_pinctrl_parse_pin_mmio()
  pinctrl: single: Protect group and function updates with
    pctldev->mutex
  pinctrl: imx: Avoid inserting uninitialised pin groups on parse error
  pinctrl: tegra: Require at least one register bank in
    tegra_pinctrl_probe()
  pinctrl: imx: Serialise MMIO register updates with a spinlock
  pinctrl: nuvoton: ma35: Avoid double free of shared pin configs
  pinctrl: keembay: Check src before calling keembay_find_free_slot()
  pinctrl: ti: iodelay: Protect generic group addition with
    pctldev->mutex
  pinctrl: stm32: Protect irqmux restore with irqmux_lock and hwspinlock
    during resume
  pinctrl: sx150x: Register threaded IRQ after adding GPIO chip

 drivers/pinctrl/freescale/pinctrl-imx.c     | 88 +++++++++++++++------
 drivers/pinctrl/freescale/pinctrl-imx.h     |  2 +
 drivers/pinctrl/freescale/pinctrl-imx7ulp.c |  3 +
 drivers/pinctrl/freescale/pinctrl-imx8ulp.c |  3 +
 drivers/pinctrl/freescale/pinctrl-vf610.c   |  3 +
 drivers/pinctrl/nuvoton/pinctrl-ma35.c      | 21 ++++-
 drivers/pinctrl/pinctrl-keembay.c           |  6 +-
 drivers/pinctrl/pinctrl-single.c            | 12 +--
 drivers/pinctrl/pinctrl-sx150x.c            | 12 +--
 drivers/pinctrl/stm32/pinctrl-stm32.c       | 33 +++++++-
 drivers/pinctrl/tegra/pinctrl-tegra.c       |  2 +
 drivers/pinctrl/ti/pinctrl-ti-iodelay.c     |  7 +-
 12 files changed, 154 insertions(+), 38 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

