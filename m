Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.180.195.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248860;
	b=fnnY8mva807XR+dVFN/k0UHRkvvhH9FtEgsaJKvsxJEbM3dx/ixH93Av2EH04auKEAEU
	 Q+3WMBp4BawGmaLlsEH3fJjAjHG/q6L0Kqoj/LYM3mWbQnTWM5XQuQIeavOu3WSlMSniV
	 6fu5zn3etGB49O70zEkXc+Lza/HKxGzCDCEwZEvgOC2BDbYpqoMobA6G1cAxDL+wZoMFL
	 Wc4GpXsJX6vCB431UYrOSSATwR/8s2g/h3LftvF0A44yMclFN/w0m3dLNBoXxsgtkm6e9
	 xK5N9ywUic16h7ElTpKnHgUYb9HAPM0q5M7Q1n8rdRqHLiNaCrePIzP0G6SLgx08+5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248860;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=ATV22lA6OYm4EVhDHGUTyMC/J2Opbfy0/yNw9w9YeJ8=;
	b=b8Z100gra1YMOixtvR1c6HGlwsZyPnYqv4f45vqub/WUXSiJKYhUMQuGLtTleGGRCvWm
	 YX7NpBwVidAhf9uV3S2645RPX7FnJTwEzKAqzK+iAUSc/a7B1hsUyA14b7LN/BZRU9cDl
	 Qh8AMZRayTb1yBPwct2KdEfTrmaP/8rKSFxO32l2UOCh+LilcCUvms1mPQQ9Hu3H2J92B
	 Rb+L/gSId8ViNDamVp9IxKVVnb8Oh31irAI7e3DFB8hBudc0InkWDI09ftH66+Q37mZlL
	 pAb4TA4jR5aauZsuTzU/VdQXJgv1dciEFJAvC41xrMBb80YcX9eGXgFG5fHFRlvmPqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mkio.de;
	spf=pass smtp.mailfrom=mkio.de;
	dkim=pass header.d=mkio.de header.i=@mkio.de header.a=rsa-sha256 header.s=default header.b=ROn1qOHx;
	arc=none smtp.remote-ip=207.180.195.6
Received: from mail-relay.contabo.net (mail-relay.contabo.net [207.180.195.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB57F606A31D;
	Mon, 14 Dec 2026 11:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB57F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mkio.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mkio.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mkio.de header.i=@mkio.de header.a=rsa-sha256 header.s=default header.b=ROn1qOHx
Received: from pxmg2.contabo.net (localhost.localdomain [127.0.0.1])
	by mail-relay.contabo.net (Proxmox) with ESMTP id 007917C302C;
	Mon, 14 Dec 2026 12:47:30 +0100 (CET)
Received: from m2731.contabo.net (m2731.contabo.net [193.34.145.203])
	by mail-relay.contabo.net (Proxmox) with ESMTPS id C97B07C2F27;
	Mon, 14 Dec 2026 12:47:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mkio.de;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=ATV22lA6OYm4EVhDHGUTyMC/J2Opbfy0/yNw9w9YeJ8=; b=ROn1qOHxUcLZB8/i6axoJs556g
	17BQ6MDqHPbaLn/Fk5K0HiYuZxIWmT4J7ufcZR99CXMa6ti91db3BamxXNorx/kE1mn/MY1hn2W7S
	1bR2FeVURVsyASZQFgBalkyhg9VGwmBtfpjH4JEn9vfmIs8g4FjtBNnFILzrW1KlHInyteM0VLb29
	NRzfGaD/qF2cedNNGAUHrOsJ5qN5mVIBpay611xYxaBKl9IWE2Lf2ezlHpPzeN0ak2cACCU0cLEYy
	KFDB85Z+wL2C8mujySBUTaxW93Q7DJV4fQgZkcCdLrT3KMDSvdo9ed+cb9OdZWjPTYxg9LqlHMZqr
	UjUXixrA==;
Received: from ip-078-042-120-089.um17.pools.vodafone-ip.de ([78.42.120.89]:64172 helo=p14s.int.kistler.com)
	by m2731.contabo.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <mk@mkio.de>)
	id 1xd4Wf-0000000Aav2-1hKj;
	Mon, 14 Dec 2026 12:47:30 +0100
From: Markus Klotzbuecher <mk@mkio.de>
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-omap@vger.kernel.org,
	Vignesh Raghavendra <vigneshr@ti.com>,
	stable@vger.kernel.org
Subject: [PATCH] spi: omap2-mcspi: align the K3 DMA transfer limit
Date: Mon, 14 Dec 2026 12:47:28 +0100
Message-ID: <20261214114728.1410496-1-mk@mkio.de>
X-Mailer: git-send-email 2.53.0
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - m2731.contabo.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - mkio.de
X-Get-Message-Sender-Via: m2731.contabo.net: authenticated_id: mk@mkio.de
X-Authenticated-Sender: m2731.contabo.net: mk@mkio.de
X-Source: 
X-Source-Args: 
X-Source-Dir: 

On K3 parts the driver limits transfers to SZ_4K - 1 bytes when DMA is
available. Since commit 8d699ff95534 ("spi: Split transfers larger than
max size") the SPI core splits longer transfers at that size, and it
does not round the limit to the word size: with 16 or 32 bit words the
split falls inside a word, so neither part is a whole number of words.

On an AM625, McSPI2 with DMA, a 4096 byte transfer with 16 bit words
is split into 4095 + 1 bytes and fails with -EIO after one second:

  spidev spi2.1: DMA RX last word empty
  spidev spi2.1: SPI transfer failed: -5

Round the limit down to a multiple of 4 bytes, a whole number of words
for every supported word size. With that, the same transfer is split
into 4092 + 4 bytes and passes, with 16 and with 32 bit words.

Fixes: e4e8276a4f65 ("spi: spi-omap2-mcspi: Handle DMA size restriction on AM65x")
Cc: stable@vger.kernel.org
Signed-off-by: Markus Klotzbuecher <mk@mkio.de>
---
Tested on that board (6.18.62, spidev, 10 MHz), before and after:
16 bit 4096 bytes fails before and passes after, 32 bit 4096 bytes
passes after, 8 bit 4096 bytes and 16 bit 4094/4092 bytes pass in
both.

 drivers/spi/spi-omap2-mcspi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-omap2-mcspi.c b/drivers/spi/spi-omap2-mcspi.c
index 916394cd3908..ab392f4125a0 100644
--- a/drivers/spi/spi-omap2-mcspi.c
+++ b/drivers/spi/spi-omap2-mcspi.c
@@ -1555,7 +1555,8 @@ static struct omap2_mcspi_platform_config omap4_pdata = {
 
 static struct omap2_mcspi_platform_config am654_pdata = {
 	.regs_offset = OMAP4_MCSPI_REG_OFFSET,
-	.max_xfer_len = SZ_4K - 1,
+	/* AM65x PDMA RX takes at most 4K - 1 words; keep whole words of any size */
+	.max_xfer_len = SZ_4K - 4,
 };
 
 static const struct of_device_id omap_mcspi_of_match[] = {
-- 
2.53.0


