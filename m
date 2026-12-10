Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914520;
	b=0mSQbjlpbcYaTB/V14htEKtwd/g7soLRjAc8Yt2x3JU6Rv4ANgB5PHX5upyQ17kBsmqE
	 39EStHcpuYHapk3SSnlv4kbieI0xrlMgA8DCgFEHTLzOuAirevxjJt6vphqpOUP77EAFf
	 dFVMUXNhPsbBYR+bFgsrqABDTVKhtKKh/BGlSDW7db1LFf3ZyOhOiJLdsHj6TiJgOhFY1
	 rBxJjT9Uz6Ez3ufiYlX2lXuqA5GLZQUeG1OZj/zypy97DWElk3KSk+EpS4XeycYyAlJZ8
	 Q6r6FBGTW8Lo8jX8OM4EzEKiluOjUQU86GGEkQei0ozOuEMFVrirKV3Iy1vEImy+UYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914520;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8H8Z7BwDRUufiENc3KEY4gkfQR/ajV0I/EoA2ILFo4M=;
	b=r6kQTMFXcDplnyaFcBUvY94hGfCayxsc/VKXlyUifvS4s1wT9/c8mi1g6IrcakYgR2Lt
	 M/zMwtASF+cjNOocAHcIyanR8uZbtdZal8KIMZZDHxAIKW+CA0LxFjZiBOZl+pRlT17sY
	 B6bDXBg7aHdYL8qf24JYmlXb2Nv0+PxfRlD4E7c7q1+7WaHkuKiZadxSETVB6JEXiicuH
	 UktEu7x40TbNYSUCUNebQ9H25hHdgGhsRGp89YEOYKM8Mw683qBHpHX1q6DP7fwaxI46L
	 Lt15EAieJrHJyIJFOHYSIw/QEnMVTTM96rgfaKAZ6vn6lN6hvRBDa2GG75hdZHbDKvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jTB4Rw/W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745A2606A32F;
	Thu, 10 Dec 2026 14:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTB4Rw/W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5091F00A10;
	Thu, 10 Dec 2026 14:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914520;
	bh=8H8Z7BwDRUufiENc3KEY4gkfQR/ajV0I/EoA2ILFo4M=;
	h=From:To:Cc:Subject:Date;
	b=jTB4Rw/WUG6FVM7YYto4Zpbw7W3bhtc29DBcLuSaKZKNTbdDUo/j+ivVEBYXvXqR2
	 dJXn/6cZ6qt9G1YZae7AK1/vvjR3RrtpEo3Jn4GDZ7BQIZT/WDsbmyRGuFPcTxCFlM
	 etsT1kMy7EeeFPzj5uMHlclvQa87I3uehZHGpgUPKCcjeHYkl9fD2v1PrUtR60rmds
	 VW0kYlXoiyeYpi06pL6gZnwkdUn8CAQPub6RdwEOOMGSpmUzo6KxgWUswHTiqVITPU
	 c9LMXHFS31SpYS1nkwOkMjhihLuxedpMpTW8kDgl9d0HbFDJRUgfHdvWX1nw79JsLP
	 Apb0oxey5nnLw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Alexey Charkov <alchark@flipper.net>,
	Andreas Kemnade <andreas@kemnade.info>,
	Corentin Labbe <clabbe@baylibre.com>,
	Douglas Anderson <dianders@chromium.org>,
	Eduardo Candelaria <jedu@slimlogic.co.uk>,
	Esteban Blanc <eblanc@baylibre.com>,
	Graeme Gregory <gg@slimlogic.co.uk>,
	Gyungoh Yoo <jack.yoo@maxim-ic.com>,
	Jerome Neanne <jneanne@baylibre.com>,
	Jin Park <jinyoungp@nvidia.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Laxman Dewangan <ldewangan@nvidia.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	linux-omap@vger.kernel.org,
	Mal Nadar <m.nirmaladevi@ltts.com>,
	Mark Brown <broonie@kernel.org>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Rajendra Nayak <rnayak@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Samuel Ortiz <sameo@linux.intel.com>,
	Stephen Warren <swarren@nvidia.com>,
	Tony Lindgren <tony@atomide.com>
Subject: [PATCH v2 0/9] regulator: Fix locking, OOB read, lifetime, and global state bugs (batch 2)
Date: Thu, 10 Dec 2026 14:54:15 +0000
Message-ID: <20261210145513.2606807-1-lee@kernel.org>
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

This series (batch 2) addresses nine Critical and High severity reports
across regulator core, OF helpers, and regulator drivers, rebased onto
linux-next.  The fixes cover event-forwarding teardown and deferred
supply cleanup in regulator_register(), supply disable locking on
enable failure, NULL device_node validation in
of_regulator_bulk_get_all(), per-device state duplication in max8907
and aat2870, tps65910 external sleep config OOB bounds, and tps6594
external regulator IRQ handling and child platform device binding.

v1 => v2:
 - Split v1 patch 1/8 (regulator core) into two bisect-safe commits as
   requested by Doug Anderson: unregister event forwarding on error
   (patch 1) and defer rdev->supply cleanup on set_machine_constraints()
   error while dropping the unused _regulator_put() forward declaration
   (patch 2)
 - Rebase onto linux-next

Cc: "André Draszik" <andre.draszik@linaro.org>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>
Cc: Alexey Charkov <alchark@flipper.net>
Cc: Andreas Kemnade <andreas@kemnade.info>
Cc: Corentin Labbe <clabbe@baylibre.com>
Cc: Douglas Anderson <dianders@chromium.org>
Cc: Eduardo Candelaria <jedu@slimlogic.co.uk>
Cc: Esteban Blanc <eblanc@baylibre.com>
Cc: Graeme Gregory <gg@slimlogic.co.uk>
Cc: Gyungoh Yoo <jack.yoo@maxim-ic.com>
Cc: Jerome Neanne <jneanne@baylibre.com>
Cc: Jin Park <jinyoungp@nvidia.com>
Cc: Kevin Hilman <khilman@baylibre.com>
Cc: Laxman Dewangan <ldewangan@nvidia.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>
Cc: linux-omap@vger.kernel.org
Cc: Mal Nadar <m.nirmaladevi@ltts.com>
Cc: Mark Brown <broonie@kernel.org>
Cc: Markus Schneider-Pargmann <msp@baylibre.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Rajendra Nayak <rnayak@ti.com>
Cc: Roger Quadros <rogerq@kernel.org>
Cc: Samuel Ortiz <sameo@linux.intel.com>
Cc: Stephen Warren <swarren@nvidia.com>
Cc: Tony Lindgren <tony@atomide.com>

Lee Jones (9):
  regulator: core: Unregister event forwarding on regulator_register()
    error
  regulator: core: Defer supply cleanup on set_machine_constraints()
    error
  regulator: max8907: Duplicate of_regulator_match table per device
  regulator: tps6594-regulator: Use dedicated handler for external
    regulator IRQs
  regulator: tps65910: Fix OOB read and bit shift in external sleep
    config
  regulator: tps6594-regulator: Bind IRQ resources to child platform
    device
  regulator: core: Respect is_locked when disabling supply on enable
    failure
  regulator: of: Guard against NULL device_node in
    of_regulator_bulk_get_all()
  regulator: aat2870: Duplicate regulator data per device

 drivers/regulator/aat2870-regulator.c  | 30 +++++++++-----
 drivers/regulator/core.c               | 19 +++++----
 drivers/regulator/max8907-regulator.c  | 57 +++++++++++---------------
 drivers/regulator/of_regulator.c       |  3 ++
 drivers/regulator/tps65910-regulator.c | 20 +++++++--
 drivers/regulator/tps6594-regulator.c  | 27 +++++++++---
 6 files changed, 95 insertions(+), 61 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

