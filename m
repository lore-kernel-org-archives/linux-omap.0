Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566986;
	b=MdvmYGHxI064djDPmIA424yUtPsWb1za43QXxInqcqyBdg0km1Db6suH1SPwRmor8WWd
	 fJW05I93iVzMjFbwmh4TmpRLmBwoenFironC9KAc2BvNrNybqt6vb00uT8TM73f3awcCx
	 z0IegeUwrbDQ23vtwAfRhePZeK3LFVj8etSJy0xjBJM7NNgoBku0zUeKlujKQ8UcuNKkU
	 H++eFZGA0Z6A2gaAF1Mq4WB6MyD+1rGxZNxqUzPjHgCh/QCW3+DtXx2+VYuZcMZDG6qrM
	 IAhJp6wBvxp/TVdgwG5MV67hSJU0ErPLaUWeyaT1E4D9NovDWkE1ih/bkIJQCBmneeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tqqMRwKqp82F5cY/WSS8YRdC9LmVkykOis2KJAK9K7w=;
	b=un2T7ut2mAFth2HCApYjTpsysQTz631UYadL35zJ9ADjL8sDsC/V36Axs9QPNNyui3MC
	 tHwuyaV2aLx7PFGW2mk01d2VN5qSEEDwp1VFWtT2TIt19JSFEfYE3+HqSfsu8gL3Y3V+X
	 SABL0FDgUTeAdt/bdG6HfYTNN7BcDAfghNNfF8IO9Y/PZOx5cQgfxfPy2NEnGKMxMreYa
	 Rte0Th06nhiejNjR63RLEkEWu52CQ0AVJpT9ClJ3IFqWOjBPXyReF/VzbvltNhP4Iwpc0
	 pBFYAD6BI1d/ow7HuHWvRKbMIykV48A400RDZ7CvJmBrWwkQDXRFPyLZxj0pJfX0K1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GViZsvx6;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF77606A31D
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 04:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GViZsvx6
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-50efcbd93deso301716fac.1
        for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 20:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566985; x=1798171785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tqqMRwKqp82F5cY/WSS8YRdC9LmVkykOis2KJAK9K7w=;
        b=GViZsvx6NfywEG9zThrzGW8YF62B2+dxFZHw0/MQrgJD9xoUPiJKGls1g4+vDVT9Gw
         gJA4O5xsqgfO1Ercq4I0Gi6pJiqRMvETFhSThnTLcdYyzch1aq6NZwlr8DUSu/fQnmZ9
         EEz5cxawC+7D3Dnwxn7nRkCHNvOZRvcAnf2l8yjoaaTU/oDZeLVymYHN6ST73C2g4euI
         v2fYaKA8F6v50GnpmKHuoF8UixFeHZXuUX2L9uN8E4bz39oOGkl1WRayQu2Wcdwb1ZB9
         qSIUIVLrss1dIzr8Fx0AdfBHnfpDk+/9W0UMjSbiIALxnvPEA3I1uE/6JgeXNL/74pyh
         UTsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566985; x=1798171785;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqqMRwKqp82F5cY/WSS8YRdC9LmVkykOis2KJAK9K7w=;
        b=iPqLXSeelNXOgQNQ/JUc1MnbIdxmx3f/cxP7+nxagxK93achYV24Rz5yjFJk5Aocfb
         OZe679whkeO4Dng6Gq3CcVq8PjMXA0AyPlBHOe3lbg3SOgSfKCCCYE5XuJ91wCvSskBo
         bd00bepWzc8NBPHHzJL9vu4r5E8cU28aT/x8PiOM76ghuoQi6r3bIamsM1Z1yLhQC3FF
         cbSRAFEELTzSOahVF56wuQSnjTUFc9YDR/Wx2EScJexqQVp56UllZeJbLlnOZq3SadkV
         MPqCiVIkSPsdqg0lIFgUXb4Kg0MPFedd9EG+3+1Jx8A6eC9+4shcuyLTN3h/U4r7QY5A
         PhbQ==
X-Forwarded-Encrypted: i=1; AL+hErHKT1dvHoz3KlWInxaJ57U80fNUPJ/nqEzS3DVEJP0d9T3i1Wy4E2n8KjcL3Y09BYA/+mcCvi84GvL7@vger.kernel.org
X-Gm-Message-State: AB4q+uEYnpXcGcRSJevHPJW2O4vEuYAiFZ4MRNk9JROMvDFDcCV3gEyV
	CrS3zVwX1wN4A6CFBQ1hKnxnydS6TZhhWHY2d3TwX6sh/f2a9ZcJ+S3/
X-Gm-Gg: AZFdTZe+ywKulFlr1EjaHjf/R1Nl3HeQBxkSo+mW0kG5g5xlr8zBvDv4sYRn952BJs+
	hyYwO5GMAxuVUCvS3VGEy/c1p2DUkJI+d338HjTQWuUdk7V3tJCuoTPmkcr4O+0+wxWf5lAQJ6H
	vRZgs3rTw1NIlDJr4lUyZObb1gLnPzsi6pr+qOGG32vKgF/jUp5bPZaSPJAIWHKOKRuBdV3hqlW
	gLA95HLpA4yZV09+xwVfVmh4L3xrqMPdBpUtUw7QaDZWuxZPpyTmQb8fKi/VthGXk8/vWdghHQc
	thxE0uvTVBBY0KtOrjWQFX3cJZsKaFRPKrqXUi5WdUmnUidMpIEpg1xp4CZrTYD316fm8IOtdZ2
	/DixFE9+gUXRkqyz9QlUPYX87BCBL+9dDWLMqUpqdzS4l5X38LqO/jrXRr2wEyIli36zHpdTtAv
	j6bjU9XXAhq6qWHYVV9lbCn89D20EEGruY2odRzBa1SOCAngQ/bS4fAA2/JMCUymnJFSzeUNgBp
	jASHNsh16+JIsrgcDQkC82dixBt4Z4GvKKGyN4T5zMqNv4l2Kv0/HAvmJQNOCGvV7SebPIQyjB7
	QN0ajSaTu6rAkzFKNjFiWP2p7Ztzgkdk3cwJZ1/nvmgTMLzsM2aGoJwgSVmpzHhvkCh4NvHg22T
	k/OXb3Y5vFLiElfPIu5i/Rq3YtLMzzmoB8Hf8/va2DeUVz+qJA/G3juWYDDh7SDd5qRYpw6OGic
	k+gKfsod12epEDGA==
X-Received: by 2002:a05:6808:c23c:b0:582:4d0a:2538 with SMTP id 5614622812f47-582730c951fmr3112414b6e.37.1797566985220;
        Thu, 17 Dec 2026 20:09:45 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm4781526b6e.13.2026.12.17.20.09.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:09:44 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: kristo@kernel.org,
	sboyd@kernel.org
Cc: bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-omap@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH v2 0/7] clk: ti: Put the clocks looked up during SoC clock init
Date: Fri, 18 Dec 2026 04:09:18 +0000
Message-ID: <20261218040941.1617552-1-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The OMAP2/3/4/5 and AM33xx/AM43xx clock init code looks up clocks with
clk_get_sys() or clk_get() to set parents and rates, or to print the
boot clock rates, and never puts them. Each lookup allocates a consumer
handle, so every boot leaves these handles behind, still listed as
"deviceless" consumers in debugfs clk_summary. This series puts them,
one patch per init function. dra7xx_dt_clk_init() looks up clocks the
same way; it is not covered by this series.

On OMAP4 and OMAP5 some clocks are only used if the step before them
worked, so a failed lookup is not caught before the put; those puts
are skipped for an error pointer, since clk_put() warns about one. The
other clocks are already passed to clk_set_parent(), clk_set_rate() or
clk_get_rate() before the put.

An LLM helped write these patches and the reproduction test, and run
the test.

Tested on clk-next b8fd42bc9aa0 (multi_v7_defconfig with KASAN, QEMU
"virt" with a Cortex-A15). QEMU has none of these SoCs, so a test-only
initcall called one SoC clock init per boot (AM33xx, OMAP3430, AM43xx,
OMAP4, OMAP5). For the clocks it looks up, the DT provided fixed-rate
clocks and fixed-factor clocks with the requested rates and parents
already configured, so each clk_set_parent() and clk_set_rate()
succeeds. This checks that no consumer handle is left once those calls
have succeeded; it does not exercise the real DPLL or mux programming.
Before the series, clk_summary listed 5, 6, 2, 4 and 7 extra
"deviceless" consumers on these clocks, named after the clock. With
the series there are none, and there is no new WARN or KASAN report.

For the OMAP4 and OMAP5 error path, a second DT made the first
reparenting fail and left out the clocks used after it. The patched
kernel prints the usual "failed to configure" errors and no WARN; a
test build without the IS_ERR() checks hits the WARN in __clk_put().

OMAP2 (patch 1) is build-tested only: its init also needs OMAP2 PRCM
state that the stand-ins cannot provide. W=1 builds of the six files
show no warnings. Not tested on hardware.

Changes in v2:
- v1 was the OMAP5 patch alone. Patches 1-6 are new and cover the
  OMAP2, AM33xx, OMAP3, AM43xx and OMAP4 init code.
- omap5: skip the put for the three clocks that may hold an error
  pointer there, as an automated review of v1 pointed out.
- Link to v1: https://lore.kernel.org/all/20261215165546.3025356-1-oss.patchbox@gmail.com/

Yuho Choi (7):
  clk: ti: omap2: Put the clocks used for the boot rate message
  clk: ti: am33xx: Put the clocks used to fix up timer and WDT parents
  clk: ti: omap3: Put the clocks used for the boot rate message
  clk: ti: omap3: Put the DPLL5 clocks after locking DPLL5
  clk: ti: am43xx: Put the clocks used to reparent the CPTS clock
  clk: ti: omap4: Put the clocks used for the DPLL setup
  clk: ti: omap5: Put the clocks used for the DPLL setup

 drivers/clk/ti/clk-2xxx.c | 18 ++++++++++++++----
 drivers/clk/ti/clk-33xx.c |  5 +++++
 drivers/clk/ti/clk-3xxx.c | 21 +++++++++++++++++----
 drivers/clk/ti/clk-43xx.c |  2 ++
 drivers/clk/ti/clk-44xx.c |  5 +++++
 drivers/clk/ti/clk-54xx.c | 10 ++++++++++
 6 files changed, 53 insertions(+), 8 deletions(-)


base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
-- 
2.56.1

