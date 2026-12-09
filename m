Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835632;
	b=UB5P6iu6NUhoL+BRTiJJEAGKIlFSbK9OdP4Dgga++FHLAKY2dm8I/NNYjsOzqmqVWrzv
	 BBWqrwM2I7sMskX1cDhvpze4yjIJjZwT8DlUEeNmwbO7eoz63btcLbbBrcgSvLKNNVsMx
	 KAk1xrl9aq/hvsc2bVidlMAzGtacTM74rFJ8ozQoIuBi0+L+5Q5fsizm6xnFwheCuMSNW
	 ngCL4SrIa44ntMVPIQu9FzCpkWpcZ++ZHxswwy4RFOfJzteQnZgCK+RZINhFBsNqayeGR
	 f7rSh/UXAcXg18KsZguBdz76hwJZYOckb/AJzam12EfbCR1oInkx72KzyoHMYMHsw4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835632;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=5C6r/06+FEbaMwimoAsMFU6Cj8gos9JP12cpu3qBsws=;
	b=Y/GR2laQqbFW7EEyKz7ZvME+cfNzvZVyCxOnOtK8mICmwQDwjbQ708CFjDXEr4S/5B2n
	 vxeUdbBMVlrh56vRZf0uZAEyyCcNz7a+MwxqRhK6aEpy8e1klRuhnhx03ocKPRCq8bj1M
	 6MgscjAgdr6qn5hOBBPHZJnjqqVzNFAA9oD2MxylF+WVSpzPgZOYSLX3ZbXCT32JPntCY
	 p4rJ0o+ijO+b+zC/fmNYd0KQqMP28XcrOT35tauAN5h+ITglNnNRVtdHpVihBRzGtV1xo
	 nCAffwnu34SrzBnRmHr5TCMxcnL7HcAMmB5+3kYi4WeG/FaIJUscYmMZf69VWVGVr2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB359606A31D;
	Wed,  9 Dec 2026 17:00:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014981F00A04;
	Wed,  9 Dec 2026 17:00:27 +0000 (UTC)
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
Subject: Re: [PATCH v2 2/2] PCI: j721e: Put the syscon nodes after parsing
 their arguments
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, 
 Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201113427.342670-2-a.s.protopopov@gmail.com>
References: <20261201113427.342670-1-a.s.protopopov@gmail.com>
 <20261201113427.342670-2-a.s.protopopov@gmail.com>
Date: Wed, 09 Dec 2026 22:30:24 +0530
Message-Id: <179683562435.82809.18271074707301703282.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=904;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=DFiaOFAAf3Pp7vV+agzFyz4ZTibG8kgK0142Qy5wkLE=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGYkrpddURA5VnqsGofB+zRwRl9FjP6BgIrY4n
 oM2FGyuxGeJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxmJKwAKCRBVnxHm/pHO
 9bx+B/oCXmWG6DpQ17XDHzoiligBinSW9UOkExBSsEZRB5c6kGQ0g3SOiFohdF/1uxTM2BUAtVz
 GaFLzl37hDvAGXOJl/gEDHh6696jxfBufzy2vd49Cz2vY9HEJ39MG+ix2Lu3PLhlvm8OH9Keswm
 O3szBxMbbh2PUyCjvLpJjAEVBMKVxOi2KtBtGZ3PegM1UeBDKVwfM4QBE+Y9NILjJ8pB+euGJWP
 WeDKo/TEbHcRFlgb5hCT0ocXBNS1GwN9n7khTkPc5qhseHWQp4vWR4jMZavhP//Y9uGudC/5XE6
 O47kE4RU6hOpk+T8ZTLihqXmS9aFloLBgaqRCwoDHxgnGnRB
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-01 11:34 +0000, Anton Protopopov wrote:
> The of_parse_phandle_with_fixed_args() function returns the node in
> args.np with a reference. The j721e_pcie_ctrl_init() and
> j721e_enable_acspcie_refclk() functions use only the argument and
> never put the node. The j721e_pcie_ctrl_init() function runs on each
> attempt to probe and on each resume, so every system resume leaks
> one or two node references. Put the nodes after reading the
> arguments.
> 
> Fixes: 7aa256234c4c ("PCI: j721e: Get offset within "syscon" from "ti,syscon-pcie-ctrl" phandle arg")
> Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>

Duplicate of:
https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git/commit/?h=controller/cadence&id=52aea5b45089feb62135665fb6c09e5db45013ac

- Mani


