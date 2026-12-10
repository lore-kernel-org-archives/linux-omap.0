Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919554;
	b=WS9LGrvzApcAMHXkJYzFRiDclFeh/vcYuxOtJUU7YohutpM2vs2g7Es3/xDDPb2thhFZ
	 49ed/gT6z/0Bm2q7nYng4qWpGWERaDqyCOjgnwPy56+NYeOn/dloq5JkqKtBG/RUlYXyo
	 DO0GjXxW6uRwpNwyj8d5P/trrIu2TBAP5tdPg9WrMz2OBzFfaHoqyGYv4m133fSvWQjW2
	 SuN1+pd8oVUUBEla6AS4Y/RkGyj2V9b4jB7RtVioof1pdZydoAMSUHXfvqly6s0pJIjyZ
	 P1FecEGJuI1Qcbn/F4jYV35To36sXkT5wSSTgbMT2mXAjB+5M0vSjiEZyLk+0iiAgxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919554;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=MRW/HyNaSWF3ZS7VsLBBD3si2IZgxoiC3deyL8e4jpk=;
	b=dWwy+pJkgp9ziD4nT/W1wI3FTAc0tPu6deWmY3Ypot/SHzaEY8mYeAvz09dJEuVEacpg
	 xScc8u1/GBWegxkLMF46NHyRfpl3Ze05AWkoeyh+/m+OsNSEoQjNI+IKkqWwtA0muXGIN
	 RKIyy5P5xzUKBvcNViZ9/mFm1ntpxims0h1Gp4Cehw/QyZnhXtFNVV3epnfxkzYLxbz3o
	 2UvdWinZLQGQmmjUeKK1MtGPu+M5treOJsYkQXwGwVmre6Zv+LKQmv2ygcKnyjylGoW++
	 FUWNKhWzFhsQXCiiAYQ5koe2/LlMPFt8Ud0a1aKs0iVky3SplAtY+uYzSqEqMiX+xJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmsAUbjp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856BF606A31D;
	Thu, 10 Dec 2026 16:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmsAUbjp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76D851F00A07;
	Thu, 10 Dec 2026 16:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919554;
	bh=MRW/HyNaSWF3ZS7VsLBBD3si2IZgxoiC3deyL8e4jpk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=UmsAUbjprm7mKy6ti7VYKMlo3IWZIKpYQC5Hp2y5/BTgHXE7lI81tzYEzx7J6wCVZ
	 2wO/B61wqsel+gaR/MLaNpZ4y9VWiXwvjoerBhZhYr+vLA+mGbVZgod3BKgNop2hiO
	 0luvb5Z+IgiL48j8n5AaKQnRLXpwhqen2rMR93o3++hL8qQMCeh/Lnm2ffHhrkcRo4
	 9SppbIWfDIr/oOIZ6+Z9YciqY42fx+T6e+fprtwPYmdLdJbFK2kt9oRoTM2pMeQ2Ij
	 GWbDyIbgXNRleb5QL0DSaKft9iYzg4CJvO2dTvgBQUTgPWCNZoiaEtm6M+ivjG36la
	 HaXaku0v0nGbA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: bhelgaas@google.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
 vigneshr@ti.com, Hans Zhang <18255117159@163.com>
Cc: a-garg7@ti.com, robh@kernel.org, s-vadapalli@ti.com, 
 linux-pci@vger.kernel.org, linux-omap@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Nianlei Jiang <nl@viewing.cc>
In-Reply-To: <20261210101806.1932694-1-18255117159@163.com>
References: <20261210101806.1932694-1-18255117159@163.com>
Subject: Re: [PATCH v2] PCI: j721e: Fix runtime PM reference imbalance in
 j721e_pcie_ctrl_init()
Message-Id: <179691955001.831401.12444081087234475232.b4-ty@b4>
Date: Thu, 10 Dec 2026 21:49:10 +0530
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


On Thu, 10 Dec 2026 18:18:06 +0800, Hans Zhang wrote:
> j721e_pcie_ctrl_init() uses pm_runtime_put_sync() to power the controller
> off before programming the strap settings, and pm_runtime_get_sync() to
> power it back on afterwards. If any of the strap programming steps fails,
> the function returns without re-acquiring the reference dropped by
> pm_runtime_put_sync(), leaving the runtime PM usage counter unbalanced and
> the controller powered off. The caller's error path then calls
> pm_runtime_put() again, underflowing the usage counter.
> 
> [...]

Applied, thanks!

[1/1] PCI: j721e: Fix runtime PM reference imbalance in j721e_pcie_ctrl_init()
      commit: 90888b35112ac19aa0e1cded4bbcc1f713fe4770

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


