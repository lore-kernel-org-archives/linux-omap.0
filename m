Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269714;
	b=yooMdHCR87MolRuruR5Jj25ppD2GqAseVW2IdI0rseM+jqHO8yKj53v14XxWb2tVSmf2
	 qnTuSLZ8Dxhyot1Mjkh9mKD/899n4GwKJjr3NTCOVQBFc/Ftp6GZciH0SQOg0xBi9GrQc
	 SApjHMk0IhjFGIszViTMv3RV5vN09epCoWlkNQ7xifweP4JxUbWlpS3Rg1wzgltvg3ixr
	 aDVS97CCeZ/okIDr77v014sd9nzWQnIHdi4DB1ITBJs1EAhnWhVEYV4lBc0aB34JJ9P3J
	 Qvtb4nbPd4gw0r935iFgpOultIJziNTopwXjLOQsHTn6452tArme8T0AA7bqaPr8wLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269714;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=M4ywIaeBE32rDH+riwKySxgPsUcBxKm8yB2Zo1m1NGI=;
	b=xTywB5/c5mUPI1SIL4shn0F6P2JjjfayqDrq1wSKSrk72ulrcWNsZ0bjXb/9V8DSDI76
	 djf0JDaHvbYtOQb8m8MLJOnv6C2P7ZTqE9st3vv/gDPVfP0n8seiQt4IUQ7a+wd3rKdrK
	 DiAemdm9tNol5jvwpucrc7Ej77i7eIYQsFFvS/ngVWElihvi1p3ExCL/JN/rUXxwJkIvx
	 8fpU83JyMWa6qu8z8lgoFI/cq6SdE6wQIxkokCfxMf+SSuabUuq/Qh585P9CcJUAzro10
	 Xm6Tiw0tjVfy1ebNpURlD6WdY5QDxz/sBYHepIU7OJzbvvSl6RyM1eErxFbHbV3UpYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7XTylbu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D660E606A31D;
	Mon, 14 Dec 2026 17:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7XTylbu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64C91F01564;
	Mon, 14 Dec 2026 17:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269714;
	bh=M4ywIaeBE32rDH+riwKySxgPsUcBxKm8yB2Zo1m1NGI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U7XTylbuesesrMk6fzBucvuLcPWpx8U332typXRihncCum+FaojsM+LQhe435D+dx
	 DO1atLHrMj9rCQj4JZRhw+yvfhvFqonmyjl0goAm+cidWWMqJT/ILH3wBFrlAWJH0N
	 M5tz43puVGT258zvAmegkxOpPNdNlvG2BPRg8GmGaUi3nww3SQqG6iNY8ysvwNXcBQ
	 ZXTgv648HJ29UWf0Qs/MEYkuQW9spbxrsQyScDerhNJw736Wjx5dcOcOD1yIttYGw1
	 cZUnPq7tD0U88ZE/F1C0zo+c88mc0SLQ7xyXBCv9YDp1sdap/TvPxI+Ob9WdQm+p9F
	 qyUJCB7iqahSw==
Date: Mon, 14 Dec 2026 17:35:02 +0000
From: Lee Jones <lee@kernel.org>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org,
	=?iso-8859-1?Q?Michal_Miroslaw?= <mirq-linux@rere.qmqm.pl>,
	Niklas =?iso-8859-1?Q?S=F6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>,
	Al Cooper <alcooperx@gmail.com>, Alex Dubov <oakad@yahoo.com>,
	Allen Pais <allen.lkml@gmail.com>,
	Apelete Seketeli <apelete@seketeli.net>,
	Aubin Constans <aubin.constans@microchip.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Cavium Inc <support@cavium.com>,
	Christian Loehle <christian.loehle@arm.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Georgi Djakov <djakov@kernel.org>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Hiroshi DOYU <Hiroshi.DOYU@nokia.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Jaehoon Chung <jh80.chung@samsung.com>,
	Jan Glauber <jan.glauber@gmail.com>,
	Jarkko Lavinen <jarkko.lavinen@nokia.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Josua Mayer <josua@solid-run.com>,
	Juha Yrjola <juha.yrjola@nokia.com>,
	Kamal Dasu <kamal.dasu@broadcom.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-mmc@vger.kernel.org,
	linux-omap@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Paul Cercueil <paul@crapouillou.net>,
	Phil Blundell <pb@handhelds.org>, Pierre Ossman <drzeus@drzeus.cx>,
	Pramod Gurav <pramod.gurav@linaro.org>,
	Ritesh Harjani <riteshh@codeaurora.org>,
	Robert Richter <rric@kernel.org>,
	Samuel Ortiz <sameo@openedhand.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Tony Lindgren <tony@atomide.com>, Ulf Hansson <ulfh@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Subject: Re: [PATCH 00/13] mmc: Assorted bug fixes across MMC host drivers
Message-ID: <20261214173502.GO4353@kernel.org>
References: <20261123191703.179283-1-lee@kernel.org>
 <CAPx+jO84v7nKe7h+x00MiDw1ZC19Q7t9rjwTMuiOO63ZVSq-bw@mail.gmail.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPx+jO84v7nKe7h+x00MiDw1ZC19Q7t9rjwTMuiOO63ZVSq-bw@mail.gmail.com>

On Mon, 14 Dec 2026, Ulf Hansson wrote:

> On Mon, Nov 23, 2026 at 8:17 PM Lee Jones <lee@kernel.org> wrote:
> >
> > These issues were reported by Sashiko.
> >
> > None of these changes have been tested on physical hardware.
> >
> > Lee Jones (13):
> >   mmc: cavium: Remove MMC slots before destroying slot platform devices
> >   mmc: cavium: Prevent slot_pdev[] out-of-bounds write during probe
> >   mmc: sdhci-msm: Resume runtime PM before accessing registers on remove
> >   mmc: meson-gx: Fail request when descriptor chain DMA mapping fails
> >   mmc: jz4740: Skip DMA cleanup in PIO mode during post_req
> >   mmc: renesas_sdhi: Guard host->cmd access in internal DMAC issue work
> >   mmc: tifm_sd: Synchronise timeout handler with request completion
> >   mmc: omap: Shut down cover timer before disabling cover BH work
> >   mmc: renesas_sdhi: Disable internal DMAC BH work items on release
> >   mmc: jz4740: Apply DMA max_seg_size limit to unified tx-rx channel
> >   mmc: dw_mmc: Disarm central watchdog when ending a request
> >   mmc: renesas_sdhi: Fix SDIO manual tap correction in SDR104 mode
> >   mmc: sdhci-brcmstb: Handle absent optional sdio_freq clock in probe
> >
> >  drivers/mmc/host/cavium-octeon.c              | 17 +++++++++++++----
> >  drivers/mmc/host/cavium-thunderx.c            | 15 +++++++++++++--
> >  drivers/mmc/host/dw_mmc.c                     | 14 +++++++++++---
> >  drivers/mmc/host/jz4740_mmc.c                 |  6 +++++-
> >  drivers/mmc/host/meson-gx-mmc.c               |  7 +++++++
> >  drivers/mmc/host/omap.c                       |  8 ++++----
> >  drivers/mmc/host/renesas_sdhi_core.c          |  9 ++++-----
> >  drivers/mmc/host/renesas_sdhi_internal_dmac.c | 13 +++++++++++++
> >  drivers/mmc/host/sdhci-brcmstb.c              |  6 ++++--
> >  drivers/mmc/host/sdhci-msm.c                  |  8 ++++----
> >  drivers/mmc/host/tifm_sd.c                    | 16 ++++++++++++++--
> >  11 files changed, 92 insertions(+), 27 deletions(-)
> >
> > --
> > 2.56.1.750.gf70dc682cf-goog
> >
> 
> Patch 1-5, 7-11, 13 applied for next, thanks!

Superstar!  Thanks buddy.

I hope all is well with you.

-- 
Lee Jones
