Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932673;
	b=RDFKrc33b0pZl8hRtAxLTA1yNKKhHDo4I0TmiXI0URPgFTR6z7wV5zgPo8r+TUxcJuAB
	 QY82jKCzjNRIyoEZv91R08GpuLj3xgcYvKE6TZqdtIR/Wssmc+WRq0VKshPJow0Q1Q32a
	 inmm+mZYagA8RFIAygV7D2B09muSHaf7F5k7VPXv7kVaG1daaW8ShGMaJ0HHgO7kmAYCs
	 YNfQWFrDLoHM3NlGP7f5w7pezuxadxHt2lQMcn7mW/T9y9T5ZTA9CrXHS+PXA/U0nY1K4
	 S/dXw88T3oiqTou9s6FuWEl183NtkbZgqb0arnIuZlWqO9GbiKoI55Dwi7z9NzSX++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932673;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4XLVBB1Pmz0ur34gG+OzSSgqVxF+VJc7vXe0tkM5ZnA=;
	b=Ct6g/63RiQkDPUobsVBsLIKHGAbfXMp+nL22oqysnyKNBqLkkW8A7tGJuQPdmjNAM+I1
	 pv1XwcVhpRYDAv3ev0GM9KoPfawTs4BO78U0V0q3cP2wH5sX1xObZAD/ixQqZSsaGNHRp
	 s+0GmGHLQ5LNMO0EcAkt+74g+S+RIayZyFBWQU+axoaxRnoJMkT8dYOEFSpkgmlbmQh5/
	 XencE8TP86EY93vIBST6EmJIyxOrGBzodWKp1ON02ViRTYdkUqmiDQWHR5ovbyzkbn4ss
	 2skNjHZWc5MQrp+y37buIzDAge+WNRnqB6Z+N2zbpKsMClHqRIjCJP4ol13Y1AUiQGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=g1odkGNK;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32AEA606A31A
	for <linux-omap@vger.kernel.org>; Tue, 22 Dec 2026 09:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32AEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=g1odkGNK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=4XLVBB1Pmz0ur34gG+OzSSgqVxF+VJc7vXe0tkM5ZnA=; t=1797932672; x=1799142272; 
	b=g1odkGNKrtAbdSLNCtSJ1SMzlXy72fkwXoNkzor1k36d6bPDJhBWuPDL5MOgk3UukjDeRBVBkwm
	IUXG8zrceDoB7s4tHYtNnpsorOjY3bcXNtAG6ZV7ck6n69QTGN3ghaTMjBZ2cZeFTvmTx0DFTdHTK
	/jvPKZOxG/0hEYOU9SjlJiQwFTtv2QZG80d/gjpH1QH7LLnitDr+9exzTbPXiQPJGKgPP8ktddMGc
	+IF3Pl0w2welXRU7TEGp73h5hN19xeHK3q7smQ1MGoPDWmXKhav2q2csiN1ok9beQvQ8kAv/iG4WX
	nkFGV01KOmVYQJ3aj3QNDrbuf6LUhGEDMuSw==;
Date: Tue, 22 Dec 2026 10:44:25 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: "Kevin Hilman (TI)" <khilman@baylibre.com>,
 dri-devel@lists.freedesktop.org, linux-omap@vger.kernel.org, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Neil Armstrong
 <neil.armstrong@linaro.org>, Benoit Parrot <bparrot@ti.com>
Subject: Re: [PATCH v2] drm/omap: reassign hw overlays left stale by
 suspend/resume
Message-ID: <20261222104425.4825d7a1@kemnade.info>
In-Reply-To: <1e70a231-c263-45a9-8950-1775a9bc4ffd@ideasonboard.com>
References: <20261218-omapdrm-overlay-resume-v2-1-5a2ed1d7f3da@baylibre.com>
	<c682f298-3017-4f72-98c4-1da8b583004a@ideasonboard.com>
	<20261221140242.6508c9aa@kemnade.info>
	<1e70a231-c263-45a9-8950-1775a9bc4ffd@ideasonboard.com>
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

On Mon, 21 Dec 2026 15:06:01 +0200
Tomi Valkeinen <tomi.valkeinen@ideasonboard.com> wrote:

> Hi,
> 
> On 21/12/2026 15:02, Andreas Kemnade wrote:
> > On Mon, 21 Dec 2026 11:09:14 +0200
> > Tomi Valkeinen <tomi.valkeinen@ideasonboard.com> wrote:
> >   
> >> Hi,
> >>
> >> On 18/12/2026 18:45, Kevin Hilman (TI) wrote:  
> >>> drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
> >>> but not omapdrm's global state.  Suspend's disable commit releases the
> >>> planes' hw overlays from the global overlay map; resume restores the
> >>> saved plane states, which still point at those overlays, and
> >>> omap_plane_atomic_check() keeps them since nothing seems to have
> >>> changed.  The map now says the overlays are free while planes use them,
> >>> and the next suspend warns when it releases them again:
> >>>
> >>>     WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]
> >>>
> >>> Drop the hw overlays from the saved plane states before resuming, so
> >>> that the resume commit assigns overlays to the visible planes again.
> >>>
> >>> Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
> >>> Reported-by: Andreas Kemnade <andreas@kemnade.info>
> >>> Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info
> >>> ---
> >>> Changes in v2:
> >>> - Drop the stale overlays from the saved suspend state in
> >>>     omap_drm_resume() instead of in omap_plane_atomic_check(), as Tomi
> >>>     suggested; normal commits are unchanged.
> >>> - Link to v1: https://lore.kernel.org/r/7hld5ql626.fsf@baylibre.com
> >>>
> >>> Tomi: resume now reassigns every visible plane's overlays from an empty
> >>> map, so with several planes a plane can get a different overlay than it
> >>> had before suspend.  Is that acceptable, or should omapdrm also restore
> >>> its global state?  
> >>
> >> I don't see an issue with that.
> >>
> >> Looks good to me. Andreas, can you test this?
> >>  
> > Nothing odd with it here,
> > 
> > Tested-by: Andreas Kemnade <andreas@kemnade.info> # TD028TTEC1/DM3730
> > 
> > Do we need any more multi-output testing?  
> More testing never hurts, but I don't see anything here that 
> specifically would be affected by multiple displays. But if you have a 
> board with two displays and can test it there, I don't mind =).
> 
Basically same observations, issue with 2nd suspend, solved by this patch.

But I ran into some other issue while testing that, dss powerdomain did not
enter target state in suspend when doing dsi writes in a dsi panel unprepare
function, but that is another unrelated issue.

Regards,
Andreas
