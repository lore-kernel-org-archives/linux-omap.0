Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819941;
	b=Pcvo4QA2jALurnVcExyw4VDWnEgJ7HNnkwuoCwIHu7sCx92O22sAUJzjINVu1TtRmSUE
	 Pyl91DFjnQhDInR8F2JGC9Bq/IYtd323m2Sx0H5g9CbNyTJmTe9HZRHuK4iZ1xLSr9yjb
	 ZuZlWbnl9fRJsjfF69sqc0xFKdZHZUO2DuaTH1Q7QMBRg3fdbrSBKD6LhLsf4jtXeL2pT
	 wL4t3KtZMDy6Rtne2gNAqY1f4pZvStPd2Bw3z+sQH51075b2CByNVaFFYNB4lREJvc+NU
	 xUPdCKJ0wyq4q7+nwRjJrj1FqEqhjrWOkm8kyX63Xvy5YGkrQ9B/+/jWN+13M0iUKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819941;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=wATbyDQrcO8RzKtffnQXQBHWIMiLghyv8BTcMUngp1w=;
	b=akl5yHSA9/o/Ku6tZ/FFL4SAvRGPAbsDnzpaS66R4iccaxze7YZcCTrf22nm9xurCDzb
	 1/8lK/7HR7mwl1mUuIRoyoW+DSkJ+7daQ9yoNUbwiqpyY7SlM9u8DqTiH+W0ffR9d9qOz
	 f56rA45jIBJ5AHy0LWph8/TLFFYpeB2xtS2BUtElrQM4HrYKyXwemTJMLsaJWjKzWXovk
	 7NdnkvHX3bcXa230wezHDHaFnysl7X/5iJz5OYqUQI3L2kxsKtqrw2Fg1ja/70UJ9O2uY
	 1nEfM7pWUXwEUvPmrB25mTcmWcCpasI1YSRcUfT/1tAjUMC/jAkl6qs70VZ7mMp9Xyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8IxqkUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389EF606A32D;
	Wed,  9 Dec 2026 12:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8IxqkUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CDCD1F0092B;
	Wed,  9 Dec 2026 12:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819940;
	bh=wATbyDQrcO8RzKtffnQXQBHWIMiLghyv8BTcMUngp1w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=n8IxqkUFgI9thr7Z6K7NgXT0wac+fg5sX1mFV3s7K7zD4A4tzxWKLN50i3OArAHDM
	 55h7og8TRC5xpNxUbOHo2vkXc+uKuDDFUGinxm2k5bp4N9MTy0faBT9P/QoSn8dndl
	 CJ7F94v30dNDGSAIsNVoDz0YIMciJXMfp7mSsL6rUiR7gFecNzzwY3vUxaf2g5p1xi
	 VoaAFkor1ZtTOOJ6Zgytr9x2/0Oe6aL1fcjpwg3YFA0+thErcZPWkOeIyt+XtL0wcj
	 fM1CILCXkxie548mPKjNk0+J3bAMjx0yO5iiaGjQipAL6JR7AJXNa2DmW+UHlnVguz
	 J1dwo0lhriP8g==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bjorn Helgaas <bhelgaas@google.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>, linux-omap@vger.kernel.org, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261110070944.996-1-zhaofeng2@cmss.chinamobile.com>
References: <20261110070944.996-1-zhaofeng2@cmss.chinamobile.com>
Subject: Re: [PATCH 0/2] PCI: j721e: fix OF node reference leaks
Message-Id: <179681993796.612011.3175403820565739935.b4-ty@b4>
Date: Wed, 09 Dec 2026 18:08:57 +0530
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


On Tue, 10 Nov 2026 15:09:41 +0800, zhaofeng2 wrote:
> j721e_pcie_ctrl_init() and j721e_enable_acspcie_refclk() resolve
> syscon phandles with of_parse_phandle_with_fixed_args(), which takes
> a reference on the resolved device node.  Neither of them drops it,
> so the referenced device node is leaked at probe; and since
> j721e_pcie_resume_noirq() re-invokes j721e_pcie_ctrl_init() on every
> resume, the leaks repeat on each suspend/resume cycle.
> 
> [...]

Applied, thanks!

[1/2] PCI: j721e: Fix OF node reference leak in j721e_pcie_ctrl_init()
      commit: 52aea5b45089feb62135665fb6c09e5db45013ac
[2/2] PCI: j721e: Fix OF node reference leak in j721e_enable_acspcie_refclk()
      commit: 52aea5b45089feb62135665fb6c09e5db45013ac

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


