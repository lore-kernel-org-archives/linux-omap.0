Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256485;
	b=RiqpugIiB7fsUz7Zl9EIc8/V2rNWFJIL/BeN/VOyojRWjR+NsC0ThX2+SGaKxtUVpdla
	 XIfsgtjHIRnHe+a8xeZGcKbJQ2Vm6KDxNraHt0oR67z+7lbfMUGtZttgL2Qe4YZYQj5AS
	 XfwnvgEnW/vCl7x3mZTDsvJPh5pqfmA0TmltJXnNOYISkFzVJ+Ui8S+wSQmE0SLQ38FR8
	 RY8GYMgDCV/uowyG1VlaS7cuYqRB5g6omVkaDrrX1pjrRWcZkLUHshDvGecUBkZ3RafOs
	 jm0qE/9gavrTaXvwQScdJAiljv/KMfqLMbQV9RbFgpc1CKIDPakt/DTOqvG43/ChC+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=UJN83YR2ErvZSLVsgt9+gTbEFxDl6qAurhH17MuRJ/U=;
	b=04/PKdwF0ofrvkLJ561UwF90QFfFlu2aqzXRpFnsYNXiVa5oylNJ4f2scqa1txbg72xb
	 JZsX4wfh5FhT9tzCVWlPzTQSVJy5Bm57yUQ6Ov58WhGtCkmrYpFoRYjXWraMBHXdvEeW7
	 tmSt7r/ROwc10zkk98QWuHWoV/1HQLrLpmHPs22MUt3ru8wD/2QrdvJmQzi6ivzdiq/CR
	 TUlmeFll/US/e++JPfdg9/GZMHrP0QGRnaTJE+WGcfRSSQr4FdUvHt39QLYqGH5xstVUn
	 ejnpfGLT4fFvNDrHQ7IhGAS83vv9h32I+qdWcyqhypMFqQ1LJYRUZ2AqkQ92mwQ1dxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dpi8xDwq;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD168606A330
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 00:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD168606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dpi8xDwq
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b0e0e65adbso6110771a91.3
        for <linux-omap@vger.kernel.org>; Wed, 02 Dec 2026 16:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796256484; x=1796861284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJN83YR2ErvZSLVsgt9+gTbEFxDl6qAurhH17MuRJ/U=;
        b=dpi8xDwqQFGung0jqzRf/74K+i3L4/HJRbQs/X/d1B5QwAWk0z+xYryX1mngMD0jZ0
         EVjMdM3XFYow/S35UTgfU9T092JdKPqcG88zPf+RjWacFc8nkfZZPg0W1Rdp+WlSTq3n
         8h5EJbeBNx+lkhzs3e+gn/875zrR2uCKoYC7IUEn4Gb8piID+WeXz4NLFmdYgp9zehdJ
         fG7fs9H/JpAXxa91DESSyrlxZXVSwHVzRrkqs5Npyb36F0iqORrKo4c67sy54jLV89L9
         7NqTBuydlQDiE0VnrB7OVJpEH39yOi1jR0T/3zWUIQ+tAMVnCKWfwnK6uNuVrZ7Mr5O2
         95xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256484; x=1796861284;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJN83YR2ErvZSLVsgt9+gTbEFxDl6qAurhH17MuRJ/U=;
        b=nggpOJE5RS50rFBo4MlkhROWqY9xKU5Y/O1Y+A6io4yW7lDHHpdRsRHd8T2jmTxHA6
         6ExdpKGzoVad2+YbSc6gH6Mroyb+GyjeoorTGI9BdEzzuvIJMgok8VRxxyqescTpUiaI
         m3JWx/AYqLVlGuMJeJwy4BCyOxQEvOT3Brz3LE09nnIz+JqXm2MlZovQpRxgwf9OvOwg
         JJA/HRy4ouHtr54trCu64eDYeLmZlLWfpfmhdc3FROefE6buDjoyu2oFUG2XHsPH2rGU
         n8984MOV22Q+CCGD8rQzGRqgaWHTtjLW+lj5UtAIQnjqZ7K+xr5d/A6NeQPNrw0tbufY
         Tmzg==
X-Forwarded-Encrypted: i=1; AL+hErHGj73IDUbNyM+V41DjQirChh55cN7ZS52eN4k5oWRtkP2Oyva9vgkqatqXVJpAjZwtdBOJWW2v1bBK@vger.kernel.org
X-Gm-Message-State: APuU4Z85SpezA47qYLhmYYFy2B7sTiBJ0WPi/RvUrchQASo+jbWhp5nY
	RsFm79jV4xmtGSOzItI/IWj2dLG2+EpBsL7B+rC6yElo/gh8WY8KDPyfe736VXYLqBKaTC5Zjpf
	PS5j7
X-Gm-Gg: AZFdTZfby4IFhjEFD60gUNDhW06+ABdQE8KnGW8GNw/x+F3lSyBpQhxZ4AOgaNyWKSK
	2wAo2FvfPuf8ddm9Hk/k1P0ZTrU/JQGlatk9ssiCb2HgVbkuibLxJDd1Sb2E1kI/XMa13nF+nul
	f8VB58RCrBM8srm8BypK72djBwroHd256aIa1VA01dKpJ0jnQ1dgE7tZvMgiqDJeqHpQK9DfzHC
	XHh6m+jhTjm61yuYDvfaD1sglYo85UzGkj9M29LykAsZhoy1GF/fFZZrqCtxphW8t/fPCyFzaeZ
	1yZd5EvLxMCl6ok1z3hv0Lt6fqtZbzRfuC3XU9sdVa2pdUjbuwgkHpbF8apQo08NprtxxRwdQ2U
	7RFEJzmuVuHet8bxxdXL524G7vDpbHo6rT9DgJr2r8zDiOibTH8z8MXjlwO7POkE8ph/TyUTQ0M
	YQQxmoDvoq73ZGIFvhT0PvJVbaP+dWvND4eGaVjPKcpc9ODrmrwL/4dGQxKe44OPozezKe5Q7Xl
	wJzHSbCSvumu3PwskONU3YHqpQn9juFyQqbN6/O0bNayMmTv0aI9mN62PJkmBs1rIYGoPM2uvVu
	J/oPrwZZRnuR/COmIbgEFgiRJQ==
X-Received: by 2002:a17:90b:3f0f:b0:3b4:1b37:ac89 with SMTP id 98e67ed59e1d1-3b41c8ff71dmr60337486a91.34.1796256483985;
        Wed, 02 Dec 2026 16:08:03 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c784e74esm1406921a91.6.2026.12.02.16.08.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:08:03 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andreas Kemnade <andreas@kemnade.info>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Yuho Choi <oss.patchbox@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, Pavel Machek <pavel@ucw.cz>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261124151012.333306-2-oss.patchbox@gmail.com>
References: <20261124151012.333306-2-oss.patchbox@gmail.com>
Subject: Re: [PATCH] ARM: OMAP2+: Fix CPCAP node reference leaks
Message-Id: <179625648309.815688.504241279146903775.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:08:03 -0800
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Tue, 24 Nov 2026 15:10:06 +0000, Yuho Choi wrote:
> omap4_cpcap_init(), cpcap_late_init() and omap4_twl_init() call
> of_find_compatible_node() to check whether the device tree has a
> "motorola,cpcap" node. of_find_compatible_node() returns the node with
> its reference count raised, but the callers only test the returned
> pointer and never drop that reference.
> 
> Put the node right after the check.
> 
> [...]

Applied, thanks!

[1/1] ARM: OMAP2+: Fix CPCAP node reference leaks
      commit: 2e258945598d64477824ab81f510fb7e856da5fd

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

