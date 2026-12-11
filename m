Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956531;
	b=pSXb1v0jxc6GyhTK+c+ATy723pkskGLI3mQjRBENsbZMpvb7P+q9mgRRnRM/QBxQyls6
	 Q82FU+RSEjTjt4KNBSigx3mFjAbeMkqhLXD8lv5IPkh5VYvAU6TRhT1W2hpt0/vPFgin5
	 f1xvrtdcocRww+76wq+3DHdGboK327ya+OcKi8R6ij7I+gWzf0OZgZdDT7vKHgjwMAy4f
	 wb274G6cpkCXYAcN1mszj941aSAKbzLC0XW+kG9kOdbjqr/sZx3MfPjyjVB3rzb31EVcx
	 UBwB4tmQfITeezJDtrt6BZH4GOCRN/K+Np9bXqgAEIfeDM0tIFH9vbp6TBbU1RVjATg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956531;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=R1xuUKu6KPXL15g7vwkoiwRNyYhPuLouLwkh9xljUuw=;
	b=rYXP0o4CMIOyYi5Tm9yXeCWKoG6mIyQ1Lhi/u3Icrc39OoY5rf3ZCnLEUre4UL2oJQ0i
	 owJ+V11HRiRDa8TZclZl3tzjVPkPYUaK4hCTBlaIa5yL0FhB5BU9knZ9pH9Rzhj4qVV5Y
	 lZKBFW418Bc+VfiFAXb4L14cg304qkovjiwtmnTOL9NqD1uRD4w0LIJC5hbX3VhGoG3Iw
	 kmxzQC5NBIuXXFhwqslFa+Fvut0HPCu5xpeX8hd1CbF7hWRhH5Ly8vc4B4KWgWQhiCDkZ
	 3KSiHIKk0KPLYIpefDfCf6sqDykIgA/266LfhySUpsKbs2ktnGLW4tGT9qvlNh9ablQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=kSheGtT6;
	arc=none smtp.remote-ip=220.197.31.6
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E410606A327;
	Fri, 11 Dec 2026 02:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E410606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=kSheGtT6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=R1
	xuUKu6KPXL15g7vwkoiwRNyYhPuLouLwkh9xljUuw=; b=kSheGtT6IrjsmQEOM5
	pFkrHYb/lz7QknNtU/PYXdPTci85s4XfOeVPAq1Fi1lbAuW36VOsyuzCIsT2OalB
	5dva38ogKiWF2Zs9HBN6wE4B2HM2ABZX5VLk1ZyMGOnGanIr3dmio9x4qOnG6neP
	FPFP3EcwORSL44wKDXhhOMc4w=
Received: from jrlc.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3n4BLYRtrmuIaFA--.53989S2;
	Fri, 11 Dec 2026 10:34:51 +0800 (CST)
From: XueBing Chen <chenxb_99091@126.com>
To: Tony Lindgren <tony@atomide.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	XueBing Chen <chenxb_99091@126.com>
Subject: [PATCH 0/1] pinctrl: single: Preallocate the context save buffer
Date: Thu, 10 Dec 2026 21:34:50 -0500
Message-Id: <20261211023451.188805-1-chenxb_99091@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3n4BLYRtrmuIaFA--.53989S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJ_-mUUUUU
X-CM-SenderInfo: hfkh05lebzmiizr6ij2wof0z/xtbBlAsM0WsbYUsvXQAA3q

Move allocation of the context save buffer to probe for controllers
that lose register state during suspend. The buffer size is known at
probe, so the driver can allocate it with GFP_KERNEL and avoid a
GFP_ATOMIC allocation in suspend_noirq. If allocation fails, probe
returns -ENOMEM.

The patch passes checkpatch.pl. Hardware suspend/resume testing has
not been performed.

XueBing Chen (1):
  pinctrl: single: Allocate context at probe time

 drivers/pinctrl/pinctrl-single.c | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

