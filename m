Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.136.65.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284975;
	b=H0nUyx03a9vO4dUdgUIkptl0r0hgsRgVoGHj+tR/xJGTnZiPdvfzooc4rY4/kbBkJHLs
	 pCPsWTVjKlDYTN/O8BBLSf6hTEVGEsgwI73o3B5S7fWCEUpgwgo2TBNfMkXO/PuiiKV2p
	 +3wfy/2D4QOoySOFwr6X4HlxpUMWcRsGuPuif057uMYMzxGyKne2qy87UncMyXmEZ1jko
	 MUsbyfkz89JG364e1fv7B97arNbnk++ntZP1b9WJqtmp6wF1unqQc/mlIXkodYFGCULfk
	 nM0fOqbFIgZaDfBqyRSj+HReaD4cO71Xfi4U7algOFZBQswAK9IXwVvADr+nJWvlwvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284975;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:
	 X-Flowmailer-Platform:Feedback-ID;
	bh=dnwxB2cnfi9uW76HPLgKTN4ZUezZN/BAWRayXXplluY=;
	b=CucN3G83p5gzO/0u0PgR8lrVnH/opI37NL/UsiS5LAR0P2L/wn6/ObgXv/jk/OozHCS+
	 PS2F9qtl0Q/x1xVjSm9S+7M3Vt4U3uvVCktIp6/j6WBWov9RyKiGZKAf2MuV5d8LlB67E
	 cr/trNsaA/DGQVvTYAG4+m+OAXcWrPado4jPtKDR2ePadWj2dj6vSw/1YVM2cr1veUpMs
	 TpWA/obWoszuNE/p+q6COLAZKw8usuDA0KWDZHo0ZTE3FIyEtGBxgwgi98kBHIdpe835Q
	 JDUY6gHUhwfgggR5ufvUtvGR2+1DWFqjztW1B7FCjtSYNqkdyqtPggl/D5BqGhY3hQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=rts-flowmailer.siemens.com;
	dkim=pass header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=SKOWzyKR;
	arc=none smtp.remote-ip=185.136.65.226
Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE9E606A32C
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 08:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE9E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rts-flowmailer.siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=alexander.sverdlin@siemens.com header.a=rsa-sha256 header.s=fm1 header.b=SKOWzyKR
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261203080249e0e0ed728d000207df
        for <linux-omap@vger.kernel.org>;
        Thu, 03 Dec 2026 09:02:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=alexander.sverdlin@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=dnwxB2cnfi9uW76HPLgKTN4ZUezZN/BAWRayXXplluY=;
 b=SKOWzyKRNX4oZ7FiXdJHdkRsDvJfNB8kFV21esLJm/U4Z4ybeNTFMLEj+VKvKF2qWRCERi
 bHvzD5ybkpNi9kGcs46Jgig+n5MgF/EinOlAD+NxYgogL4nw1q5ngck1zyw0z0DhQddh9Ztk
 ySW76R7zbp0i4ZSulglFPYpnJBPePrFcoI4AL5r0WeCgyuAT04joP0g6euyH7BwXnhUbKtkr
 hJbcDRG4kzXVAXk+zeemNdpBx07xXdbN0byCbXlnxd6HJ+XkIMlvZlhKX9ELCamYqRUmr07d
 QMo88riqWUITJ7ukdOSyvbDZesY0m3IZ9Ew4d1naszG8YPK03miylqmw==;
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
	Lukas Stockmann <lukas.stockmann@siemens.com>
Subject: [PATCH 0/4] i2c: omap: Fix interrupt storms and overruns after bus disturbances
Date: Thu,  3 Dec 2026 09:02:36 +0100
Message-ID: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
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
unusual event. Four problems were found and fixed, one per patch.

Tested on AM3352 on v6.18.60 with the reproducer above: with the series
applied, neither the storm nor the stall after an arbitration loss could
be reproduced, and transfers succeed again once the disturbance is gone.
Build tested with W=1, patch by patch, on next-20261201.

Alexander Sverdlin (4):
  i2c: omap: Abort the transfer on persistent wrong-direction status
  i2c: omap: Never move more bytes than the message has
  i2c: omap: Fail the message on too much work in one IRQ
  i2c: omap: Reset the controller after arbitration loss

 drivers/i2c/busses/i2c-omap.c | 126 +++++++++++++++++++++++++++-------
 1 file changed, 100 insertions(+), 26 deletions(-)

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.56.1

