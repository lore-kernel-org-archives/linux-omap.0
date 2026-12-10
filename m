Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938174;
	b=ihLY7mm+C0Qd4qvK+RNGY0qi7uyCz6oWOINkmFwDJvPdtGrGi8eEcAmErO2NkttB13z3
	 LGJo8VvUtmb2xFz5lfo0R6eh9IdNoBTCgo+WBJKz1bRPGuE0oDqGpHswsVPiKDv42QKBo
	 PeLSSXzGbPoKPKwIlDXtHPhX/Fg8Iwg1qwD2Nxi2fMImGpOHINZqpg4VlYNiqmWNouo2p
	 j3IX1r6DNrneqJjO9seJXiL9gO+Ub2s48BWXWAHtwed5GTD8j+jB5Bs4mPW4okLcjjaxv
	 D/t/t4eNRONw5DytH/oiVD9OfKivC+dk2EJ8JJDa5ef3zVBtJN6LE5PBvjui3nPHJ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938174;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ntBuL0UZN1YJr6hWOsL/hTlZA73v2mbM7oRxVFaXeuE=;
	b=uLejetCemBfjs2Vazzfudx8/Zo5n/P0VsBB2b60gStEW/Mvkjwffu/nCfeIdTs4Centf
	 OcJeOna51KsBlshQtCOiJSH7zx2Tnk2d+TVaF7KMdqg5RJNQkTOj3wEg2C++EIwOqBOND
	 5kJndsW8ooYC3SCKunytopTO7n2J+SmUj0nmyfP7iRPGkBTEsJewTlgf91/WXEqM6N2Pv
	 E7WYeidAuhk1y0GD6evRRvTVCWYEog/2G069IFaAiNeiAWxNAjK/Sb6185bBlz8tkbdkR
	 oPusty3askVdrut6me/wSfpBU+ZM+BRMjISeWjLr23oZIqwt3DidqME+LdLf+pHQ9zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6s21QUr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB4D606A31A
	for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 21:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6s21QUr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31421F00A17
	for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 21:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938173;
	bh=ntBuL0UZN1YJr6hWOsL/hTlZA73v2mbM7oRxVFaXeuE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Z6s21QUrx0vECYWl5kX/kgH2fQvV82Hi7qT6r8J+VUWZWmmZ/dGNdT8drVIMZj3uY
	 n372Ye0WYuUi/kZZW4PZdBXdDSF1O7IWwm2VKV1gUoMEtXAEOcCfvWOfkNCM3NskGH
	 qWJg85geU40TVJIlWxtXK2g1Vxhi0WaYEV8ZHfXUyC4ioilQXKBYoGDQ8FcZsl2Ti9
	 ZcjG4JAB61TybnaD26WM5q8pnC7LieFaXDk+OyztycN6/MCnJ1uPINkwMCbRAJnSrL
	 ZoDGk54FK0M68yh/hRlGJIGP9KxaS6OMKn2jwW1D4nkfB9/TnhDFTmKcL6hEdkkg2C
	 GQ0TDy7U8Jvsw==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c37939f91fso148473e87.0
        for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 13:29:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYkwcAcqjbX1IFquQxep5ImlfRvb/5/9CM3m37N1llODZ5k5x/e5ZzrSaG4oIpf6DOo5utqo9JKM7L@vger.kernel.org
X-Gm-Message-State: AB4q+uFVmNvyxyOT11u3zwWbaRrt6MnH1Wks6HG4FCDkDZs//9sNhvZf
	2W6MZ8E6HIZENsSClWPGCOspqb0Q61kHoCSDwR5+/c6dRr4OJLZIpI/y3VUe7G8e7Poc4GPpJno
	qn0eTtea3FhK0Kx5ovRzoAkxrHi+fcYg=
X-Received: by 2002:a05:6512:b93:b0:5c3:35f8:f7a3 with SMTP id
 2adb3069b0e04-5c506b3d4fcmr2049e87.3.1796938172645; Thu, 10 Dec 2026 13:29:32
 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206214944.225180-1-enelsonmoore@gmail.com>
In-Reply-To: <20261206214944.225180-1-enelsonmoore@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:29:20 +0100
X-Gmail-Original-Message-ID: <CAD++jL=5ORycZ967cc2x8Ji4cav-31qJ5y0kq=ezA-7Gv9Eptw@mail.gmail.com>
X-Gm-Features: Aa3M54olhHvwhILxDGiGLHBJwvqdlvSCytFfx80h1X74WXogOd-pfIRHH2zo5X8
Message-ID: <CAD++jL=5ORycZ967cc2x8Ji4cav-31qJ5y0kq=ezA-7Gv9Eptw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: replace remaining GPLv2 license headers with SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Kees Cook <kees+treewide@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-arm-kernel@axis.com, 
	linux-omap@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Gregory Clement <gregory.clement@bootlin.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Jesper Nilsson <jesper.nilsson@axis.com>, 
	Lars Persson <lars.persson@axis.com>, Vladimir Zapolskiy <vz@mleia.com>, Tony Lindgren <tony@atomide.com>, 
	Haojian Zhuang <haojian.zhuang@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 10:49=E2=80=AFPM Ethan Nelson-Moore
<enelsonmoore@gmail.com> wrote:

> A few remaining pinctrl drivers contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
>
> These changes were largely scripted.
>
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Patch applied, thanks Ethan!

Yours,
Linus Walleij
