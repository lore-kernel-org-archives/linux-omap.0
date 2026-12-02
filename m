Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220489;
	b=rGgWEUS48pnhqJSJvuQYUwKX+LvghmcQlmvMzA5h+UYqZUYso4f6lMlbBuZ69wx7TgjV
	 L5cbf3xhE7r9ee54O4je/hO3fhYenHsbS7bxxHankldrXh36ti9eplzaCQwoGZV5nhipE
	 wtJr7J2mN6TD2hcpq8IO6/iaprcNFIEAP2ucrp8J7oceOfWboGDMs0EbLoinpimaPJtYA
	 LlRjrjrM7dhR9vznUEUNUqxEuYFDaT0q5SMLhk7BsaNivCPgTEYBMbiWfENvx49KQtAmz
	 viq6GIZETwF3hOkLvra+nv+mufL/RjJ6t2mSeEuji7izODW9MlPVvIm/oQo9kkwfAMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220489;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WiSrMmQ5ZCgLH9IjY4PRVRQE/uLuRySZoCVRK+1WUGc=;
	b=bgmZlZvE51CwyN5/y+gVJzoHAm1/eY1jLWIhqsXM748Z1PZkHylEhOquDFW2Ez1o28PC
	 4/DYAtQftVOo2C1dmCPRimLZfNkDsyaEIjPz3v6EQ1kxxIwcolXYVpM1pmTB10lCT78Dd
	 RO/uRT/Un2AOT3fMe6PWDwSYT6PD16ens+ip5/9+dwgSo4f1LdVPQ4qnQRfyPujG20tCN
	 p9oV65nFbM6nbhHwwS/2g216kf9SU+oaI+jvWl3ASf8+esfwsX+G6hKtWYzjTssSu+ZIS
	 fQWbvPmB5HjLKu/enATyOlE99sdNDuRdTFWAzuqs9AmFkwxbHBfOIMnLMqUoYLYRH9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4JSTLuC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 36FB6606A31A;
	Wed,  2 Dec 2026 14:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4JSTLuC
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id BD1331F00899;
	Wed,  2 Dec 2026 14:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796220488;
	bh=WiSrMmQ5ZCgLH9IjY4PRVRQE/uLuRySZoCVRK+1WUGc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e4JSTLuCHXUxHisj3iUA/B2Z/vWG1M1injP6nKL/nZSU+DSH1EM+gBMrelLCofETg
	 zr04SdsVjotI/c2LveQE8NY0IOCcHLoT5EGDDg4VEeWtwajbNt6O3a6tEuub0/EGpg
	 5ZP0XYJDfI1kyEUBudNfvbRjibEhTw/u3OwKm7rW4nNdjRZwY7R+qm6pMqyNATBavn
	 pYmH2+oR7Hu+yYBl1jjkqbPcclNnFjOrtDfXT7gkkrc9BVYAT95BVvFcEha8evzh+f
	 JrP/MdaKHD7eko3EIFpskefc8lGDvo1GgJVb1kLeYMZR4aqNurYD7lfvKhoQ1byHvo
	 /lDTS8x4mhwxg==
Date: Wed, 2 Dec 2026 15:08:04 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Tony Lindgren <tony@atomide.com>, 
	Haojian Zhuang <haojian.zhuang@linaro.org>, Linus Walleij <linusw@kernel.org>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, linux-arm-kernel@lists.infradead.org, linux-omap@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 03/12] pinctrl: single: Protect group and function
 updates with pctldev->mutex
Message-ID: <5hmhxk64ppnshlfwespdt5mrzuylthicuyhoniq6rigoa7bmx5@o5zbryavzzcf>
References: <cover.1796203691.git.lee@kernel.org>
 <e3661508bf5b5be195e5114af378ea4b7c3d0d4e.1796203691.git.lee@kernel.org>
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
In-Reply-To: <e3661508bf5b5be195e5114af378ea4b7c3d0d4e.1796203691.git.lee@kernel.org>

On Wed, Dec 02, 2026 at 09:29:57AM +0000, Lee Jones wrote:
> pcs_parse_one_pinctrl_entry() and pcs_parse_bits_in_pinctrl_entry()
> mutate pcs->pctl->pin_function_tree and pcs->pctl->pin_group_tree via
> pcs_add_function(), pinctrl_generic_add_group(), and their removal
> helpers while holding only the driver-private pcs->mutex.  However, the
> pinctrl core debugfs readers and teardown paths traverse and modify
> those radix trees under pctldev->mutex, leaving concurrent readers and
> writers racing without a shared lock.
> 
> Acquire pcs->pctl->mutex instead of pcs->mutex in both parsing
> functions so all generic group and function tree operations are
> serialised against the pinctrl core.
> 
> Fixes: a4ab10860723 ("pinctrl: single: Fix group and function selector use")
> Closes: https://sashiko.dev/#/bug/linux-e32b7426-4575-4354-a2fe-409cde3480ce
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
