Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039354;
	b=h46DX6CqMy5yYuBR/rCkxc+pYEzxsviih3VQmSSqS9QeuGifj2FRENmX3Piey5Lw4mTx
	 QuAUxMcsD7Pm0dP7R1u7Jtb/o9weOpRJwqbkxq5eP1nobJi4OhHvEfzohMVYUUJFsLEhr
	 uvPMmbjP12rnrfX2tF0wOnRDjvAJoJh55uyt81Zy+DuiNCVAiuGCUMono//mG31KWmQqz
	 fOeLVVWFQesirLNBN8dDH0Qgg9UzYlpm4TmtvqF6dUnUqqgJa2AJdxfcOqCyYYtVqm9P6
	 B/TZo+PtyvRvmZ+4si9r2QoRh+/vlffMKrbC+1cgeRZfhb+kLVhMdmQ5l6DMVOeDCJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039354;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=rKbtopcZJcfWibw3RCuaCkroKrVVN0N2ymOKMgQk4Ns=;
	b=2o5h6bdg4y9vHSyT5nDANAxjjJmetoQ/xHtsjrmTp5+NCS7mwQbZS1/YIBKey3/KQ/CE
	 eem2weslgs+NhHV8bdH+s+FskDDUiaJHf/NPTKmahB56xIsYD7ZHGFONy7g36fXVvnIHh
	 ujJkWzFceuy8/pwfR/+7kjSX2jckLHo6m6q3GRLKPgFWpvexFlGOUqkZL1AnqUQuoPGq/
	 9KwxhhlSSTvVKbrUHydLcQ3fbNM/nFHc3knKDtGruvUO9QHi+4nKyLAxmaisaGMmOzCO7
	 b7J5MjWhvnNtgkswORzPLcC3UQwpBb/FEriCUEEDcs7qKW92OliLHrJg51kkY2ukNEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k+mQ2JGi;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B866606A31C;
	Mon, 30 Nov 2026 11:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B866606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k+mQ2JGi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796039353; x=1827575353;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=rKbtopcZJcfWibw3RCuaCkroKrVVN0N2ymOKMgQk4Ns=;
  b=k+mQ2JGiSdUKxrp+Od2SgASZdMz/tDpT9eaNdPubjK0D7g8tSljCMR8T
   s2mtm6HGdyp8Tb1R24lo2Q434jV0IlLrZZtCg4ATkrpSZsrZseA9pxS5m
   FkWhFTtwayJQ7Vup3YS8EXzS1MQRfe2VK858l2TJ+kRwLN4AqQsZ+buFR
   R3wVBKk8JutOi9f/LaBO1Z6+s1U3u/Rt7NpJoB7b6ClmaRapZQYSVcXAK
   WG4mogvYdwqcteP1Dd72jSM+2+kQD44dWUUmvHlizpbP+SRAdX0LSXU1A
   R1y5ALxzeLWmpStAAa3NGPS2hFdxYjZaZ7S+09gWffxvac3E9EzBWYa8n
   A==;
X-CSE-ConnectionGUID: Gs7KVjVMQ6C1euq8uETS7A==
X-CSE-MsgGUID: XRGYExR3QVSMCKokiYFzFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4756577"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4756577"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:49:12 -0800
X-CSE-ConnectionGUID: jlx96aE1TASh/fX57yrgoA==
X-CSE-MsgGUID: 86t5mIpKRWOGOQPAsV/XUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12788305"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 30 Nov 2026 03:49:05 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 5D77E98; Mon, 30 Nov 2026 12:49:04 +0100 (CET)
Date: Mon, 30 Nov 2026 12:49:04 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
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
Message-ID: <20261130114904.GJ953667@black.igk.intel.com>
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
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130-i2c-subsys-v2-1-54bc7dcd0bee@nxp.com>

Hi,

On Mon, Nov 30, 2026 at 04:08:08PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
> 
> Replace the open-coded subsys_initcall()/module_exit() platform driver
> registration with subsys_platform_driver().
> 
> No functional change.
> 
> Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vz@mleia.com> # I2C PNX
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---
> Changes in v2:
> - Collects R-b
> - Drop empty line, add back some comments, move subsys_platform_driver
>   above "MODULE_X" macros for some drivers. (Wolfram Sang)
> - Link to v1: https://lore.kernel.org/all/20261104113316.1634141-1-peng.fan@oss.nxp.com/
> ---
>  drivers/i2c/busses/i2c-at91-core.c          | 14 +-------------
>  drivers/i2c/busses/i2c-davinci.c            | 13 +------------
>  drivers/i2c/busses/i2c-designware-platdrv.c | 13 +------------

For i2c-dw,

Acked-by: Mika Westerberg (Intel) <westeri@kernel.org>
