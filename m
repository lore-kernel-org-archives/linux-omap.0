Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123018;
	b=Eo8Yd74V8Z3pWSBR39ZIIAflsggwCF0T4Eefz4Uc9vqtQh//jWtHeoMrFQ9cbtolslVx
	 wzh1b56L9zs1LAM6FlJbRThVwGihMcrZT+Wcy/3fZ7YobVFENsNUGjaeQ23gYOclgA2Wn
	 35HcXjOgUnHSH3JEmrm0ybWUzDoGGbrVOxgy+4ykutruruvM+V/S5V+cZf6VMfT7bncbb
	 4ZvBsBS6M+0+cw7yh1AnynYPQeHONMKNAWsvrj82LPYsSBdb6tkF0FvWAuX1jJ/tD7eOk
	 9H/S46ENRbi/akczmVu0BkcauYz3tAMG6AIC1eTv07FHJDiSDnJDn/Lo7q0ivxIZxZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123018;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=iITTCpCmZQ4KXSSm44QulAaAd5qcIpjs1amakTEbMIc=;
	b=keiJ2fEWPL5eaQ4ljQS2c3Au0vN0AwQUKiQsbqoYTwLrmd5gQ8EMNE0ECRpkkKiF1fLY
	 Mvic8XGzEL93eYetlMXLnioP8oKJUqKz1BQ9UWR9W3kaSmjFtWiLl6/CC3bdYGi7yOkzZ
	 liIkIyn/4XVOaCLUiTobIfBT//Z/JYtzzkCAqQ7CQ7doCL5SPbt1ENZCUwWpxrTbY9uEx
	 i9fB+3VkdkKtBIDff4CLE14GWGwD08586e1/BRKYaYSeqgTjOvvQjHeeWlRl83DZLPjjB
	 HVJnJURlEQxZZT4R/cnVpWrDPqNAJDA+yTAtmC44QV8uLV7pt/0H3dPJQlg5NdzabRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VX8RtEe/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A83D606A31A;
	Tue,  1 Dec 2026 11:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VX8RtEe/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B42A81F000C1;
	Tue,  1 Dec 2026 11:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123017;
	bh=iITTCpCmZQ4KXSSm44QulAaAd5qcIpjs1amakTEbMIc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VX8RtEe/8Hro/wjyORqWgfwcIUdOPqQhpfREnSP75Kzh/uqvc31C5tdWOkvF9IdxQ
	 wLLjb2nITRRE/ZsvcBaW2TO+BG9+hRMgcYhGj4xvQqXo/gXves0EYxEG/gocNiAeIm
	 DAVwZ2RCOROSkTjf9GN/WWRZH705QLxM9J8qGJKQIOy1aArfaAXzw8UJfddpq+YTxA
	 aMkT94H3Kc8DJB3AveKZKmtKXRRWn8HTo3PXUJSVAzvRpsi1OW1RZ01RnbQmJPYUKs
	 WEUSNoqAhObwDiH5E3Qi6RyOQ/We6X8ODY7UdZ+6Vkbgl6ruO/kE6CYGwGBSFo1tj2
	 KljeR84qdMQow==
Date: Tue, 1 Dec 2026 11:03:29 +0000
From: Lee Jones <lee@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	Andreas =?iso-8859-1?Q?F=E4rber?= <afaerber@suse.com>,
	Andrew Gaylard <ag@ffroot.co.za>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Dan Carpenter <error27@gmail.com>,
	Dvorkin Dmitry <dvorkin@tibbo.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	James Tai <james.tai@realtek.com>, jordan_hargrave@dell.com,
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
	linux-omap@vger.kernel.org, linux-realtek-soc@lists.infradead.org,
	Maulik Shah <maulik.shah@oss.qualcomm.com>,
	Nancy Yuen <yuenn@google.com>, openbmc@lists.ozlabs.org,
	Patrick Venture <venture@google.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>, tomer.maimon@nuvoton.com,
	Tony Lindgren <tony@atomide.com>, Tzuyi Chang <tychang@realtek.com>,
	Wells Lu <wellslutw@gmail.com>,
	Yang Yingliang <yangyingliang@huawei.com>,
	Yu-Chun Lin <eleanor.lin@realtek.com>
Subject: Re: [PATCH v3 00/12] pinctrl: Fix memory leaks, OOB writes, and
 resource handling bugs
Message-ID: <20261201110329.GJ90630@joneslee-mac.roam.internal>
References: <20261127140602.2790001-1-lee@kernel.org>
 <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>

On Mon, 30 Nov 2026, Linus Walleij wrote:

> Hi Lee,
> 
> no point in holding these back because Greg has said
> we must fix these and so we should, so I just applied all except one:
> 
> On Fri, Nov 27, 2026 at 3:06 PM Lee Jones <lee@kernel.org> wrote:
> 
> >   pinctrl: single: Free pinconf settings array with
> >     pinctrl_utils_free_map()
> 
> This one has a nontrivial merge conflict and needs rebasing
> on my "devel" branch or linux-next
> whatever you prefer.

Wilco.  Thank you.

-- 
Lee Jones
