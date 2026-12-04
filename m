Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376250;
	b=OVW6mJlS+LSwh9XdgIArYRKtY6oo3Zx6ILnjZUzWg6QMbnTSNAjtatefPJJIDJ3DmYTE
	 vn7AfCMgNIA8VOtQAPCzJ6qKG5OcqV1vSQEEYc0vU2e5zrDCKqlXxDHo5f9ZIKfLhuWLk
	 f5yBqtvp3xSGLnS/se2wzr048+mJKKsgT/5/DrUaKQfQ32qiuh/mFvRU2JOlIb6w5L+CY
	 E04NhkpI5WAbC0Fyabj/nETBwae82/AHbC38eAqqiTCeMnOyWn9b6NQYP0ks4h1oP+V/r
	 Lrqq5vsXoTdTE4RPNzfRqQTe33zqkPjIToHjWgu/1Xg/Tv/JOWS5wBdnHEkd+xeR/lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8Upp+o52B0gjbtFDH7XsuA7JuvOVMPJZo8tmL7c+cmY=;
	b=nBgJOWpqNaw7q5atu7KpzT2Omk2JxbdAUCYUhgLaQTwXeNvZ/yj9bbUvAT7q+XDgvSZQ
	 /D6hZ0GLQTg3fwkobA/+O7/WYNfq2wVvMBCgu8iV8qubzzFWOxRoLgufAxJhrRDAgUEuy
	 0LA4reK7MW0SdWSr2+5MC066IxewQtAQnTBpQVE9TP2I2DaIpZPXUSNvO+AcTAZRNNS4T
	 IPG7+rRFrS7J4uacflQCaZ+05LrsSfJO4Lj0CIK80snaOAhS2fzidD6e/8k79LuHyTaXq
	 A4s+fUDKZIP9eKtdwTZiFbXNAD7P7PCvIXy0HfxCZRENhpmDLEjEWW08eKe4mxIxlcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ae7qvcDN;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239B5606A33F
	for <linux-omap@vger.kernel.org>; Fri,  4 Dec 2026 09:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239B5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ae7qvcDN
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso3703185e9.0
        for <linux-omap@vger.kernel.org>; Fri, 04 Dec 2026 01:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796376248; x=1796981048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Upp+o52B0gjbtFDH7XsuA7JuvOVMPJZo8tmL7c+cmY=;
        b=ae7qvcDN0rpH/o/jm4AnEoHfr0e0laa5PuF8pS/fORCACHuf4mKTvREhFPhAcTw+qe
         n8HTfQUDk3fn7T3vFfwjX/i9zEwm3zkpDY7LZvU2lWDqfj0ZIyi2FQIp8exn+W6DII5K
         hMOjM/hVI8DsImuTKFSKUS2sHJoA1mzBLlgbx5waDm0eNSPBj9GLQAMdhss619XUz267
         VFZoNZriP5xjdxrxq9+nTqgS23lPkVY3q908WUA4HZezoMfqEwpEd49HWNXSwhoMAJV5
         OEy04nocD3fAQk/IbgVTsR2v1CW5RxI0uoAUv+vYIoonZaay4LWmOmJnTytmkmGY61g1
         T4nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376248; x=1796981048;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Upp+o52B0gjbtFDH7XsuA7JuvOVMPJZo8tmL7c+cmY=;
        b=rTa1ZIRZM9hMbSoGEm01zFNlL0dRJo8J0Od4SHHU8Dh47SL+TZROQGuoCHmJW1ehUF
         i2bq184Y9U7IqJaxCLqY6gWLTg/w3d3ZA6xYTmf186I9MgC8iohwsWehI3JqqAjicDf0
         2QkBKGU6uMhc5UEGQ4bodJ4o2FVs/AsNMFpUoQOR+SSzUlYtmHeLrGcVRbBNHVk0oiMa
         qlbHeYYG+Z55scZmlOKzr53FYGGmksIK0ToSlYdlIXG8OFYfDFNpTYor2e4/6hhEShmY
         jcA9J0RqJ8nd4pq69zhPcdysFmd7DwqFq36fbG2AyE39lSMEL0towOmsgwuDyBKkru0D
         KKnw==
X-Forwarded-Encrypted: i=1; AL+hErEmPR4NOP8cdI79JUndmILFasIOwAFcFr1wI/73qI5B4XlNOzmPHlf89mXtlwJXg/RDSYuyh3OhStOC@vger.kernel.org
X-Gm-Message-State: APuU4Z/2BIW8cXnwnuarOI3CLFykhBVaJ7EKRaWRc8H//GEEp9rYRRGm
	QkDvXDCeOD78fvEHugKNNlx8adlU7h0pugWYOHAzCVFdZUaUp0WBVo0MMmMg2GMv7Hw=
X-Gm-Gg: AZFdTZfqnemRzao7wXDw6N0id+LtUcUj3VBGJnYgQdtWnkY5fh1e3CGqvMp6MrBmunS
	oeuuIfNHZ0ooVTOUE3T2mtAyGolGFDJR2BUA7wXbyl4iDHfM0dlnAZkLSzopLmqWXfwKkA9dGPn
	lXE4Ct+MaUTHKB5pFCqzr4nbg+gfDRL7KnDRjjTjhGmvS/U8HamSReOs3e6JcHtEsTUEwk5nLMZ
	iOmH09BSnaUTkOGy/Qer6xxa4qQCQqrPRbV4Emb9cylCGu0EXbFQmTj1P/wIHULG7P8r8LehWQh
	z57Q99NeFRfROe8IsE4iOOVfMjlOq7+o6hEbrgDh1L+F/H3lh6dp/V7SwGEZBs9/WO2JwyLl2UM
	QjdH/BZUaNBtdtUuw6JnqeVE+wm0ZZceiJflO+jJp/XqcS7O4CePcviiXbGkCLOYIhW4arBU1g1
	nxcqnT0aYljQ6oFnKXKj0sYttefz1SKR6pyoiAS5nemF/XXNm7x/FeY0lZ4S1cK6s14bANuKSaE
	t7Q0bXdp1q5htFby2qwuFoLNcZRhD/kjg79y1oJOHT6obUBhEARmKj5CBETt4/qhM1VVLv3nOgJ
	0XjNV9zU1AHsaToQV/RA9jnTv9YL9dbKmSPXkFvy4jQYpEYl
X-Received: by 2002:a05:600c:3114:b0:4bb:665f:7e52 with SMTP id 5b1f17b1804b1-4bbeb8bc05dmr27776635e9.10.1796376248680;
        Fri, 04 Dec 2026 01:24:08 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm39809655e9.3.2026.12.04.01.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:24:08 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Heiko Stuebner <heiko@sntech.de>, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 "Thomas Richard (TI)" <thomas.richard@bootlin.com>, 
 Andrea della Porta <andrea.porta@suse.com>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Dominique Belhachemi <db@domibel.de>, Doug Anderson <dianders@chromium.org>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Hal Feng <hal.feng@starfivetech.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Joshua Peisach <jpeisach@ubuntu.com>, Linus Walleij <linusw@kernel.org>, 
 linux-clk@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-tegra@vger.kernel.org, Michael Turquette <mturquette@linaro.org>, 
 Michal Wilczynski <m.wilczynski@samsung.com>, 
 Naushir Patuck <naush@raspberrypi.com>, Nishanth Menon <nm@ti.com>, 
 Palmer Dabbelt <palmer@rivosinc.com>, 
 Prashant Gaikwad <pgaikwad@nvidia.com>, Rob Herring <robh@kernel.org>, 
 Rosen Penev <rosenp@gmail.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Tero Kristo <kristo@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Thomas Abraham <thomas.ab@samsung.com>, Timo Alho <talho@nvidia.com>, 
 Tony Lindgren <tony@atomide.com>, Wentao Liang <vulab@iscas.ac.cn>, 
 Xingyu Wu <xingyu.wu@starfivetech.com>
In-Reply-To: <20261127192620.3443537-1-lee@kernel.org>
References: <20261127192620.3443537-1-lee@kernel.org>
Subject: Re: (subset) [PATCH 00/10] clk: Fix OOB writes, UAFs, ERR_PTR
 dereferences, and rate-calc bugs (batch 2)
Message-Id: <179637624321.3916230.417624864974852305.b4-ty@b4>
Date: Fri, 04 Dec 2026 10:24:03 +0100
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1275; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=A+cJcaUZmXadE8evZl3wI7siVobWxxlb0DHUApQgbA0=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlCbduzL+9gffrJ07ZC6dXFwEnXTN4uvXzdNNMpKsCz6
 Luz1K9zHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhI0QaG/4kf1vnP3CnspRK7
 jeunllVsXsg0y7PMlnu3CbaW625lmczIsDl725RjdVt8Pc7fbX4VdNGjw2Xm0fdbTe+ckWr6Ipi
 dxwIA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to clk/linux.git (clk-pile), thanks!

[01/10] clk: ti: fapll: Fix output clock array allocation and bounds check
        https://git.kernel.org/clk/linux/c/2a866acf9b7f
[02/10] clk: tegra: bpmp: Drop manual clock unregister on provider failure
        https://git.kernel.org/clk/linux/c/b473edca8fe5
[03/10] clk: starfive: jh7110-sys: Use devres for PLL0 clock and notifier
        https://git.kernel.org/clk/linux/c/e625469a8c8a
[04/10] clk: starfive: jh7110: Duplicate top clock bulk arrays per device
        https://git.kernel.org/clk/linux/c/cd2dd80440c1
[05/10] clk: rockchip: cpu: Allocate rate_table before registering notifier
        https://git.kernel.org/clk/linux/c/039aa70776a7
[06/10] clk: tegra: bpmp: Skip ERR_PTR entries in tegra_bpmp_clk_of_xlate()
        https://git.kernel.org/clk/linux/c/f7f4c102cfda
[07/10] clk: rp1: Propagate determine_rate() return value for PLL dividers
        https://git.kernel.org/clk/linux/c/9d15232e8d44
[08/10] clk: rp1: Reference secondary PLL divider clk_hw in parent tables
        https://git.kernel.org/clk/linux/c/f94ba5db0590
[10/10] clk: versatile: icst: Check kasprintf() and put parent node on error
        https://git.kernel.org/clk/linux/c/443452dcbcc9

Best regards,
--
Jerome

