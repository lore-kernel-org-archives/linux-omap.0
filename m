Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361428;
	b=UZuB03/3StDCOLTGwkkYzMdBJmeJmfCiXoQZo2QpumzNexgyAMDsX704Vzdu/EP5Nwq9
	 k5gbsI9/4UXrKCkDZhVGP19aPxZOTlgKGGlyT/TGQfOyMA8FYaegcEjwrFZe4nO1HwvfG
	 c84kB0q5++bbHL0BcI4XdcF/EL6MjA4PhK+X6f8ndj9+hqfkumApDLDiMQWLKgnqmsfnL
	 WQrMDgqwgfk72D4iBxvTX6Nrwo6lrnePQbq6qQTWT/YyDPDd74R3AcOZcEZ2HS4H4OxPK
	 L8RMkRyXU5CyWA4bTcG9wu49Py/wmMCd/KQVN9R5kea1mk30hkAYcOOwA2xsDJdGylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:X-Klab-Draft:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=eMYDT09NyyCdZikJbcl6/gCrTsmrAAM/sDSW2q6p9MY=;
	b=BzL8WzSc7M2x8lmH8a+qFLmbAHbh6LvtmTZ3RceAb5jjYt7V9oG+k4IO+IpBrPJ2zDXO
	 RoFtT3UbKcc+SPbTtnmHtVBf1i4IMzodsda3tWbuhqpfywrdNO+Jw57k5YPTY6G9hRy5A
	 sVmtMsSTNMzTdcuLP+BJ98urpb5VXLcMCX1USqJ4C7e40UX3yy/FENmDzvxTramr16DPy
	 OaAIwTGZiei/BbPNKvFz4K+1F6vwxKfYqoo+ZdepNKov+csNi64tEwPGlJp30EZTUkqA0
	 sEpvzVSDb87sQd6veYSAPpJMh5JWLKjwS99tvONv81gtbVehi9f9xvmJyGXdQbdHiPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Df5anxyu;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2D8606A31D
	for <linux-omap@vger.kernel.org>; Tue, 15 Dec 2026 19:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D2D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Df5anxyu
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so648284a91.0
        for <linux-omap@vger.kernel.org>; Tue, 15 Dec 2026 11:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797361427; x=1797966227; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMYDT09NyyCdZikJbcl6/gCrTsmrAAM/sDSW2q6p9MY=;
        b=Df5anxyuD1D0HBRJpErK75DZcFaSSxo3icheyA9QkyzNhO3BhXj5V0ZYu17HVZ57l8
         mTEPIVYpDlDJqZEgZl91CdW0P7vP6/R1MeAw7CM1PTLZqFCuY8LIwgn2i/FvfX1RnqNU
         T9Robtksg/kB/7lBhsGMh23cF3qGmik5tU+OmmEDrTCh6jNSH6ySuziunU0ewXKQcqAp
         tkjYhC+y0RD6bf6D9VUxhKC3k7SpOipcM04mdNHdKNzd5rJGbgs0T948gFBIFkoZm6L+
         zGRJmyeNYOABoIHoMUIE7sK+x2ENLBamdPg+RAd9ItBUIAs5SvAoI3NzAlv4InBfeir6
         jXlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361427; x=1797966227;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eMYDT09NyyCdZikJbcl6/gCrTsmrAAM/sDSW2q6p9MY=;
        b=oqVEtBjSenvDkedGhA2J6mu4Mf6aUVpSy1Bqsa3/m8eR9UGK09RroePF9UBtqSDuqZ
         gxAHk5MfFTTAgYABiGvSxvx0EGsgvaWAtPNpImso0qTdYfYU6FNel45X+jvn1V4BCTKG
         Bf9xQ4jK4ZcJtiph+BwZCVfQnLEv3tzv9hZGyjGAsLUnfCLHMAHew2kwFLZpAjibicAL
         OKiLnWjSqnrHqnlhqURQ6nUiSu7g0+TyWhchbk2SgXK5wawr6cI6cdCBFFH0OOPmqqOn
         SkILhkQL1Zcy07x8foqo9H5VTyXjOrWR4UAtOyml4H+ipbwFuafLoTdtcRhKuT5eYZTE
         +UwQ==
X-Forwarded-Encrypted: i=1; AL+hErG6qO/SqlmXJc48ZK7zx3O0m3JLReOQOc28k4RTTYPlSPbd0CZO8/LWnFgU1qVb2LGFLMaJ24VI3USy@vger.kernel.org
X-Gm-Message-State: AB4q+uFjoBs92UuduZuVkbhrd9CkWrrBzWykwIItmzydQfVh+NxtSgIU
	wz8AmxyOxUH+1TpvPBfOwK3wN/hgtYDIzigSL3K8f4ejvcLtYOigJsMn7kKUD0Scqzt6ZaRxdQ4
	WCHnP
X-Gm-Gg: AZFdTZfj9VjEgOfx/7ORr6FdgFXcFpTVdkjJIINOkZxUAbRIOBnF80fEQhNnD+ewfc5
	wFlfV6scdjAMR/7sEp1RVbqySx75Q+kucE27GcP1uYv3QnTO9BfxHielUPQg78p4/KTJhuGQfxJ
	uJN6PAeZQT/f0vPLlNh320sAxoN/jWF3+6bizCaG2Nv5uRJcJOGdfXir7rCe1LhUBYsK+z0dNDU
	1gl5bfdlGVCvAQ0S7HWsrnu6bTuyaTjPi8b7xyohhrcsNdF2Xs3Ph1EF8Fh3tK9HX6HNbEHgEZg
	w5755ZwYCHKDklQtkukH31lhNywPjs+hm7NBhxBHlwukEUiIsgKpTQBrE/UgBkKgM+82zGp57SX
	Dx5RRA9AZQ64pMuU24DkB9ESN3FoHomIBxKqSw6TDZ5iZPNa9svLaxIrDYMEkiOd73z5cLwcTQ5
	qJ3+q0GUE8VZupkPnLEHyQdi8HWGNBiLXi7reb85Q2eK7H+uxYiQCpiGc7dNyTzNOurutwbcv+s
	Fk/CrY5opq5tRPqcpN+nitt7RWcaElh/xLcQyxyKGIfpht1p0Rc0/WXG8pc335jLdMSG9dU5I6K
	5W1TB2OlYx+V/5IMbmOTs7jVi/TBcH7FN1HbnRORppzsN4AuPOXEPdnCdOG85t4YQItp
X-Received: by 2002:a17:90b:4c45:b0:3ad:eb38:9778 with SMTP id 98e67ed59e1d1-3b94607a0dfmr373837a91.48.1797361426694;
        Tue, 15 Dec 2026 11:03:46 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b9352ef9edsm5506640a91.12.2026.12.15.11.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:03:46 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	dri-devel@lists.freedesktop.org
Cc: Andreas Kemnade <andreas@kemnade.info>,
	linux-omap@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	bparrot@ti.com
Subject: [PATCH] drm/omap: reassign hw overlays left stale by suspend/resume
In-Reply-To: <20261111224015.2003c9ba@kemnade.info>
References: <20261111224015.2003c9ba@kemnade.info>
X-Klab-Draft: True
Date: Tue, 15 Dec 2026 11:03:45 -0800
Message-ID: <7hld5ql626.fsf@baylibre.com>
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

drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
but not omapdrm's global state.  Suspend's disable commit releases the
planes' hw overlays from the global overlay map; resume restores the
saved plane states, which still point at those overlays, and
omap_plane_atomic_check() keeps them since nothing seems to have
changed.  The map now says the overlays are free while planes use them,
and the next suspend warns when it releases them again:

  WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]

Drop a plane's overlays in atomic_check when the global map doesn't
assign them to the plane, so that a visible plane gets overlays assigned
again.

Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
Reported-by: Andreas Kemnade <andreas@kemnade.info>
Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info
Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
Tested on omap3-beagle-xm (OMAP3630) and omap3-beagle (OMAP3530),
omap2plus_defconfig, mainline v7.4-rc7-14-g741be8d29b7e, rtcwake -m mem
cycles: without this patch every suspend after the first warns as above
(xM 19/20, beagle 4/5); with it, none.  The xM also needs two OMAP3 PM
fixes queued for v7.5 to boot and resume reliably (604ef0e4d9d1,
20ae98b36071 in omap-next).

Found and fixed with the help of an AI assistant (Claude); I reviewed and
tested it.

 drivers/gpu/drm/omapdrm/omap_plane.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/omapdrm/omap_plane.c b/drivers/gpu/drm/omapdrm/omap_plane.c
index e3f60046afcc..ba0008660e58 100644
--- a/drivers/gpu/drm/omapdrm/omap_plane.c
+++ b/drivers/gpu/drm/omapdrm/omap_plane.c
@@ -208,6 +208,7 @@ static int omap_plane_atomic_check(struct drm_plane *plane,
 	struct omap_drm_private *priv = plane->dev->dev_private;
 	struct omap_plane_state *omap_state = to_omap_plane_state(new_plane_state);
 	struct omap_global_state *omap_overlay_global_state;
+	struct drm_plane **overlay_map;
 	struct drm_crtc_state *crtc_state;
 	bool new_r_hw_overlay = false;
 	bool new_hw_overlay = false;
@@ -250,6 +251,19 @@ static int omap_plane_atomic_check(struct drm_plane *plane,
 	DBG("%s: visible %d -> %d", plane->name,
 	    old_plane_state->visible, new_plane_state->visible);
 
+	/*
+	 * drm_atomic_helper_suspend() saves the plane states but not the
+	 * global state, so after resume the plane state can still hold hw
+	 * overlays that the global overlay map no longer assigns to this
+	 * plane.  Drop them: a visible plane then gets overlays assigned
+	 * again, and they are not released a second time.
+	 */
+	overlay_map = omap_overlay_global_state->hwoverlay_to_plane;
+	if (omap_state->overlay && overlay_map[omap_state->overlay->idx] != plane)
+		omap_state->overlay = NULL;
+	if (omap_state->r_overlay && overlay_map[omap_state->r_overlay->idx] != plane)
+		omap_state->r_overlay = NULL;
+
 	if (!new_plane_state->visible) {
 		omap_overlay_release(state, omap_state->overlay);
 		omap_overlay_release(state, omap_state->r_overlay);
