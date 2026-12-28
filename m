Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474652;
	b=ZW8eywOCmO6bd8dvonv3prFLSdMSoGQ9JOB4mlzmnsYSbhDD8zyj7J0fHIHmFXWjmwK1
	 3hfPPVgjj6+aKI4+5ny2PaD1Bmw2LsEhQ8t+IjPnRQbKCJs7NEmCItTpzoipD4yrYkwjP
	 mBQT4kwHNzgd5esjEDmr1iYubtiaVZIpx71DWoM8vjsjf0RTFBq8ITbWnN2+0JChvlJUr
	 8OlXzngVm2gg9y8EdrugZrckG/If0DkIBptKUgY09qp7N7pqzKEn2PlYeAbmfCnq7Diy1
	 sky5tvhF08ElfwdLPWv8efixVKFNBr7U4Y4ysnjJ4vJ8RcHllYHDM4QSVmvRuyT5vvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474652;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=v/8s8SVxPLbBOr0ZrGzlqmhnU/eg/0SbrM330M9WzAM=;
	b=QknZbaA/g1+fh13w66VgNbnQl8odeZ+DsM/dDDUSFNSl7eHUf2hxM+BVefby8tSZ4FCg
	 1XvdBDi1od0IlU5fLSOQt1jL2OvS9m/d6fRm5cj6bAS4DRciTy+hIfC80NfiNsFvg+wOy
	 iRFabZP21a7ZFrx3Kx+RMCbvs8i1Oi6qOOrr+ZlG+BeZZAHORZcDpLPxSVCWXJQ/3Z0L2
	 oYKY6EF1SXSI1DpcNS+qCkeIofWuz0w1ehuLOO4LkTvffrDDhEYLW/95PZUsyuXhRk6n6
	 qsgC8VhyH73eo+aZut8k9KuFsuKttjcjZJ4B9JyX4IxQqQIJX0bIDAvISJhnBOPFmNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A+BmcRHR;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96EF606A31F;
	Mon, 28 Dec 2026 16:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D96EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A+BmcRHR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798474652; x=1830010652;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=v/8s8SVxPLbBOr0ZrGzlqmhnU/eg/0SbrM330M9WzAM=;
  b=A+BmcRHR/hfEpmCQVQiZn7PDNPsCoTke62iYWR45W11KBXQfA/Otbt3Y
   V1bdMSOKWZoGxAbEhKflffGH9+AdFgwyO1R25rOkPbdX5uHYGHrbkf5rc
   g5NDlIpuVx2qhpwoh9pHrqNLv4Xq50yaR/6S1jFcjrd21hrKLNr4Cql2y
   A0AePEd9qqXD8LQduwTDETkOxxZE2evU4d6L7/4VBjsJ3LVXBLDgxp6Zt
   tq2qi8qY5bpip4wq4SGrIiW18d6FrJD/6g2BUVw5/0ZPXFjofct9ZvlXr
   lWjWilbuMjVohSMPcLQSG1SEggPf9jaZkzam2dclBFt4MaNF3Rdrv6ZYr
   g==;
X-CSE-ConnectionGUID: jiGjdtRkQDC8Zndca6O4Jw==
X-CSE-MsgGUID: akKbsG3gTQ+bo8Vre4LjXw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7268366"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7268366"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 08:17:31 -0800
X-CSE-ConnectionGUID: VMF2RwbCTVKQh7VLsgEfLQ==
X-CSE-MsgGUID: ZY76bT8AT+2t4DaNxbU/VQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="17446591"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 28 Dec 2026 08:17:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiDPX-000000003lv-3ELe;
	Mon, 28 Dec 2026 16:17:23 +0000
Date: Mon, 28 Dec 2026 17:16:24 +0100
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
Message-ID: <20261228170825.fPkDKrrX-lkp@intel.com>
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
config: powerpc64-randconfig-2200-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228170825.fPkDKrrX-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228170825.fPkDKrrX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228170825.fPkDKrrX-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/gpu/drm/bridge/tc358762.c:140:46: warning: format specifies type 'int' but the argument has type 'ssize_t' (aka 'long') [-Wformat]
     140 |                 dev_err(ctx->dev, "gen read failed: %d\n", ret);
         |                                                     ~~     ^~~
         |                                                     %zd
   include/linux/dev_printk.h:154:65: note: expanded from macro 'dev_err'
     154 |         dev_printk_index_wrap(_dev_err, KERN_ERR, dev, dev_fmt(fmt), ##__VA_ARGS__)
         |                                                                ~~~     ^~~~~~~~~~~
   include/linux/dev_printk.h:110:23: note: expanded from macro 'dev_printk_index_wrap'
     110 |                 _p_func(dev, fmt, ##__VA_ARGS__);                       \
         |                              ~~~    ^~~~~~~~~~~
   1 warning generated.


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
