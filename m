Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420110;
	b=Oz2jk3LpTGP7N8VxQ8k1a2XKUKCARqyTtzja+yOTEH+rK0sPq57J73wuBnNe8ul2kMuY
	 Lm8JnUi34OkJ3N6MoP23BmQvSTyTL7Q82K8xsZZJ2QSUW+mgSkvn6scEu8Zg5oYry40yK
	 Zmoq2jTZfWYY9QAqkGwJU3OeCacUyp2vUQf7Y9F0trdLR/aZghGbcnu//tOqqBe+G4b21
	 9LSa6lauMcimnXQtLgtk2dAKM3X/WT9HMwv8XcKO8wqpM84OSTSyW9jCBVsLM7wrN12oh
	 Q1kyz7LB9pMrcqo/ET/z1ATGSI1cPIOsNBm0YIKGIHkZGa7LJoHMP3Qh0gRgGv/VpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420110;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=F4NA23Tfnze614UFDYsNcyTbon125xG+9Qr1fuztjs4=;
	b=zsfAD8Hp9u9sD7xsDKboqkqa5DKdxgN1vk43S2r8I3aRS1ry+s+oTzSLVZWsnNl5K7Va
	 4VGiCHn/sdki0sDWdhMVNYQ3/rEYOLWPUfQRv0GbRTZsNVeV/JT9v55jbdYNO5KU0uDse
	 P4kQctAVDecRPAaBEt6wdbCK8bTZOJZoe8p2QX+7LXrp6TEhZhCbRNsujZUOJ5jZAij4F
	 UhQDvZhaNNhMmnufjEqOXEJHmg/QMdKNcKckGTKX2rBunV9Pz97THHSuc/w0cerUc5jE7
	 vD9EMT3RqyR3LXlZQPwMt3d7mFwMqictTutervP43aY3IzqIPeWfqghJqO/Ij9Yj1iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b="tcc/yYm+";
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73463606A31D
	for <linux-omap@vger.kernel.org>; Wed, 16 Dec 2026 11:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73463606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=tcc/yYm+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=F4NA23Tfnze614UFDYsNcyTbon125xG+9Qr1fuztjs4=; t=1797420110; x=1798629710; 
	b=tcc/yYm+ytNHDRr232GAVfrWsdLikb5AR8pv0PtBdPBYsZbzcOogSlhCtMyn9+pvxN1BAUVG3Ol
	pAUc7dG7p72dd5eKzbRylXLdYzEPx46VNsUhIDyPRaILvJAepFtnVIYWIDHKjo5tkqR2oh/hHYy2Z
	i7q3TDruhR/+0serei+nskGgVn+GLjpEdovOq+r6rkgT63FeDEd/FiferZgUmP6dVUNcxjCrkyR4r
	63uY63T419Zf77SqROO3UGe1sNKBJPLv5ZEkVDK4A4OBT/zP3hNRvwE5THXnVZ1aLANkWWhrvqM+n
	+nhBBelHh5Ahpllei2y+EXYMcstaQk2vvR4A==;
Date: Wed, 16 Dec 2026 12:21:44 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Kevin Hilman <khilman@baylibre.com>
Cc: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 dri-devel@lists.freedesktop.org, linux-omap@vger.kernel.org, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, bparrot@ti.com
Subject: Re: [PATCH] drm/omap: reassign hw overlays left stale by
 suspend/resume
Message-ID: <20261216122144.30285440@kemnade.info>
In-Reply-To: <7hld5ql626.fsf@baylibre.com>
References: <20261111224015.2003c9ba@kemnade.info>
	<7hld5ql626.fsf@baylibre.com>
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

On Tue, 15 Dec 2026 11:03:45 -0800
Kevin Hilman <khilman@baylibre.com> wrote:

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
> Drop a plane's overlays in atomic_check when the global map doesn't
> assign them to the plane, so that a visible plane gets overlays assigned
> again.
> 
> Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
> Reported-by: Andreas Kemnade <andreas@kemnade.info>
> Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info
> Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>

Tested-by: Andreas Kemnade <andreas@kemnade.info> # TD028TTEC1/DM3730
