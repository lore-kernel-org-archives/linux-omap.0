Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072905;
	b=TEZ/axEcCXsEj4UQYwWetjiBfCeaP5JsjLs0MQ1Qs6onMto6go9GaES1p0Bq845Ey/jL
	 8GAwIXiAnAQ0zk2SshEGjBQbDByt7nT6q6rr3Zu5LZnYmW10tbCJyT9ixiQoKEsjYUKq3
	 NtGKSAnFHPZ6FgxiYWJ4pqY1f4I3XxwUXXMdP8WYxEVmBfbgmLVI5OS3sYl4AnGXlYHkO
	 8rmFiC9bnc6f9j2MOjJ9+ulua3mkjPFH60BUGjsTBFFH7xLsrfWOtZgoUuro/E2oKKW6c
	 gaYVxXwOwuZCXIUX4/D3RcmWUeHMAn96LbWfLTSyK02RUqNFFlr7Frr1Yr5HW6/WYXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072905;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MaByMDG2oogxGufg6qT24za1ZlmeJbs1i8At/CrdIQI=;
	b=QGfR7ugYjjXjm+d/HTiIn+1WROfnlPDI4XDMv6suTm93oP+sRg3P4fKYmDkiOQLyJAk5
	 Gw9zyX6SrLKezqNP9p++k1/KQ+rsXgC0FJfa5U1anooKSZINVv4qKIyk/r4AkuafBpuaG
	 3WO0EB95lWZyuJsvRy+OSyuYb/rRokoPqs1youOs99jG6apEWK3wf/V+RC8dn/qP1n9HA
	 lautM7ns6IxXrc5SX19BXpRNIRZf4w2W4R1iqHMOfZQaWMa4S+UU4522PtI/EhjXMgPcx
	 K+jrvkBJLZSxG0KdaatgJ7qBo9/rRhCO4haYyawFv/9+AjB66r07+PPUH9qfP54aa5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLAQwTZy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F9F606A320
	for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 21:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLAQwTZy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD1011F0089C
	for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 21:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072904;
	bh=MaByMDG2oogxGufg6qT24za1ZlmeJbs1i8At/CrdIQI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NLAQwTZy91ZaTPBuXwD2fB6qLmoOapO7GJZ/mLD5c4fz4xi8kAgkxLxUJeEjQTbY9
	 607Chl4uFZH1DgmugiYvapJtkW2Uz972ItEy6HTUuSD7ah/Vvh6fY0OgZyE/MELC9t
	 LiCrOLKpTWSEQdT5gxpZszhM2XLGEHYsB5LyHuEw4+RMRpoLp5ObuW5pFs3eLFPGcW
	 dD3T1/oBiffi5nfmNgY+94wzf8KHijgJ8sDk9CRPm6514hWzFpj6U9xZOnAmm4a8X2
	 GXES8yvPt5BjRNiGyAsKFU370+684GsdzlifKkLzQwQ1tmyAulokDn6o+eNuJXANrY
	 Biv1+Ra0y13xQ==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c14f3dab09so5381435e87.0
        for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 13:08:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6tz64bFGvqmTtVdz7M7IToez09KStDxODQLGfG/xvO2ziFL+4vLyNL2w+8OT9ewgi7bgTqA3LO61T@vger.kernel.org
X-Gm-Message-State: APuU4Z/n9Nle6vE5GsHrKLfz26Or9Ekh8ECMP0wetEhoVERtmLLeVwU7
	ikFNdHK65k97DkQCy1rg2JzyjhTd2QPgRIEciLtiHTtIqeAbXQqyELgM9YYiyZYnwxu/3p4pgnY
	ujLwMGGmg724V8q+Ohe1ZQ3KyEQSqW9s=
X-Received: by 2002:a05:6512:a8d:b0:5c3:5f67:8971 with SMTP id
 2adb3069b0e04-5c35f678a2emr491492e87.44.1796072903518; Mon, 30 Nov 2026
 13:08:23 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127140602.2790001-1-lee@kernel.org>
In-Reply-To: <20261127140602.2790001-1-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:08:07 +0100
X-Gmail-Original-Message-ID: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
X-Gm-Features: Aa3M54qfiA08o3JNNf6kWjU4m8rK_5zmtgJTscydV7EifdHjeKeSMOG0b-4IiIA
Message-ID: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
Subject: Re: [PATCH v3 00/12] pinctrl: Fix memory leaks, OOB writes, and
 resource handling bugs
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, =?UTF-8?Q?Andreas_F=C3=A4rber?= <afaerber@suse.com>, 
	Andrew Gaylard <ag@ffroot.co.za>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, Avi Fishman <avifishman70@gmail.com>, 
	Benjamin Fair <benjaminfair@google.com>, Dan Carpenter <error27@gmail.com>, 
	Dvorkin Dmitry <dvorkin@tibbo.com>, Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	James Tai <james.tai@realtek.com>, jordan_hargrave@dell.com, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-realtek-soc@lists.infradead.org, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Nancy Yuen <yuenn@google.com>, 
	openbmc@lists.ozlabs.org, Patrick Venture <venture@google.com>, 
	Shan-Chun Hung <schung@nuvoton.com>, Tali Perry <tali.perry1@gmail.com>, 
	Tomer Maimon <tmaimon77@gmail.com>, tomer.maimon@nuvoton.com, 
	Tony Lindgren <tony@atomide.com>, Tzuyi Chang <tychang@realtek.com>, Wells Lu <wellslutw@gmail.com>, 
	Yang Yingliang <yangyingliang@huawei.com>, Yu-Chun Lin <eleanor.lin@realtek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

no point in holding these back because Greg has said
we must fix these and so we should, so I just applied all except one:

On Fri, Nov 27, 2026 at 3:06=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

>   pinctrl: single: Free pinconf settings array with
>     pinctrl_utils_free_map()

This one has a nontrivial merge conflict and needs rebasing
on my "devel" branch or linux-next
whatever you prefer.

Thanks for your efforts!!

Linus Walleij
