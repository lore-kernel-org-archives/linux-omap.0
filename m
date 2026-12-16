Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433867;
	b=ZSIIu292PeALSbZOho1FpJoZeVObvCAFt/8hzUiJ/tGAmoX08GvFMOBZ1SIFvrPEDsoV
	 Cl4C7JruI8X+cJL64CWyRvh8RZ3nGSQDiLXrfHoFaNjPoMLZXZAhU/h/cmvV4bJb117eL
	 ZcMSOfLb/8p8C0ChsN3eJk0wDagXztjmPd6db+7mCrwzf6t3eu2ajWcg3yYlYdA8dAibS
	 0QAz1z/oWbv0NDPgBuAwaisqslGo18eF4LHIsKEkNG4OZ9s+c2qMd5JIbT4zwDNFT9odY
	 n7NtokSuJs1G1iypzEhdRhulyfoXhkDAiRXveouiKJexpMmuozDYqNuyDkX5nS0mWFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433867;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=qmpexwlj8au19BGtokNxyRSxoTWEecSzr8UFvKtyDks=;
	b=o/eXArlFSWBQtHTDVC8F4yBb02OOBFg8OwQdsPwaMSU4FuwM/HwERZnhsxLKYH7Coipy
	 H+/CVqrisxbcExuDV9P/96ctklbHm+KwowlqI9KPGQ64fQQzn6i8w2Y9h/cD4Hhxv41/6
	 LMKe42qQ9XWb/KBrdFGIKt9XUQBrAx231JJbcpri1lpGfbTT4rkO1OBH1pNGM/a8VbzhW
	 1Z3nQaxpq2RoqehvZ4eJiKSFi5nC53WmXul5J73ExJLAfnPdworieln5ikUdlM0emq6jv
	 nFgv43/60r8jykusC3cTpfQXz77U+/RVt7qd08fbGKv9jLIO12LZNvjjO8QVxk+bU/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lS6C374v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE43606A321;
	Wed, 16 Dec 2026 15:11:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lS6C374v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1F021F01562;
	Wed, 16 Dec 2026 15:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433866;
	bh=qmpexwlj8au19BGtokNxyRSxoTWEecSzr8UFvKtyDks=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=lS6C374v3IyRySY2EDI/C7e7/43khPdtgJZxPX1HmLy6ATUZ4WUG5r5+NB94R5Tmx
	 M2MPtIr4ngT/Wc1XSMDEYUZ0voFu/WmCbA0NPjSI1R8mnC1u4MXiZgQkEb7cl56Yoe
	 Lorlxp9BF0d46KanuRQsP/ZpPz29ccGhkk8Q7anFpnpqalp6NwOxmU/p5Y4iO6nY/M
	 I7K62sHxM4y9jYBR1EYmZqD7PMX5a7krVA3qGZUoGrx+qzA8Wgf/0RPF5oxk9UYnGV
	 qRP70O5EkRqp4MuD2MPWHFXMgoA+921QzwowZLQv8TqIXdY5BVg2JskkuJ3gy2maYp
	 /rD84lNDN8DBA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, mfd@lists.linux.dev, shao.mingyin@zte.com.cn
Cc: tony@atomide.com, linux-omap@vger.kernel.org, 
 support.opensource@diasemi.com, patches@opensource.cirrus.com, 
 ckeepax@opensource.cirrus.com, alexander.sverdlin@siemens.com, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210190917080--DFrRQ4TMHC4y8RAiusa@zte.com.cn>
References: <20261210190917080--DFrRQ4TMHC4y8RAiusa@zte.com.cn>
Subject: Re: [PATCH v3 0/3] mfd: Fix an out-of-bounds IRQ map and
 error-path bugs
Message-Id: <179743386303.82518.2515858021618991772.b4-ty@b4>
Date: Wed, 16 Dec 2026 15:11:03 +0000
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
X-Mailer: b4 0.17-dev-80538

On Thu, 10 Dec 2026 19:09:17 +0800, shao.mingyin@zte.com.cn wrote:
> This is the third revision of three fixes from the [PATCH 0/5] mfd
> series posted on November 7.  The 2/5 twl6030 change was not commented
> on and is not resent; the 5/5 gateworks-gsc change was applied as v4.
> 
> Shao Mingyin (3):
>   mfd: tps65219: Fix the TPS65214 main IRQ bit mapping
>   mfd: arizona: Free only registered diagnostic IRQs
>   mfd: da9052: Balance the parent IRQ wake reference
> 
> [...]

Applied, thanks!

[1/3] mfd: tps65219: Fix the TPS65214 main IRQ bit mapping
      https://git.kernel.org/lee/mfd/c/85efe7f7ee3e
[2/3] mfd: arizona: Free only registered diagnostic IRQs
      https://git.kernel.org/lee/mfd/c/fd4fe8de6693
[3/3] mfd: da9052: Balance the parent IRQ wake reference
      https://git.kernel.org/lee/mfd/c/5a05cba5d4d4

--
Lee Jones [李琼斯]

