Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.217.193.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398188;
	b=x4ekS8dVl91UC8NMTy/NjG82+BlAlpoYU7K9XwZXAQuvh4R2I2A/p8kv1PXPNJ5xtDiN
	 b+GosAw15pzSBLwlnqfbA4gFSvebSTokn6ua3pZ2DZ9wfrXP6mgYQNWEXnBEJJwzZOYH3
	 1xLJOweJD7HMUNXBfdXJhk238yGnm3niayt6fzvn9fWxwPsgkYFG7Bn6O8zZIKX65ulzl
	 tPs1ce+hKEnLn8MyJ3RWaRn2wgfZsJEs6RroJCMwi89f9+NyecEHSFWMl7hwXB2O97eeN
	 yiYsT0zQn9gc4lbiQxslKCAzp0n7b9Pk4dWOJgT5ujvD1PNsCXCswCQwyXxHDqVBzbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398188;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:
	 X-Hostingpalvelu-MailScanner-Information:
	 X-Hostingpalvelu-MailScanner-ID:X-Hostingpalvelu-MailScanner:
	 X-Hostingpalvelu-MailScanner-SpamCheck:
	 X-Hostingpalvelu-MailScanner-From:X-Spam-Status:X-Spam-Flag:
	 X-AntiAbuse;
	bh=SdH8mj8G3O0ItD2bKmanH7wWMAYkcfEmxSOucpeefoY=;
	b=vZh06chyyH8DY1bR5d75Kfg4s90nJtkdpN1q5GcfUCvyTTdaAjneBtvAMTwoWQ3ylyc/
	 KrBy3ozfcf55MU8cVjyDmfm67dt4PLlZv80BQr7EW1dnXGqvv7F9pVMVL9xDM+jILUrZ8
	 a65Aedw4L+wpnGY1r7Obn45PnTqiRAwOe+YuoIpwfQF+mj+itx58eCcNK1iiSvbaaAJ9w
	 9hiTjiNKgNKMewhXbv2Bzx4dcelZ0O3/FtLB6G2Tar2sUn5bVnZgQayKYuM6UIP3o+fHj
	 mKY8vBghdnyG/DiDjpHZImczf1L2XkIZsgyOhIXa3OArK9OEulDwP6KozP2BKnO46eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bitmer.com;
	spf=pass smtp.mailfrom=bitmer.com;
	dkim=pass header.d=bitmer.com header.i=@bitmer.com header.a=rsa-sha256 header.s=default header.b=dvkEaDHp;
	arc=none smtp.remote-ip=31.217.193.162
Received: from wp23.hostingpalvelu.fi (wp23.hostingpalvelu.fi [31.217.193.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C817606A321
	for <linux-omap@vger.kernel.org>; Sun, 27 Dec 2026 19:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C817606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bitmer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bitmer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bitmer.com header.i=@bitmer.com header.a=rsa-sha256 header.s=default header.b=dvkEaDHp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bitmer.com;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=SdH8mj8G3O0ItD2bKmanH7wWMAYkcfEmxSOucpeefoY=; b=dvkEaDHprlLnBsUdH+uFdvnzLL
	Y7VGv32Xl7OHYDdDwIPg+cf+pyza3w0UYdCw74N9/EDFmhwJ1vg59Qnju7uNexWHFTjJbd8CoNjKx
	2UHqbtlU6yPC7x3PUvsfM08JfMaBnY2cEg9+69XLUEyAxB7CSBhyRirxZ3oD0Kc5bdTb5O9I4FFE+
	bMhS0aolwhzPfcNEXketefCk0KYQVSXHwhawjp/NxQ9eVHTUdATHIdB7Psfp7PrHUL1xcih3UwISk
	xdaKhLgnyq7SAsCdIBGpJ81G1rt9wUL8g2euGk/REmwHTeHb7hx4vTIqRmEZ/M/7ngxv/bsM+hMBd
	mopxiOYg==;
Received: from 91-158-174-219.elisa-laajakaista.fi ([91.158.174.219]:57206 helo=[192.168.0.12])
	by wp23.hostingpalvelu.fi with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.97.1)
	(envelope-from <jarkko.nikula@bitmer.com>)
	id 1xhtW6-00000009L2l-49zr;
	Sun, 27 Dec 2026 20:02:51 +0100
Message-ID: <ffa04a4b-dc67-42af-a0e6-2dcb32051f38@bitmer.com>
Date: Sun, 27 Dec 2026 21:02:46 +0200
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: ti: omap-dmic: Don't put the clock returned by
 clk_get_parent()
To: Yige Jiang <yigejiang86@gmail.com>, Sen Wang <sen@ti.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-omap@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <rc-900-20261201-vc-412-4fdd91e4168d@gmail.com>
Content-Language: en-US
From: Jarkko Nikula <jarkko.nikula@bitmer.com>
In-Reply-To: <rc-900-20261201-vc-412-4fdd91e4168d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Hostingpalvelu-MailScanner-Information: Please contact the ISP for more information
X-Hostingpalvelu-MailScanner-ID: 1xhtW6-00000009L2l-49zr
X-Hostingpalvelu-MailScanner: Found to be clean
X-Hostingpalvelu-MailScanner-SpamCheck: not spam, SpamAssassin (score=0.711,
	required 5, ALL_TRUSTED -1.00, KAM_DMARC_QUARANTINE 1.50,
	KAM_DMARC_STATUS 0.01, KAM_MANYTO 0.20, TVD_RCVD_IP 0.00)
X-Hostingpalvelu-MailScanner-From: jarkko.nikula@bitmer.com
X-Spam-Flag: NO
X-AntiAbuse: Primary Hostname - wp23.hostingpalvelu.fi ; Original Domain - vger.kernel.org ; Sender Address Domain - bitmer.com

Hi

On 21/12/2026 1:48 pm, Yige Jiang wrote:
> omap_dmic_select_fclk() gets the fck mux with clk_get_parent(), which
> takes no reference and returns the parent's own struct clk, and then
> calls clk_put() on it. This drops a clk_core reference the driver never
> took and frees the struct clk that the mux's clk_hw still points to.
> It happens on the first DMIC capture after probe on omap-abe-twl6040
> boards, which any user who can open the capture PCM can start. After
> root unbinds and rebinds omap-dmic, the next re-parent passes the freed
> clk to clk_set_parent() and puts it again: a use-after-free and a
> double free.
>
> Remove the clk_put(mux). The mux is only borrowed for clk_set_parent(),
> and the !mux error path already does not put it.
>
> Fixes: 573eda59c772 ("ASoC: dmic: Fix clock parenting")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_SND_SOC_OMAP_DMIC=m (object only, no new warnings).
> Not runtime-tested.
> Trigger: the first DMIC capture hw_params() after probe on an OMAP4 omap-abe-twl6040 board (any user who can open the capture PCM); the use-after-free needs a second re-parent after root unbinds and rebinds omap-dmic.
> Found by our LLM-integrated static analysis tool under development.
>
>  sound/soc/ti/omap-dmic.c | 1 -
>  1 file changed, 1 deletion(-)
Acked-by: Jarkko Nikula <jarkko.nikula@bitmer.com>

