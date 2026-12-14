Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240416;
	b=P31Z/NqyujcNSwzN8TK5bmRxtBoc5CUiK3gu/eNPNFhL9F03eVDB74seFcwFu2qrOi6P
	 t3H94dK0dNuJXmATdj8SZxsf76pBuCwqiSZL8Hzu3lO4/HF7RmIjny1m+ta6U3MzajY4W
	 fWkQKoGkaKP4L6zjAtGBT3/BQLR02VNuc1YKGBiH5WvopMcBl2oVRf84oI8051IMJkLqt
	 zYjnkU0jHx8P/uKOE0kh0HKqspnFu5Oio2x/gDiOwOHsVWCauJbCs0MTJlgtrz2c5YZdj
	 +OwWwR1Bh1B23RWDW2UcQ/5bxa4KAcIUJGZWWfHU3Cw1oQsdR5Ad3j+YASew7p17lew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H6JJvglRwlMfEUxkdOQmQza/jgLeNWyX2Obpdu7tlcU=;
	b=YKo5qdzlBoUXEgqesaB6bHWHCca57hk0YaU7MEg6YB01Br9pS70CgtcUC2e4i16iZ15f
	 +Po56rHYaD0cDN0KwlF2rUhi9CNNCd+JH2/fdA0Z/mds0ujhkojiJZ8r0cMfqatmBv1Ku
	 2SQSDjmczStfJ/Fo5oiDxvGDiCd2jWkJ4FSV8by/zNSI2pRcfkSrb1WpFxARhwwkZRT/c
	 8vwShk4/VwiVkj39daEngEFTsTitrtjJ1K6bmzzemvJ3xM+GvC54qMByhdGW4TOZ+fcLg
	 8jLQyjBWQqnqGpK+fV7fPLyV0LcbbGwhHFOorIAb96beVruGE51Jv5jswh8GQiPTG3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YGrYWwe/";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBC3606A330
	for <linux-omap@vger.kernel.org>; Mon, 14 Dec 2026 09:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EBC3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGrYWwe/
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2618549f8f.1
        for <linux-omap@vger.kernel.org>; Mon, 14 Dec 2026 01:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797240414; x=1797845214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H6JJvglRwlMfEUxkdOQmQza/jgLeNWyX2Obpdu7tlcU=;
        b=YGrYWwe/orESguR23hYYTtpbW0cxe9+wrKL24hVymzpGeZp6minAOza2yVuKGM5EVs
         YYlkdkXARrNF7rccr/I+c4NNKhHWZLyNavhp8naiU6irmlhPjbu4QImL4b3QwAuKe3Wy
         t4OnWqeCX2lkViH8x91PsvFP5mqbgTYfZBT59zP5I4+V61OMQO7c7/TP4aBzMJPEGuYG
         GEep8Unxry1IyaT4fyKIickGNplOeuubZ7fmp+D8Q7GAOouJvlbBtJg4eek1DXDM85Vm
         pAYgxpFNm9npR6KuP32Dl5bETrOh9+gYChUX1tXkzlE8Tcnn9wEHsmkyW1xNiJ8DOp8f
         Eg1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240414; x=1797845214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6JJvglRwlMfEUxkdOQmQza/jgLeNWyX2Obpdu7tlcU=;
        b=tdwb5VhI/EibWQaTkZ69vXJ0j0AoMEhvGyYEAtuVmOscKirKjPYskM+/mW/6Xp3pLA
         d+JtH+6Hisq6X6Hi81at1WXZzExXH8v18Hbpuxzkh7RIveU/Itybq7SvaG97jhmokopG
         rDqlU/DWdBJoUoiPSkWLryx/U2floMWpiwQfEPe3uMoJcmk13pXCG/zgqQdyE8kzUKbR
         UyYP8PM5fmAqs74W+pTu69/Nuie+Rwc3uYkM6VM1k5fZ0LztISmtdjbGHyKF+qv95Ooa
         jGd7wwRZ2LdFx50lHZFVvM6qGGHjy93ZZCNiObKGEXaU5ytPwTYdFdl1Rx5mBdpwwnfK
         IV2w==
X-Forwarded-Encrypted: i=1; AL+hErHOxzCQECbYjQBFDmrD+2bQMx2RpmJrh8oIlagvyW4jiiw71No0VSxPuM9FXm3X9z/G97dmjmdXgPjC@vger.kernel.org
X-Gm-Message-State: AB4q+uHs5vVhbuqEkhHdHUsbUvgxAK6GN81jfpc1d/mUrfB8CXlnuwPz
	PdqJkViVT2eBuTkqBi7P5/J8QuMoJMVxxNvF+rz+3V78Cw9PThrp0pjh
X-Gm-Gg: AZFdTZe9BSgin9tQ3RiA7/s27zk53YqUTdIzxMXVLj9RXYD8GV0JqkbHzE8uyjOw7vv
	cuFSFMD3ltxd3kd7bnqJHQ5bt9iCOuHD2G66qb9asNzv/1Ivj1P9Ilba0aOpcvwHHqSRyzI4I+h
	xsRVJ06Vy/C5+DA+t/IEjb9qtNoxfQcXuMos/3X8ASi82g1dsYjXyDDdrKriKaxgVoSs4C5mOhR
	N7NGLtZf/STPv4FoEP7yY1+MF4DAQwHpbX9Cfk/kk6/ucO4kLMseqCgM6RCh/j/ifJD8dKJAxUM
	/JXUi+RFaH379fjjrkzi8rtI6up8BKZSN/RVCWQN6HeauFyPAzOYij6fJ831JrrdZ7J0ZBwMY6e
	95RV+r+AugBishUu2ADaB+sAGnLrfEL3LjwXP/c5PC1TqwZTQxMqBU52A08TpitPOa+bzcbq6rX
	ygDrIYBMfFXzER/6WVeYjhnkxNOR32uyKxhnPU985ScSoMsYiPT3X+e+laj1eQ3EBbWKz/366h2
	949z9tAPJi+LZY2eoE13ct0CGGTltrM+tYNlu5wwvULSK+3kT2jCVfk3mPhV7Hd79dXoaeLJBNK
	pL55UnD/7bS1hG1++4bhZZsidSLUqEZMxIyMukMBPBs4ogYiMajDeogfFWix7w3G2SoQDA==
X-Received: by 2002:a05:6000:2c0c:b0:48b:1296:52ec with SMTP id ffacd0b85a97d-4e559b5b18emr9038092f8f.18.1797240413540;
        Mon, 14 Dec 2026 01:26:53 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d91cdsm9770465f8f.23.2026.12.14.01.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:26:52 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Aksh Garg <a-garg7@ti.com>,
	linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v3] PCI: j721e: Check the error of the ACSPCIE syscon lookup
Date: Mon, 14 Dec 2026 09:38:46 +0000
Message-ID: <20261214093849.3877-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The syscon_regmap_lookup_by_phandle_optional() function returns NULL
only when the property is missing (-ENODEV). On other errors it
returns an error pointer. The j721e_pcie_ctrl_init() function checks
only for NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
which uses it as a regmap. This leads to an oops.

The lookup may fail with a correct device tree too: it returns
-EPROBE_DEFER when the hwspinlock of the syscon or the driver which
registers its regmap is not probed yet. Propagate the error, so that
the probe is retried.

Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Reviewed-by: Aksh Garg <a-garg7@ti.com>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
v2 -> v3:
- Rebase on pci/next
- Drop the second patch: pci/next has the same fix in commit
  52aea5b45089 ("PCI: j721e: Fix OF node reference leaks in syscon
  phandle parsing")

v1 -> v2:
- Drop "Properly" from the subject
- Say that the error pointer leads to an oops and that the lookup
  may return -EPROBE_DEFER

v1: https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/
v2: https://lore.kernel.org/linux-arm-kernel/20261201113427.342670-1-a.s.protopopov@gmail.com/

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index 25bab8c8bc12..ea17ca321d7b 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -337,6 +337,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 						"ti,syscon-acspcie-proxy-ctrl");
 	if (!syscon)
 		return 0;
+	if (IS_ERR(syscon))
+		return PTR_ERR(syscon);
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
 
