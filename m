Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851033;
	b=YkdbjgzYKgSqbNK/Bu3R9tHbYTj8/zAJ9L9xjvDhyXB2loM/0N43fLWdIBO0mwlYQ4hG
	 OL/lgV3ZYqycMOrVM1aMCcwHwA7lcPvs1a1+Y01mxLFt3q5dCHtQII8K5DLCToFj1hcCe
	 z2p+ZxdDFFrrklVDDNQQSwWb9nKZq60dlTIrgSLF3nkM9BfzolAQ5W05P4yJgn/Vjn1SY
	 Zz1I4y4jQn/DnJIDQ9sqa696vRUYm5bgo9GIEWLSSTRi5UpRzL2fUeH3W/GIX5bk8oIdf
	 E3cPCruUATNp8a7ERt/1PWmb6HpVv0G9HOPyqeaRSJpGqr/eXjQWb+1fA4DNCTwgodQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HU88gUBeVW+wn5YSirxgRP4TBRX8DJ62mOyeiSAm03A=;
	b=lGBo2gIbpO5TvUOVBKrpaHvFA8NtS1Yxw25Aat9AGv34WfJEAVmsBUMwll1RnBgRfrcZ
	 A/bvlDrZzJEdmlyw0g/Vqz/hS4qiNFhwmNYUUHXLCrE/Oqu4Xc3Ku0fL0lvUM5Ak52Kwm
	 xsLB3P8hoE64OR9wtHCdvXgS4s2G/5G9ajgc5XHA7bbBVP/1Fh9hNnG9JHK1GFjT8iZ0X
	 YeFrRsYN4YpB8Wha0zWfokGjLZ+zuxOMZhDmdbog1dNDIcRJ7zzQReybMOpGfdL30YWNo
	 y8JP1YoYnFgWh0KJBEp/HRFvLCxthz41vedcxFmcE5XD9gm2S0QEeeykfDvljMtVNEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8uStKTk;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4558606A31A
	for <linux-omap@vger.kernel.org>; Wed,  9 Dec 2026 21:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4558606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8uStKTk
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-384d59d1ee1so161503eec.2
        for <linux-omap@vger.kernel.org>; Wed, 09 Dec 2026 13:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851032; x=1797455832; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HU88gUBeVW+wn5YSirxgRP4TBRX8DJ62mOyeiSAm03A=;
        b=V8uStKTk8rppcEjxDwrNuPoEHx90KMB6MlvWnE/7uvhmL99rojPWSH6cx8VjAXWV6a
         zdcliFXKb37EGZEAGvbEqhUtfZyIEtuMsV4JLAIlYviS/QkYfToeroRGq8Ro9nCLMnt+
         FYbt1gTCuDzfb+/OzXKEINuOaWrQok2W/Y/SFjHNNo9CSAo8r25PANZF/2pBfKO3vnhr
         pdwXpE8YXvJyL4nN390E+Vrfzh9uLzr2Q6z7KKnhXpbQ94h94aImz5I2uOSNzR3Y0AwL
         ZLVMzDIt8kdg7/QrPaFM80oIGLUoyMnEjS1TnZ5OwyeLRn+SuVz/9DOa19qmIpM6WyY1
         rStw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851032; x=1797455832;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HU88gUBeVW+wn5YSirxgRP4TBRX8DJ62mOyeiSAm03A=;
        b=WZeLBcSRUwTDsjM/7qkIMcQsk6Q7uRNOggb57A4hzX3dkx4R04FRCBmSZX3fJc4bgV
         26fFk8x8vvH2tbmS3I1c34Q2Kx5LnKV6A68kUqczrGc4kHhq9IsLsEbyPaaByx7jsSTf
         Xs3dbwyMVPHHFOjefRti/E/ji33ZbUL2VwoklzG7F8PmlbWbPq4nYEuEv3z/Sl5UrccG
         ZxnoHKaTlxPTSYdo/SfatknfR2NMiXWxYkXPmeLg5/qBIXwFEIyMgcDUqNg0GhzpovpW
         lW+L4FF2nveyQTYq4jX9aaHV5NGGqDxxJCqc3z7gb7Rvefd3lX+yXYogjlMpUaC2R5AC
         fqGQ==
X-Forwarded-Encrypted: i=1; AL+hErH8f79GJyj2sQ6+Srs4Lf475kk+8ppN/J7k6utcVUJCUPy1//7NsphBsKnT6sCyJJ5PQ8xRlDRrvjIy@vger.kernel.org
X-Gm-Message-State: AB4q+uFrW52o/jPsFpZ577tGhYxDTesEtQ/BDucjDGUNF9PPI4LWv3Mg
	syTb4WY3EjhQbsem+022VJQNkaHT5PXjq88QaX05/i0Of7jW1WNSU79b
X-Gm-Gg: AZFdTZcNSQZA3EPNcTgNZfEP2TolZi8IXWrs3kbanwPyN5Hw/h2+t75sqMOrPHYbGC/
	F5sBaU2Dioep8dPu4gEB2sZ+sks+X8Rrfqxhli+w0tjrBGuNx1LXSjEBtEoRbJGPRD10UUYqMB1
	d493DZj83jGrdKi9jwSaKO12+mz16+RrwXZab87o3UqZAHU6hdMPMLYmmbzrpE7xEQTO1L1aT88
	DIlt5WBXtRr9FVJI07NYbVzDPAdfDzOVAmzTZKqYgZot6YTAK9FmHSLWUFW0nD0lMZ1KYBPZS3u
	wEU9Ue9LMlqs77PcfStDOzNPweMApxpW/cK/gWIYtIhj0iyh5MXlssqSpNm7A+WZoS0YT2r9JzX
	d3OVvt/73KWC/r1WpfdgjO7HZsGHaKbkLgOMgnR23sLaGzB5t3K20aq+2N7ne70lTWUpUiEBWgb
	XSW66dvy5Tlrr80Vgv4vabTImTFaFbU0XHz9sy5Rh0hnoJIBEpId4ve3HcvEqEVkgFAXnxv8/B4
	6TZHAjWDr+bsYuupd/hZ6BYcFRL09UeccGj55MOLc231tUKaOtbXxMG4c2MgXP8v7s15eWaQ/BV
	BhWEWynn6UOTmiqrLbKA1wFQ5w3WcwbNdqHY9g9FQg==
X-Received: by 2002:a05:693c:88c4:20b0:381:6297:8f99 with SMTP id 5a478bee46e88-389bcc30bc6mr4854248eec.2.1796851031778;
        Wed, 09 Dec 2026 13:17:11 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:17:11 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:13 +0530
Subject: [PATCH v2 6/8] ARM: dts: ti: omap: am335x: add board compatibles
 for nano and pdu001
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
Message-Id: <20261210-ti-omap-dts-fix-v2-6-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=1356;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=i8VojoSxL2qf9hPVcdW5wLHn4pKr+zMXUbh66VgA7l8=;
 b=yc5paXhyezHT8xo898MKhUcZQX4XMwMg9mr8qU7tEiGv2V8tIStWM6TU0oD5/H7RIVhHsST7L
 TX3tlttI8veC9exbPQxM9XSw75q1nUeRHyCNwdxZ0vXmH7NsuY4/3mw
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

am335x-nano.dts (Newflow NanoBone) and am335x-pdu001.dts (EETS PDU001)
only list the SoC compatible "ti,am33xx", so the root compatible does
not identify the board Add board specific "newflow,am335x-nanobone" for
the Newflow NanoBone and "eets,pdu001" for the EETS PDU001.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/am335x-nano.dts   | 2 +-
 arch/arm/boot/dts/ti/omap/am335x-pdu001.dts | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/ti/omap/am335x-nano.dts b/arch/arm/boot/dts/ti/omap/am335x-nano.dts
index d51cdd6e1ab40..40e60e0abaa87 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-nano.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-nano.dts
@@ -8,7 +8,7 @@
 
 / {
 	model = "Newflow AM335x NanoBone";
-	compatible = "ti,am33xx";
+	compatible = "newflow,am335x-nanobone", "ti,am33xx";
 
 	cpus {
 		cpu@0 {
diff --git a/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts b/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
index 9f611debc2090..c36e1b7922c9c 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-pdu001.dts
@@ -18,7 +18,7 @@
 
 / {
 	model = "EETS,PDU001";
-	compatible = "ti,am33xx";
+	compatible = "eets,pdu001", "ti,am33xx";
 
 	chosen {
 		stdout-path = "serial3:115200n8";

-- 
2.56.1

