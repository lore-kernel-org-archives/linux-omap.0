Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267616;
	b=NauUtSC6n3DcLmxibXJWWRBv1tP4Ym0HQ9l1imJ+60F6wB0fTTRAnWAkQZ+xMu4+Bvwo
	 85Q9FBafw10ajSGBbci4PLkddV2BLBNwKkBwZVLNnceWrGFBopBaDu68PvTqVmaTcIvGx
	 mRHlzEfsA4+7qCtjx9IlJXwG0As0AlRPAZmUJSlnOkOPJ1HR3E7NVeviWDZngtL9i9lMB
	 mhbM7w5MiLTX3za2zEblQw7aHBRmdm2rSFd/XJ4QBuXZjqw3ab4vanN271F7dUFOQFYDJ
	 1jcOlyVcQk5yOJAshoE6VaOz7HOfyFrIY6Dll7UzDQJpgEKNktySfXD79xls1GbQ6Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267616;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=/kOiJyRtNn1XPJClebh+G2r+9TH4YPkWADLKkx9nI9I=;
	b=2vfu52RTqej3zRpDnUshnQerrXPYgKzVht5Z8fIBRco23+s6TlktjjPrvGIvLX4b69A9
	 erbjnoJ7T4ugXgkbEerhs0eLWPvXTgnU1Lsr+YI4itdJ3OnzqlwgVLHyz//ndtftAT7nr
	 SC615IzLtNuB6824vOiQOzxGN1tbqiQBBrKCJ7X0NDI0vQ8R6rh9r19bWy1niSRgp95hH
	 sMJqJ/ckJ++nS3QYKXVU3MZse6hThDFCnx1S3owVKFfxMME7gK6ks2X0Oii5AE5tDuZ5y
	 wwu8yoRB9nD0tJ2wU7PbDAbBvtwZ6DA7hNrYMTMAazuyGQxvAnzJ0rFHFZ5DvsZSL1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="AYRZH/la";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4743606A322;
	Thu,  3 Dec 2026 03:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4743606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AYRZH/la
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=/kOiJyRtNn1XPJClebh+G2r+9TH4YPkWADLKkx9nI9I=;
	b=AYRZH/la/ZTaZ+axXulbeTfuGZxqLkGpfILL5+U9fZWPdB7mewus88smvSyFrP
	HH8s9e6cWrdo+mF5LUZV9ndbfNg4fgAgg7GFY0AzLSO9QQVLxkdZLLxqnxHn3K98
	YAU7HF+G9qhqcc7InFFmb2ax+7XiS2vjaqPFdD/8KJgVg=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3Pyg93hBr6VXpLg--.15174S2;
	Thu, 03 Dec 2026 11:13:02 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Pengpeng Hou <hppiscas@163.com>,
	b-liu@ti.com,
	linux-usb@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	s.nawrocki@samsung.com,
	kishon@kernel.org,
	balbi@ti.com,
	tony@atomide.com
Subject: Re: [PATCH v2 3/3] usb: musb: omap2430: report system-resume PHY setup failures
Date: Thu,  3 Dec 2026 11:12:59 +0800
Message-ID: <20261203031259.47106-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <2026112013-rubbing-busily-8bfc@gregkh>
References: <20260922004414.4192-1-hppiscas@163.com> <20260922004414.4192-4-hppiscas@163.com> <2026112013-rubbing-busily-8bfc@gregkh>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:_____wD3Pyg93hBr6VXpLg--.15174S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUnhL0UUUUU
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7R6lbmsQ3j44mgAA3B

Hi Greg,

> Why is this comment needed?

The comment isn't needed. It was meant to explain why the flag is
cleared even when powering the PHY on fails: runtime resume skips PHY
setup while phy_suspended is set. That belongs in the commit message,
not in a comment restating the assignment. I'd drop the comment and
keep the flag update on both paths.

Thanks,
Pengpeng

