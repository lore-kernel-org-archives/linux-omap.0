Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203891;
	b=bYlwOpJZBbJG3uKDuvtj46OKgt8ef7KJTrCWk+ebN0VBV3E6u+puXxUW6hbkIO8X/+Rj
	 Ye+9RnSvbzrW3e4Qk/NZL6zd/RpnzsGrO0xY/gcJi4/5GQbq6SWzf0f6DCsC/33qhRZu3
	 5Gwh4Bi8QnSnWq2a1PrbVhSCDZjHq2kg76k5CkJOoj9LwPFwaKgXN9eDNdiM89k03dOSz
	 ufoyTQAN4ZazsLAqLOnvQ2MTRjIg9Y+WenX/AuxxEW7STE4OpGAf+Rhbn6P6z/SuJzgKX
	 pNd0ueZLLJAaSiECouLwMK9JHJqZS/p9SinzZKqC9Fxljzcm8xBTt8RFE9oq8gWOzgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203891;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0P7uLg323wGAKp322H3fwIB9WRB9f0dRCAqMgVqNQtI=;
	b=EKdnWQwpxr5Pj52skWb8CDF9CMg7vk2Eay2jqnicr00G9GddfA2cvzaYs5MpZ5Yk4SNw
	 BfzIi+J+jYWXb9/xELnK2GxuOCDTk7dlpPpy/uXvipphwlHVPPCVuFWmIDxSv4BYeizRe
	 dEyQgjyxiHNAWzZviRi+kGZ1PPwcmIRqFJI89hd+Y605sM5/y5P8nbTF8CiVTMArR0x8O
	 kNMbWy0Mfj+gwiO/ngZRuoAxyu69UbrXfFBLraOr8swSDXGSV/f48LncsQI4QGN6BW5YZ
	 SEJ2mmgM23LACGhR8iDqDqW47rsvML7AEHgm2j9RXqlUJyhrSTWytk073Xo2EsRXTMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsckZqoA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10288606A31A;
	Wed,  2 Dec 2026 09:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsckZqoA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F5071F00926;
	Wed,  2 Dec 2026 09:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203890;
	bh=0P7uLg323wGAKp322H3fwIB9WRB9f0dRCAqMgVqNQtI=;
	h=From:To:Cc:Subject:Date;
	b=GsckZqoApcx9PrTHsAvW1seG8Z8t7einbmEDE7YUTXaogJRbRejDssjDY8d9Qnt1A
	 6DZ4zpKxBAuCARXM+Az9GxOO2SlJj93CO41m8ukg0XkUpMFQw7sdq81YxzK48RZ/pm
	 4wwMwk5sdv7mCPoUks7PTAb1kI764mWLtbdaWds+l9aGwO32V6AJPktGNm5EUbWGpE
	 UOmLAdwi7QYlMqku3jq8+4a3X4bfoZ6ckw4Y82sNTXgaPzihmWC7kGBTvCYqAghu3V
	 hMf0rVPrbhy5hakZkIg4gdM26pGciFlbQnYwvdvKPuBjzEftToXPPQbEPQs3ClGMtO
	 pYaKY0tWn51mQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Osipenko <digetx@gmail.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Gary Bisson <gary.bisson@boundarydevices.com>,
	Gregory Bean <gbean@codeaurora.org>,
	Haibo Chen <haibo.chen@nxp.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>,
	imx@lists.linux.dev,
	Jacky Bai <ping.bai@nxp.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Ju Nan <junan76@163.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-sunxi@lists.linux.dev,
	linux-tegra@vger.kernel.org,
	Lokesh Vutla <lokeshvutla@ti.com>,
	Mark Gross <mgross@linux.intel.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Nishanth Menon <nm@ti.com>,
	NXP S32 Linux Team <s32@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Shawn Guo <shawn.guo@linaro.org>,
	Sowjanya D <lakshmi.sowjanya.d@intel.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Thierry Reding <thierry.reding@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>,
	"Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>
Subject: [PATCH 00/12] pinctrl: Fix Critical and High issues reported by Sashiko (batch 3)
Date: Wed,  2 Dec 2026 09:29:54 +0000
Message-ID: <cover.1796203691.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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

This is the third batch of Critical and High severity pinctrl fixes,
rebased onto pinctrl/for-next.  It addresses out-of-bounds array and
MMIO accesses, missing locking around generic group/function trees and
shared hardware registers, a shared pin configuration double-free, DT
error propagation, a zero-bank dereference, and IRQ registration
ordering.

Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Andre Przywara <andre.przywara@arm.com>
Cc: Andy Shevchenko <andy.shevchenko@gmail.com>
Cc: Antonio Borneo <antonio.borneo@foss.st.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>
Cc: Chen-Yu Tsai <wens@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>
Cc: Dmitry Osipenko <digetx@gmail.com>
Cc: Dong Aisheng <aisheng.dong@nxp.com>
Cc: Fabien Dessenne <fabien.dessenne@foss.st.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Gary Bisson <gary.bisson@boundarydevices.com>
Cc: Gregory Bean <gbean@codeaurora.org>
Cc: Haibo Chen <haibo.chen@nxp.com>
Cc: Haojian Zhuang <haojian.zhuang@linaro.org>
Cc: Husaini Zulkifli <muhammad.husaini.zulkifli@intel.com>
Cc: imx@lists.linux.dev
Cc: Jacky Bai <ping.bai@nxp.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Ju Nan <junan76@163.com>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-gpio@vger.kernel.org
Cc: linux-omap@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-sunxi@lists.linux.dev
Cc: linux-tegra@vger.kernel.org
Cc: Lokesh Vutla <lokeshvutla@ti.com>
Cc: Mark Gross <mgross@linux.intel.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Mehmet Fide <mehmet.fide@screeningeagle.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Nishanth Menon <nm@ti.com>
Cc: NXP S32 Linux Team <s32@nxp.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>
Cc: Rosen Penev <rosenp@gmail.com>
Cc: Samuel Holland <samuel@sholland.org>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Shan-Chun Hung <schung@nuvoton.com>
Cc: Shawn Guo <shawn.guo@linaro.org>
Cc: Sowjanya D <lakshmi.sowjanya.d@intel.com>
Cc: Sowjanya Komatineni <skomatineni@nvidia.com>
Cc: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Thierry Reding <thierry.reding@kernel.org>
Cc: Tony Lindgren <tony@atomide.com>
Cc: "Uwe Kleine-König (The Capable Hub)" <u.kleine-koenig@baylibre.com>
Cc: Vijayakannan Ayyathurai <vijayakannan.ayyathurai@intel.com>
Cc: "Vineetha G. Jaya Kumaran" <vineetha.g.jaya.kumaran@intel.com>

Lee Jones (12):
  pinctrl: stm32: Validate npins against STM32_GPIO_PINS_PER_BANK
  pinctrl: imx: Validate pin_id in imx_pinctrl_parse_pin_mmio()
  pinctrl: single: Protect group and function updates with
    pctldev->mutex
  pinctrl: imx: Propagate DT parsing errors in imx_pinctrl_probe_dt()
  pinctrl: tegra: Require at least one register bank in
    tegra_pinctrl_probe()
  pinctrl: imx: Serialise MMIO register updates with a spinlock
  pinctrl: nuvoton: ma35: Avoid double free of shared pin configs
  pinctrl: keembay: Check src before calling keembay_find_free_slot()
  pinctrl: ti: iodelay: Protect generic group addition with
    pctldev->mutex
  pinctrl: sunxi: Serialise per-bank regulator request and free
  pinctrl: stm32: Protect irqmux restore with hwspinlock during resume
  pinctrl: sx150x: Register threaded IRQ after adding GPIO chip

 drivers/pinctrl/freescale/pinctrl-imx.c     | 64 +++++++++++++++------
 drivers/pinctrl/freescale/pinctrl-imx.h     |  2 +
 drivers/pinctrl/freescale/pinctrl-imx7ulp.c |  3 +
 drivers/pinctrl/freescale/pinctrl-imx8ulp.c |  3 +
 drivers/pinctrl/freescale/pinctrl-vf610.c   |  3 +
 drivers/pinctrl/nuvoton/pinctrl-ma35.c      | 21 ++++++-
 drivers/pinctrl/pinctrl-keembay.c           |  6 +-
 drivers/pinctrl/pinctrl-single.c            | 12 ++--
 drivers/pinctrl/pinctrl-sx150x.c            | 12 ++--
 drivers/pinctrl/stm32/pinctrl-stm32.c       | 33 ++++++++++-
 drivers/pinctrl/sunxi/pinctrl-sunxi.c       | 17 +++---
 drivers/pinctrl/sunxi/pinctrl-sunxi.h       |  3 +
 drivers/pinctrl/tegra/pinctrl-tegra.c       |  2 +
 drivers/pinctrl/ti/pinctrl-ti-iodelay.c     |  7 ++-
 14 files changed, 149 insertions(+), 39 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

