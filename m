Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529383;
	b=EXbFblFT5F78u5Nc0IklKHxy0+LULHd+mT9pYxjTgKx0uxZRIRg20jO1YSMH6L+ENB/f
	 LaCKQekRx22NQjiatcSPj6sf6wIH/SXk/QHfH68GPmUz9CGS4pkybnRRrIuyfHYL91wzK
	 27FwNT50Gi0QnLkw+CpBNDH//YBEWy5DKvgZWxrG/mbQsxf0k2nU3lJzZhcQAVm6q/320
	 VGK79FMq6dXQ7ZWYyzHCUw0CsOB0oV+gYS54TMyIKK2D4GWQEzVl1nM0o5qahqh6QYifP
	 AgZe/k5UXAQ4Wd7t0+7r7lG4OiNBrQ9tsyhBpB6McX+oOiNhX+McI1fWcjcsvGLZcJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Subject:Message-ID:In-Reply-To:References:Cc:
	 MIME-Version:Date:Content-Type:Content-Transfer-Encoding;
	bh=sWyZ3RizJGQkJlteTGEQDWL5mfuEQNUAYEp3seEQAv4=;
	b=UWLd+MC7hcciTKspsjx1hcGXG07hmPbKyRsfqNHFQDXF6NW/jIC0nJURrHoqyzEmdShv
	 9wr7YR6wxv/x7uXboZK0+dIPnZ6OkTHrv9ok34cw++OI2M78AaHkI7HS/bGy2GODfMbaY
	 tBrO5xPw7XPcvshZMyGwBPQypyWXpC2UnTzb/an0q+ub442CPKtFiWtjh36ghAGgObEzJ
	 2fxuDYLblUEYNEK++d26fqrQsfy6RSGhG0Sy4WZGjV8ypn9JM8KKTUKyhMcYZ26tXW6g7
	 YshTAn2me3LeGmqLk+RlkUNHeH+GpDhcQaERJ57yBP253w+0RBo21owQpXmZnNCD8eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o0E3/g6E";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12845606A31F
	for <linux-omap@vger.kernel.org>; Tue, 29 Dec 2026 07:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12845606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o0E3/g6E
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce46f965939so941093a12.2
        for <linux-omap@vger.kernel.org>; Mon, 28 Dec 2026 23:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798529382; x=1799134182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:date:mime-version:cc
         :references:in-reply-to:message-id:subject:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sWyZ3RizJGQkJlteTGEQDWL5mfuEQNUAYEp3seEQAv4=;
        b=o0E3/g6ENAWPw6kJdemYpjcpRefKbPx1i2igc7L4qsuRA6fHiZuFYRKLeD8HNEWyto
         D19RVMGs/5mb1fM1Hw+Abha9KIKUIpzwzOKZm40Qp2uhzEKssxVDw41JkPX5hlTtiO5F
         QAXbyPg5yE1F97yAXlAgHLQNchhsJKblszbMcO5mTG9+GfRCnN1BsfP3soFNlUsByc4j
         Fi5eIZu2oFRnO6SiPBRCW5LVUA+P2lag/Mwhm7ih/sXfQLfaXQpIXhtb+l2MOFWmugJg
         BK0x9/vGdRIpSEkPzLhfzzcVA7AbtbCAeKEqa3XkevA4tdUykAIpZ0OidKQNAk5eeWl5
         2P1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798529382; x=1799134182;
        h=content-transfer-encoding:content-type:date:mime-version:cc
         :references:in-reply-to:message-id:subject:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWyZ3RizJGQkJlteTGEQDWL5mfuEQNUAYEp3seEQAv4=;
        b=GuhmMl6qR9VfpqWAQGV5fKbqrgiGdwOfBNZpy1wyLTDokyGChT372RVU26w8oA3oHn
         16fsk8Rll9wpky5sv3qh39wg1qcaXRflKquLenHpHO3bS/tWlLHVczB6dboLz8tjK7SW
         7I8nod4vzWzX3zUO636Ng2DQhwitRk8EUjeKmEz0O4JzEv+WyWw64wcgvUWhWFX3/PAp
         ld8qlLlFdtIUZLHtnUzz6EoiRdMYvQq0RdbRi9ZwoPDwmwJQRsfswwRgdxgG9ofTVo2U
         G2at/Ohryc/BPmnZd0mrdqf+qc6ZqGVbOKHkt0IpGnVru6Mc38m/DJIh57UaNbwtJsX8
         vMMg==
X-Forwarded-Encrypted: i=1; AL+hErHnMulco/eLh+TohgmroUKL7LcVOYEK7I4So334QfQQR85xOfbItMK5A/nijq/qkLFljh7o22cIHAfa@vger.kernel.org
X-Gm-Message-State: AB4q+uGnTS/ST0F+dnVlhMU8JvyILhxDfsX18sXNArBw+67U/D8cvDYJ
	ok66d4bv4obU16EddyXRe8euGe6ST9wySgSLEiw5x16l7byJ0OV2L9p+
X-Gm-Gg: AZFdTZdQoOkdyvjmiBbWs7GeiPwI7SomzId92L2sDxPs46UoB5qwP1u3V+7NB+780Yn
	rqsGbuh6bNYEN5I/mVBbWQMCgT6ARrxW76oajXJK0pHs4BsS9ebVC9VmwWWabhNDuiBIGXUE/dc
	Z6Eb0imK7p0wb2wi4BQdyypAE/jWtNVOMdI0OfqW/H1VCp5Kiy+fSBbN2E7T96Bla3WFkujDFHO
	U3aZe7NZxJPZT7xi4goCAy2Ga3Om11BXVg9qJJd9qTVnQF8ke8NTpNxYvccQhc6WfjzYtuf59w/
	hfuHPd4Ew1s841kD5X2GgLJT7A42AIjjroLAx1tEK4fBhrg3PW9ljg8BOS8/3pou2Tl9dNTXD8i
	Gqj28wyPE+EyJP2imiQDKQ5UGrOPzBO3+O2VHraBUza+yYrS/wLvbgsy003zEL3MbqvwtiAPlKC
	sDsYro9FRfnv7JBvR/EEy5e+bjPMfRl80B8HWDsrxOxbOHhGNf/UkGKByTUyT3DMsoGR6+MVE7R
	TttgI13C8ys8yYuL0infKeYarfd60AnWpNSN4R967r1mLiBBD03ItkfvAzDwNmxufU9RoajN62C
	ec30b/azleWi3Z/h0L3/JSrON1KJjI8QoxbEWl4QpdLDlncexX6CvlFkpaG+1pAIV40YLnmTNJb
	O6o9/GSFR+s5BVR/uK8czklFFEK/BzFgz5g2wDC4zy2y4T75xJzf/BPDd+g==
X-Received: by 2002:a17:90a:e7cf:b0:3b9:bbb6:ba56 with SMTP id 98e67ed59e1d1-3bbbb452e45mr17117062a91.27.1798529382306;
        Mon, 28 Dec 2026 23:29:42 -0800 (PST)
Received: from [127.0.0.1] (n58-110-95-24.mas4.nsw.optusnet.com.au. [58.110.95.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm51979049a91.10.2026.12.28.23.29.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:29:41 -0800 (PST)
Sender: James Poulos <jamespoulos113@gmail.com>
From: "James Poulos" <supernitsuasnowpee@gmail.com>
To: "Helge Deller" <deller@gmx.de>
Subject: Re: [PATCH] fbdev: omapfb: Request memory regions for DISPC, DSS
 and VENC
Message-ID: <reply-e7fad24f3c9cc939-1798529290.742245@gmail.com>
In-Reply-To: <3c1a487d-2e5f-4329-bbf3-62a7f08f28aa@gmx.de>
References: <20261228081652.222726-1-supernitsuasnowpee@gmail.com>
 <721399ae-9673-4e93-bb53-68430cefde3d@gmx.de>
 <CAL=YPnUJVaMH23dNdbd+WXk3waKwqAqos_Y+YhBOLpjssQzSaw@mail.gmail.com>
 <3c1a487d-2e5f-4329-bbf3-62a7f08f28aa@gmx.de>
Cc: "James Poulos" <jamespoulos113@gmail.com>, tzimmermann@suse.de, linux-fbdev@vger.kernel.org, linux-omap@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 07:29:24 +0000
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

On 12/29/26 00:10, Helge Deller wrote:
> QEMU is fine, but I doubt that QEMU emulates those graphic cards.

You're right for this one. QEMU used to model the OMAP2 display
hardware for the n800/n810 machines, but that was removed in 9.2.

So please don't apply this patch unless someone on linux-omap can
test it on a real board.

For the rest of the TODO item, I'll stick to drivers whose hardware
QEMU does emulate, test them there before sending, and describe the
testing in the changelog.

Thanks,
James

