Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287459;
	b=YspkV1egWLaTYPtzbqzdYoGfjo4jTBN4+NHX57vJJ5dQ7Nj34jGhkNWMiiQOjKgx7d0I
	 buD9/gWNIbkRQqSOYsAzsK/l5XP4Xs/m0ethWRFAoICKQ/bbc2mAr5zAMdZb8CjjfP7I1
	 UHcD+y7R/zw2V24ofQHri9ykbUp95vGov21nvlKw8lDLBzLVltSMpF0eDDOVzqOQbnMzt
	 diYJrO/zJOQLUVarawErobm3ipATUTQu9ewgB4awc/VUQOklFQTtjWmfF8DyA5a+eH076
	 d8//gKWmmc107tnOc7b0MMtxQB8NNBkfPZ1ETcuM6cXp5WURndPLx0cqsGUc0jvBhzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
	b=Ot4LN7wQ54iP+rv/zN5i2ewnLlzmRoKOeK4+rnWFSFkGNRj1ZGIzWR8tFtgptNVdo+QJ
	 fIY5nIzOyHxNUOzBA54e01kjmbrXziHsWqe+f4oRxASCocoXNXABBZNnfuWoRsZgQb80y
	 vSE4plo8JC+6CQiXAGPbDCzhGIO+0S/yEtamgIpuHg6tgdVrBPh/COjAKD1mBLIcpEKQD
	 AsfiHqFq+PvPFikSzRlPgRUx2Lx4ywtuHl8H72+2tYgR2DJRNwS2VMr+l0ZnXgEPs/1nb
	 RIScscNNB3F+QgwLQl+EQCJDk08yLGEjuGxbbfUDLwT8GId8BsYrFUtyfL9BFQqMtKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUby11nT;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE67606A321
	for <linux-omap@vger.kernel.org>; Mon, 14 Dec 2026 22:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE67606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUby11nT
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-6f4d828b9eeso148407eaf.1
        for <linux-omap@vger.kernel.org>; Mon, 14 Dec 2026 14:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287458; x=1797892258; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
        b=iUby11nTGeC9LKhvs1cB6+KIpujwNkQrM52ykpYb1vexyXn0MKH1c4ZOASkuaKcopP
         4/b9keHjQSIs3E/iWKJTsqdwjC/lYRyTn1hBSm2z/mi7p9TllK1aOkeJtqnUUBqlBGMd
         f/Y5s1cc2mb/5fe/iHkG6Xxa1xR7TWvnjjdKtldU3f2V23Kz+Vo/GQGpxVZIC32xfVR4
         dfMaHXVXSrDwrK2AfPapLLOpgnxS/296ICVhX3XvpP6TKU7q2Ke8WgYcsXfyrDzfWStd
         CdrZOWi2HZRiMjmWkV57NTp4YfZuaOzPcGY0YBMgZMR/SuqAeJVnNyav4A2rp6Kw91GA
         N6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287458; x=1797892258;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
        b=ak0kt7+0S0SOZkBpkmoOF8XNKDkP/uy1zzOEDDZCF227eoXqlomZKDHOWrPyg6UT0B
         MfgT3RUGK1ZshGe5OMfpdwMDbrUaxuTXQR96mZx21LPuOsYnIP3zX0AzbsteKcEpL4IN
         hed+Z4mfKpx4inJwqs6facakq3mEJEwt4Ocud9pZ9lKZroAhZmtB5xIxQCawBs5qXEwx
         aHYXavmziqI053GhEVcfHvRY724lpofn1LT2V4ZIOIg2RTIMLEbqWhlkgHgusJ0BqcC9
         WVs8qvVD5l0JTMT1eEs9Spzo8OdG92FTRDUDuiHYGmgMsupAHiGynmO67TRRgAoXCKUg
         SDIA==
X-Forwarded-Encrypted: i=1; AL+hErFSrd1z8xAKbuMNBmPaaIkZL9NkZZp0jVSimUEke3+EUpN/wyCyZiZLfAJ36I4xnbEOoUMU0NnEg5bF@vger.kernel.org
X-Gm-Message-State: APuU4Z/+GjeP0ZyclrueI8GyApAjkqFUFhBNHLlvA+lkAh2rlCQNkoRT
	X5+8ZHx2xcXoqYpPlX9EyWzgVLfJp+G8hJEK9ghgm45svolFIuN0sqynZRMTNGe2LVValMno1wV
	tdg==
X-Received: from oobcw3.prod.google.com ([2002:a05:6820:1d83:b0:71c:3bb2:2680])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c3d3:20b0:71b:16dd:fc29
 with SMTP id 006d021491bc7-71dfa1d002amr84093eaf.68.1797287457688; Mon, 14
 Dec 2026 14:30:57 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:53 +0000
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222953.2480329-1-elkin@google.com>
Subject: [PATCH] PCI: j721e: Check IS_ERR() on optional acspcie syscon lookup
From: Elkin Cruz <elkin@google.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>, Aksh Garg <a-garg7@ti.com>, Rob Herring <robh@kernel.org>, 
	linux-omap@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

syscon_regmap_lookup_by_phandle_optional() returns NULL only when the
optional property is absent (-ENODEV), and returns an ERR_PTR on other
lookup failures (such as -EPROBE_DEFER, -EINVAL, or -ENOMEM).
j721e_pcie_ctrl_init() only checks if (!syscon), passing an ERR_PTR into
j721e_enable_acspcie_refclk() and regmap_update_bits().

Check IS_ERR(syscon) and return PTR_ERR(syscon) to avoid passing an
error pointer to regmap operations.

Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d4..961674ba3231 100644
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
-- 
2.56.1.987.g2ec0ab4260-goog

