Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205436;
	b=rd8WRJ0k/eUpgUHxR/qRbdVWv8FIilClMI6ImVvOoMOO/qsDnWc0f2KP6qGO6cEeOsSw
	 1MXcAwExGsKTEx9NYonc5c99vG930iPnJqfXibNcfNRraSZAqx78qxu5cszXNAt3sAJWP
	 SuxzTJFmr76gPBATGFF5qIubGCJm5E1mL4QvJ5muYn2fUEAKxD14j1bl9CzG/W2kaTyID
	 RfDC45Z4TZiN6Ob96Jfur/AVFNOqmCsrAjHMOMH559scC6L1B+OlxUITb8KPDIUTbEeyy
	 gZSvyOfg+XbPgKBROozDnqMo8bxSbnWgJHSqiSa/1MHVnXGUarefsVUeC+JdjJEv3Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205436;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u1ubLUQzDAmrCO6L/u7iQ0m0r9DflhNvMdpRSnCd3T0=;
	b=2TBkra4bIumItrv2muQpcyKDzzy2eV10qSCjq14bs6wmVjo3Edk2xKZYR2bzLKoItDAx
	 iVZR0RfNR/e1Qav7A6B2CFzk5I9XtKlpJ1kdJl8nBOk2u5vL0WQ+qIZP/OHVYzs3AQ/NJ
	 rfhC/I4OQm6Oz6avXbn8ULDoyJcFJ5DtZO0MMyDLmvkIO96wSUfYdRoImBHsp8qcT+ZyB
	 ZXgV2CfVPqyTQsdSzahrPpElPHZhiELujFLZ/VKP9gv5yloN0hFoJo0xKJvQGH6LWYAdM
	 ms8OX6S6FnDUWIfE6hFynNpWe0ZTFEhvMIULW0ePcseRcj95DW18lpV4kJcKtXgsEyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="lvY/dyco";
	arc=none smtp.remote-ip=95.215.58.218
Received: from mta1.migadu.com (out-218.mta1.migadu.com [95.215.58.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9BAC606A329
	for <linux-omap@vger.kernel.org>; Wed,  2 Dec 2026 09:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9BAC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lvY/dyco
X-Envelope-To: linux-omap@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=u1ubLUQzDAmrCO6L/u7iQ0m0r9DflhNvMdpRSnCd3T0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796205432; v=1; x=1796810232;
 b=lvY/dyco/+Vvic8ZGwrZ2pJEZ2lB/nhJjhQat4HbBSAbZeYxMjjKCa6bJ0y0m06nHfMQxQRe
 tjmbbkxepbytke9sGKODVFUm0XKXU30HkwKH2uQIx2ltHIXi78yACCNI6i7Z0bKAjEtrlDyxccc
 fZBuVzRo95VkB54k5hJA4Pfw=
X-Envelope-To: linux-omap@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b25cbf3d621ac4b9;
	Wed, 02 Dec 2026 09:57:12 +0000
X-Mizu-Trace-ID: b25cbf3d621ac4b9
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 17:56:59 +0800
From: Peng Fan <peng.fan@linux.dev>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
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
Message-ID: <aw_raw2Ov4wYsp_y@fedora>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
 <aw9O-ewp8xc3IiKT@shikoro>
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
In-Reply-To: <aw9O-ewp8xc3IiKT@shikoro>

On Tue, Dec 01, 2026 at 11:49:29PM +0100, Wolfram Sang wrote:
>
>> Because patch 2 depends on patch 1, I can resend the conversion after the
>> helper is merged, or the MFD maintainer can take both patches through an
>> immutable branch.
>
>I'd prefer resending conversions once the helper is upstream. Do you

I just dropped the mfd patch in V2. Will repost mfd and other subsystems
to use this helper after this patch land in upstream.

>know other subsystems than MFD which could make use of this helper?

Yes. At least some gpio and regulator drivers could also use this helper.

Thanks
Peng

>
