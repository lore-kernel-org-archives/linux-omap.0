Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686948;
	b=HyOuQ31R80vMgojtzibNXu970iq2PBH4+LpmtLlM7Hs9Ncjdqov6BgdZXFha1Uy6Lj9h
	 MIZuyNyUBn+5Wx02/YleUsJYEOFZvQb6MywtQBHWKA2SZ+MVbf/jfNJcuaFKZ80lTAJSf
	 XxOzlngKtfaNdbxqzwpZaUTkMAGnVWyzbWlj76XvawX7n4tbzR5ce5KwGMY+I3w7N81wN
	 Fc8O+0qPd1nXsj2tqrwT+a7un0cHCKwgEMzioupdV2YbDYn45u/GEeaehK/qbFoyoAlwU
	 aj/u4xNG5TsMgSgnfvhWngIfHjUIvoq1LFuSa14fn9jFwnuIBa4K8ZEIZBBaHUzqYNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VgkMdRwjfbGZPLPvYLB/UsKeMuQLvhA3mO8pA5hxO+w=;
	b=v1cZ5kUOPHgiyYXZzPywtFleD1Vwq0T/9w7HTwp/k9EFZaYnyYcmTA+AZmFlPihz+dxJ
	 /C2JDmo8DXKzjc9RZptySktthjmWO9BQ3fGsPs/Nz0gJhm0m59j/YX1ZWvKw1IBvnTcUD
	 qHdCGlgl2V1Z2DrMA1DKPwz4ItbUnpeY0B4zhCean8wkcz5+pLpjJA74kJBU46gffo2F7
	 WmSf2L9HC5c81QdgTTHgu35a45zeMAOt1Uog7UQwHb6n07Dn19gV6fW9QaW/Y9JdK+TEM
	 RM/9PLOv/EWyYRfIrtJ0wbVM1vxRXqkVHgJbNPeig67mb+0fEcRLmS0CiLtOA/0j/7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BKKp/D3Y";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13A3606A691
	for <linux-omap@vger.kernel.org>; Thu, 31 Dec 2026 03:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13A3606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKKp/D3Y
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f242854902so5408329b3a.1
        for <linux-omap@vger.kernel.org>; Wed, 30 Dec 2026 19:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686947; x=1799291747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgkMdRwjfbGZPLPvYLB/UsKeMuQLvhA3mO8pA5hxO+w=;
        b=BKKp/D3Y9dCDLwtC0A8T3SEvBEQacS504kBTcBh8d/R7qtf1Ky3KT2lIQbktmtyMBa
         1qlHQVCNN2lIQCPTKjmwQSdsK8cZ2p0oP3oHIOff+eXzAQ7VFkJfH1W2as2SXrAQg4Ze
         sHJwfY4qKvJwWUtNe1IoLxtZp5XGYa/XYdp2vwbcdkwY2FAgaPTrL7qjQSJtqGPXpCyN
         XEjJ0Uz7n8yH17Vnp2Pm76j216yibQQy+wLQfuXJCSxA7Agm8r48RZYBgFNdb0H/kQpx
         eOyhC1R7cPSy6ii4qDeZgXUMq0RE2fwjl/qdObQvzye20h/YGpS0wkeqUw7yeuvPOHtB
         2dXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686947; x=1799291747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VgkMdRwjfbGZPLPvYLB/UsKeMuQLvhA3mO8pA5hxO+w=;
        b=KlEMXkcbnt7FSPzvJZvmhhvTUE1iV+p7H7dhEN9Gh3707Umqjq4pkvKEQ6DdgYHIjG
         +tzsg2F2Ef8hVQp+BixpYETKR6xVxT5VAf6h2ftrTxin4RbhxUykLkiFinZgTHDxJ39s
         +IeEh9/wfoW8oezZ7XtUKeocC+PHmsE46cosGUfxgE347Z7rfaF1ft0Tt8YuYvbUFTSc
         0owH6cMPw4upDxHg9NzFo+oMxm9EVCFbmQQkWq34udnxZ1glOtxpiiMXvfcBanprlKSN
         YBT9kJOrniZEh9RgxFtNDNattRa5VUhdyzW2R6pZ297AvRNrR3H185NoQUTWR5xuSKkz
         9+2w==
X-Forwarded-Encrypted: i=1; AL+hErH3yTd4JTaTVpo4c1Q/ddgVH3DQ/AwveMqyxBEFFE0MvCLmdHZlKOaXIrh1SosuVNODHivRnAc+b0ZY@vger.kernel.org
X-Gm-Message-State: AB4q+uG1PF6ueInhlLr1zkNreUv3S8fUjc/18AF3DAOuBUDefqiUc+vG
	gWhG4ffbtZcbohg8Dze2Zw2dfwgj1EQjtuHAfgMdLnHEuKs4zP2mc8rh
X-Gm-Gg: AZFdTZfYtOgX9yNTivXm9T+jsWV2aMnhceP9EGc+EZsUx8esBj0jOzc2WShSPKOECJi
	kiKJhzDCaROnIdQqnrFZiUIaOW60uXk8G7zHihheP2wc+KVA0rWPD0Yevd0xG7XVB17oBcUxR20
	yyUacvhk4w4bb2PpNjkmh0Tl3Atu71yR/HuozHAKRetkz9fb7oQdC/3mv27udD4Cn786twHBdH6
	iPtdAm7J76DTyeR5mSCk2TB6NEyAqG8zBqt/rvPS0hf9LQdcdBbbgGB7gNDgEmWsyq00Ir3tCm6
	kouxP7GxTFKKqmPzezOvPRkx0EE/mS4T4IHk62rSGhfY8uamc5at413gq0hImyglFtoXZAI5zxv
	jwmvVjjTNXVSEN0ZOigmCJy9hn4lshram70EeX/2OOypL1tVDd6OUdrOthIF/XLN4GeuyV1mrEV
	1hU9tYSc0s2j6Obb6wV/rLXt3oyVNQavwyAOLg/77Z/5yijZZc1wFXrJGadRCizH6A0P/2UBKPy
	bh0lzdE9rv2Id4ze97XWdvqffDl6RJaGSXdGpO+PgdpLf8Jj/aLLjl7V8rwoXV8FHsnI8afulGF
	fFyaeqyLwtp0r9jEvrudyj/UiWrqWlDv1chpMMdXu/7XzySQLsvr8d/2lYUkXt6s8+5T7xMyh7r
	9gnHVJixdXZpSCDoxw9R3ok4rNY5GaxDaEVHKmvLqcZsOAuKu663Hoe635JKwZHYRdk/yX8GSzz
	w=
X-Received: by 2002:a05:6a00:4396:b0:8e1:1016:4835 with SMTP id d2e1a72fcca58-8f274d923cdmr22980116b3a.37.1798686947088;
        Wed, 30 Dec 2026 19:15:47 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm25561267b3a.10.2026.12.30.19.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:15:46 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org,
	andreas@kemnade.info,
	khilman@baylibre.com
Cc: aaro.koskinen@iki.fi,
	andy@kernel.org,
	bavishimithil@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	rogerq@kernel.org,
	tony@atomide.com
Subject: [RFC PATCH 3/3] ARM: dts: ti: omap: espresso-common: Use voltage for ALSOUT
Date: Thu, 31 Dec 2026 12:14:56 +0900
Message-ID: <20261231031457.56-4-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231031457.56-1-carsonwhite060@gmail.com>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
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

The GP2AP002 light sensor needs a current reading from the 24 ohm
shunt. The current ADC selector supplies only raw temperature
codes, so the shunt fails channel configuration with -EINVAL.

Select the calibrated voltage view of TWL6032 input 4 instead.
The physical connection and resistor value stay the same.

Fixes: f768d54723d1 ("ARM: dts: ti: omap: espresso-common: Add common device tree for Samsung Galaxy Tab 2 series")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi b/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi
index 07c76a80c..d39cde85c 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi
+++ b/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi
@@ -205,7 +205,7 @@
 
 	gp2a_shunt: current-sense-shunt {
 		compatible = "current-sense-shunt";
-		io-channels = <&gpadc 4>;
+		io-channels = <&gpadc 15>;
 		shunt-resistor-micro-ohms = <24000000>; /* 24 ohms */
 		#io-channel-cells = <0>;
 	};
