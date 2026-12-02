Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220845;
	b=ImWjD9xRR/ehB2KMxgM7lLnvhRp+mJgdjiN0f1fDCS1ePAeMpsKxEorUKxvtYDGXmbqo
	 3r7+x+YE3k5ZXvptjJ4x6HMzSTfUVIYCnEDTam1Uerjn0Ar+qBPMojKfRUFKiBN8yEqhY
	 LdPIzIHAdVTQiZMjlMRrbsLQAq+TowQeVSAjgcAIrRehor00SJE+FADW7xORJIXpuKVqM
	 F3uixuvpA5QP8LKVFcaAv/Ir3NBsQzhkMh3E2KWEpCjy7sXLvW9hh+OqPCa14fqjPqJBL
	 wv/jX9DHbsE0BNa6/rSBvCOdYfGFnq8gzQJKXMyGgUIJwROZ+R0eAYIvROZBjON69Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220845;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=LOmA2GRSHDndYmgluNcofRww5Iyvk1d9Xs0K4gK7h9E=;
	b=UhaA7mtgq77jEG4ylPbpFoV4j8c0p37sCt4Km44yYuh0xwlxdfy5sW2NnaCv5ie1CNW/
	 dh/VHVIRk2j63Xe11TwA0WfFRN+U2dQ4uwS2tqMZmrYqTwpolhCaO/E+ynY4cekRIdG3a
	 QvtNmiNs4cATASpmuFq+NqGF7HDe4WITaYZwxZMAXqjUeMACBE40N7jKqo+7uqNThlM+P
	 VfHonQ36Kwtg7Dw5BfhfTiZ4Il/w93FdG4aeaG9hb2LI/guDQfnrBmwebWqbcCSQAkFAS
	 fujscv64f4L+mneDgPkiU5xv6Rvp50tHuC/O89psdLHP0v+kP7/gQ5eAnkljLod60gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URvlpN0+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EFC606A32E;
	Wed,  2 Dec 2026 14:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URvlpN0+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07681F0089A;
	Wed,  2 Dec 2026 14:14:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796220845;
	bh=LOmA2GRSHDndYmgluNcofRww5Iyvk1d9Xs0K4gK7h9E=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=URvlpN0+6sopbIXGU8VwAYng4fuPUiizvYQTDgGSWKsNy3Haut6h8HzHIPqRxR76H
	 AFqHe7kKH6rsti+fa/qKc8tgA2DeCeGS3XCGFIi0ZKsgW03K3hy/seMbhwFFUDDb9G
	 FlHOZwrlCHw/Ymh8EixiPDwyCeDpUaBKxXLFYEJI/gRsyqi+iiBVEYPZQaaY1MKjFb
	 MDU7iQPJG9Gtb75JS4ZS1x4iFr8lgtJ5n8Sma+LEZnR70JeSaqwe0HXjZpQv7yRshM
	 cdb1Fa++vBeqkn6dYW8xf+Nqft6CNJiCzgkTd9J8PZALcgdmpUMByvECM2IlFfG0DK
	 pGnxgCP5Oo5ZA==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 linux-omap@vger.kernel.org, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261124135836.2275740-1-liguangshuo@mail.sdu.edu.cn>
References: <20261124135836.2275740-1-liguangshuo@mail.sdu.edu.cn>
Subject: Re: (subset) [PATCH v2] mfd: palmas: Fix potential IRQ action
 leaks on removal
Message-Id: <179622084103.65094.11926084451278397450.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:14:01 +0000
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

On Tue, 24 Nov 2026 21:58:36 +0800, Guangshuo Li wrote:
> The remove callback deletes the IRQ chip before managed OF children
> are removed. Their later free_irq() calls cannot find the disposed IRQ
> descriptors, potentially leaking interrupt actions.
> 
> Use managed registration for the IRQ chip and auxiliary I2C clients so
> the children are removed first. Manage the power-off handler cleanup
> as well and drop the remove callback and explicit error unwinding.
> 
> [...]

Applied, thanks!

[1/1] mfd: palmas: Fix potential IRQ action leaks on removal
      https://git.kernel.org/lee/mfd/c/3fbd092f9da4

--
Lee Jones [李琼斯]

