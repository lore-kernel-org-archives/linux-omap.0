Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511195;
	b=eiTemrx6yupK/nvA15jSYcwTKm0Y8NypjKJ9QudbuAUCIKW5W/aLl/BPK5vEw6DtyhUN
	 i0zO8+UGn2lAMuR5WYSRMVY8SSOvL81V5jN107LZnXzp6q6PkPI7cCzWd2rkP7lMX6h3b
	 TKSoZUzQqoCwskth5lHwqp5QpSaJ5GQWuTaFvSdPk38YTkFyK6dSRd6wQk+jjub+60hkF
	 5LFT3gKDIwq+Y0fhlW+xMV0Wzt2NkGT202BsTTOimUzPI2vIoDWU+GlbkDSHbWvLwdF1L
	 WaLjx5zQO+zoDYRVjhwqkIFlBnSavNX6eYHy4pJ2y3rcpEnpGheNOZmx/nR+ASZRSUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511195;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2bX8LKYD0jjfqZvIZ/wYBOb4oUFFCoICZLb1MzyuUhs=;
	b=M8JE1EgIKq0LUqME9oxJp0On9R5nuie9dC2Jovf0/S1nTRsv/BsdkTrj6v4K8Fe2EKyl
	 L0TpNLhWPFB1Qlt1Thc4sIP4AtDsW+6pKaH1zkVxiMEDetoIyI0sZj87ipORNhM/dwKAq
	 MvryNwwf1QeiQgwczVQDxQtQZp68zExKpAK710g+/FBQRPtqh5Z2eiYIPFirB7n9do9EA
	 f8v/ICdIA+cAiqWeni6opKTQx+zJqfHqfT/I4g+7EiE1CW9pjwRmxdKT63t+jCS9sp9Fc
	 u9F4TZmOyO1lYSozKUtfwP0qZxtjEXH8/ftJPzymtD67UJK2FQty4jwrB+MJ2xXXSMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=gWVBvy20;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD5C606A329
	for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 12:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD5C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=gWVBvy20
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=2bX8LKYD0jjfqZvIZ/wYBOb4oUFFCoICZLb1MzyuUhs=; t=1797511194; x=1798720794; 
	b=gWVBvy20L3hPCx9kWH4gm4X1yNV5IkcORQLlOcM6iZNZHZPA1EkX4rkIptvXYtbfqbWQm0n+Z6G
	UFCv24JyEaFgVFTqmzYXJi3vpwVuPOfz+vcA0M8Vip+9dvxJxQcUhs8/kK2pj3FzYk02Kcy2CbxQc
	fGmfFG0nAxiYqPVBlCzAdxC5GhrywJhM/jmlG+HevwlX5G0ySCERl7uY/Ms7+ltAG6gG0MOA80MVe
	2G2FdPuVoFqR+XAlA3Pv3awPQQ5rWOEdUtNiuVf65j/kbl3T1Snw5BvsMI/nK+GKVfO10V0AVrtwj
	4bKpvOGiN62iSV5Ok9rqpPmNRSOxrTgw/3fg==;
Date: Thu, 17 Dec 2026 13:39:41 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Kevin Hilman <khilman@baylibre.com>, dri-devel@lists.freedesktop.org,
 linux-omap@vger.kernel.org, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, bparrot@ti.com
Subject: Re: [PATCH] drm/omap: reassign hw overlays left stale by
 suspend/resume
Message-ID: <20261217133941.499fd198@kemnade.info>
In-Reply-To: <29b8f72c-f6db-4e76-8a8e-a838088e974a@ideasonboard.com>
References: <20261111224015.2003c9ba@kemnade.info>
	<7hld5ql626.fsf@baylibre.com>
	<29b8f72c-f6db-4e76-8a8e-a838088e974a@ideasonboard.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 14:10:24 +0200
Tomi Valkeinen <tomi.valkeinen@ideasonboard.com> wrote:

> Hi,
> 
> On 15/12/2026 21:03, Kevin Hilman wrote:
> > drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
> > but not omapdrm's global state.  Suspend's disable commit releases the
> > planes' hw overlays from the global overlay map; resume restores the
> > saved plane states, which still point at those overlays, and
> > omap_plane_atomic_check() keeps them since nothing seems to have
> > changed.  The map now says the overlays are free while planes use them,
> > and the next suspend warns when it releases them again:
> > 
> >    WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]
> > 
> > Drop a plane's overlays in atomic_check when the global map doesn't
> > assign them to the plane, so that a visible plane gets overlays assigned
> > again.  
> 
> This sounds a bit odd to me. If the issue is that suspend/resume messes 
> up the state, shouldn't the fix then be at suspend/resume? Why does it 
> have to be in atomic_check? So why not clear the overlay and r_overlay 
> at omap_drm_suspend (or resume).
> 
I think the issue is that the overlay does not come back after resume, because
at some point an old state is restored and the overlay is not moved around.
Do not find my logs at the moment.
But with this odd fix this all seems to work with OMAP3 + DPI/SPI Panel.

Regards,
Andreas
