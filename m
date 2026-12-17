Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520200;
	b=1695okQFL3ByByxwKVqiqMpYyDN73ZiytPUddBOUqHkufOd2k+6viVLnlFxOW2Ej0Ca3
	 KtEMFyuVB09KwGGuAo6fzjjMDIlnpMehf9K3PsJa0alhPndmSg2IPBPIFyYtOoD4RC7G2
	 +3olrgFFdA/1zQmn/Yhmio2Qi2X8vVpcVw4SBrHasPiswgLL+XHp1WUwcEtFe8SDHP8EZ
	 je23BAHpkA8WecwgkJfvkMBbR4GQCPCbHhFVm9QP3s8IYBaVBSmmUVNghDMzeGXPrXmeL
	 j7ubay/FFIx8LVEzr5sopbEvysHv0yWpYJYZa7AzKaCcNaev0NdgnNHAmZ9hDa20u2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520200;
	h=Received:DKIM-Signature:From:To:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=VvfQJMZDd7uLjQUzFC9cPiVOC1cIRzH5IUFSiHddDZ8=;
	b=eiIIoWvKWb0yv6rws9UVeyT1N5Lqb7LQMb7OHUkxz3ow6u/FRozVXNQ8gDYaWTHZLXSF
	 f8FqRKrrWFxHd0vLXR4qdoo2a4fuShPoDFMFJDpmZH8JLG9vDA/ErgUxmuCzOnl7c9Goj
	 fMjSKw43P7gvJx+qvM8zZDkkkGGBW3rfG6/zpUC+9bKmBe1XVXW7q9+pNSP/0+7KiNkgM
	 DlPPHLf9D1HPv8wf6KG1cZ8W1V4drcQrDgpf6ymlso0ENXuky3OxPf/rUk12DGeSEet+v
	 Xr+JAHCXPW96hyOL6vgM2p1OdoUAXHH75kn9j8+s8okGBcyIFSFeoE1Gn5OuaNWC8rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPOoiXRz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A6D606A31D;
	Thu, 17 Dec 2026 15:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPOoiXRz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDF081F000DB;
	Thu, 17 Dec 2026 15:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520199;
	bh=VvfQJMZDd7uLjQUzFC9cPiVOC1cIRzH5IUFSiHddDZ8=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=SPOoiXRzBj/y2oO0MW32iCqjHWMxlJYafXjW60a+iH2B+xC2+6s27azth/Y/fsExI
	 v2DSj377hVAwkf8aECwe94jQ0Byz2i+xxI9/oi2CzcrJsN89IZ3oZ7KsXhqXJfod4A
	 TmsvhqoFreLLuabLkbTwL3G7nZUxEaLhELqeI747rzqaVkE06aNyoBmcRZo/doYahn
	 1xiBELdAYSvf9PjukZb86jFVqSccgmO2Im5lTrr1saPiNOOpVIxv8mTjSRT8wFKuLt
	 vMo5SMKN+JfSKv/68eh5oGzd4ZqJ2oKJrUEf/GksFsw065nbRoXRZ25PSCNrHAEwh6
	 m1P3v4dAE7p4w==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Vignesh Raghavendra <vigneshr@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, 
 Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Anton Protopopov <a.s.protopopov@gmail.com>
In-Reply-To: <20261214093849.3877-1-a.s.protopopov@gmail.com>
References: <20261214093849.3877-1-a.s.protopopov@gmail.com>
Subject: Re: [PATCH v3] PCI: j721e: Check the error of the ACSPCIE syscon
 lookup
Message-Id: <179752019534.121076.10543546267206027686.b4-ty@b4>
Date: Thu, 17 Dec 2026 20:39:55 +0530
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Mon, 14 Dec 2026 09:38:46 +0000, Anton Protopopov wrote:
> The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> only when the property is missing (-ENODEV). On other errors it
> returns an error pointer. The j721e_pcie_ctrl_init() function checks
> only for NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> which uses it as a regmap. This leads to an oops.
> 
> The lookup may fail with a correct device tree too: it returns
> -EPROBE_DEFER when the hwspinlock of the syscon or the driver which
> registers its regmap is not probed yet. Propagate the error, so that
> the probe is retried.
> 
> [...]

Applied, thanks!

[1/1] PCI: j721e: Check the error of the ACSPCIE syscon lookup
      commit: 625c0ea03e95be8f61c5fe7a84cdc542b27f5308

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


