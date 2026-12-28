Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456287;
	b=TSbzhL4hXtwcFyDKmQM6peWdrStupCPkTv/UruEZ6e4PpgO/YY8I+ds9wO7ZyXeeBJeQ
	 3Lqja+6p9cpPZJZJQegAQK2hg+TmdkWNP7GsS+cf1jyUlMTe0tVbYUtPoNbmqfrBP+3Qf
	 eEPOTLslBBkx5ur+HEFtOytC0qijO4UqwR+EnRGAAFHa5IrfC+qNhf3xpVhWHJRUlOJYG
	 G8fppkxtikQRX90lgVoCFzZuTZdeTlrhbCp09osq7bXQU+GyJaGLr3yyGsvDL01c/lsXI
	 QtoAWxBsTMFehm90oXRjxyWzqsShPzQPRB1/f90JWPJl7hcGnrX4pvvNjKqCdMd+CrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456287;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7lOK0gbRTC5HBnlveSVtN2wCbX08Qb92IhP0Vu596Hs=;
	b=glUI4d8mwxH9tPp2nX/fIDfFX8E6AeQEHNFe1qkrxaXkkibIl+zIBLhnQngetLGdTNLa
	 fumoad0iihEJqGvjNvxkdVEH3s8XxMoM6JeC6q1CY1x8hceSl27F8qEZjxUwty14Jf2z1
	 I34aTj5aW2m436Ss56Avy75uSl+mEqLSyNgBHTsvLg4x8ACJiWEi9GkxNvSibbrb12Aw2
	 nLsOdYwOrU2YfJ8njFkwh6Gk52ta4h1rTuwxdVtkUpUwQS4YZPXkQWyVLzTco7M7lqTtX
	 HwFYSnFRSmZuPz2J1apJvxmI40e31rSNhvNkBPHbUm+ysWcK4cAMGhdzAhtAI03UlgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=lKj+6xLd;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5913860A2618;
	Mon, 28 Dec 2026 11:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5913860A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=lKj+6xLd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=7lOK0gbRTC5HBnlveSVtN2wCbX08Qb92IhP0Vu596Hs=; t=1798456286; x=1799665886; 
	b=lKj+6xLdhzbgcXMZi76WWOcXcNmiXfD1QRm1EGF6hU3abE6UvKj4khmVWceXQIdWDjZfFjgp10j
	8Kx9KlpNRo/0gQw05f6aYW52xk0UQAZqQxHqKiRw4SlJ2ukMbuMYmHRWVvQE3fsHVH+StCAbiL2gv
	XRusL8PkiiaqtB1ZlhCdJFUiPMed39kyrKL0X40B0yucXYt3+b2KE0pIVElJNMFRxeEI09hzmXYk4
	nE38EO6d2hGYZlTcal+smpu1tmYQ+5rl9N5gjTXjajVB2Etafc7veBIGZEDkkyzqbUuZwPNeGL7zQ
	LESVuyFaBoXN4t4/EEXPDTFtcsU2aXZWD9tQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 28 Dec 2026 12:09:59 +0100
Subject: [PATCH v2 06/11] drm/bridge: tc358762: make LPTXTIMECNT
 configurable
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
Message-Id: <20261228-b2-panel-via-bridge-v2-6-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
In-Reply-To: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 hns@goldelico.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1743; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=xr/BkHpfzp80uFGKPHE0JC2k5mRGx7OvulTbwDUQ60w=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrMkOiJtLqME9lOD8JZqGj2vdeAN5gOS/yHIBLn
 qPRIOd8fL+JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCazJDogAKCRCEYUX6QCjc
 8SUEEACA/CiTO0AYPvsV/wPXbAGDqHcr9kYobgeCOlENy9h/lRv/GKKrga73o3NYUD4FijQ9X43
 z15NgaM0oyuw/i4wvNpTX8O/hGgoBdv4ZHL1bTZQluZHjNLli2o7R1s6fkjWaeCm0DWi3+yA13K
 Sn0jI3haXdw1A2nWPIr6h3gUB+/sgGebzwy19pZP9M/i+7Qah1XEKitrcYkHEGuM6orNXAHaszJ
 z2Qz8peJlMHrOtKGXf0gV9voLGDt99wxQi4gUyR/qYLiNsx69FoPRzqKih2YZgnXS6DCwAaFrrR
 YycM+1tfNAgGK808HYqNSbTLs713XqrTPBmnenOIsQYiA4C3HVZ2fUCrnSiFY/9mm59slwfI0HA
 LHU6S4Y4WAqmFGYPbPsov8phjs2V2O0F9DZLgmqQ5Q+p8UKmXtCNnd5u31tOPcP9XfR7BiFNvc8
 QS1zL4pfRjF+LBAd41zFz9bPi9odGe0VFcCemI9WCGDdEaLckmtJUakV2/YmV2tI9mbljlT5fkL
 b4dZuQ5U9QcouN9sRw9vJLJEc86hwl4iOph7HcrI0V5qAQdRDshrRLUMOAYnjOkw+aPkHJbGTCN
 m15DpORhbzBz8cwM9RIj8tueOfOkkQBeAlhi2zqaZQoUSQEzp2zNnGJvDiP1s8ITEXnJeIRZ/MU
 Da+emnCD6br6HLQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

On the Epson Moverio BT-200, reading back registers does not work with the
default value, so make it configurable. Real meaning of this value is not
known from public sources.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/gpu/drm/bridge/tc358762.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
index c5ddfce549bfb..929d330a86188 100644
--- a/drivers/gpu/drm/bridge/tc358762.c
+++ b/drivers/gpu/drm/bridge/tc358762.c
@@ -16,6 +16,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_graph.h>
+#include <linux/property.h>
 #include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
 
@@ -98,8 +99,6 @@
 #define SYSCTRL_PCLKDIV_DIV_2	2
 #define SYSCTRL_PCLKDIV_DIV_3	4
 
-#define LPX_PERIOD		3
-
 struct tc358762 {
 	struct device *dev;
 	struct drm_bridge bridge;
@@ -111,6 +110,7 @@ struct tc358762 {
 	bool pre_enabled;
 	int error;
 	u32 lcdctrl;
+	u32 lpx_period;
 	bool use_vtg;
 };
 
@@ -225,7 +225,7 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
 	tc358762_write(ctx, PPI_D1S_CLRSIPOCOUNT, 5);
 	tc358762_write(ctx, PPI_D0S_ATMR, 0);
 	tc358762_write(ctx, PPI_D1S_ATMR, 0);
-	tc358762_write(ctx, PPI_LPTXTIMECNT, LPX_PERIOD);
+	tc358762_write(ctx, PPI_LPTXTIMECNT, ctx->lpx_period);
 
 	if (ctx->use_vtg) {
 		struct videomode vm = { 0 };
@@ -340,6 +340,9 @@ static int tc358762_parse_dt(struct tc358762 *ctx)
 	if (IS_ERR(ctx->reset_gpio))
 		return PTR_ERR(ctx->reset_gpio);
 
+	ctx->lpx_period = 3;
+	device_property_read_u32(dev, "toshiba,lptxtimecnt", &ctx->lpx_period);
+
 	return 0;
 }
 

-- 
2.47.3

