Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797060873;
	b=B7XRMCH8sOB/Mc5R0i6YdDKca33Zy39knuJbKWaIxEHufGJovBFQ1ofDYVdz5XhzSRFZ
	 AtLf+d00Q+7XY/8Ubrsy3RjWp0koVaa87b8tFMgTdDbR6OvDnfzgounQpsrDWQeRJD+2d
	 k5HSAE+TUUkswTD6UdTsHjXLvgjbh2sLw+d5CGQvfth2cYRIXdH2eDd2kkPxp/fsBoXZZ
	 4ZhjS2BRrRxxGFBrH5E3L+aMA7lXNhPmlnpEw/0RvD4X8kGn2XESi7qmYTgGkZ8RMj2cb
	 CjuZxqX5s8ev5e7TeYFFSrI5gh4yVaCfNdFOt5fEoI5MBw0TGTpg0yl2PrPjWskSY9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797060873;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=UTISofAnh/irhoYyVHu+1GmnUgSlt7vBPn7c+TuE5Yk=;
	b=1j4YOfwqn98QPa11muFv2ov8QAf+2X4PvZDUxznyH6UmSSsCnIF96gINi1nricT9kSkS
	 3lBJvE6gIcaZ0LU8oBPvdlgxa/5CuIYQKQt8kJ7DYAHrzy5IP7cqhFeRkMJvkcsIYy4Oi
	 KFsUGshqanxC8anIRXfR5/DINSs+l86fjblhTAbSuZypBBmk3Svg+webq1MR6vNjprLCa
	 XYZjb/koKh4BAtZRjafWrka7AYEZuZ63Kj52cZBH7j+eb3B50RtfCZz6/yL5cSVGZ8Fwy
	 CGOIV5+KInfF0+alC4m9+k2wQ+37ye94mgRACoE/JQFNXelSIpkvgj1LRFd0oQR4gjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TsCyP8lU;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DCC7606A31A;
	Sat, 12 Dec 2026 07:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DCC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TsCyP8lU
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac395e3;
	Sat, 12 Dec 2026 15:34:28 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Aaro Koskinen <aaro.koskinen@iki.fi>,
	Ulf Hansson <ulfh@kernel.org>,
	linux-omap@vger.kernel.org,
	linux-mmc@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mmc: omap: use host->dev in the spurious IRQ message
Date: Sat, 12 Dec 2026 15:34:26 +0800
Message-ID: <20261212073427.3131600-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2692cbb0603a1kunm238222f610b8f7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCT0xLVh5CTBpIQxhNQ0sdTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=TsCyP8lUBuOCONjfvOYqnn2gMybxP/mnyXnZ+2uDp4b/OAt5wA+M2yoXDqX9S+oXOfEUGq7yFGes66DwxJ3V570keH6E6BcfXJ3HQ9Q4tOmk5E0IAUVXlokmwg9duOWguXZd3kGDp9P8JSrl1e47DQow/DMbbq/SlOS7yljc+Qo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=UTISofAnh/irhoYyVHu+1GmnUgSlt7vBPn7c+TuE5Yk=;
	h=date:mime-version:subject:message-id:from;

mmc_omap_probe() requests the interrupt at drivers/mmc/host/omap.c:1466
before it creates any slot.  Line numbers are from master b3b75d4f18c4;
in v7.3 everything up to :1385 has the same numbering, but the
devm_kzalloc() call there spans two lines (:1386-1387), so every
statement after it sits one line lower (:1414, :1467, :1487).
request_irq() publishes mmc_omap_irq() and unmasks the line, and the
first slot is only allocated by mmc_omap_new_slot() at :1486, which sets
host->slots[id] at :1292.  host is the zeroed allocation at :1386
(devm_kzalloc_obj(); devm_kzalloc() in v7.3), so host->slots[0] is NULL
throughout that window.

An interrupt that arrives in the window, for example one left pending by
the bootloader or kexec, finds host->cmd and host->data NULL and takes
the spurious path at :733.  The dev_info() at :735 evaluates
mmc_dev(host->slots[0]->mmc) first, so it dereferences NULL before the
status check at :737.  The fault happens in hardirq context, where it is
reported as "Fatal exception in interrupt" and panics the machine.
The window is narrow: from request_irq() it spans pdata->init(), the
workqueue allocation and, inside mmc_omap_new_slot(), the mmc_host
allocation and three optional GPIO lookups before the host->slots[id]
store at :1292, so the interrupt has to be pending when request_irq()
unmasks the line and arrive before that store.

  BUG: KASAN: null-ptr-deref in mmc_omap_irq+0x51f/0x640 [omap]
  Read of size 8 at addr 00000000000000c8 by task swapper/0/0
  Call Trace:
   <IRQ>
   mmc_omap_irq+0x51f/0x640 [omap]
   __handle_irq_event_percpu+0x115/0x430
   handle_irq_event+0x59/0xc0
   handle_simple_irq+0xdf/0x100
   handle_irq_desc+0x60/0x80
   irq_work_single+0x94/0x110
   irq_work_run_list+0x46/0x60
   irq_work_run+0x18/0x30
   __sysvec_irq_work+0x51/0x210
   </IRQ>
  BUG: kernel NULL pointer dereference, address: 00000000000000c8
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0xc8 is the offset of mmc in struct mmc_omap_slot.

Report the message against host->dev instead.  It is set at :1413
(:1414 in v7.3), long before request_irq(), and a spurious interrupt is
a property of the controller rather than of a slot.  The interrupt still
has to be registered before the slots are created: mmc_omap_new_slot()
calls mmc_add_host(), which starts the host and issues commands that wait
for this interrupt.

Fixes: abfbe5f7854a083ca324282bf7e39f10bc438313 ("MMC: OMAP: Introduce new multislot structure and change driver to use it")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/mmc/host/omap.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

Tested in a QEMU guest (2 CPUs) on a v7.3 kernel with KASAN and
lockdep, with omap.ko built out of tree on x86_64 from an unmodified
v7.3 drivers/mmc/host/omap.c (two ARM-only I/O helpers come from a
build-time -include header, so the driver source is byte-identical to
the tree).  The module was bound to a stub platform device "mmci-omap"
whose platform data is allocated by the stub (nr_slots = 1), whose
registers are a reserved 4 KiB page that reads zero, and whose interrupt
is a virtual irq_desc with dummy_irq_chip/handle_simple_irq, raised from
an hrtimer through irq_work, i.e. in hardirq context.  A kretprobe on
dma_request_chan() turns the -EPROBE_DEFER of a boardless boot into
-ENODEV, and pdata->init() returns -EIO, so probe tears the interrupt
down right after the window instead of driving the fake registers.  A
kretprobe on request_threaded_irq() then held probe for 1000 ms right
after request_irq() returned, and the interrupt was raised inside that
widened window: 5/5 runs on the unpatched module produced the report
above, each ending in "Kernel panic - not syncing: Fatal exception in
interrupt".  With this patch applied the same run raised the interrupt
in the same window, printed "Spurious IRQ 0x0000" and reached the end of
the script, 1/1 run.  The unmodified window without the kretprobe delay
was not measured.  checkpatch reports no style issue; its only complaint
is the missing Signed-off-by.  The order is the same on master
b3b75d4f18c4, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/mmc/host/omap.c b/drivers/mmc/host/omap.c
index 36df578298c3..10692bb49459 100644
--- a/drivers/mmc/host/omap.c
+++ b/drivers/mmc/host/omap.c
@@ -732,8 +732,7 @@ static irqreturn_t mmc_omap_irq(int irq, void *dev_id)
 
 	if (host->cmd == NULL && host->data == NULL) {
 		status = OMAP_MMC_READ(host, STAT);
-		dev_info(mmc_dev(host->slots[0]->mmc),
-			 "Spurious IRQ 0x%04x\n", status);
+		dev_info(host->dev, "Spurious IRQ 0x%04x\n", status);
 		if (status != 0) {
 			OMAP_MMC_WRITE(host, STAT, status);
 			OMAP_MMC_WRITE(host, IE, 0);
-- 
2.43.0

