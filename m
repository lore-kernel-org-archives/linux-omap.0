Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686917;
	b=R4pjDWRAMOXsjkznivije0LSVbO3fzVHG2s2w1Jvu0ZY/38gRgH53aoDmxNNsjoA1xbK
	 lA8Hde4W7E5pfV01ceFA9b/nihR+6au8MJeIxuaXFw8oNY8jEqqgKbpeVJTQNcXqeaqD3
	 CZIFIBsEQSQA8lAee43gHByrw658cZhmguMb/pj9fd21Tbn9mp7uCS2DG2gSaZugzkVoq
	 VHUySXIszsrczhFJ8uPlIjx2jWB7ndbreZaNStEGdBXMD/g0+WM1spfu7eIZrw3HWvLfu
	 vXRR+mNnzwxIC5+7sLkT/q5kNP1SV0BX7rYXdUCCKb/jICjQHHfCo2z8D/5kpluv1uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xA3myBOawiGMNyiMZ6yWgp6OEjq525nZGR6ipgEmloA=;
	b=RnpsnnXRjmqZxXUqbFdcqG4ogNFT9jWLo8LP2GkSPHKz3OM2oNMK9tZA6tzElHRZ9lVF
	 yGlBsKpSeWnGXEcgPxc2frsNWTBD8pQwBCp+Q+KLhpb3iEA2CwgAbcwFwm72vdN4DjbpM
	 Q+1h+Zsf1L98WKpCfVFKjUWK1ZHZawmmSHi/b1JaDFVWHXOvenuWkETpa+eQOEVDrhXT5
	 9Z3CN4yeB312srDPcmoKRSw+r9wuo24ltM8GZu/K4HRzJTEK+sNDFcPH2SxXiXScmBGD8
	 Ce6A9F5jGn53vhZS12SuGuASePBZbyCwd1iabp5YWl5VoVWs4T54OveooHlASr/qMdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fLETU/d/";
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91617606A686
	for <linux-omap@vger.kernel.org>; Thu, 31 Dec 2026 03:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91617606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLETU/d/
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f2f4266d5dso339510b3a.2
        for <linux-omap@vger.kernel.org>; Wed, 30 Dec 2026 19:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686917; x=1799291717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xA3myBOawiGMNyiMZ6yWgp6OEjq525nZGR6ipgEmloA=;
        b=fLETU/d/GNtyxBJ42hZItZGiBZmwPFIFIEy/K0psWT+AGxD8KFK9ZECnOxlgiI38K3
         jm2es4mWed+uAYL6eOXS6o4MwMAkKX/VrTjF0hDr2+wjij4xKhrddZVAArAzDH5cg+cj
         l9J0yVjdSuWXKMFwlAZxXAHgZ91Z++VR8weXFceosIn86KW6UNymxeUSjeWwXelfrpDr
         zPsFOyGaG+G/T82u1aAwzG7A7Hjgueps9w1Lol6m5pBjojTNftby25nHEjreqOsysc1P
         oGlZ31rVCxjMraDNXhAoVMdfn+ViQowc4rHkMZTp7YYn7cwRI061QiCQddYqKuuEVU1H
         dQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686917; x=1799291717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xA3myBOawiGMNyiMZ6yWgp6OEjq525nZGR6ipgEmloA=;
        b=PSZOfW6fye53urZM27fpFiEy2PVRAFP6Aqn/KDYDjEGhApGUgbrpTJQ2N1lCM8koBP
         rnWLvzRxKfRGvbxo4x0RFE4TNFVOHm2z+zxWSbj6lW9rkwtKL070lVp/05MPYnfXhCiA
         ppNLUaQwsV/nc/xod2R1plkGxghw1JTHwaSFhj0neIdVUI8qeTpsoi2DFKTRd6h14A/8
         DwJxoDMu8SAhjh7c+XK2+bImbzaW/hFatrg+qUForNhVPGnDJpbWlbiezU4rWAjDbJgP
         SGxA0+uXlh/xMLWc0dGq6B2b883zCQWsRVPICwI/MXSBh5AGOelEJsPyepnm/7yCXTuA
         MldQ==
X-Forwarded-Encrypted: i=1; AL+hErHaPYGjCjUCgmfLpXupMOnq86tF/CEJPvrYNOm7XJNQomHRG3e2D0X+Rg2YOEAvTZrXvs08dk/lgk+7@vger.kernel.org
X-Gm-Message-State: AB4q+uGatt7Yokv9HIoj/Mv8DAmj5osI4sXKBAwAqfaaWPGmlolkxj5L
	igaIxZmWwvQHBTbR9AI4F5NGFUhkaJjiDDH/BrmVtAn3CTvqA3oSL0L5
X-Gm-Gg: AZFdTZff2y1F9hLqyAHoMX2d9DMj9DLKZ7ZqHLg2MPSaCeCWBitJ+L7xqgtrhD3JAih
	VhP4sAsTLlIri6ZMf9zc+sg+XeZfwIcfsIV+UYXLvwNdS+rF2bBvm1R/5PSVAS18r12a1EWuQ8H
	s0F3hplyXjDe+XfPAd2elFIGGn2Bg00RrslP08XACvsof6xwMphC25B3jUqjFAj5tuIjzfNc0rs
	N/L7Onafd2RehaVYzl3O5y0S9ai4UdMMnfrCQGQmFOIVdnUMhsC8iUWEhOvlfElHjCEpXJv6iV6
	5JhpL95LhhYx0qGjHlI846EQ/jI3aDI1ukkPp+jm3ZT5eppomfY3Kav0n26HoDhQIIMU8ABo+4C
	e9w5Hr5wdiNe6O2cnNvIIGU44F4wX0i8bHYET1bLr6aD8TLaQVgqG/e0++8YZO5BPP/KLbaWrMB
	DB/qdxFsclTM3KNUarJI9IrrZ2sUljfdXbrgtUL0sfO7fhOCd2zv8sQeCkj+l/uhhM8CFimtJ1a
	ZZfeiyyPy/DXwjlIti0BIFM9vUvzTC6AcYRI8FVCjQjA4bgIie5IU+9ROr2LoEL62eEZlubIvDo
	t/kNxqBiUVNbhIoP6MDTMauZeaHr0kLR1FgV43dmx2t/h0o2MEZeTZRaJKbSlGIsKtCe4rzA6pm
	QaQ5AxxrhFXLD9YFPMbf0mZF8Y5n8DDdKmExIcDvNRgDJgG4l+T/5f6jDE8hA68n2C1R+ng68WQ
	s=
X-Received: by 2002:a05:6a00:3693:b0:8f2:4149:ce5e with SMTP id d2e1a72fcca58-8f274d74b6bmr21880208b3a.32.1798686917003;
        Wed, 30 Dec 2026 19:15:17 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm25561267b3a.10.2026.12.30.19.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:15:16 -0800 (PST)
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
Subject: [RFC PATCH 1/3] dt-bindings: iio: adc: ti,twl6030-gpadc: Describe input 4 voltage
Date: Thu, 31 Dec 2026 12:14:54 +0900
Message-ID: <20261231031457.56-2-carsonwhite060@gmail.com>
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

TWL6032 input 4 can also measure a general-purpose analog voltage.
Describe an additional logical selector for its calibrated voltage
so consumers can request millivolts without changing the meaning of
the existing raw temperature selector.

Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 .../devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml        | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml b/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml
index e779a8986..4f9aa8293 100644
--- a/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml
@@ -25,6 +25,11 @@ properties:
 
   "#io-channel-cells":
     const: 1
+    description: |
+      The cell selects a logical ADC channel. On the TWL6032, selector 4
+      provides the raw temperature reading for input 4 and selector 15
+      provides the calibrated voltage for the same input when used as a
+      general-purpose analog input.
 
 required:
   - compatible
