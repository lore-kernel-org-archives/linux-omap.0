Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124162;
	b=qmF4RJv4kmfvWUsQtSJgnYV9WToGalPA8bmZtckctCVEIlBQWhr89z48jzOYSKrd9Gm0
	 yXbPyNcGUpxm9W3RoBd98kzT9kLWm29hKcei0ERve9VUJLkxxhWY4Icu33G7OFcNVCVej
	 /MUaIPwe5MC4xYzaNFJxwzD3fGmPpCMPO+rLZD0Ikd7yc3WXCdqXcpIlxo+88Lae2HJon
	 3dPjmvJG7/sJ4v1Wj9AiUuKf5mmUDBLnTDGenmGVZZ+1ogMHEPSVFiHnffPEQ5pSQQZTl
	 lXAJ+o45roZN+nddfSS5MUQImN3LoErr6hBdw40rwfMzPJXGueEbi84/0Mhq/H+LZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZddXJh8IpQBI1Yg9iKryYdhcMvkQ8/LMmzqtfPkHe9A=;
	b=Su6segcF7Ff0OY8ZDUIGcitIOxD1Bap15iChy0aK2hOgZktf2A62A6bw7iTsrBeyTor3
	 ntpf5eglgHss0oEzeRLJ0rmGoUY+hRAhCpWnmYA9p3BuV42/Tlqcw7592tEynRiOjbn6m
	 f0zXoGEZVL7VMIuMNp+wPy/LUU2exQtD77o214fi8MgpFbfQQhlnG4vmlU1HpO/eq14+Y
	 IqRY0IN/MnIzbJVuMieR1WZ3pXfaIFKh5oJUwXMBOjJt3g1uqb6PbfYwwpamn+RSC5Gfy
	 0eAlfumKWPhiNB9L4mXPaWxm/PWWUpPS4MAYRGQbdCWRYllwrk0mpvfScB9IN4lxSHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBbdO8sa;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E63E606A32F
	for <linux-omap@vger.kernel.org>; Tue,  1 Dec 2026 11:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E63E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBbdO8sa
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso89992615e9.0
        for <linux-omap@vger.kernel.org>; Tue, 01 Dec 2026 03:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124161; x=1796728961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZddXJh8IpQBI1Yg9iKryYdhcMvkQ8/LMmzqtfPkHe9A=;
        b=CBbdO8saE5EzEFAAOtzdqXgjRE1aX4VzVPX+HOmSVUAuQCJSSo9ua4y7OKxhUz/fjF
         6M3OJsG+mJoeSJKbmHexOiMUtV6AirwCSVGeNm66pwbNdWowWxqlQTjWlvhNEWD1f5A3
         3Cx8003tHTIb3mz1Tgdh09iBuiOrTsFJGXGCMwxAU1c3EFpGo+Yl9gNvHNKRC8ewdT+1
         41HrQ07a2Ryy0CLvpbbWTaoaWnL/cGQjC9UGQYFydNiOnQnvatrHbP12EwFlBUYlmsdo
         nID+00/KWJeHpAE9fDwQ2DJ9zdMgKEKdiE6PJcq29x3Vy9R32R/9JoCCTT2lYQqLrB/1
         2CAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124161; x=1796728961;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZddXJh8IpQBI1Yg9iKryYdhcMvkQ8/LMmzqtfPkHe9A=;
        b=T8gYLOWb+ine3YaJoznMILn41y3KPvJWKXf9O+Uw0PQGa3cN7GIxRhAARPyDklAlwV
         1xVNXWUjo1TX9wtvhhXR5Fa++ZYeKiAmNEBSo3AD5iY34m5BZbvhQtER2qPnnqJcWotZ
         E98CbS/liqrYCWo87Y/J0Q8DUgeJwOU4+zEOgiGTsdM+ijW/PYuJTuNz/SJ6UYp9tJTE
         mvN2J8WerOxjJzhEZlhSKebqh801/jMH1y2Tijci97N+nRaXq5BwOvzmSOOrGkgdK8q1
         Jprc/RBTaU5zizm7nAZUNwHGq3bvgdS3ZEL1gCXf4RdNV1tEqt5MvKfFTtSgPQhSkGPZ
         rYUw==
X-Forwarded-Encrypted: i=1; AL+hErGxb5zEKAqHjlbE4CjUu90tB0srI8g9LAlSAmvUVtqyp4AY6xOXr8Bbvc8zvBFhWSFPaYsNuZn2IpYo@vger.kernel.org
X-Gm-Message-State: APuU4Z8Nwq2IWzAmUtSTRCnwrqgWFbZMPFfUODW5aKop7EX7FTHhWoF/
	kF8Hw8uulvi3/y/rgbZL7RNnFcdbnEgetevwRNbNl9ikselTVS3wi+qK
X-Gm-Gg: AZFdTZfdznbqPDJljQD6WV+E4lDT5XwcgmrgmGg3vc5rhhFu8JGvtwcVQbLgeqd2NtT
	nGPSfTQQ7IdmucDmJkocUttHjEBRs+2uDzJAzrsyECmfXvgIedo+1t6wskgDHpwWoYGhEhSEarY
	yfPX6wKWYMDG9iDBYWZSc2PqUA8kjDCTeX8vi0taOnxDAZ4ZjEJHkWvFK2iEgvNZ9RKiimgav7U
	kl/Bw610ou30JLDnID+AnBzJ0vCqtTG5q4L02SDIZupiar+NhjaPUMCbEVgxPYfPxhGjlzOaAOX
	jB/x5OWOZEQTcE0HDk1aa53uvtpZeK2tkVLMjO/CMWGr9ILBLTi4bRNGrU+SCDrJOaIDZ7EMTDX
	Z86FoEAxYTqWpy6jNJ54Vca1lphg8ETP1o6KUT1W6Wve4Gp1IWawi+Pp3XZkjAcsl3k5OqPhPqs
	Cw/AFzviv4sx0p0hUDJRdRTpKX3Ew8Qpssp6qR/IKkbhvieA0qa9XCTNUt/YX5qTJvnYCg7InqU
	NxYq5Vvdeu+N6JDSRlCtyHVjkNgYvOdwa+D68g7f/M2wTXZJmhaY3VoGLm3WAG7X+B36Gf9LxJM
	D0ktdpX+tlWCSZzaOiSs/K3uHPQCFVtFmOALdGy/3K3d/ps=
X-Received: by 2002:a05:600c:45d4:b0:4a2:84c:52f3 with SMTP id 5b1f17b1804b1-4bb8880988cmr755579455e9.6.1796124160587;
        Tue, 01 Dec 2026 03:22:40 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm110261205e9.7.2026.12.01.03.22.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:40 -0800 (PST)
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
Subject: [PATCH v2 1/2] PCI: j721e: Check the error of the ACSPCIE syscon lookup
Date: Tue,  1 Dec 2026 11:34:23 +0000
Message-ID: <20261201113427.342670-1-a.s.protopopov@gmail.com>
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
v1 -> v2:
- Drop "Properly" from the subject
- Say that the error pointer leads to an oops and that the lookup
  may return -EPROBE_DEFER

v1: https://lore.kernel.org/linux-pci/20261127101915.1348807-1-a.s.protopopov@gmail.com/

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index 822602836b12..fdae51e368e0 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 						"ti,syscon-acspcie-proxy-ctrl");
 	if (!syscon)
 		return 0;
+	if (IS_ERR(syscon))
+		return PTR_ERR(syscon);
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
 }
