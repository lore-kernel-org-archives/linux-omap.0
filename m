Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232652;
	b=CYUMr0Qa0oX7A6JXKhBinBUmLskA5YTV/eWrYJhmJqn01ndrLgp6zvo2Xt9VBDOvjieC
	 tMFls8K8UK/QkXpMr33/Ptbbah365k1zNJMmszUXABVtkGV6rKhzJzF4sXi4t7pmAuUTs
	 eL/y300a6eJokRQ++vyI/Pa4wZgjUlbDstLKocQn8NCvEDd6K9ABqoIjZx7253YXWT5YI
	 4+5aWtZp4MSq50mpQOMH2nXe66TZki7Xygcg3OCPl6RlFFLZjW3Hsx4Xn+olW0+8OfZiQ
	 I2pH+VMQXk0Lxr+AGnmx75KkSxxYur5aBBuepL8ELnT7E449+s32lhFhltkY8z0nK1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232652;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=/0et2JsKz7jiP9EPMX2uKqAq6Yie2Cu7dYuspfkSzko=;
	b=e7Ipaj5EYCGkRLrHypmeBKN6M1T4lm8W8Ok4j5j1s4J4s9CjlkG1+RWX0C6g7xJfZMDo
	 HW1RBi1yFZBVadPYJW90orkoSWJnBDYMj51uh09usSBe79K+LL6GKriH0z6sFa71eq/yp
	 3vyxOOW683ooCBiB8U3r+xcPbaUFp/laAHvvqcTC/Z3H+Ady/jlj9sah6qrQS7xPWgoKd
	 pnWlhjaepbPGn0hUI0mznvs9gbsIJqtNCevcnBziQK0sucUThk0KFepgM8fOyPpjxFpW1
	 CUtBZOd8FaO+N7VIl2NJk9d8kEFymk7rgo0kXojO1eXxFCa9HwK8vPr1D23J9oETL4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrispinetinega.com;
	spf=pass smtp.mailfrom=chrispinetinega.com;
	dkim=pass header.d=chrispinetinega.com header.i=@chrispinetinega.com header.a=rsa-sha256 header.s=default header.b=d3AGlCyx;
	arc=none smtp.remote-ip=198.54.127.154
Received: from out-2z4y-a154.jellyfish.systems (out-2z4y-a154.jellyfish.systems [198.54.127.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88470606A330
	for <linux-omap@vger.kernel.org>; Wed,  2 Dec 2026 17:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88470606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chrispinetinega.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrispinetinega.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=chrispinetinega.com header.i=@chrispinetinega.com header.a=rsa-sha256 header.s=default header.b=d3AGlCyx
Received: from mail.privateemail.com (unknown [62.8.90.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.privateemail.com (Postfix) with ESMTPSA id 4jflBx0jsqz8sWW;
	Wed, 02 Dec 2026 17:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chrispinetinega.com;
	s=default; t=1796232627;
	bh=/0et2JsKz7jiP9EPMX2uKqAq6Yie2Cu7dYuspfkSzko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=d3AGlCyx4WpTfsNY5nDSvFmcGFw1pCCr041WdCADLWHB2SHnM62mv6zyfu12zeRQd
	 AbUqgRh2LkcYeeexoplE6ixITwIIZrKDt39iANurLoBAq+c9MhcI0zHWqkjeeh9j78
	 /iR7Oz4lYi69nydGzLZ19PtvSqi4jb38RPCA1a7fG89rGQ9shKRv4OrL1Se+baNPUK
	 o7pXlmqOLPi306df4hJFae6+mcZCtkNERUmfDjuJSt5aAQL+ZFu8VHl5sv+4y1PqWa
	 OlR7f5l+Nne0CcCX6I3DTnt8rfw2B9TfpZLSm62etF3j1GQdo8KFC6/mZOw05aytR8
	 kx/5qGhNljoJw==
From: Chrispine Tinega <dev@chrispinetinega.com>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Jerome Neanne <jerome.neanne@baylibre.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-omap@vger.kernel.org,
	mfd@lists.linux.dev,
	Chrispine Tinega <dev@chrispinetinega.com>
Subject: [PATCH v3 1/3] mfd: tps65219: Correct the MASK_EFFECT field of MASK_CONFIG
Date: Wed,  2 Dec 2026 20:29:33 +0300
Message-ID: <20261202172935.1641341-2-dev@chrispinetinega.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202172935.1641341-1-dev@chrispinetinega.com>
References: <20261202172935.1641341-1-dev@chrispinetinega.com>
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
X-Envelope-From: dev@chrispinetinega.com

MASK_EFFECT is bits 6:5 of MASK_CONFIG (0x25), per table 7-46 of the
TPS65219 datasheet (SLVSGA0D). Bits 2:1 are the warm masks of sensors 1
and 2. Nothing uses the macro yet, so nothing has written the wrong bits.

Fixes: 74c17a0a49a6 ("mfd: tps65219: Add driver for TI TPS65219 PMIC")
Signed-off-by: Chrispine Tinega <dev@chrispinetinega.com>
---
Changes in v3:
- None.

Changes in v2:
- Add the Fixes: tag. (Sashiko)

 include/linux/mfd/tps65219.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/mfd/tps65219.h b/include/linux/mfd/tps65219.h
index 3abf937191d0..5a6be84e2c44 100644
--- a/include/linux/mfd/tps65219.h
+++ b/include/linux/mfd/tps65219.h
@@ -198,7 +198,7 @@ enum pmic_id {
 /* MASK Config */
 // SENSOR_N_WARM_MASK already defined in Thermal
 #define TPS65219_REG_MASK_INT_FOR_RV_MASK		BIT(4)
-#define TPS65219_REG_MASK_EFFECT_MASK			GENMASK(2, 1)
+#define TPS65219_REG_MASK_EFFECT_MASK			GENMASK(6, 5)
 #define TPS65219_REG_MASK_INT_FOR_PB_MASK		BIT(7)
 /* UnderVoltage - Short to GND - OverCurrent*/
 /* LDO3-4: only for TPS65219*/
-- 
2.53.0

