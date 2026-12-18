Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616132;
	b=mMTJgLUtUBcy3R053a9FrKmvEE16fLj2obOrIVisysL0LZXohKOCwMQlvOTruZP9ZuFn
	 U1MoHKlLDXxz4kjhbCVlSVKwlubEASa46S44AYJCKE6p0MB5SnhE5YYHlMNy11YMbgise
	 fx5uTSGPfC2EdOkyd0m64wsellu9qVzQM52FBGQoPNfzjHSk++XHqMObBppQe1nL4eqT2
	 xXQ1rH7OL2KCuD6PiXLP6E/bmBJJDSP42oTvCAcmFWYqHl9RrmBhBQF1VPUJl6R3JU0T0
	 h31MxaTDx1uzzcRs87S6WMtSOlr410JulffsLwyzMFeF6VnN2KPm35SOG98J1r+QAyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IRvy7Ddu62uVV7MCgi/EpFP1GybGxWrfKgGtOZAj4G0=;
	b=SZTVPr0uUCB9ePEtOLasGTJEZVJp4CSMhtL/7YDMUxp+5abaTsH2ZT5/pLTpdThkTZd+
	 UpFtg6oC/AN2geLAXyuHxaCFQynff1MCrfdM3eaVVpV+1bd6Rtqvm43X+Sy8/AIbh/rr/
	 UVMTzKMfipBhaTZ72d8IBspAw/RLO6PPJxfjYe2SRdeWZHlIGZY0JAEgJA9yVxv/7Cv28
	 ohCoboGDLA8cGzt1lLkKFLWUm6+8rY/lZygFy6Y3myDqgzdB5vvbUYOFh+BHFz2T+kxvk
	 KF6RydWnK3ndRG5fm6DKYrLacav9Ab2rvd/z0mqgPimdtZGVmnUCxIBpLMCXkrXj9GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZyE8r3Sa;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED640606A336
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 17:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED640606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZyE8r3Sa
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so961563a12.0
        for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 09:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797616130; x=1798220930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRvy7Ddu62uVV7MCgi/EpFP1GybGxWrfKgGtOZAj4G0=;
        b=ZyE8r3SavFzKdazlglPimDmlRVam2BOeypUrbFDBQKGbNp1KBEXw95LmjjzJIlkzsT
         c7KlVmQKa9LB8okDH6Jt8KRpfpnvqgpVW7DFkBtmv60F6D8sKUaKc/tYFPPii9xyo9OU
         Vm/wAdiJBQrBWAHY18m/lb6OVUAGlZqjw5R+V6edORuAy0sbyNFvbQlR2EGBbYHYaDMp
         HvCGmoofgMarzhsIYMrG6HUXmJZxQ6CSXShFHMlCrQHl+KZfdPEKniXFI47FU4TCfRKy
         pjV5Mfhf7aT/KT7RdNyL5qlmZ5J2d13nOKBl3cilDtzUp/0/y77MqhYtn4jwSD0DFnwa
         eZ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616130; x=1798220930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IRvy7Ddu62uVV7MCgi/EpFP1GybGxWrfKgGtOZAj4G0=;
        b=196BxmKeb8iMYGvPZteFu3yFA8m3r2/Nl0qyTGZyvitUk4Hrip/IfFzijTd5QpxADg
         7CNenq0ofQ340/NCUv8QFjBNQFHP0cIeqgh+HX8zbLZciOR3GS2Ca9FJ+Tra5IDGFxxF
         y/oibEo5tLyaAiPHZUz25ZMayX7nly2B/woZdWptK4AuCFDEYvFRAbwCtqCt4KwuNCCW
         2a9dElFRs6ZkSZva4ypjP9ebqwyBSVgNPeiEI8/v9nO/4+Y0iayt2MU191fjZcGiWXr4
         JWjvTVtw0cTc+BE7XsVTix+NqOZ9JAv2G/qtXNWyVz7HwU0YAEZinPOoESvIpTJaDJen
         imWw==
X-Forwarded-Encrypted: i=1; AL+hErEnKf5doLCzcKj8NrVZb+sM6Gmp3RRjGn3jD3G+ps9sBD5vmBZ8Zg+PeM/UWy59qywF8H2594N5vihi@vger.kernel.org
X-Gm-Message-State: AB4q+uGT4qq1oW/9gqLRURewhVQMuWElNlIrswDRlkL/I4IExTNcO8re
	fwBbE4/XoRCVEFUVrIgezEyWT8Zur+SlQq6Fj1QjTt1hCkkb+T3KP2iA+kQ/ngw80bw=
X-Gm-Gg: AZFdTZcERBrzSLP9OD/Im8fVNvwsw23tUgNnpU7odwlxKZmtxyvnAbDOAU80vRhy7TB
	qkyD08aK3N9n0XaMV73z5fhQaphyaW+hjmIgRi/XJzi4JY/seWxOcVZ4/LxZah8omGOmttpmNP4
	wMJ7uuQg9tj5jCPdtj62v86PaQ+2OTCVmmvvrf7Corqz22lW7DdkE4ujvbgoNki7UUu7+aij49K
	h+S9fikDPOv3RKo9UTGprFeuqRLcZOOYdVTjeOH+XBelnO/D9mWiXACJ2icDiUUAPkyPy64Cn84
	uiFDQF7inHJL/7OqJMfAtLt5IdJ9wv8roAAikR++u6jzdeYXUVezXl3ukIFQergMYqUCGCOfMgA
	0g6LRQXU9lGJJpspWm4i8zYEdQ4tvXLZjPrkMSAHXZzsvxgGSGtipBIKdf82x2jb+CWFpAROXqm
	Vsa4fcK2pYQjuFq3MbGIZHW98rJuGgPA17vPKKIUcYzjnBsERmzPnRoP1BZRW10cwuJuWHITLbK
	Ra2dCPxznSpiP4qAndJM3WjU8UnTOsblnViY87QPSCqG8Hse754axd48pcbS2ewKhZ439+IgJvv
	rbZDZxAcfnEzoadzIUxG1jd3n3/Ed8x0WrkALo0lT72+5gE=
X-Received: by 2002:a05:6a20:7d99:b0:422:f2a1:eb12 with SMTP id adf61e73a8af0-429e9fa2f78mr6704741637.69.1797616130378;
        Fri, 18 Dec 2026 09:48:50 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce414feb059sm570181a12.10.2026.12.18.09.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:50 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Fri, 18 Dec 2026 09:48:40 -0800
Subject: [PATCH 1/2] MAINTAINERS: update the OMAP2+ git tree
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
Message-Id: <20261218-omap-maintainers-v1-1-a422a3e440cc@baylibre.com>
References: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
In-Reply-To: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
To: soc@lists.linux.dev
Cc: Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=791; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=M6fy+lM0nGkxG913jtMqkyQoG8fCO6TCKFvLBC+qexU=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJXIAFOHmBtSnNVAmMyY54WQOdSDqQCALAbXSw
 dYJZxm7QriJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVyAAAKCRBZNxia0/vG
 ZSnEEACSrcpD7NTDwSP22NiMPL7WC5NvhIf3U+0sPExBQBZcKiFIVrn97LPI/52X6zTj584Kp8O
 wKslvYv5z2FClPVoUQukNuf8uv/bJTe4+3UpqNrxk2wCtJcw09DWxugyrVrjITX8Ir6pIBTYQUG
 6OtLssE1MQOFsg/o7q3tg4Rqxl9Kad/vikE54rWyEd4NzOz3Q/LorMgMHuamlVKmvTosXnV0SMM
 SiphJoH9J7fg7/TyBNiJ5tixl0MfmstnStG/ZaOYU5SMapujASly0ubEZ8hVsQ6LcW8H5L3WZlS
 YRLa5710Gj5DciLQJAksJOwz+pJ43cqKabzRl52g3e+8J+M3rtLQnhrf2wn/FDPamzqpJQ0oghb
 vlgydYujr/uyyHwJTzo8yum2WQAMhteh5WwBzy8uo95+AZnnYmPMksWSJNcaqgupUBxuWVgnTzo
 XaP8crGqa252tzgfKF7575fSYJdBdqspGVveOqokJz5LKaQh7uGOeSZoXp7ehjwx/edSfNgiYIU
 I0kd3rKjudvevBkJaA4d+C96m/MJwFTpj6MM3e0pSejOPkXextpV+rxgjNeJ12XWfUwFB6Se1Hi
 5Lpi1NKHQy+GMv3Z3t3pig2TkpcklXJdJWUImE/pS/bGkpY44CdK5qF/uILkfDDx8+GMhrJFvSu
 f7k8M+iN79NsLew==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

OMAP2+ patches are now queued in khilman/linux-omap.git, not
tmlind/linux-omap.git.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 93abbb315065..6e70c18357f1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20542,7 +20542,7 @@ L:	linux-omap@vger.kernel.org
 S:	Maintained
 W:	http://linux.omap.com/
 Q:	http://patchwork.kernel.org/project/linux-omap/list/
-T:	git git://git.kernel.org/pub/scm/linux/kernel/git/tmlind/linux-omap.git
+T:	git git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git
 F:	Documentation/devicetree/bindings/arm/ti/omap.yaml
 F:	arch/arm/configs/omap2plus_defconfig
 F:	arch/arm/mach-omap2/

-- 
2.47.3

