Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621070;
	b=lNNFRqHMEa4jOfbvxIVaT1CgS8r6Gu1KcCN1/C5yx/x7wIBwn5nREIRgzVdi04obO4QS
	 w7trOefagBESIv7JjWboYdRT2nmwtZRvCwV4p2zdZ0hhJbbbxKGN5c+wp8zBq/opTZ/Hm
	 Hoe+kHcpDFP0//lfgD1aenJU7RziUqO2khBCDwR+qbydanCJtsLAj3Y637yPgkJpK9QtO
	 s8E9zzEmbHH4jnp8awxbDhMdCT/d4CpXf+I/Tt0hAOfLGodPDA9I2/XWqcOz66J8VB8yJ
	 LqH4nCzWOWObtz57HhvRpFezK2QG87516QfO6WgBjq/l0JZ7B3Ie++VVUOhGgXDlr4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=WOrREr6oKKNct44oalpNbldyhF449SSlSAjTjsNM6Io=;
	b=rmEVYVdOxOgsUvDHmnvDT1Vw0rwBBSt0GuJe4ZGpJQEJ0Jxk3O9YPoHIIvLJQn/y5M7T
	 v27kbdBTK1YqemfsPVVNnB8OEWiFEh+o5wnPTr9lqNlxY5uBMn7RqxpUx6l5ostUB14Rg
	 OvRaUbWK/koHqqDWTlRb+7cZok147rfXTZNRtAxYjyt8sNvKESNi/F82/vBuZCdz2D+oY
	 WSjBtaaQ5NDfK0kxBd5L4GGAUPc6bWIdgD+4kkeflovmRTj1wRr7Q44cLQQvCJ0W8yz+Z
	 1yRZ1nmiN/2FUhfD7tGrcELaJBRTDCKT3UrAcFJzUAULnMrlwpyU5A+53rzRF17cLJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pbR4GTja;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2666E606A32D
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 19:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2666E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pbR4GTja
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1008627a12.0
        for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 11:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797621069; x=1798225869; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WOrREr6oKKNct44oalpNbldyhF449SSlSAjTjsNM6Io=;
        b=pbR4GTja5jCGxSBhynxxbpKX7krjRqBoHagngqHFFQwWEaitvcssteZTn8j3XiNkVJ
         4wctF4k6JrA9SkW9ZfC6tsKp1Hz01uJshheNXOTBMoTGsE8HDDrfmZbMWNe8dWw1jyZR
         c83WO6KqYXKlmSJOC/6Y3CcARMHe8/Zo9h7lMTIaoBrm2YE3nMgoyNxFklhP6/afx7Xv
         DCXJ59fJd5q3onxMpiarCZtWv74qUYKqLOxG5cLXDLuIK+jcciyAJpWhOhHZmRVyUeYe
         unVHFLvwEouulzBv7S7ze3f3feKl2jmi0rekgsOH1pnCAcTRndTAU29RKUvMovANe3N9
         pJAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621069; x=1798225869;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WOrREr6oKKNct44oalpNbldyhF449SSlSAjTjsNM6Io=;
        b=h5fuz0BzVqeqL/En+vSCFkDSNI0b+eow9wEzLLwfBucw0HGgyu754NNRie/9iJG8GT
         maStJIiVsLvPQecDhU+J6IHendudw8QuXQjkzktSmoII/tgS75fu5Pj5KJvzVSQMlFuq
         fd0To458UVavP5a4pSFokAva5jmsk6aHGqwpt8v4P9UW9/8CUsuFty98I4EC6iWPs2yX
         4tqYQ4JRGpqL9Ga4ymwQBEoERxezGTbPeTv5K3wt/A1X+l7uugG5+C/LbeVEe4jeZWli
         srGR6nU4Z2Fyx0PxrxOFvi9OuHXmXay4MjQ6n/nQ2xUQqnmCLeEgs5zRIrdfWbwhkgFG
         F/OQ==
X-Forwarded-Encrypted: i=1; AL+hErEpKMBmoVFWpqsTHkjUxX+4sDp+0SD3xUCtTtfRagleHG9QQ8Kr1F/cfxVbPsQ/OX6G8Rkjb5rzb/Ep@vger.kernel.org
X-Gm-Message-State: AB4q+uESLhc2JpUY954gnzQucE0bJjWplz0iOkU6HBTsJf96THsFym3w
	vmzj6zOXc3D2JJB/KUzWNRnOTb5k8E5H2nPjDTT5pvaa0RuMAYBQC45ERyFiel1hsVA=
X-Gm-Gg: AZFdTZdanzVXUN/xpL6c/rAbikQte88WOTSmH1Gjrs1+Ncveiqrr31esWhvmCvuz+RW
	7ypjeNu3TqDXE98Ol8exST32BLGYHzHohK9NOrx1U4uMSHby1lLpWMWBvhwLLtdflfB1fQndlfG
	xJMU1HiYN2B8H1L9grU2U5GBEy4E4vqmjjWaBlSRXdkTflnv6LWxzAND1aDTkprMj1E7Wm7MKbO
	fIzem/gV4pfUim5qR7jjiqeDxW2iUqOI2y8Siv223WHU5frYXzyOeiLXVwQg4jE3zY8C5mufmht
	WxMHsfM6SIT0PksGzOmHfa2duzNd2RDj+DkPCJYDdcdy6BQUi5c7nTwXZH9UmQ1ku03X/M/eXP3
	7k8yQxGZ/WWJ9mIKEuc8CP7BE+KUGgf1+hGH2AZKWg6Iw8BqnwUR7Hd4TtjWnDcm61iJ/EnA/4c
	KzgSQD8p2fVdeg/d3d26aFULOVi2Bbjy8xjulKWRjVGOdU6QcFD88EedVyeMejs2uuBDB++peqX
	JdQF7PUdr9Kkq86Byi7Dkt96uui7UnxHzkxSGfTJJSrIwTigRoMaYgcQnVdmHhj+7BVOQmeOFBt
	DgsWsW04TGNew0WoVncnrlviHNS83tne4pF3LMr4HLFJ0+b+
X-Received: by 2002:a17:90b:1d05:b0:3b8:ba9b:d4ce with SMTP id 98e67ed59e1d1-3b98f6e5511mr2090267a91.58.1797621069281;
        Fri, 18 Dec 2026 11:11:09 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b9893a2793sm3300055a91.1.2026.12.18.11.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:11:08 -0800 (PST)
From: Kevin Hilman (TI) <khilman@baylibre.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Benoit Parrot <bparrot@ti.com>
Cc: Andreas Kemnade <andreas@kemnade.info>,
	dri-devel@lists.freedesktop.org,
	linux-omap@vger.kernel.org
Subject: Re: [PATCH v2] drm/omap: reassign hw overlays left stale by
 suspend/resume
In-Reply-To: <20261218-omapdrm-overlay-resume-v2-1-5a2ed1d7f3da@baylibre.com>
References: <20261218-omapdrm-overlay-resume-v2-1-5a2ed1d7f3da@baylibre.com>
Date: Fri, 18 Dec 2026 11:11:08 -0800
Message-ID: <7h4icajtf7.fsf@baylibre.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, 18 Dec 2026, "Kevin Hilman (TI)" <khilman@baylibre.com> wrote:
> drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
> but not omapdrm's global state.  Suspend's disable commit releases the
> planes' hw overlays from the global overlay map; resume restores the
> saved plane states, which still point at those overlays, and
> omap_plane_atomic_check() keeps them since nothing seems to have
> changed.  The map now says the overlays are free while planes use them,
> and the next suspend warns when it releases them again:
>
>   WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]
>
> Drop the hw overlays from the saved plane states before resuming, so
> that the resume commit assigns overlays to the visible planes again.
>
> Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
> Reported-by: Andreas Kemnade <andreas@kemnade.info>
> Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info

Oops, I forgot:

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
