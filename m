Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239282;
	b=vm4EKfjIxRDpER3r3kKRrbRP9VYyzWe9IKIxswIIHy/H6Ka/XwvGVPDYBs3NIWiIDVuC
	 +baJn/iPN25gRowzBP3ellQdbwGI85aSPBxJaye98Fy1gjtDqcj6gnARf8+THKrprr8oA
	 PUJ514HGOWFciz1A36AN4G/Wz8r8WRJhhOrD9DWT3QXLqtgk7QcaIB2zecYVlv1oBaLJR
	 BhxqJDyKOSnfn72D4wZwJ4jFRBmtEMAGPkbrvgXv+fCTwZX4UUIYfcIWqKFFyPGapxwJ6
	 EGxU6bnMJA6VvHii+srbce44xAnivgSdzPdF2wKaZUEblFnHa+yzWlZaOHBuU7xqixA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239282;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+dsiee7UNVogrd6x/mJSfRW1k57x8gV+JrmXQSxMh70=;
	b=YStgJaBF3kkWRucG0R+RjKm7skKcT8XUFlBmhTAf9ZHxBP0/0Kzly21rJAE5AtBRB7RG
	 QAGkTLbgiK8FCYlTbPLGHtSchmcIbxw6cH2tEgmycDSWI+85EIItK/ckmaD4zStpxIDOo
	 g2N3HnOqFrPKwGHFhyHFxr9JT93r0ioTZPn+lWL6CsdwobRaE9wSLzOppm6vQ4mRLw8/B
	 ExdMuFIgv7BbpFlbENfL2zsIPZIZTmQgfrjl58EGC5FMejR8qREAjYGlwzzye3sZEz4Do
	 EFTy+NM6p9kEUPxWPL35VqP+230vu8EWNFrZ2uKZHLIS8cWO3PtyO028Pq4K+UIzaRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkKlxaLp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF856072387;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkKlxaLp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45A651F02836;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=+dsiee7UNVogrd6x/mJSfRW1k57x8gV+JrmXQSxMh70=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JkKlxaLpXfmBRnze9Wzxi8Bdp6oEkHnft/olsRG5Q9xudXWlgjjq+LslNG86JbCyI
	 uMohBKEldTWt1QpmQ8wXp8OY62afCHIaknPAxKN/0jzQDXwo8lkbxkXiUVWj7jZHK/
	 9mB/j+Yjeg0yfRjM/RmQlfXZQubiy6HUBW0LeZBgXCKM6XWEfMxiXBTi2PNF4lNdeN
	 +LBCdnqGnDuO2exhXHjX/qPeRghjbn3NjjUHSeLW0axZV/OHXcjaKQxE75Je9SNwR9
	 TihrNkkY5dOLtj6msXjXxJkk8EI4PV+HpCjiTYWKrxogxK2J/N+C33VoWonseRIqkF
	 mRHOTGAdTsuIA==
Date: Mon, 14 Dec 2026 10:08:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
	linux-mmc@vger.kernel.org, stable@vger.kernel.org, Aaro Koskinen <aaro.koskinen@iki.fi>, 
	Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH] mmc: omap: use host->dev in the spurious IRQ message
Message-ID: <20261214-adaptable-whispering-skylark-b3bac9@quoll>
References: <20261212073427.3131600-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212073427.3131600-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 15:34:26 +0800, Yuanfu Xie wrote:
> mmc_omap_probe() requests the interrupt at drivers/mmc/host/omap.c:1466
> before it creates any slot.  Line numbers are from master b3b75d4f18c4;
> in v7.3 everything up to :1385 has the same numbering, but the
> devm_kzalloc() call there spans two lines (:1386-1387), so every
> statement after it sits one line lower (:1414, :1467, :1487).
> request_irq() publishes mmc_omap_irq() and unmasks the line, and the
> first slot is only allocated by mmc_omap_new_slot() at :1486, which sets
> host->slots[id] at :1292.  host is the zeroed allocation at :1386
> (devm_kzalloc_obj(); devm_kzalloc() in v7.3), so host->slots[0] is NULL
> throughout that window.
> 
> An interrupt that arrives in the window, for example one left pending by
> the bootloader or kexec, finds host->cmd and host->data NULL and takes
> the spurious path at :733.  The dev_info() at :735 evaluates
> mmc_dev(host->slots[0]->mmc) first, so it dereferences NULL before the
> status check at :737.  The fault happens in hardirq context, where it is
> reported as "Fatal exception in interrupt" and panics the machine.
> The window is narrow: from request_irq() it spans pdata->init(), the
> workqueue allocation and, inside mmc_omap_new_slot(), the mmc_host
> allocation and three optional GPIO lookups before the host->slots[id]
> store at :1292, so the interrupt has to be pending when request_irq()
> unmasks the line and arrive before that store.
> 
>   BUG: KASAN: null-ptr-deref in mmc_omap_irq+0x51f/0x640 [omap]
>   Read of size 8 at addr 00000000000000c8 by task swapper/0/0
>   Call Trace:
>    <IRQ>
>    mmc_omap_irq+0x51f/0x640 [omap]
>    __handle_irq_event_percpu+0x115/0x430
>    handle_irq_event+0x59/0xc0
>    handle_simple_irq+0xdf/0x100
>    handle_irq_desc+0x60/0x80
>    irq_work_single+0x94/0x110
>    irq_work_run_list+0x46/0x60
>    irq_work_run+0x18/0x30
>    __sysvec_irq_work+0x51/0x210
>    </IRQ>
>   BUG: kernel NULL pointer dereference, address: 00000000000000c8
>   Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> 0xc8 is the offset of mmc in struct mmc_omap_slot.
> 
> Report the message against host->dev instead.  It is set at :1413
> (:1414 in v7.3), long before request_irq(), and a spurious interrupt is
> a property of the controller rather than of a slot.  The interrupt still
> has to be registered before the slots are created: mmc_omap_new_slot()
> calls mmc_add_host(), which starts the host and issues commands that wait
> for this interrupt.
> 
> Fixes: abfbe5f7854a083ca324282bf7e39f10bc438313 ("MMC: OMAP: Introduce new multislot structure and change driver to use it")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/mmc/host/omap.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> Tested in a QEMU guest (2 CPUs) on a v7.3 kernel with KASAN and
> lockdep, with omap.ko built out of tree on x86_64 from an unmodified
> v7.3 drivers/mmc/host/omap.c (two ARM-only I/O helpers come from a
> build-time -include header, so the driver source is byte-identical to
> the tree).  The module was bound to a stub platform device "mmci-omap"
> whose platform data is allocated by the stub (nr_slots = 1), whose
> registers are a reserved 4 KiB page that reads zero, and whose interrupt
> is a virtual irq_desc with dummy_irq_chip/handle_simple_irq, raised from
> an hrtimer through irq_work, i.e. in hardirq context.  A kretprobe on
> dma_request_chan() turns the -EPROBE_DEFER of a boardless boot into
> -ENODEV, and pdata->init() returns -EIO, so probe tears the interrupt
> down right after the window instead of driving the fake registers.  A
> kretprobe on request_threaded_irq() then held probe for 1000 ms right
> after request_irq() returned, and the interrupt was raised inside that
> widened window: 5/5 runs on the unpatched module produced the report
> above, each ending in "Kernel panic - not syncing: Fatal exception in
> interrupt".  With this patch applied the same run raised the interrupt
> in the same window, printed "Spurious IRQ 0x0000" and reached the end of
> the script, 1/1 run.  The unmodified window without the kretprobe delay
> was not measured.  checkpatch reports no style issue; its only complaint
> is the missing Signed-off-by.  The order is the same on master
> b3b75d4f18c4, where the patch applies.
> 
> A reproducer is available privately on request.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




