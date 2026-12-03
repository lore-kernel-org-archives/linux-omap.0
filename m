Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322747;
	b=o/x1KdPFL1nE8wpZ62T+Uu/5OQfTEmPaVhliSzUXBdTX+jsy7Dee9acjgxa5jyg7h5vk
	 XIxrQ2nzLs+JViPCyNTvKOcrtR8ljjDp0KfxvDDuLViu/avsU7QuJxBsbCuT9qRQQqsOG
	 IAynmRVFgmHKV8LMJBYG/o5AQsAGqUNg+qoP/1GrnsgoxwcRgcA66QG7pybVZUU2xuMJE
	 LSiX1dZWpV3yCRYhWdxXWPMy5Ld7ahqn5QVcpvTw8YB7TkcMxU53q8fGO3i7BLENfeOAR
	 Jv6pr2i6Uv01YY/eHyvXne2lkbyu/csniVhHj4KG/ew8oW6Rr1QR+Aco3ZBxcb6waJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322747;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BpwJZqBStPincV8oePbcZ4vQwHymI9hEsXoEiuEE+38=;
	b=HRFxohLZoeCTr8nSptxWFkZ66Wk2b18gkyuVO7ooD7ykB1us4G7zP9O0/XbLwrYpTuar
	 TFplIIzDo50wXztCLLr3fXHR89+8qTtD2xcIiIdnmQTtQwHWnCs46wvwdKsKX3inAsa+z
	 39Kk8lImOiIoSHTff9zwQmgnYScjsk2ZJ/Zqx3RGNND1H/fzb2c+/gV23sugDDvkN41xD
	 H7R41laEh3xNl3V4NCWyoStPy4jtM70ZHZaD1zRPz0yGJ3OysLfGTk5VbTFoIacgCJEpT
	 4ichvzCwZGh4dTYw8gD2AP2eofEKe9Le8V3WV5ri5C6gn2w0dCBHMaxRNl4T3aDR5WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIRFE9Lm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC80606A32D;
	Thu,  3 Dec 2026 18:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIRFE9Lm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B058C1F000C1;
	Thu,  3 Dec 2026 18:32:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322747;
	bh=BpwJZqBStPincV8oePbcZ4vQwHymI9hEsXoEiuEE+38=;
	h=From:To:Cc:Subject:Date;
	b=HIRFE9LmgkoOvc8PKwEYJCQucPbYG3B/ZpLM08fBISG66s5+z6PDwyH/HZ5Zy4tqu
	 Hb5cpSGVN/2YQo4a0iqrsKcjTADs3z2C3Qhi5pAlT4VHtxLURwnasEOGzE3Y/3s/G9
	 TGIgTkf0naPUQBvmFKgeE319sZj34E9nJBL32za2jfF5WGswBf9aM3WnzlI1cSqdAc
	 dS+FyCpLyDeixgpl8ur8L5WtX2wYnSLa5l5/X4cGKQRol8ATOWpx7/8QUzQXqQJmGK
	 gF0xeqCFCCRwD970jIRvrhJcJ/zUqY8kxu7fza8Dk0gN+S86wSTSPQqSV4uqwL7O17
	 h7hp851oFl2uw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linaro-mm-sig@lists.linaro.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clement.legoffic@foss.st.com>,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Akash Asthana <akashast@codeaurora.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Asmaa Mnebhi <asmaa@nvidia.com>,
	Bakulchandra Shah <Nehal-bakulchandra.shah@amd.com>,
	Carlos Munoz <carlos@kenati.com>,
	Carlos Song <carlos.song@nxp.com>,
	Cedric Madianga <cedric.madianga@gmail.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Elie Morisse <syniurge@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Felipe Balbi <balbi@ti.com>,
	Frank Li <Frank.Li@nxp.com>,
	Gao Pan <pandy.gao@nxp.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Hans de Goede <hansg@kernel.org>,
	Imre Deak <imre.deak@nokia.com>,
	imx@lists.linux.dev,
	Israel Cepeda <israel.a.cepeda.lopez@intel.com>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Juha Yrjola <juha.yrjola@solidboot.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Khalil Blaiech <kblaiech@nvidia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
	Nishant Menon <nm@ti.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
	Piyush Malgujar <pmalgujar@marvell.com>,
	Robert Richter <rric@kernel.org>,
	Roger Quadros <rogerq@kernel.org>,
	Roja Rani Yarubandi <rojay@codeaurora.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shubhrajyoti D <shubhrajyoti@ti.com>,
	Shyam Sundar S K <shyam-sundar.s-k@amd.com>,
	Siemens Networks <michael.lawnick.ext@nsn.com>,
	Suneel Garapati <sgarapati@marvell.com>,
	Syed Khasim <x0khasim@ti.com>,
	Tony Lindgren <tony@atomide.com>,
	Vadim Pasternak <vadimp@mellanox.com>,
	Vignesh R <vigneshr@ti.com>,
	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>
Subject: [PATCH 00/10] i2c: Fix Critical and High issues reported by Sashiko
Date: Thu,  3 Dec 2026 18:31:04 +0000
Message-ID: <20261203183214.1939736-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

Cc: "Clément Le Goffic" <clement.legoffic@foss.st.com>
Cc: "Niklas Söderlund" <niklas.soderlund+renesas@ragnatech.se>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>
Cc: Akash Asthana <akashast@codeaurora.org>
Cc: Alain Volmat <alain.volmat@foss.st.com>
Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Andi Shyti <andi.shyti@kernel.org>
Cc: Andreas Kemnade <andreas@kemnade.info>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>
Cc: Bakulchandra Shah <Nehal-bakulchandra.shah@amd.com>
Cc: Carlos Munoz <carlos@kenati.com>
Cc: Carlos Song <carlos.song@nxp.com>
Cc: Cedric Madianga <cedric.madianga@gmail.com>
Cc: Dong Aisheng <aisheng.dong@nxp.com>
Cc: Elie Morisse <syniurge@gmail.com>
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Felipe Balbi <balbi@ti.com>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Gao Pan <pandy.gao@nxp.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>
Cc: Imre Deak <imre.deak@nokia.com>
Cc: imx@lists.linux.dev
Cc: Israel Cepeda <israel.a.cepeda.lopez@intel.com>
Cc: Janusz Krzysztofik <jmkrzyszt@gmail.com>
Cc: Juha Yrjola <juha.yrjola@solidboot.com>
Cc: Kevin Hilman <khilman@baylibre.com>
Cc: Khalil Blaiech <kblaiech@nvidia.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-i2c@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linux-omap@vger.kernel.org
Cc: linux-renesas-soc@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
Cc: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Cc: Nishant Menon <nm@ti.com>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>
Cc: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>
Cc: Piyush Malgujar <pmalgujar@marvell.com>
Cc: Robert Richter <rric@kernel.org>
Cc: Roger Quadros <rogerq@kernel.org>
Cc: Roja Rani Yarubandi <rojay@codeaurora.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>
Cc: Shubhrajyoti D <shubhrajyoti@ti.com>
Cc: Shyam Sundar S K <shyam-sundar.s-k@amd.com>
Cc: Siemens Networks <michael.lawnick.ext@nsn.com>
Cc: Suneel Garapati <sgarapati@marvell.com>
Cc: Syed Khasim <x0khasim@ti.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Vadim Pasternak <vadimp@mellanox.com>
Cc: Vignesh R <vigneshr@ti.com>
Cc: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>

Lee Jones (10):
  i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in
    lpi2c_imx_dma_xfer()
  i2c: qcom-geni: Clear dma_buf pointer after releasing DMA buffer
  i2c: sh_mobile: Terminate DMA before freeing bounce buffer in
    sh_mobile_xfer()
  i2c: omap: Check buf_len before buffer accesses in data transfer
    helpers
  i2c: stm32f7: Prevent duplicate execution of
    stm32f7_i2c_dma_callback()
  i2c: stm32f7: Allocate smbus_buf separately for DMA safety
  i2c: usbio: Validate full reply length in split-read loop
  i2c: amd-mp2: Synchronise IRQ completion with command timeout
  i2c: mlxbf: Reject zero-length SMBus reads to prevent stack overflow
  i2c: octeon: Guard to_pci_dev() with dev_is_pci() in
    octeon_i2c_set_clock()

 drivers/i2c/busses/i2c-amd-mp2-pci.c  | 29 ++++++++++++++----
 drivers/i2c/busses/i2c-amd-mp2-plat.c |  5 ----
 drivers/i2c/busses/i2c-amd-mp2.h      |  3 ++
 drivers/i2c/busses/i2c-imx-lpi2c.c    |  4 ++-
 drivers/i2c/busses/i2c-mlxbf.c        |  8 +++++
 drivers/i2c/busses/i2c-octeon-core.c  |  3 +-
 drivers/i2c/busses/i2c-omap.c         | 14 ++++++---
 drivers/i2c/busses/i2c-qcom-geni.c    |  2 ++
 drivers/i2c/busses/i2c-sh_mobile.c    | 18 ++++++-----
 drivers/i2c/busses/i2c-stm32f7.c      | 43 ++++++++++++++++++++++-----
 drivers/i2c/busses/i2c-usbio.c        |  4 +--
 11 files changed, 99 insertions(+), 34 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

