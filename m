Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476514;
	b=t22R4xBmdQIYZxr2gTq1k40eagbP2JSj5odEGfr0TJGFSejzhdfKExeK0o/DKSSd1+ss
	 SwP+JWImSDehTg6ee+Trs/9y3Qbog0i+IM2yxftYc2c5eNp/NvB69gA4B+hv9ymilDCMc
	 7qw/KnGyTFTQYHKqus4m0Q/WtLkAt4bNdu4mSIan6xvWJqpju3ZjpE/S8w2bU0i5oZ4Dd
	 r8n8hfWUDv8kBzG1exJf4V1kDK94C5pnF0HnLCPYaNE//MTDv3OlYESWpJvHh5SRdQC1R
	 76qazvgSJz4e7RX+vSI95ySFm4znxnO22+GMR0Ri8u0r0uJTX3tS2dthAFe5L0csAQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476514;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zWXc8vG2MUDU3Ozlo/mEWU0jkhGodfPV2wHmRRPb1d8=;
	b=nqZ1+MyEdS11KVZtAs2VuzCNHIBCD+unGlV8eAF51LnfMiQGHgxp5AeUamHQGegVMzca
	 nZRC7y+7dqpccDrmZCiTdA1MQPQV1Kpm7VnVqKhEGj+t9XibQgz23yCeUw/9f76N4WXl5
	 tEom5BdJx2u7BhAfTrGvwSlfgx4SZzJq7gowd9BypoCJAb4KZYCmyZAH86ZM7gwt6QkxE
	 Y8VcEcK1sst89IacxWHxJ4tEj/SgFGQmMHQq/5v1tI3Oa5iOKIsEcjG9k5K8nPUdsVan5
	 iSCk+nYs+EH5oyqfiLP61GoI20z3eWsbGoCS/jCyTfSq8/8isD49fi45ovHdawY9x4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Tz/eCqhQ";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B51B606A335;
	Mon, 28 Dec 2026 16:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B51B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tz/eCqhQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798476513; x=1830012513;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zWXc8vG2MUDU3Ozlo/mEWU0jkhGodfPV2wHmRRPb1d8=;
  b=Tz/eCqhQNcRcDjbUenUrMfqA+tCon2NLeTGq4fWlBOAeDdhp7xVkL+eZ
   LlzAInGC1mT6bk9L/WYD83Dvy03/spq30a5ZY6Sz42l1S1y+hUSriZ4IB
   zhVvlEe2AK9e/5zgQMIb1JaaetWnngeGMNvPt7SxMZxOQGL+box7xNB74
   v+lewajrokl16y2oAM0Bmu5eBe7V/a1Km5pb2BpoW70BV/OpWNbuQow01
   CHDqiC0ufRCmwl+8ZRoRLXOnD9a80F8siFTXzd5j/E5zClNr1t9mVzVw8
   dCgxXGy9lYMl6Sd7L666em6E6ThPeqUh6wTIXX+v++/bylZGtv39XIME/
   g==;
X-CSE-ConnectionGUID: OUwglgnNTcySiSXV0rCgWg==
X-CSE-MsgGUID: FmoFtm2vRASOssp8uWYX/w==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7376507"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7376507"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 08:48:32 -0800
X-CSE-ConnectionGUID: DP0weGVCSD26VR5mIUXTZQ==
X-CSE-MsgGUID: +bLzgKNyTaev7i56g9726w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20141972"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 28 Dec 2026 08:48:26 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiDtY-000000003mN-0r9C;
	Mon, 28 Dec 2026 16:48:24 +0000
Date: Mon, 28 Dec 2026 17:47:38 +0100
From: kernel test robot <lkp@intel.com>
To: Andreas Kemnade <andreas@kemnade.info>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Marek Vasut <marex@denx.de>, Aaro Koskinen <aaro.koskinen@iki.fi>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
	hns@goldelico.com
Cc: oe-kbuild-all@lists.linux.dev, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Andreas Kemnade <andreas@kemnade.info>
Subject: Re: [PATCH v2 07/11] drm/bridge: tc358762: read back ID register
Message-ID: <20261228174405.tt6h1vXF-lkp@intel.com>
References: <20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5@kemnade.info>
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
In-Reply-To: <20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5@kemnade.info>

Hi Andreas,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 9ca8ec2d657977718af097b914509fa4fe7e482a]

url:    https://github.com/intel-lab-lkp/linux/commits/Andreas-Kemnade/dt-bindings-display-panel-Add-panel-for-Epson-Moverio-BT-200/20261228-120954
base:   9ca8ec2d657977718af097b914509fa4fe7e482a
patch link:    https://lore.kernel.org/r/20261228-b2-panel-via-bridge-v2-7-d33db8c0c0b5%40kemnade.info
patch subject: [PATCH v2 07/11] drm/bridge: tc358762: read back ID register
config: sparc64-randconfig-2001-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228174405.tt6h1vXF-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228174405.tt6h1vXF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228174405.tt6h1vXF-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/linux/device.h:15,
                    from include/linux/blk_types.h:11,
                    from include/linux/writeback.h:13,
                    from include/linux/memcontrol.h:23,
                    from include/linux/swap.h:9,
                    from include/linux/suspend.h:5,
                    from include/linux/regulator/consumer.h:35,
                    from drivers/gpu/drm/bridge/tc358762.c:20:
   drivers/gpu/drm/bridge/tc358762.c: In function 'tc358762_read':
>> drivers/gpu/drm/bridge/tc358762.c:140:21: warning: format '%d' expects argument of type 'int', but argument 3 has type 'ssize_t' {aka 'long int'} [-Wformat=]
      dev_err(ctx->dev, "gen read failed: %d\n", ret);
                        ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:110:16: note: in definition of macro 'dev_printk_index_wrap'
      _p_func(dev, fmt, ##__VA_ARGS__);   \
                   ^~~
   include/linux/dev_printk.h:154:49: note: in expansion of macro 'dev_fmt'
     dev_printk_index_wrap(_dev_err, KERN_ERR, dev, dev_fmt(fmt), ##__VA_ARGS__)
                                                    ^~~~~~~
   drivers/gpu/drm/bridge/tc358762.c:140:3: note: in expansion of macro 'dev_err'
      dev_err(ctx->dev, "gen read failed: %d\n", ret);
      ^~~~~~~


vim +140 drivers/gpu/drm/bridge/tc358762.c

   128	
   129	static int tc358762_read(struct tc358762 *ctx, u16 addr, u32 *val)
   130	{
   131		struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
   132		ssize_t ret;
   133		u8 addr_buf[2];
   134		u8 buf[4];
   135	
   136		put_unaligned_le16(addr, addr_buf);
   137	
   138		ret = mipi_dsi_generic_read(dsi, addr_buf, 2, buf, sizeof(buf));
   139		if (ret < 0) {
 > 140			dev_err(ctx->dev, "gen read failed: %d\n", ret);
   141			return ret;
   142		}
   143		dev_dbg(ctx->dev, "read return %02x %02x %02x %02x\n",
   144			buf[0], buf[1], buf[2], buf[3]);
   145	
   146		*val = get_unaligned_le32(buf);
   147		return ret;
   148	}
   149	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
