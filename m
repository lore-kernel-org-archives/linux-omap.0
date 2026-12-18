Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605874;
	b=QzI7g+/ToNpeKb8RMpwK48XkzJg/iHh+0X50KzRI84GtC+e708n7zK3rEdSlxzxohpo4
	 YuO/d0InpS13A9SRpUGbVk1Vgn8W7c9Wpxdmi4cH6l2pFjb1Kcjn/VBOnbHf+7pKsD1Dz
	 nkASDyFqkQtOvOSQVUXVKMLg1AeeUaWftJEwpZ3nqZplfZ2WmKTVz7SFY7a/WbjZ798Dk
	 h9q1Wkrne/S2bu5vy+gNjzx8KU4LjRKkObiwBeLw5JhifQBDp7YhY2bRjgqGSRSgh9h7I
	 GHfG4CDurR02X15ZlEFcuoztpf8wGXruxyy7VM3cpcbroLZcgdR/941CERR/qldoTfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h3lKYrAav2yeb5ExDpxLLdINVbW8OKQxEwnqWuTj5iw=;
	b=u7k91ogA3nyfPmtTQiepcKymUTVa0f8dKmrsNCnSEL3mqko6HQqwMf/aRkidasUs/0nH
	 UsNgcD6DTurETvKm4FpXXbVQYcIG9fIz9Xoyfd6L2bOsnPCLDHQUUzUNT+ppFp+DwB5r7
	 D4yH+RqWmvKgnJjsOUKY0DvPKEjMSqxJYyTPKc6akbDqhEDKreBUmm/NiVx+4LYDET+1I
	 AMIZITelf7YRAdUMmaS56kZwWkqSA2+YM2GEopb3Jd77FcVQdB2IAqdx65MRw5CzBfNX1
	 G/m0rsCQZ/c5xE8lzAYCS8WR+atEr6LEda6somxzHW+tTHqGU+7ZZ03gf4GU42kHJuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCdarQc5;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D02606A32E
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 14:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D02606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCdarQc5
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so595990a91.1
        for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 06:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605874; x=1798210674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h3lKYrAav2yeb5ExDpxLLdINVbW8OKQxEwnqWuTj5iw=;
        b=kCdarQc5n2hvjeXnfnkIwKWO8vy5w0e2L23W8KRVrO/xv8ia0EO6x7lrG0m5s89ZFd
         OV8iMxmAyvF4HS70qXXIruP64spf4LYhgzsrirez7aHoiCo7oR28P/jcek+kmTLPbW8M
         qphvcTzm2izBbHFQfCIEm6vAd7ZnQr10j1JeCQPNi4TMLEj51fJTCYkbZwZW67ZKLv/2
         SGMV81LMrKVu0GDRf6Mk15yqjdfxaO2OYqhAKHbn6lxeJUG1Nf41GvJC/+9fJ1mARN1R
         Jpc189KhF0J/6zsWcsVHSPqYBkXTd8iTqD2Wq41aomzsimLkS99kOKmhz/NULKvLIS0f
         BoPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605874; x=1798210674;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h3lKYrAav2yeb5ExDpxLLdINVbW8OKQxEwnqWuTj5iw=;
        b=oLcCO0Wgw6Vd0nMtTEyd+4Svk36o5enHsLmQTqbbGexC43XIZx2HDqhYB60dxVySCs
         bWQ+VCrwk/vQBZEd+h6k84h477TqQIWndirjhd9OzWUomo2PkxCEp5Qg0SRVYBI91uAX
         saeTja8RxCQLPRWlwKO4ZrizyP46OenbRj1rHAeF2ZbfzfxpLlCJkVx2KsDDPAHxBmPS
         8dv098WdxHNFiNXcc2JlFJy8kSvxGnFdM3miDN7oQSwPtj03ya7WkjEWY0J2zG1eXUrE
         k9OZdNXC9KWigi4EclRVz7/M/y4fJT2Ane6WJXnNApupwDRPzKEEm5VULeh3F3Jplw5+
         f8Iw==
X-Forwarded-Encrypted: i=1; AL+hErEIXet0c7LLqJBPdz4bsje6xKdb+/4SS4nMsvVH9Wx+2dHidTc1Y01RrCqXq8ZIJkjjeA7FN46KcPS8@vger.kernel.org
X-Gm-Message-State: AB4q+uGyFfgHVAFzZNJy7tASdbd4H2OokELuKQMy0dEVtoTfbixeyut+
	JTHDQTzxDTe6TdMYDPkFoTWgX+JnX2+WAOoELyb7ZAgXYcpO57MP80LR
X-Gm-Gg: AZFdTZdpHOCjnf0lxKJI2XD3kuKmEZkBR621FkzNuS/V0DOzxUZG7TfJDRfi+G+wquc
	634muH91IA8r47a1lGYfOugcX4pTUU8X/YCyBbhuRLvD2Eaytp5SokA5BbM3HW2j6iEGjXV1Lkj
	8K8yyTD+OmY9AxauJcAmv5gG+CLrcgRC9hcyVFs6gd5LBiz1TSn8D6nWOkUczfSNPnC1PYILVYW
	3065rydgyI6zPbGqRrvEpFCszXzEhUAyKtZlPvA+h1skJhzEjGGRV3gxD7XSESJFhDw+VgppybE
	qinU8gj3wMf4BPl3vd/9dmW17o4FvqGYkccxj+matqK1f/hWQ3pwsOr6s0b2YnlCOFHoJpm3uZE
	0uFiFrekbVfYIvkp+3ubvtntn5K87xajdVUcCxP1ImJbyJAFgQDlxMYI210gltl8kaL88BX+CwW
	wGqStE3blr8DKnAExynuW+jWbO0zGRKXbDRWqf3hqQRbaf4/1s56XJrvCSg5Xk7w30eJMEXbOrn
	/TKAwWFclZzy0XDvg/cTsvx6K/7i/zHLhmUArh9usU8zVjjD4nbOAvwLGl+4IcBcDc3Cos8onP4
	ox3ieeUH1o7+bYVFUxCrVRwcqn7NbnOpQr6ujPz8F7x2+kPeZ3ucc0pOfrISEPz1sQKoXWaCX27
	tb20s4809h5D8tQRnGn0AE5iUesxVAr6sxXe7rGrvRhowecT8fFOzziWB9f3z7sbd
X-Received: by 2002:a17:90b:1a82:b0:3a9:79b4:d85 with SMTP id 98e67ed59e1d1-3b9a65c51c4mr73068a91.32.1797605873635;
        Fri, 18 Dec 2026 06:57:53 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-19df-e520-541d-525d-362e.dynamic-ip6.hinet.net. [2001:b011:2019:19df:e520:541d:525d:362e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f01bef44e6sm9555382b3a.9.2026.12.18.06.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:57:53 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] PCI: j721e: Fix runtime PM usage counter underflow in ctrl_init
Date: Fri, 18 Dec 2026 22:57:47 +0800
Message-Id: <20261218145747.13760-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

j721e_pcie_ctrl_init() drops the runtime PM reference before programming
the strap settings and takes it back afterwards. The error paths in
between return without retaking it, so the caller's put underflows the
usage counter.

Retake the reference on these error paths.

Fixes: f842d3313ba1 ("PCI: j721e: Fix programming sequence of "strap" settings")
Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/pci/controller/cadence/pci-j721e.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d41..78bfd5f843f32 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -302,25 +302,25 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 	ret = pm_runtime_put_sync(dev);
 	if (ret < 0) {
 		dev_err(dev, "Failed to power off PCIe Controller\n");
-		return ret;
+		goto err_get;
 	}
 
 	ret = j721e_pcie_set_mode(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set pci mode\n");
-		return ret;
+		goto err_get;
 	}
 
 	ret = j721e_pcie_set_link_speed(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set link speed\n");
-		return ret;
+		goto err_get;
 	}
 
 	ret = j721e_pcie_set_lane_count(pcie, syscon, offset);
 	if (ret < 0) {
 		dev_err(dev, "Failed to set num-lanes\n");
-		return ret;
+		goto err_get;
 	}
 
 	ret = pm_runtime_get_sync(dev);
@@ -336,6 +336,10 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 		return 0;
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
+
+err_get:
+	pm_runtime_get_noresume(dev);
+	return ret;
 }
 
 static int cdns_ti_pcie_config_read(struct pci_bus *bus, unsigned int devfn,
-- 
2.34.1

