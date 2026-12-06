Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.217.193.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582120;
	b=DbCV3eInIAZQs8LGJO8M6/pEkZy7wovPfreTnUwb0Z7xjMIC3jl1C4G1M6Y+7pzT1Be9
	 d/k2mbKm/tkhMYwN7PNCSVppSvYMuDMQS/jehCr72lWjZaItn6u+/9o3tHnLg+KLXiP2w
	 ZI0uDayUnDz7UD9UihVQMRSW83VpokNjIkpQ+mdTdn8fKB7JXy1Y1u9bgApfSz+TOYdJ+
	 EyV6+iNKk6VKl4bU/zbi1sD51gAGi0EOGAjJuMBXoYxS2e1uprk5HqliWvSI1yziNQTXg
	 KXIl4b7nLCKnWd6u0QwHvcL7ebSv5eQ6MiX8vWIJthhWXQkmHIFFYr3Tmh/LjdvGCgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582120;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:
	 X-Hostingpalvelu-MailScanner-Information:
	 X-Hostingpalvelu-MailScanner-ID:X-Hostingpalvelu-MailScanner:
	 X-Hostingpalvelu-MailScanner-SpamCheck:
	 X-Hostingpalvelu-MailScanner-From:X-Spam-Status:X-Spam-Flag:
	 X-AntiAbuse;
	bh=FsIbl97nRBGObXqyaUDKl/jyDphzAPlfqHZXJXJL7uw=;
	b=0mnbVwKfaCqKUh6vgGDuvZHR+9jViWef3blJj6Kal4pIlwzTjL+bIg+K6Q9g1sH54ioO
	 KFEpOL5zdlIJveO0GrbPMkXw531m4BEJTgeJm23h8QHi+EuVD+PEbKIbTcIuajifVilt0
	 OvnN8AfvQLWz4cs5qy3kvm64D1xRRPlVK8WsX7T/9/gt5zF4+a1AbUFrUS0KEwD2CyJyr
	 h+UpZvnGyI+GoYDnnRLIdwqKI1bRsB7jDevx9nto0/01QLS10+cVAqkXL3mr4pBTZYthK
	 v+X9a8DnGpWQF/iMqyAJk3SpsTjExnsKAqFBRcOO4+4j7ndhVoOaFoD211w6PMgktsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bitmer.com;
	spf=pass smtp.mailfrom=bitmer.com;
	dkim=pass header.d=bitmer.com header.i=@bitmer.com header.a=rsa-sha256 header.s=default header.b="oKp/7VU+";
	arc=none smtp.remote-ip=31.217.193.162
Received: from wp23.hostingpalvelu.fi (wp23.hostingpalvelu.fi [31.217.193.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFC9606A321
	for <linux-omap@vger.kernel.org>; Sun,  6 Dec 2026 18:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CFC9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bitmer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bitmer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bitmer.com header.i=@bitmer.com header.a=rsa-sha256 header.s=default header.b=oKp/7VU+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bitmer.com;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=FsIbl97nRBGObXqyaUDKl/jyDphzAPlfqHZXJXJL7uw=; b=oKp/7VU+JrUt7+wUCqat/yP+xZ
	fxHCS2jTFN7HPpTIr38G5Bga8tHPEyf8li0XDbkV1jZlNp9M7rjKiJLV3W2IYhjIbS8jo1AkNMaqT
	p1jPQs0SOASEQrSS9OFZlNlc6ftS1OQ+3zglK/LU9BogsI6nFQp2X3HM7eua0XEiFMro86SwDCk/w
	kWcoocQc4FsvzR2JnxCEG9xtDeKK2R1/4WI3oW9XmOIa0AzFef3MVVRKSs3a6Kj6LocJ2PbvZ8Au6
	LURsvRr3XqJTGumeFAg7ktkO7sspPr+ftc+npXLXCmOpLKvpTkMH/lxkwdUaqmV7LAe7qxxViTNid
	Piiv7Yew==;
Received: from 91-152-151-165.elisa-laajakaista.fi ([91.152.151.165]:37066 helo=[192.168.0.12])
	by wp23.hostingpalvelu.fi with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.97.1)
	(envelope-from <jarkko.nikula@bitmer.com>)
	id 1xaH4m-0000000Gqfx-19hx;
	Sun, 06 Dec 2026 19:35:08 +0100
Message-ID: <4b2233c6-d1bc-49bf-b107-01e2c742808f@bitmer.com>
Date: Sun, 6 Dec 2026 20:35:04 +0200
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
Subject: Re: [PATCH v4 2/2] ASoC: ti: omap-mcbsp: Implement set_tdm_slot
To: Joseph Telaak <joseph@telaak.dev>, Sen Wang <sen@ti.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-omap@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203-omap-mcbsp-tdm-slot-v4-0-08985f4284f9@telaak.dev>
 <20261203-omap-mcbsp-tdm-slot-v4-2-08985f4284f9@telaak.dev>
Content-Language: en-US
From: Jarkko Nikula <jarkko.nikula@bitmer.com>
In-Reply-To: <20261203-omap-mcbsp-tdm-slot-v4-2-08985f4284f9@telaak.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Hostingpalvelu-MailScanner-Information: Please contact the ISP for more information
X-Hostingpalvelu-MailScanner-ID: 1xaH4m-0000000Gqfx-19hx
X-Hostingpalvelu-MailScanner: Found to be clean
X-Hostingpalvelu-MailScanner-SpamCheck: not spam, SpamAssassin (score=0.711,
	required 5, ALL_TRUSTED -1.00, KAM_DMARC_QUARANTINE 1.50,
	KAM_DMARC_STATUS 0.01, KAM_MANYTO 0.20, TVD_RCVD_IP 0.00)
X-Hostingpalvelu-MailScanner-From: jarkko.nikula@bitmer.com
X-Spam-Flag: NO
X-AntiAbuse: Primary Hostname - wp23.hostingpalvelu.fi ; Original Domain - vger.kernel.org ; Sender Address Domain - bitmer.com

Hi

On 04/12/2026 5:13 am, Joseph Telaak wrote:
> As bit clock and frame provider, McBSP sizes the frame from the SRG
> input, the set_clkdiv() divider and the rate. Only a machine driver can
> call set_clkdiv(), so with simple-audio-card or audio-graph-card the
> divider stays 1 and the bit clock runs at the full SRG input: 96 MHz on
> OMAP3, a 2000-bit frame at 48 kHz.
>
> Implement set_tdm_slot() so these cards can ask for a frame of slots x
> slot_width bit clocks with dai-tdm-slot-num and dai-tdm-slot-width.
> hw_params() then picks the divider for the rate. McBSP sends a frame's
> words back to back, so a sample must fill its slot and the channels fill
> the active slots, which must be the low ones. Both directions share the
> frame, so non-empty TX and RX masks need the same number of slots, and
> I2S or left-justified need two slots. Slots McBSP can't do are refused
> when they are set, and a slot count I2S can't use at open. As clock
> consumer, the slots are checked but have no effect.
>
> startup() pins the channels and sample width to the slots. If the sysclk
> was set outside a stream, as simple-audio-card does at init, it also
> limits the rates to those the sysclk divides to within 0.1%, the IEC
> 60958 level II clock tolerance. hw_params() checks the stream against
> the slots and the sysclk, including one a card sets in hw_params(). With
> the SRG on the internal fclk, the sysclk must be that clock's rate:
> McBSP has no MCLK output, so simple-card's mclk-fs, which passes rate x
> fs, is refused instead of giving a wrong bit clock. This is checked in
> hw_params(), not in set_dai_sysclk(): simple-audio-card sets the sysclk
> before the format and the slots.
>
> Both directions share the sample rate generator: once a stream is
> configured, until its hw_free(), the other direction must use the same
> rate and the sysclk can't change, not even for that stream's next
> hw_params(). Otherwise a stream on its own reprograms McBSP on each
> hw_params(). The slots can't change while McBSP is configured. This
> applies only when McBSP provides both clocks from the SRG, which is why
> the core's symmetric_rate isn't used: as clock consumer, the directions
> can run at different rates. Without slots nothing changes.
>
> Tested on an OMAP3630 board whose McBSP4 drives the I2S input of an
> ADV7513 with no MCLK, with 2 x 32-bit slots and adv7511 taking S32_LE: a
> left-only and a right-only 44.1 kHz tone each play on their own side (96
> MHz / 34 gives 44117.6 Hz). 48 kHz (0.8% off), S16_LE and mono are
> refused, and plughw converts them. With simple-audio-card,mclk-fs set to
> 256, hw_params() refuses the 11.2896 and 12.288 MHz sysclks.
>
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>
> ---
>  sound/soc/ti/omap-mcbsp-priv.h |  12 ++
>  sound/soc/ti/omap-mcbsp.c      | 351 ++++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 359 insertions(+), 4 deletions(-)
Acked-by: Jarkko Nikula <jarkko.nikula@bitmer.com>
