Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040601;
	b=xGjB2Cx2vcbCokOdqALiG6c/uG7o8PVkztwyUbfnLx8eogVTfdv6EsdlBG/5qhJwsM0G
	 tXGPJ3Efsq8Xi502N4c9orBTDt09d2MvyfRBllFIudKrm4xMIFOMjpB2INkYqTwvG4i43
	 y0Swu78IksVCrKEQGABFWbXsYqTDbXrclHdo3Kcl1u4Yd2H/iEdPtsMATNC5FJR4J2QIs
	 XhULJtid2SnW00Z0IcqFgBFCDAIE4Q5bNi1ShmQRdI43p64QY2AdVg6AhvQoKRv11tOCB
	 fKF5ofpaHINr4vdhUMopzuqy3CmH10HHTdmf6T04korAnbYQy6mENSzskc7hV9FyTDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040601;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=LMKkb39Jb9Vr3E5i/VAaZc2yO3gcI/rXXsWoRU12EA4=;
	b=VtBg09Fe5OdZaBJEkYw7i8qPwrd81vETWvwQxWk/9iR1u2Ewj0B1tj4h73aOU8Ra0p9h
	 LmBKZpQznl0PZglPG3uI7eh6jNzUldKCo2NXt/y8KAnDl8JN+IaCe9YUspf7ag71llhcG
	 hsLHz0IPnMgH4RMkvBZCuWVa38/3tI4ucbi3ctKjBgsHslO/0XIxB/ahOLhrS6v27vM47
	 d3W2WrEWJloOuxk2QhooMsa226Vkg2i/7vX3NEFO+Rp90Ni5gfmJc3trco2cWkMqalR4x
	 JCZ1lH9Z2haFK/Jmh8VcT0P+zST6knQ1KfOUqW6r/8KXc5oQz6C+OA6rv9KFHcaBqCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SbuCuLFz;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7452E606A325;
	Mon, 30 Nov 2026 12:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7452E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SbuCuLFz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796040601; x=1827576601;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LMKkb39Jb9Vr3E5i/VAaZc2yO3gcI/rXXsWoRU12EA4=;
  b=SbuCuLFz8ih1EfndovJyUZx0zsLDONAodvmpJaaTdVXT5wi9AvpV+NNG
   AQKFnKl9ubK/t56ZwPKNwiTkYBSZmbeVIaRPRFavHugWMS7yuxbDlKXqO
   c2eTR4aTylXNBAFxdoYJWCkGpjZwuYULRYXYACV8Eho1Z5i3hlspbwbG4
   4kycqnVHvVb/gJ269riL3XINJ4z9BrLxbQYTtl8Kz+ALGce5KDelKcKkz
   b+hn+MGkmyAQCDwfsH+al+RZ5EWXOqi1kyPR9Uamb9HCzl7RRkOaERYae
   qzQXv/fdv4WsnZUx1L21+aOzhlVJjuTBLWJSjN4LgNQc75tiU5Yt3gtXR
   Q==;
X-CSE-ConnectionGUID: FhNZYdXkS92EOKZ+wknOgQ==
X-CSE-MsgGUID: jJIK6X98Tyu/jKn7xyIfBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4717286"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4717286"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:09:58 -0800
X-CSE-ConnectionGUID: Np57e2jgT+yN6W4MKZGYmg==
X-CSE-MsgGUID: 5Yb2aGFBSj2w5a3ubHcTmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12916365"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:09:50 -0800
Date: Mon, 30 Nov 2026 14:09:48 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Tony Lindgren <tony@atomide.com>, Vignesh R <vigneshr@ti.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Linus Walleij <linusw@kernel.org>, linux-i2c@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	linux-omap@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, Peng Fan <peng.fan@nxp.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v2] i2c: Convert to subsys_platform_driver()
Message-ID: <aw1njOD_dy9RH0XC@ashevche-desk.local>
References: <20261130-i2c-subsys-v2-1-54bc7dcd0bee@nxp.com>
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
In-Reply-To: <20261130-i2c-subsys-v2-1-54bc7dcd0bee@nxp.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 04:08:08PM +0800, Peng Fan wrote:
> 
> Replace the open-coded subsys_initcall()/module_exit() platform driver
> registration with subsys_platform_driver().
> 
> No functional change.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

...

>  };
> -

Not sure above removal of this blank line (since we have a comment),
but it's not a big deal either.

>  /* I2C may be needed to bring up other drivers */
> +subsys_platform_driver(davinci_i2c_driver);

...


> +++ b/drivers/i2c/busses/i2c-omap.c

> +++ b/drivers/i2c/busses/i2c-pnx.c

Ditto.

-- 
With Best Regards,
Andy Shevchenko


