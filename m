Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072979;
	b=Qffqfgj3qCgqBjM9fbgy1psmjHjjIrUJ/zDyoJVMs7mfUbb6NBfr+6dc8zdhT5uH7at3
	 H468N4IAcNthBu1HpMZcvoyaEPCk3WdtujbXOIazQu22pwsvFWL+uvy2+ESrNT6f1akfo
	 jGVBPdocM/shpFDO9A/SfOt13vPRzYjAUbI0cJILkp1jWPAxcamYrJxXcZ5g3fI/oOlTP
	 KksGObNRIRHN5SF9SfyZ3cvKA/g+x27Ix8kYNQgfmN/pE40MBgF2EWUTQr4SbpiSis5r2
	 UF/yeI5UiVdChpWjpeTU4nI0fJojMXvZkO95rWrs7bMU63m/og/uqPrAzERdkczJIxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072979;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0XDo/y4IHKlvsfR2+bQ4x0fd21eO1wYvx60UxzLCdYM=;
	b=j5slF5TC1tUZUGx9bD2rWjUExApeEIZANBiX49tGojB206IwyoydohDBaAisF9IXXSw1
	 7W286k/rBN5JFUDetv+t2UkEs0KdJZYiwimeGASFwRmwEbbLXW6yFTkz7Et7/tNJUnTr1
	 5nchr9rC15sHnt2/DiGA9D4Tmr0nQ2hZC5aawpH/t1Wz5HXHjfnMZjPuQM6sQbfSVkgd6
	 /PRp6eioHAVy2BZ/2aX+XmkpRTQCMSosvPeQGvPi3v03Q+faq83uqSKTnCWXzdQy2wAes
	 ugwJm+6HFtN1B8kK64qyWYiauK+Ycn6u5+BcZW3i9JiivI8Kr6kqBrmef/0xpZ8QJAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaCU3MYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0960C606A31A
	for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 21:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaCU3MYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB1D51F0089B
	for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 21:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072978;
	bh=0XDo/y4IHKlvsfR2+bQ4x0fd21eO1wYvx60UxzLCdYM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WaCU3MYToyAY6S59jJE0uRwNVprN7Vwx9uFd5OYgPYdNYsmbKkKbXW214mbF5ngZi
	 /d/B0xdOjie5bem4b/fZNfr5E266rNtM2Xhi3iyt+2FjcDyoHx8tHAjr0mQWTBKw/M
	 6Xa3uy8WLbBayrZ5CXrgptH/Pg1aNAbxrRaYLlxHNXB2zbSSydyJb4A7GKBr1F75Oq
	 YbTv+276HdoHcCldX0/lVdl0jtEwf8t1p8mmUWIUCO0Y17VkiN0RfcI5pyVF/EsU+l
	 tsB9Kb2CQ4kuiDx/5mjWOYssQ7/JObyvP97t6RJZGFd7sdqBYvzYTqaG4b0FpjEU6t
	 0ApJpaMDPiFUw==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ab3b29a298so92009451fa.3
        for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 13:09:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHdVsom6HvGcbiMmh+wOFNscMqC3e75FD6ZGGFEe4xBeVoS6oiyzj3nkLSKZ2wWN/pTyL0J+7kQLCRK@vger.kernel.org
X-Gm-Message-State: APuU4Z8tMPWop2NmSorFd9DRNCdCnZ7mFNJbOOHTYQ0ghMxC+VNqh743
	cdm4EkpFDZsvnhBKX534sQwA4e97/7ZSjzE6vQzWf63f3WY+GPqp2Jhe6D1nCIu97ofceyVN7+O
	vGGYEhMiGnxDFwP7TLZtpxcf/+WD4wqI=
X-Received: by 2002:a05:6512:304a:b0:5be:4d35:c4c1 with SMTP id
 2adb3069b0e04-5c1bc844ba8mr10186884e87.12.1796072977680; Mon, 30 Nov 2026
 13:09:37 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126154529.1599568-1-alexander.sverdlin@siemens.com>
In-Reply-To: <20261126154529.1599568-1-alexander.sverdlin@siemens.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:09:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLnq9=9Ft0y0ZQzMdv5-pJ6vHtagz+TjKita5NBYKmGp-A@mail.gmail.com>
X-Gm-Features: Aa3M54rEkcmqaGCcA9mglWkG2Ftt_CoI1zqwJRXLdrksiROHyiZqbjn4P822dr4
Message-ID: <CAD++jLnq9=9Ft0y0ZQzMdv5-pJ6vHtagz+TjKita5NBYKmGp-A@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] pinctrl: single: follow-up fixes from review
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>
Cc: linux-gpio@vger.kernel.org, Tony Lindgren <tony@atomide.com>, 
	Haojian Zhuang <haojian.zhuang@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 4:45=E2=80=AFPM A. Sverdlin
<alexander.sverdlin@siemens.com> wrote:

> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>
> These are follow-ups to commit ad2093840ca3 ("pinctrl: single: don't leak
> group/function tables on consumer re-probe") in pinctrl/for-next, which
> this series is based on. All three issues were found in code review
> (partly while reviewing Lee's recent pinctrl-single series [1]). None of
> them was reproduced, so the series is compile-tested only (W=3D1, ARM).

Patches applied because they look good.

Yours,
Linus Walleij
