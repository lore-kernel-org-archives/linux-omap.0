Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124166;
	b=ZZOLej8T5PWwhjtTfYbyaMD/yUTw5VYAkKFf2IqslsH+MVwkw8V1cC9V7b1olpHuAJFg
	 0LHLYxsZc9pbZ9Ff817lAXka68Q/BvtXYw7TRfFtv5jDsLas0Ppq4WnFW29df+MVd3zxM
	 ziXtI+vxqvqlb0E6KyI+W/7OASHxPkbuQzkFMEpfNLV54B/N+Hgmfvm7A809Td+enfqpO
	 a4yyDAwmgfzXCLsedAxBYckT22k1hOHubKqrtifQJ+/7lCqMFVVdPmrV73uNWXz8N7uaP
	 tCorJIVOEGhQ6GqDP/fFzsx6ribcyDeefUNaXCdSGMvv0XA0iUJJV/6Phwryt1Ovs5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RwwbsdSFWbFOTFNdc9Y4EwH5/Oh9VCjA2eDe7EQo3Kw=;
	b=YPgKrYo4df4h0iYV+2ae8s9upa8t26WRGVR3uC3zkta+Cc6FZZt+CfFlY39EYd92Vrrh
	 +rWi1yrQE9QNa4E53NogpxU87t0JSkKx7hZXSL4K6bUceYDN4OfbzcwEPOsTecBiNWoRV
	 /l90Zwyp3sO0bamGgFfKEzXvABQZd7KCmIAsC+CMccMYLc6yxUo/muPRjEPsIP7bTX8aZ
	 hjorFB6vd01WrANMrYw2jhMpw4Ec7035HOaYq2BkB+4mlqhCqtMbqWG9jc7+ZckSRLUgA
	 KKVg4Hap7Rn6SElfVh0snEvrHhZhtsnv0B994MiuCpgvQ8LhmG5IRVnStrtl2ZqNP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlppJQBF;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF079606A337
	for <linux-omap@vger.kernel.org>; Tue,  1 Dec 2026 11:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF079606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlppJQBF
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso2156575e9.2
        for <linux-omap@vger.kernel.org>; Tue, 01 Dec 2026 03:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124164; x=1796728964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RwwbsdSFWbFOTFNdc9Y4EwH5/Oh9VCjA2eDe7EQo3Kw=;
        b=hlppJQBFKVIwJ3mhTClT/Wt2Z7Wzy5/VDxha5Nc6+GF0R2donXuaCfuupjrtCN/znp
         QIIHKV91iFzHkp8D+YqW7djvr3xzPwNJPSUy4MQ3cgx357EwzdBqG3KmxWQyDvjdO8Nm
         cEykSARAjJwAJlWX7eawxJEae23dUJ1dfxFNauQzMj1zajxY2U4k8q4rSGQ+dm5Kkr/K
         lA7Cq+a8D9lhY7Xzimts0QK+f0KkeERSV7lSuBUK43sRgD1YR6V88AEw4rvEhTlyj2D0
         2d6twlTOGq27wsONRR9aTP1enduOpKV6OwCPSbjGeKFMY4AzKFr26RI1Ft6O6xaWUXQQ
         ZMUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124164; x=1796728964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RwwbsdSFWbFOTFNdc9Y4EwH5/Oh9VCjA2eDe7EQo3Kw=;
        b=lMSwtu7AKNOEjzUtw76awop983E736rNfGxffbwHOOJ5+v0FaSgI16JQR6EZCD3+EE
         WMoP+U7fd48kOA7tUwL7yH4zOoQ7Ce6JclDu/uOQxxcrSIzpcw9STxd6O8YhaV62pqVq
         PRIl1sIb2Hnuel1hTBxfXI52bqJiSSipgvvlzhGrHwDApXYtwz1iiy9HJmY2ds0pUAxn
         2+ZZWy5gVtcsyV+27YS/8ym6Wtp0qs4TOowqSh3kgKBEZdLFjt89F9h70ldFLjkG3xPp
         T1wsA6EDLg0BqWggvNhRlPq48UPutA6SCbU9uGSEWK4rnedwFE3qbHkOGpy8KbAGhw0h
         e/7w==
X-Forwarded-Encrypted: i=1; AL+hErHh9yYd38PAJfZS0Hgj5zpjhi7bngJAqiNWp9oQpgsPsPLEISqr0BwPZETANtaJBJCCm31TmppEC9Ng@vger.kernel.org
X-Gm-Message-State: APuU4Z9ksWcGFs7BP+9HIF7aKH8JBkuQN3+c3cW0mDnuh92wXeziUfwK
	160eFZjohigAspUKEn4yDcDRmqbEOAvhaeW0ChC/k+CJ8FpRzJ2mPTpI
X-Gm-Gg: AZFdTZeahG3+mAP5qd5LS+Bsza2/iuO6/Y5U53f13RMPGgtxzoO/hA+36cWz65j2OQN
	Gr8RQlTpp4PolSH52Qu8RYbKjFI9dKUKCBw7UMa1nMbuxQEeQNY5OQ9+oWZOvl0h2PYSkZnbgEN
	/7/iCZZYQgSTfqDO4iSbDaOtETo1/pemDAp3bsgJx2zoEoADQfHEGr6fqosuq4lgn/N5MjI9VpY
	Ln+ATOBRyP/QHfyxj8XcBas5u+ulYSjKZhWQdIx65NgyhpY+ryMwVdeFZkzwVB1q490n9ZLH/Q4
	gpHbfW1QyxQ1rE5tAJ0fdGgJ4APmGsFVRMimfpneqTN4IeTOU5JCBqeMSculY6UO0rO1vivyOWB
	xOndQvpxr9q87AaCIEc/8n3ile4sD/0SSu22UUcOMIl/Q0oQtcswsNY8FP1vOusDx50VUvJvlIO
	jAAeRvE9KXJZEpbX+OZgmd7uQAN0+YMEQeuQRqNYwZYbUHzEAi5pd3pTm4TeqxpJ+NyDWr5WNkc
	zwxdVIWpRhiTLJ/o6eKOc/UIibtmDAdZ3BPDdbIoPH8tSh0MVth5gEhDOT+KZcGGv1F+jelJ0EG
	mw8J+BU9q6MGop36kiILeFLaxS7a9/KJwbsMD2CO3WADKdAV
X-Received: by 2002:a05:600d:82d0:b0:4bb:818d:8d8f with SMTP id 5b1f17b1804b1-4bb88818955mr909723635e9.23.1796124164214;
        Tue, 01 Dec 2026 03:22:44 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm110261205e9.7.2026.12.01.03.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:42 -0800 (PST)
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
Subject: [PATCH v2 2/2] PCI: j721e: Put the syscon nodes after parsing their arguments
Date: Tue,  1 Dec 2026 11:34:24 +0000
Message-ID: <20261201113427.342670-2-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201113427.342670-1-a.s.protopopov@gmail.com>
References: <20261201113427.342670-1-a.s.protopopov@gmail.com>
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

The of_parse_phandle_with_fixed_args() function returns the node in
args.np with a reference. The j721e_pcie_ctrl_init() and
j721e_enable_acspcie_refclk() functions use only the argument and
never put the node. The j721e_pcie_ctrl_init() function runs on each
attempt to probe and on each resume, so every system resume leaks
one or two node references. Put the nodes after reading the
arguments.

Fixes: 7aa256234c4c ("PCI: j721e: Get offset within "syscon" from "ti,syscon-pcie-ctrl" phandle arg")
Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 drivers/pci/controller/cadence/pci-j721e.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index fdae51e368e0..a82e208cb6bc 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -256,6 +256,7 @@ static int j721e_enable_acspcie_refclk(struct j721e_pcie *pcie,
 
 	/* Clear PAD IO disable bits to enable refclk output */
 	val = ~(args.args[0]);
+	of_node_put(args.np);
 	ret = regmap_update_bits(syscon, 0, mask, val);
 	if (ret) {
 		dev_err(dev, "failed to enable ACSPCIE refclk: %d\n", ret);
@@ -283,8 +284,10 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 	/* Do not error out to maintain old DT compatibility */
 	ret = of_parse_phandle_with_fixed_args(node, "ti,syscon-pcie-ctrl", 1,
 					       0, &args);
-	if (!ret)
+	if (!ret) {
 		offset = args.args[0];
+		of_node_put(args.np);
+	}
 
 	/*
 	 * The PCIe Controller's registers have different "reset-values"
