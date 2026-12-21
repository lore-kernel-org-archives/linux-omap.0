Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858172;
	b=ruaSP2gPy6Mdt9wGnswkHx+mm3rOYO6DM1fhBY0inrphrYjlE+IYt7OrankfLRiRrnU1
	 uGCO+X55hw4brVlxIu8E3CH+q5dRyvt3B9nojUcOxZAVmOg5cUmm5NM+jwzMf1aRrzpnR
	 IadhREUGnVNYuJza8cyk3UgB6X4GGU+GpwM/N5Yi7QnKCSQc47JVjLaV1QWGfVDb/tVcZ
	 0PFV3WQWXacNoU/rtsLSzux1UxigSySboGLGipAVoghEfmLhZEaEL0ZATLMzJLnybsLzx
	 rKtzCmGD7nyyWHyEsQqpgdK90j1kDz8POYQcES+b3dDdDpzFf28e2trZwnIGAOBXcDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858172;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u0vd7RIT7KzZ2tST+b0zntfAxNfTu40shEwvJAtmTIc=;
	b=IG4n1XmhfL3FWHiLidVNz7O3n0aJB/8fZwgJOVLOhJdBDPPCBtM7alfuYMaCzP0dwC4b
	 +6I1cKZrHTKzgBoZ5/u955FmCcCUvx6DC79APdteJOk1jWTS50gygUZ1Qp7d9N73NkQhh
	 DOpJC8EXi7GapeIuGocbUunhx5t+R6R1/7UZ2T8RwZd5uWb5ZupdQaKoKwP9D14frrDbK
	 iuueL5CUdcTXVM0dyPDmisarGcpfiyxDI+kqRr41lXXCGtKuwLaCrvZJoHZSs8Pmwiapr
	 CUXBx7zhGJUENlaRnO3l9zT8hAcnLPnZFtoUXwi+hgqSExwjEckA68gUq8L1/2EPyKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=uB1fHEpC;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAC4606A31A
	for <linux-omap@vger.kernel.org>; Mon, 21 Dec 2026 13:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EAC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=uB1fHEpC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=u0vd7RIT7KzZ2tST+b0zntfAxNfTu40shEwvJAtmTIc=; t=1797858171; x=1799067771; 
	b=uB1fHEpC90cTD7JNJPKDOWyPB1WJ/dmlt94gaQaQn00f66lv4IYYXfoZ6roNpaEDHzpXQjPoUzF
	qsdCdnW7LRMUTgdFxnF6DshGIKza2V+jek8RaojBlK6q8uXWAAftPMzs1/D1Lu9Z3P9hfvYWmYIf9
	ecAmAf8RpZveFKgPG0MRdyw8su4KG/xwkjjUisqgG2r2du4tT3nzHugiFemV7dMVOiDEfk2Ww1PAV
	CzreT2Gu6Pcjoj8VLRZhgAuPtVwjCkgdiPQzHYS6613qlvsQeGTAm0HrL4dgLHhkctv7Vdy3L8p9W
	8eV3hl9uIZUkiIZjQRtBhrWTjQdzAmJmjTqw==;
Date: Mon, 21 Dec 2026 14:02:42 +0100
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
Message-ID: <20261221140242.6508c9aa@kemnade.info>
In-Reply-To: <c682f298-3017-4f72-98c4-1da8b583004a@ideasonboard.com>
References: <20261218-omapdrm-overlay-resume-v2-1-5a2ed1d7f3da@baylibre.com>
	<c682f298-3017-4f72-98c4-1da8b583004a@ideasonboard.com>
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

On Mon, 21 Dec 2026 11:09:14 +0200
Tomi Valkeinen <tomi.valkeinen@ideasonboard.com> wrote:

> Hi,
> 
> On 18/12/2026 18:45, Kevin Hilman (TI) wrote:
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
> > Drop the hw overlays from the saved plane states before resuming, so
> > that the resume commit assigns overlays to the visible planes again.
> > 
> > Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
> > Reported-by: Andreas Kemnade <andreas@kemnade.info>
> > Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info
> > ---
> > Changes in v2:
> > - Drop the stale overlays from the saved suspend state in
> >    omap_drm_resume() instead of in omap_plane_atomic_check(), as Tomi
> >    suggested; normal commits are unchanged.
> > - Link to v1: https://lore.kernel.org/r/7hld5ql626.fsf@baylibre.com
> > 
> > Tomi: resume now reassigns every visible plane's overlays from an empty
> > map, so with several planes a plane can get a different overlay than it
> > had before suspend.  Is that acceptable, or should omapdrm also restore
> > its global state?  
> 
> I don't see an issue with that.
> 
> Looks good to me. Andreas, can you test this?
> 
Nothing odd with it here,

Tested-by: Andreas Kemnade <andreas@kemnade.info> # TD028TTEC1/DM3730

Do we need any more multi-output testing?

Regards,
Andreas
