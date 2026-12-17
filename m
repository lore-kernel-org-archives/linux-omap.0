Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509432;
	b=Xe41snrt9Z/uRPqI+M4P53aE9xvnx6IYSG90bkV+d8ZvUkj6JVI5bKETVa60G9LvL6br
	 AVmvmcX2v3q8ydypFnxgcQxEi4zGPeEYdidvLFBpxdXJwNtWfziNdC1l3czESCht40t1p
	 YQcpj0ArlV6vIN8GFjBGnFl8UjcJA1vPpcl1+99ZbgbOk8h9lgkucNLRneBpdoGAvewHK
	 c73/ZaMTMqGA3CkhBeXhPe5pifRhCQCCGDXJcdBFYMUb/PeqfoQ2qFpFNY4tMvaFXbXdt
	 pdkgAilwI4TvMBM0Klpc4FpL3QdiFUPF4XwDvKKuf56ky9VhPRG3yvvbjdXEnQYoOLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509432;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=D/xVs2/ypEHyeoewQ9vns4aSJsigY4ZAnOhNaxR+slo=;
	b=UWuuRPtFF1KvpZbHaTuutcraMirlh8WinFOy1GShlK9A01BGVdjL0vEJNGgOttDNs36K
	 +/DFgfaSu141b7hcrdPDxLW0WzUWeqhVMdqEmSWJGWF4RYLh7wh0jJlMp1qU9aWx7KKP4
	 F3jfOHTbpc7cZeKuvKFf3VKZ0on5QxHmWPFpYwcCAIG0oaCZfNoQyjUCdibxsFxPVaw5R
	 FUlWVDqGxMENBkKDlb13sR/gZiFUXdDxczflCDoleHG4jRBOPrBE3b0Vs6LjRRcVxaRhQ
	 crjbH8Y0AaMs8O3uAwskQck+wi3HHXZqvMF2WCqLrwhjqtwzsK6YsjNum5yy84hOGOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=qZsjm1TZ;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638D4606A31D
	for <linux-omap@vger.kernel.org>; Thu, 17 Dec 2026 12:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=qZsjm1TZ
Received: from [192.168.88.20] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E2A686DC;
	Thu, 17 Dec 2026 13:07:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797509258;
	bh=w0XFuyD5vQ6uHCKl/fJbrzaFJyKfuSOb9rb4/kTAuaA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=qZsjm1TZ/UgoCRz9xWk+UgKHWJXY5Uv4bzY+4oehPyZGTzflMxa3ziHFCUk+wSOKN
	 0Fef+fQANmg59nuSqeFFf2Df+kHlfmCsZwvRIHN9mGKGbHSxk3QvVzJh81XJbbHdxk
	 aABw0KQLIqbTb5dyKjwv2jcODjEN1AYooJdyzxws=
Message-ID: <29b8f72c-f6db-4e76-8a8e-a838088e974a@ideasonboard.com>
Date: Thu, 17 Dec 2026 14:10:24 +0200
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/omap: reassign hw overlays left stale by
 suspend/resume
To: Kevin Hilman <khilman@baylibre.com>, dri-devel@lists.freedesktop.org
Cc: Andreas Kemnade <andreas@kemnade.info>, linux-omap@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 bparrot@ti.com
References: <20261111224015.2003c9ba@kemnade.info>
 <7hld5ql626.fsf@baylibre.com>
Content-Language: en-US
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Autocrypt: addr=tomi.valkeinen@ideasonboard.com; keydata=
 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
In-Reply-To: <7hld5ql626.fsf@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 15/12/2026 21:03, Kevin Hilman wrote:
> drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
> but not omapdrm's global state.  Suspend's disable commit releases the
> planes' hw overlays from the global overlay map; resume restores the
> saved plane states, which still point at those overlays, and
> omap_plane_atomic_check() keeps them since nothing seems to have
> changed.  The map now says the overlays are free while planes use them,
> and the next suspend warns when it releases them again:
> 
>    WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]
> 
> Drop a plane's overlays in atomic_check when the global map doesn't
> assign them to the plane, so that a visible plane gets overlays assigned
> again.

This sounds a bit odd to me. If the issue is that suspend/resume messes 
up the state, shouldn't the fix then be at suspend/resume? Why does it 
have to be in atomic_check? So why not clear the overlay and r_overlay 
at omap_drm_suspend (or resume).

  Tomi

> Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
> Reported-by: Andreas Kemnade <andreas@kemnade.info>
> Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info
> Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
> ---
> Tested on omap3-beagle-xm (OMAP3630) and omap3-beagle (OMAP3530),
> omap2plus_defconfig, mainline v7.4-rc7-14-g741be8d29b7e, rtcwake -m mem
> cycles: without this patch every suspend after the first warns as above
> (xM 19/20, beagle 4/5); with it, none.  The xM also needs two OMAP3 PM
> fixes queued for v7.5 to boot and resume reliably (604ef0e4d9d1,
> 20ae98b36071 in omap-next).
> 
> Found and fixed with the help of an AI assistant (Claude); I reviewed and
> tested it.
> 
>   drivers/gpu/drm/omapdrm/omap_plane.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/gpu/drm/omapdrm/omap_plane.c b/drivers/gpu/drm/omapdrm/omap_plane.c
> index e3f60046afcc..ba0008660e58 100644
> --- a/drivers/gpu/drm/omapdrm/omap_plane.c
> +++ b/drivers/gpu/drm/omapdrm/omap_plane.c
> @@ -208,6 +208,7 @@ static int omap_plane_atomic_check(struct drm_plane *plane,
>   	struct omap_drm_private *priv = plane->dev->dev_private;
>   	struct omap_plane_state *omap_state = to_omap_plane_state(new_plane_state);
>   	struct omap_global_state *omap_overlay_global_state;
> +	struct drm_plane **overlay_map;
>   	struct drm_crtc_state *crtc_state;
>   	bool new_r_hw_overlay = false;
>   	bool new_hw_overlay = false;
> @@ -250,6 +251,19 @@ static int omap_plane_atomic_check(struct drm_plane *plane,
>   	DBG("%s: visible %d -> %d", plane->name,
>   	    old_plane_state->visible, new_plane_state->visible);
>   
> +	/*
> +	 * drm_atomic_helper_suspend() saves the plane states but not the
> +	 * global state, so after resume the plane state can still hold hw
> +	 * overlays that the global overlay map no longer assigns to this
> +	 * plane.  Drop them: a visible plane then gets overlays assigned
> +	 * again, and they are not released a second time.
> +	 */
> +	overlay_map = omap_overlay_global_state->hwoverlay_to_plane;
> +	if (omap_state->overlay && overlay_map[omap_state->overlay->idx] != plane)
> +		omap_state->overlay = NULL;
> +	if (omap_state->r_overlay && overlay_map[omap_state->r_overlay->idx] != plane)
> +		omap_state->r_overlay = NULL;
> +
>   	if (!new_plane_state->visible) {
>   		omap_overlay_release(state, omap_state->overlay);
>   		omap_overlay_release(state, omap_state->r_overlay);

