Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491127;
	b=Yq10UC+sxHPWyUJ70fviZ2eQ+8hBLGo9gy7SOSkqevqxPGiNA6z5OY14sle3LeCqCIip
	 yGhVqHtfBXG7FxhC743hSMoyJ0FuTzanWRXYWX4f/POCoru29VGNDMSlyOm7hKQU37pSm
	 M/+aF2fopoECbAvCa9yu2H6LXypJ3z+5FNK6w6RAyqbBUDcDVlVJFLMDGzbvPcK72avzc
	 zgQCDdP30SFQblj9KLWTQVGOndxTJDkLN14UZCmcWxsPJVvqhVbDzpsICxoyO8lxrC1yr
	 jQPtGy8WFLn/rIE/Gu3/g2Ns//KrGFjT4Qzd75R6SPb9z8mmNGJLVv0q/GBOr7wF7Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491127;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Wpoj0g3sjuNxs4vgfK3vPoLsXWZFqdIZuqVdJRBt3LU=;
	b=vsRuLX1f17gLdYNJoURGJx+a/hL0WJbeLGgNQH7i7BsSVYnAbRCLHf9Ivz5JvG/DZeBe
	 Q8xGUuYVk+ICAOFUahOv3jl9EA6t0NwHIZ1WxFl95yOzG+mJekGVKET9YmKu2fNnmrGJE
	 YvHDNyUyTceHg0ahpEmb8RCE9nMn7Y8tOpPWjcG5p8qUrInuvnQIrk6685AzmcchS56QH
	 1LXBb0zGIfPxGc9F0dbB1vK/5DRy5BfDj9/zgGBLfmduWUE9CVGf2rTpe+d/5r6r9u/JB
	 IUbjmaxDK9q96mfPM/mm5mI33TKZsA/1zxYF7e8igmerAmwqKFj+IGnotpuMF9Z/mcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7894606A31D;
	Thu, 17 Dec 2026 07:05:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DCC61F01564;
	Thu, 17 Dec 2026 07:05:24 +0000 (UTC)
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
Subject: Re: [PATCH v2] PCI: dra7xx: Remove the IRQ domain with the root
 port
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: vigneshr@ti.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
 mani@kernel.org, robh@kernel.org, bhelgaas@google.com, 
 linux-pci@vger.kernel.org, s-vadapalli@ti.com, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261209141353.53963-1-liguangshuo@mail.sdu.edu.cn>
References: <20261209141353.53963-1-liguangshuo@mail.sdu.edu.cn>
Date: Thu, 17 Dec 2026 12:35:20 +0530
Message-Id: <179749112038.62896.14903761293600743102.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=940;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=GoWQO65eQmJ5KG0SNOvxDtC9/+B3bk2+XI27QHQB5pI=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrI4mzmNIL85ro6hNRvxw5tMMTMPt39QpQIJU+w
 nWlXaXejOiJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayOJswAKCRBVnxHm/pHO
 9X7oB/0fAkIofg2vJZEy0a1nJN1/C1XlpRRl5mwSoeAzHztVPDU+z0/2K/lYctTUhIOCSVJoMxY
 nRBYVWVVOUZHwKCbBmbohjxeD2fqPxRKtnmRdo0gC3OTMFmQpZlHr8FKH25YeMqkZDHTsz/SdHW
 hSGWm0/qW+MJYmAbVrA829vd3DJi4qrs+LRKaKNmaAGwKQtUawodAwBL78TpRjbbUh4V3iaQePU
 EUluwkOzj4ANgfdEIQXGyVTSKwwmzjzbD/8QdAFmnvPghSgWp6WKFCK4Nq6l5slrx53S4+Y7ciM
 vu/5uMLEOTH8m8s0/NZBVB9byAt9JotPAwZGOM7B1gNNVNpW
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-09 22:13 +0800, Guangshuo Li wrote:
> Failed probe and driver removal can leave the chained handler and
> INTx domain pointing to freed controller data. Install the handler
> after creating the domain in the host init callback. Remove the
> handler, mappings and domain in the matching deinit callback.
> 
> Tear down the controller on removal before powering off the PHYs.
> In endpoint mode, stop the link and notify the endpoint functions
> before deinitializing the controller.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 47ff3de911a7 ("PCI: dra7xx: Add TI DRA7xx PCIe driver")
> Fixes: 9a5595ab21a9 ("PCI: dwc: pci-dra7xx: Fix MSI IRQ handling")
> Fixes: 3b868d150efd ("PCI: dra7xx: Make it a kernel module")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Please see https://docs.kernel.org/PCI/controller/pci-controller-drivers.html#remove

- Mani


