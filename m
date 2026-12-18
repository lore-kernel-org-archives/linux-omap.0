Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.64.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601814;
	b=JlR+vm3SUDpNPW8c4vB2Wkn5Wa6JD0ho9gwpATt7/3MnWwtzFCPhYWpELYd13AMtIal4
	 JxOUQpjAHMGwPAt+3fefFqk5NWCNkymVVUb1MPpel94LMaDuEQXjLW3x2QwwL/zTqAlsR
	 +qWlXALlXw7+XJWLhEcOLqffuV1/HFubSEU7RbaOWR3OvUARjlzRWKSlXT2MDbzfu7bbb
	 jvHW0rp+rJfv/5ghjWGxcAZ5zebfWubVq6l1PJddF28kpN8Qv96VTknnrXNiFV2HEPmvr
	 Wo0OsBLmQM605XD3IKr5umniIzuCrmxtC4DzevYNoGwYWZszX+ecV3+iDNnyS5QBvuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601814;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=7EUtlW7hY211EitGAn8s/cxbICsKr43DrcexaBi8Ux8=;
	b=uBG6X6gTL0E3YAXp1zChOVkMMcgdkXfSjmsD3hq5Q7Bahfy+ghuDyraynnDtcpOi5a7D
	 TQMAjNR5vuehGkdlb+cmyamEUtpYjMS6VDNQTajD7kOTN53fDJpzFbtvqlFThuYeD43K2
	 JL29bkLz9E8JKisRPRjqMNJhs6XnooLGuRsx88jNkqTSdx5aMdWrI2DrIt/Ipet+Lc6UM
	 3TPV86tdkNr1WHMMSNOuNS7qDg096OGzq2B/GxqnFBoqEmra5K3CrWfmQpDdTLIjwYDOn
	 JDODfGtMyGSRNTh7KmeNTd1bX30Cy56AUCeX2OZvoLPN04yz3vf7kNFmNn+c8bt7KlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=OTdOZ3e+;
	arc=none smtp.remote-ip=185.136.64.227
Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56CC606A32F
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 13:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E56CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=OTdOZ3e+
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 202612181349582f1d7d96170002073c
        for <linux-omap@vger.kernel.org>;
        Fri, 18 Dec 2026 14:49:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=7EUtlW7hY211EitGAn8s/cxbICsKr43DrcexaBi8Ux8=;
 b=OTdOZ3e+EfCnVW/pBwkNgegLKgWzNiSd9a5aN7z3GaMAp4TdW9DPwLMYpsJIfick3z28A1
 TebYsZp/+/pBmDbM0cpj8S0tspR7281qdk3l79SVR4Y8PzxsaZ23ILRXPJ+ECJywdqgaUu3w
 Tx2P/WgRkG/ZKLuOaReLPkWlbu7a4wxBjFl1RmFP11jW9P1d2/FEKkQHB8399JoXXS1y0L5U
 U52CZ9r/HqdZfWyy2KCs/w+H8pZfTIsBQW1XvIstsgj7CrxiMBj1ac0FyuPEEbv/aEIeqaRJ
 yXKh3KScwyhtoWHsmiy6SEDm40KfwV4dk3Eqyb+qTPzstp8LCIUWCa7g==;
From: "A. Sverdlin" <alexander.sverdlin@siemens.com>
To: linux-i2c@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Vignesh R <vigneshr@ti.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Tony Lindgren <tony@atomide.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	Shubhrajyoti D <shubhrajyoti@ti.com>,
	Felipe Balbi <balbi@ti.com>,
	Wolfram Sang <wsa@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	linux-omap@vger.kernel.org,
	Lukas Stockmann <lukas.stockmann@siemens.com>,
	Antoni Pokusinski <apokusinski01@gmail.com>
Subject: [PATCH v3 0/5] i2c: omap: Fix interrupt storms and overruns after bus disturbances
Date: Fri, 18 Dec 2026 14:49:48 +0100
Message-ID: <20261218134956.2170858-1-alexander.sverdlin@siemens.com>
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
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-456497:519-21489:flowmailer

From: Alexander Sverdlin <alexander.sverdlin@siemens.com>

On AM335x, a short disturbance on SCL while a device is being read can
leave the controller in states the driver doesn't handle. It drops out
of master mode while still requesting data, loses track of the byte
count, or keeps the bus marked busy forever. Depending on the timing,
this ends in an endless interrupt storm, reads past the end of the
message buffer, a partially filled buffer reported as success, or the
bus being unusable for seconds.

The storm is the worst of these. The IRQ thread (SCHED_FIFO 50) is
re-run immediately, finding nothing to do every time. If the transfer is
done by an RT task of lower priority on a single core, that task, and
with it the transfer timeout that would reset the controller, never runs
again:

  omap_i2c 44e0b000.i2c: Arbitration lost
  sched: DL replenish lagged too much

  CPU:   0% usr 100% sys   0% nic   0% idle   0% io   0% irq   0% sirq
    PID  PPID USER     STAT   VSZ %VSZ CPU %CPU COMMAND
    887     2 root     RW       0   0%   0 100% [irq/35-44e0b000]

  $ grep i2c /proc/interrupts; sleep 1; grep i2c /proc/interrupts
   35:  192752     INTC  70 Level     44e0b000.i2c
   35:  731004     INTC  70 Level     44e0b000.i2c

Reproducer
==========

Read an EEPROM in a loop from an RT task:

  chrt -f 40 watch -tn 0 \
      hexdump -C -n 16 -s 0x120 /sys/bus/i2c/devices/0-0050/eeprom

and briefly pull SCL to GND through a 1 kOhm resistor, a few times.

Analysis & Testing
==================

The driver was instrumented to dump the controller registers on every
unusual event. Four problems were found and fixed in patches 2-5.
Patch 1 makes the controller resets in omap_i2c_xfer_msg() wait for the
IRQ handler, which the later patches rely on, as the handler now
disables the controller interrupts.

Tested on AM3352, in both PIO and DMA modes, different scenarios similar to
above reproducer: with the series applied, neither the storm nor the stall
after an arbitration loss could be reproduced, and transfers succeed again
once the disturbance is gone.

Changes in v3
=============

The issues below were found by the Sashiko AI review of v2 [2].

- Patch 2: wait for the IRQ thread before checking the result of a
  message. With IRQF_ONESHOT it may run once more and abort the message
  after the check, leaving the interrupts disabled for the next one. On
  the legacy IP, don't re-enable the interrupts disabled by the abort
  when disabling the PIO interrupts, and flush that write.
- Patch 3: reset the controller and fail a message ending short right
  away, instead of setting cmd_err outside of the IRQ thread.

Changes in v2
=============

The issues below were found by the Sashiko AI review of v1 [1].

- New patch 1: disable the interrupt around the controller resets, so
  that the IRQ handler neither runs during them nor disables the
  interrupts after the reinitialization.
- Patch 2: don't save the IE register to iestate on runtime suspend, it
  could save 0 and the interrupts would never be enabled again. Reset
  the controller also when START doesn't complete on b_hw controllers.
  Flush the write disabling the interrupts. Flag the error in cmd_err,
  so that polling mode reports -EIO as well.
- Patch 3: also move the number of bytes reported in BUFSTAT.TXSTAT on
  XDR, instead of buf_len.
- Patch 4: only count the loop iterations which don't move any data,
  long messages with erratum i462 would hit the limit.
- Patch 5: don't reset after arbitration loss on IPs up to
  OMAP3430/3530, where BB isn't re-validated after a reset.

Rebased onto i2c/i2c-2 with "i2c: omap: add DMA support".

v2: https://lore.kernel.org/all/20261217092643.1091500-1-alexander.sverdlin@siemens.com/
v1: https://lore.kernel.org/all/20261203080245.572992-1-alexander.sverdlin@siemens.com/
[1] https://sashiko.dev/#/patchset/20261203080245.572992-1-alexander.sverdlin%40siemens.com
[2] https://sashiko.dev/#/patchset/20261217092643.1091500-1-alexander.sverdlin%40siemens.com

Alexander Sverdlin (5):
  i2c: omap: Don't reset the controller under the IRQ handler
  i2c: omap: Abort the transfer on persistent wrong-direction status
  i2c: omap: Never move more bytes than the message has
  i2c: omap: Fail the message on too much work in one IRQ
  i2c: omap: Reset the controller after arbitration loss

 drivers/i2c/busses/i2c-omap.c | 178 ++++++++++++++++++++++++++++------
 1 file changed, 146 insertions(+), 32 deletions(-)


base-commit: 2c1c6a58c9aa4ea6ebacbdf053d561d20f4ab87f
-- 
2.56.1

