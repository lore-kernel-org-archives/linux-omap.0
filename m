Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351658;
	b=cn7k43H22jbI7z6xcTrpJsgVn+n7x5L86SJ1eZf1AP2c+CzzJtdqsns5eo3HSyLo2HDO
	 xRN/LBEoDXPGvHbv3t+MReGT/e9/uswyP0GlVBZ1UJVXH09gxYqCTU22leTudx3rgPRdu
	 fVaR7BPwZD8OnHPSBwNASrUyLl/SYicv1CJrR7LRD2bKcHiXHjRZv3uehzvAa9D27/VXb
	 /inn/zkIlg/JrM0hWfs8o1JB2adZXonAovnigwfOr+Nk8zmpgS7XO/8ERDM+2/XN1Fhcn
	 pYX1ccHfTsRXe3e3IcCxBXBFVOcyTOGaQ9woC4QwD7oo9r4RiXyDtpzY12KuamEoYnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351658;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=KOWUmya55eyguprcmqSsa/7LQQaqPNvdiCAgzxjzw+Q=;
	b=VoRgXheva8tXbbzOnd5dbeXHTeiyYdsovBNNBkH1//aLjiHX2f7WOxGM7zlp7NIdMNbz
	 OmXJaGka9cbk2llLPMgW2ZyE5uFwfcxI24A6/gwoxw6GxN77obkzSca3yHAfDHRQKRzd7
	 aECCvA2KHgZZjpanhpM7IRkow/hrgxZXWmugxEz0PJsRSuRGuyTbejxKPvKfzMIWGt8bY
	 huZfRpNnaepyYHVvXcUO6xrquZUpC8no9ugfEn2Bot2VFe8NmpNB71ly6mwpMP1cvyK7M
	 xtK4PCBejlmWDgINbbf1RR94oMJS4H64dLHalvJDvgDSarCvV/rnqXisxlFZmqjxUXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kt+fQtbK;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8037606A322
	for <linux-omap@vger.kernel.org>; Fri,  4 Dec 2026 02:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8037606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kt+fQtbK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=KO
	WUmya55eyguprcmqSsa/7LQQaqPNvdiCAgzxjzw+Q=; b=kt+fQtbKvzboSaKtEd
	Vd4y6DzQC/tHHqUNLAb/+1+bOCIDKMYsQn7/+ZmwAjYSyNWnGfWIv//ykWY+1KpY
	pIQKbtHGvQMDTDolHmdFtvDvYBCtOp5LcLxgEJMnv6xAtmt8geoGxeXMB7Bj4Kt4
	Ccm9i4dK7Vu0FIGtjBRbtqoOY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD318ZrJhJrXby2NA--.21070S2;
	Fri, 04 Dec 2026 10:33:16 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] ARM: OMAP2+: display: use IS_ENABLED(CONFIG_FB_OMAP2)
Date: Fri,  4 Dec 2026 10:33:13 +0800
Message-ID: <179635159347.74470.16721954824494760766@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD318ZrJhJrXby2NA--.21070S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFy3Ww17Xw4UZry5trWxXrb_yoW8XrW3pa
	yktayvkry8WF1xKayDAF1kWrW8C3s5Ww1jvrW5Cw129ayUZrWxZa4rKayDAasrJr93G3Wr
	ZFWYyw1IvFZ5Ar7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZYFPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7g0EzGsSJm351AAA30

OMAP platform setup does not create the display helper devices for a
modular omapfb driver. The helper registration is built into platform
code and is needed before the later driver can match.

Use IS_ENABLED while retaining the checks for a supported, available DSS
device tree node.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 5ce783025c82 ("ARM: OMAP2+: Don't register omapdss device for omapdrm")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built the ARM OMAP display.o target with Clang 18 and W=1, FB_OMAP2=m
and DRM_OMAP disabled. The omap_display_device symbol was absent before
the change and present afterwards with the same configuration. No panel
was exercised.

 arch/arm/mach-omap2/display.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/mach-omap2/display.c b/arch/arm/mach-omap2/display.c
index dbec3bb9fbf469492856cc1e35e472ddc62b0dd2..0b96e7da2eac45548088093264cfef7dc5e8ec90 100644
--- a/arch/arm/mach-omap2/display.c
+++ b/arch/arm/mach-omap2/display.c
@@ -57,7 +57,7 @@
  */
 #define FRAMEDONE_IRQ_TIMEOUT		100
 
-#if defined(CONFIG_FB_OMAP2)
+#if IS_ENABLED(CONFIG_FB_OMAP2)
 static struct platform_device omap_display_device = {
 	.name          = "omapdss",
 	.id            = -1,

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

