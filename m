Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616133;
	b=iLP5t6m9xpBqbqYIgYQDmucn3QhX837/Gtdw7ULoy8Mw3vlbX0R3VzpIjRD1t55cB6ib
	 fanM4PAqO/f8sntuqbUnotf6Mtse6gN1v1bESSm1nK9DBZ2mkWVg8fPIgqFP7fyjt4SyH
	 RdcswMAyGwegrHWOK29ptq0034Bg/xO0znssVuLSBTKZSGTiXMkJEs8rc2lpAp9zxZCfV
	 gvg8OuugOXXdWHo7wd6AfEq6NzsN+7zPKBBG84uuxTyfyfyTXg/VOmOGQR0FdsnP/XTy3
	 fV3opVZht6PyHd+MnCaqExHG6rErKXjq0X/cnOPl/bJWXxlTX235YmUxyZVp6ZV5NZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=h9mIxCV0pokrEzcl0EaWCklkjIDEtuRiQ6PAGTnk9P8=;
	b=Au35xkGVT91SiMdkNJY8f/XSdGYGSi1tb0e6NYVbiFBrAvtZPYjgoBgDiDtBPL9/7pzC
	 sZUJUaYkKXAfvPrqRrWV343MPZA4FZLTJys4sPWH8L62FuWWmEtPswSc5pu9EakaWblxE
	 FAO26oUXYBPMXwOHvIeuNXN6+w/QFiL5y8zmxJD314IHmWdSHeGBh54KNIyEL7rrN+oew
	 IW9eeEO7qAqJnyNBTtiBkI+mP39bza35Q4E5gubu39+PfQrBibnnsxZJ1iSq+TftrcQx9
	 tJ5BoKQW7lffFvAukVLMC63ldSPrEoPTL7SEgrXfElxiIAoRUamRGsSiGc74v0NF+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kZfjxpfN;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCDC606A691
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 17:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCDC606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kZfjxpfN
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0634667aaso5025315ad.0
        for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 09:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797616132; x=1798220932; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9mIxCV0pokrEzcl0EaWCklkjIDEtuRiQ6PAGTnk9P8=;
        b=kZfjxpfNCYQeHVNDIlBujQGV/jDwK7aWUDQdgDqSj6aQ9VMiFAKEfWlfuGR1o8w56q
         HLjO4UKqf05aSGdeJ0MrXG/NfLhsgcfynwlEZc/cueaR5pIezEQe5tR302bChepDxNfS
         Gku/0Ll/vhui/QzJNz6Dt/pDcO9vh/Vhu8Js1stt6SGCn/OFUFSR4vB2CnmTgxUdz6K/
         wUq+1pC840jlpXU6QMsOeDx6gpzB6+vXd9ZSlupWFDpS9w+ODeT36wF30vc737C93isw
         Eh2jc/g8DIXO/IVw1Kv6mDQDLRtr/B54E1cuNx7KxJygqyWJ/xrLIVy/puU9YrjF2CgW
         N9SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616132; x=1798220932;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h9mIxCV0pokrEzcl0EaWCklkjIDEtuRiQ6PAGTnk9P8=;
        b=ObPxu7lM1lDdTPy6qMNH5DBnzx6wA2yuTyZYay/iUm6USaYIHm/4fHIqgpJVilV/X/
         1qXgmIRDKnxvmqqaccPTKwIZDHfpA2IpZDkuRTlTnoKL+VI74T/niorcDcAqmb7D6EhJ
         QwFlKdfcXTK6wqpKrTq8ZDPJY8dvWsZoHhRuttpkTlciuMbN5T6Gsmhxl3ZrC3mkPTxS
         CmXZVeqNlBj6dlAV+9enCpAckONwGzL0RR6Vhlg7BJHWpynZC5cDT+nUqFZeDJZgRQHK
         CG3fSU5E6SJygvdzD445XBPjsW59l2FKN9b0Z/tVNTcxjVQjNkzcrJx4oSRQdtfxg+YS
         xa1g==
X-Forwarded-Encrypted: i=1; AL+hErER1bGZXZOoP/weasWbxit2bsrWiNYU4G4Qgc+dRuQe525WYYU28yuTJXTgU+mDQTetAot4wYrDH8YK@vger.kernel.org
X-Gm-Message-State: AB4q+uHhhfCrNJt/9q/VDE7XeDJmPQxVxtCehBy5SDfnzWEe97T2QBWB
	PmHpj9KGjs/ul2YhxyulYIgQNQUynrNwa1uEyrYiy/e7CZlVpcvWRZm/jP6EzOotQXA=
X-Gm-Gg: AZFdTZdXPbtn3UkdHwrTUxF3RM0YIctmxNOMXSyPFptMdvarb7s8idwNnSCtxhdZ5lN
	qV9XOGp/t7a6M+QW//2yHlBpwJZkmN2jY25rLFe6tLnMOhkpnyHvHWL03XBTJHomJcFc2jCy3Bd
	a2MSgBukGoJ1h1OonZP6L4RKcQncu3aK65NmGfY5X53yyCB5Kz0ohBvtScou+w6E3iI1y+kAh70
	tKhgqkPgrxP8Ew1eEiW326tgEdaH9jcvLlmOL6B/1fb6nEmF1Qu80veQ80A7RcSyEqkKEKiDlqM
	uO3kCYNI1KhLAynpTQfBeJdi13n65BGtN4ivIcHC4dzwkabJXFprFnnU+pgYxpSBSXub0xdS6Z0
	pRfnzxevNGxhUoufNjHxmaeCIoTCXqezmrU96BRURBkm9aVIN9SkBIAeaaegZxT85upGacJhP7D
	IhAjVjuc8QDl2FpjC/bcI8nHHmRBQNy7vsSJ1DbbP/NdwHDfh9kX7exBYRa3uFTMvZGRx44Ovae
	1DtbxkkLI7wY8/9jr7IlBDjJ1YpScWtaLW7ADuhXsf1vOQ9e35dT4qDbPw23eB9rk9gr4RgojtW
	ed+58w09looThrgz+Nx94M5HbmwljYjhdbU5BEIoL1/nYgs=
X-Received: by 2002:a17:90b:2e04:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b9a5521f59mr486050a91.14.1797616132171;
        Fri, 18 Dec 2026 09:48:52 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b98db565easm2202746a91.3.2026.12.18.09.48.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:51 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Fri, 18 Dec 2026 09:48:41 -0800
Subject: [PATCH 2/2] MAINTAINERS: add AM33xx/AM43xx PM drivers to OMAP2+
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
Message-Id: <20261218-omap-maintainers-v1-2-a422a3e440cc@baylibre.com>
References: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
In-Reply-To: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
To: soc@lists.linux.dev
Cc: Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=rgjdxDY/Gv5V/wIDrA6od/oMcRS96KUXOo/6so9t3nk=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJXIA6u1Akgr3EGBM7CRVhIj1wZBQNpkOoxVso
 OPZP+fMzbaJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVyAAAKCRBZNxia0/vG
 ZTVNEACPey36advfVtsHFChipn1jIk5kLGkIaINzLcU4gMjb9R+dWW7qA/Euyka+AFIBZ6OC6JM
 yAAm1CJ0RRhe4lOiTKf5shaO9WqFZscziP6p3iC6L9gTLRy8OKxwDM4cWJaQAC4RmXDUE/5uIzJ
 uijHshL5ONFcWbywd9RMY4/czJPIccQRt8MNaqT3x88R5IMSLht7O3AqZoV2WPcIWRIVKwkWTM4
 +ssC/7EyV3mOay0Uph/gI8kBIEyV/Bv+MUKuLFi3tmOoyvOetetUcrbKmf2xjtlOTr/toLcxpX5
 u6Z3M7tpXtLfqid97vzkPPMSriOVA1qcntgkAsFmUK8JJwBB495xZgKXOQdEcqOp5imwzcQOm9E
 h0F9myFEwqa67YNMopwZcX6kEbet50FbqulE7EPWmzJZmSO8+OINlQm0Io1xDp82cE3Q7XCOS59
 G79ErIbekZPX8Y3i1pIVKLdO8EC1muuNaNFOwEn+SfNpK44ST4lpAAeQXj7xnv18i4V7gDSqVEP
 XIhYQttl2dkrAcowFCcq9G0WdtjtvjicaQDU8C9BYcn9yTFBuZeQ7kqc9BehWacI/pfDzYDhFMq
 ARkF3VlF/whGuH1zvAUcYCYjzcE7lHpr4jjAZpXGZ1Q5IUeCanf9MgHJLCVmcLBpfOQF4xJ0/DO
 M1P5+ViuQfA3ipw==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

pm33xx and wkup_m3_ipc implement suspend for AM335x and AM437x, but only
the drivers/soc/ti/* wildcard covers them, so get_maintainer.pl lists
neither linux-omap nor the OMAP maintainers for them.  Add them and their
headers to OMAP2+ SUPPORT, as agreed with Nishanth.

Link: https://lore.kernel.org/r/20261217204730.iw4clkc47tqdfdox@unsent
Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 MAINTAINERS | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 6e70c18357f1..70c5e46b0f9d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20570,8 +20570,12 @@ F:	drivers/regulator/tps65219-regulator.c
 F:	drivers/regulator/tps65910-regulator.c
 F:	drivers/regulator/twl-regulator.c
 F:	drivers/regulator/twl6030-regulator.c
+F:	drivers/soc/ti/pm33xx.c
+F:	drivers/soc/ti/wkup_m3_ipc.c
 F:	include/linux/platform_data/i2c-omap.h
+F:	include/linux/platform_data/pm33xx.h
 F:	include/linux/platform_data/ti-sysc.h
+F:	include/linux/wkup_m3_ipc.h
 
 OMFS FILESYSTEM
 M:	Bob Copeland <me@bobcopeland.com>

-- 
2.47.3

