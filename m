Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165372;
	b=Sj4VXeIsvWG2yRQJa05Sxe4eDy7mSRqC2XSHkAVGbWKyOHCTV7fHJxAiSoMbuW5hfYoA
	 2EzaEBNwM5UdNSaQfc7I1fY6p9ADXfoGIWxxCp95j3ZP8K5Zni/WFKyVZjW1DFF7T/CAA
	 mL6WVhM4f1BcCE36h3i3TNh3My3tJuQxDJ5Tc4a3HR/Vy6/HhWNE+YqsJzjMUFwZQFHdR
	 sPrEdUpJV94ZpQ7m/vi6FjLpnRScNIJ6iufDBHvktBSFW9qGwPWjdQyJLRp1GNumqq+sl
	 j5LPcw/yDGj3WuPTh7XjIzwDztq4hYey5n60jX50Bt+11qng6Q/z3KurHA7NUoZ2ugQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165372;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Uh+7hVg0bUaZfZmKgbTIYozIuPnSRSBBYSXOOmJFQvg=;
	b=t2oa0itl4EmGxydXVZvG/a5veXu2E0hAtELQY3PgifT8HD+4SD/q1ah1xSeTVXOzfVo0
	 uHd6WUiehg0BE1Q2pmKyVnRYLQhNvYVkY8qCjLlPjAGIIoT74Xnw3HMZk5G5Ej5ppWKgp
	 e+marsKOytZ83o+2rlp6GzDLctK99Xx/lKf1YAs4MvPw9eI5Q+NHZlNaWIVY+mh0TrQof
	 sgP4ZxipuDZZF9Plo1tEriCpFTKoCBmqQWbuJrCuhV8ND9IthZml2WMcHIPLKCq8SDudl
	 xtkcAOCEHyHKhUvqtKgwxcy0ifBVElV3QK1ivUAd9H5XMaNh9u3P5tF5AhbdPC47nVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BtXPYJ+u;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70B0606A320
	for <linux-omap@vger.kernel.org>; Tue,  1 Dec 2026 22:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D70B0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BtXPYJ+u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=Uh+7
	hVg0bUaZfZmKgbTIYozIuPnSRSBBYSXOOmJFQvg=; b=BtXPYJ+u1CkJMM8Mfrmr
	7Kn3fmaQR6M2OmJZWstMlx7+s8b2rotc5hds8v2vL4AMG6ND03R6KsD1fJLxUvag
	AFPToyfqs07v12XFxIvOW/hiAd232zQf9LMhznnW5md214u7fdMcbd7bwnEzsPMv
	aXsslXBzDC2znK+Q+ODlM3F2IFZGmizYvnSzirB0eTM4cisxvxSj0XEBXqxqQ9uK
	Z13YcqSjw7AEVBDeitsq8xoQMdipLxKqv9ts1BtHfubQ2Wiayo/m3pyNoxQ4ASDs
	UmnsRfI4tKSNpABIIuZH05j/wdNouWAHHRH+N9K12YAYHukvLhblRVRqPdlI2exk
	iQ==
Received: (qmail 482860 invoked from network); 1 Dec 2026 23:49:29 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 1 Dec 2026 23:49:29 +0100
X-UD-Smtp-Session: l3s3148p1@puDNVpphHrUujnuD
Date: Tue, 1 Dec 2026 23:49:29 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Andi Shyti <andi.shyti@kernel.org>, Lee Jones <lee@kernel.org>,
	Support Opensource <support.opensource@diasemi.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-i2c@vger.kernel.org, mfd@lists.linux.dev,
	patches@opensource.cirrus.com, linux-kernel@vger.kernel.org,
	linux-omap@vger.kernel.org, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 0/2] Add subsys_i2c_driver() helpers and convert MFD I2C
 drivers
Message-ID: <aw9O-ewp8xc3IiKT@shikoro>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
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
In-Reply-To: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>


> Because patch 2 depends on patch 1, I can resend the conversion after the
> helper is merged, or the MFD maintainer can take both patches through an
> immutable branch.

I'd prefer resending conversions once the helper is upstream. Do you
know other subsystems than MFD which could make use of this helper?

