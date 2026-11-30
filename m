Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068754;
	b=rhw6ojZI/ipic2e+dtYkYfojOxhd+O31bxGjxHx5+SYZcPbOiwJ0mAqX15a2ofiWa0am
	 foBbpwlGwrwHgmkbHA+/1EWrUgwbLl58Hg0eEAQNnHXibxcnIbk1sWP3EVrEkqiaoM0QY
	 +3E4nZGztNQ3O6aOCjrtPxKR1v7AB0OioU3x4OoGiN2JUQqvwcmjXLIV0HGi2Wu1JHVVA
	 saCccUHr4EYpVUfYAX70211udjy2spHzijF9peO0eFv+bDiwSGePOQ87yTRNrMZ1Q0Jd8
	 agAbtxbB11Cz/lZIIQC2D89WQEUj7/PeDB5FnIaTpRvOsFiW55dvc3yPrVkdRq2yghQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068754;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t2Ql2PqMLV0ms2ReRobTZouwp2hnWTX/9ZkgrMseJaM=;
	b=1iJkeKRMpi+CzvJ3LCnxiqkOZRzu0a+10G72OWllbHMR1UgS+U4YbfKU/PEPfbCQB4e1
	 JJGs7QNnBKa8aMi5sMnMWlF9q/eY2eKF+Yr488qoLiyj1DMOGfYDvvSI7oxLh7l1Xm1kM
	 Yig4KWUCPfukiX0VYfGUFTaL5i1CiV6mTs3ZXUPccmqFcti/jcak85AZ+vYWZ+8HSNyO5
	 f+tcVXcRi60zVkL1mMbQ+g1a2emjGnvbi1WodujLu44hOqmedNdi4K/l8Z/6D6pqRF9se
	 fK/V4TIsu+OJlz3vN0mz0sJityBAuJu2LRwmCrnBcZT7AixlqQuCgW9IB6hgE6LPzgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIn7Xm6a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0394C606A320;
	Mon, 30 Nov 2026 19:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIn7Xm6a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BFE1F000C1;
	Mon, 30 Nov 2026 19:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068753;
	bh=t2Ql2PqMLV0ms2ReRobTZouwp2hnWTX/9ZkgrMseJaM=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=VIn7Xm6anJNxcjzt8pqbvmgA6jEPF+lLqkv2oBTE4OU6UvmWo3sXxi0h/ja6rIes3
	 d+994YramwtHtKR93pNOqMIq611bwKB7NxrVQvLaYjjryGL7iVhUGLYdT48KvPh20+
	 Rs43fRnPPUuFca7E8jyNbRmaANYZoVBRkoDsIE6I0mtpZcvIx26toIkqgHJrIhyAUY
	 4YJm5UciBfAUlCDKTSeJi3OiDB1WHNd4XSLd1LbQ9U5KaLpOSv580NO1jrdp8yXETM
	 FUoClQwVjmVeNzI32ISXf2M1wR+N2cW904HhN7fjs1ALg2KcpPkDhEWkzfavpHec0W
	 vz6R9C/XeeEzA==
Date: Mon, 30 Nov 2026 13:59:11 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, Simon Glass <sjg@chromium.org>,
	Ye Zhang <ye.zhang@rock-chips.com>
Subject: Re: [PATCH] PCI: j721e: Properly check the error of a syscon lookup
Message-ID: <20261130195911.GA249424@bhelgaas>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127101915.1348807-1-a.s.protopopov@gmail.com>

[+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]

On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> only when the property is missing (-ENODEV). On other errors it returns
> an error pointer. The j721e_pcie_ctrl_init() function checks only for
> NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> which uses it as a regmap. Propagate the error instead.

"Properly" in the subject is a noise word that takes up space without
adding much value.

IIUC this avoids issues like a kernel oops when using an error pointer
(-EINVAL, etc) as a regmap pointer.

There are only five callers of syscon_regmap_lookup_by_phandle_optional()
in the tree.  wpcm_fiu_probe() looks right, and you're fixing this one.

The other three are in drivers/pinctrl/pinctrl-rockchip.c, which looks
kind of suspicious, or at least too complicated to verify at a glance.
These were added by:

  63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl support")
  dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")

> Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> ---
> 
> (Accidentally bumped into this while working on BPF stuff.)
> 
>  drivers/pci/controller/cadence/pci-j721e.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
> index 822602836b12..fdae51e368e0 100644
> --- a/drivers/pci/controller/cadence/pci-j721e.c
> +++ b/drivers/pci/controller/cadence/pci-j721e.c
> @@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
>  						"ti,syscon-acspcie-proxy-ctrl");
>  	if (!syscon)
>  		return 0;
> +	if (IS_ERR(syscon))
> +		return PTR_ERR(syscon);
>  
>  	return j721e_enable_acspcie_refclk(pcie, syscon);
>  }
