Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612352;
	b=g4bAu70pNwD4Ms5SPT/KtPTfnDrqQMmJ/vWBVFImfve1BIzB1kjDF64+OK/sP/Wv0lfE
	 39PsliuJ6yzM3miAsj+72sVxyAkyWunTVSgC1jZ4LkfECpZu61CrsLelCqxCEoQMgQVzm
	 AWHKZHRnv+ey9G672CalsW1S9HbZlu3lYwOfsJyWkuj9aEQzbuDE0G6oDBx9qKfTAX5IT
	 K0tKjAblvG5wuZKbw4XYX8KYw7K2m13HH+Iv/5bnrvPlCFVW9dS5Uirupf/HSWInSmgwB
	 J0a8r7ZqMLpolS5JECmUqdbEc68wQKkYQ+5cxZ6pQmtnhjTYDx5q+1FDc8gZ5YmUV9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Hrd+LqlpJuYpXdjvFFkZbVK2CzJ7TsVbHdDsze4Fqzk=;
	b=tb5LwckE5BQQDGfyLllpB+7dejvm+wJVTYJnjx7mMTX6/xetL/RLWyvzQ4UU8IxDGmH/
	 48NZv5sKU11j5CyUSlFFq2AOhEidY5IFx0Al/5eIYBh7FzTi2rR05QBjEgP7VKcxCrUTH
	 kGB8udnTnEXEWZo6Lr/6dyUnRQ5u/kEWFtSjOtQpxNji+73p9cKOHq0foar4V/V8dFYuF
	 3mLF+bWRCZcSYJQ9zpipviaEiJWdRxMKETG5Sp/0XWS7Jxz/7pwbPiNb0TAZgzU0CIqVX
	 1oQ2wc+CR14eL8LizGD1YQn6akRW2wqMVrpNJa0GdFatD/bJQfNn1YBQyCkyjDMfxfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j+H47OJx;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE97C606A6A3
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 16:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE97C606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j+H47OJx
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1046401b3a.3
        for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 08:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797612345; x=1798217145; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Hrd+LqlpJuYpXdjvFFkZbVK2CzJ7TsVbHdDsze4Fqzk=;
        b=j+H47OJx+7t2ITUKBS9TD7xeY1yHOfyGP/E/6BnDUu7QcEE1FJdDMkJkno9G71fTby
         F7wMFnV0akWv7IG8nqil6gVafHo1nbBXhcW/+y4bjwszwf1Kid97wRO/CsKr2jXj1627
         eubnlVKxtMS/ClX3/lULdet1NmXmB1hXAPXP8ivMerNh4n1HOpOsHaolstHA+BCzga7m
         +u75SFcqXH/u0eZ/9HzgCTpkEs0uTUuljGvSL0P4XnQwd/eyB06MOS2BZLEfJaIbi2jI
         QvP6h4lNfaIuo1D1TOy3Gu+vvvT01HH81CEoc8zPz7KiRH9FVdRCzmlXnQazu33O8qcX
         rPBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612345; x=1798217145;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hrd+LqlpJuYpXdjvFFkZbVK2CzJ7TsVbHdDsze4Fqzk=;
        b=qZAeTluXmP6/5EEiTsarIdpx+qOyHCs0l1XvRHrlQejtNdk1bd7g13av7OcDAWisl6
         cahlNniW0nMfPC+3lzPerbQY6x7CmqscNLYOmMiyrRIIRUC+IBz27zbWoXxYXUumMWu8
         0hF4nlWAbwU50f/YVet4P+E3G9HgZ64UCMmz0i/fAmAKZODv7jrvGznsMv8+iP9Wb3ER
         sziC/guDawsu6BHZEuWQ3E5N+2biJWswsTeSzueUmBU/jx9tmAeqlHh6BYXw2mVfwMlb
         kU17CYT3n2dbLM5xdYWP9w7ewWlEl15bejvzKcCQFizix9encedv+rld0xMjRzrJ4C24
         Nwkg==
X-Forwarded-Encrypted: i=1; AL+hErFGPiTx9nmJERfFPR5Qpmhe3ZXxEh/lPWJl5dySJqJ1jKH6fOsrvbXxm5FHWdHBg4CXPAeC34XLJQfx@vger.kernel.org
X-Gm-Message-State: AB4q+uHawuLiO8A/2a+1cTJ/kuv87tXnWWBDDObz+BOieulPq7bUVE6m
	IdusjyO6wMe9urtKON1rF6tahcCCC/KGvDYFtrZ78y5T6fB3XDycQXjHk52R5GOV/+A=
X-Gm-Gg: AZFdTZcfby2PFPm056RQNrcYUd+KtHYr3T/BScQ5hr/kFRJSjxPrxWIpPKAyLH2kMAR
	gOPPz8TPJUr8lQsuaZGxU2UEz3i6R9Pf4bbfUJvcVnWBnJ5G3g8S2q58+KkGpspy04tiT/kv5kl
	FHqUZ/wo9DWSOwSX9WXlJ7lRXL8Fdjba/kaYDYang5QjcS+TXzecwp0u/rN/bCgKI/iqcJMpoWS
	u8FnAR81lnWDA9h8t9r42xpcPxivisogZ3CVgtLKk3uhIqRBYvOl7AFvB2vvd41w74PDRQF0wJ3
	F3PIsc80BPELEtDhJ/ft+8WIfrBE83ucFw7iOkx9K0hrTg4sEyJ5cw2QF0oPnO0hRv7x/SUaWZV
	7hUQ/kPdgsv0h0ZTFoDZUAt6Y6PQSTYKBz7CoBvkzJ/vdkcLczvoFXpBepn15RcqeVfXWjVeINP
	OcG5iuJOj4qGrXo6ZWjVS2tLpGTXHhUioUIQsCik5X73AGzFc0oog4XEl48lPmeTsxdWF+rtm09
	OsfCvN31dWiD8lP8nf/7v9VsZus8Tr+9iB5PSIi/eOSzgiBZRsiSdLsD3TPrmDWTJe9tgnmpf95
	uS7B+d6OclO0szbOKtZdQMl5TRmwtlGhg7wBDnHIyN9cur2S
X-Received: by 2002:a17:90b:4c89:b0:3b4:1336:4f6c with SMTP id 98e67ed59e1d1-3b96fe842dcmr4443113a91.2.1797612344979;
        Fri, 18 Dec 2026 08:45:44 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b98939d534sm2926395a91.0.2026.12.18.08.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:45:44 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Fri, 18 Dec 2026 08:45:41 -0800
Subject: [PATCH v2] drm/omap: reassign hw overlays left stale by
 suspend/resume
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-omapdrm-overlay-resume-v2-1-5a2ed1d7f3da@baylibre.com>
X-B4-Tracking: v=1; b=H4sIADRjJWsC/y2NQQ6CMBBFr0Jm7RiYiDRcxbBoy6A1luK0EA3h7
 lZx+ZL3318hsjiO0BYrCC8uujBmoEMB9qbHK6PrMwOVdK6oUhi8nnrxGBaWh36jcJw9I9WmVoq
 GQZUa8ngSHtzrF750O8fZ3Nmmb+1vCD/n/Jh2DYyOjDZ471JbLM3xhGIb6LbtAyOtUUWmAAAA
X-Change-ID: 20261218-omapdrm-overlay-resume-25b5882ff80a
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Benoit Parrot <bparrot@ti.com>
Cc: Andreas Kemnade <andreas@kemnade.info>, dri-devel@lists.freedesktop.org, 
 linux-omap@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4558; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=6qdP7PCdn4AdD2YehiIwuZIqBPKF448ib7muvwWqEv4=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJWM3T2Sy6mpOR0TUMVyzJ0gAmXMNq+fnnh+/e
 7IN1DkTdHSJAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVjNwAKCRBZNxia0/vG
 ZSHLD/9Sbdx8QqBhDiyVkKM/7O6BtlCMguGiuaO+Lr2AcSp/v705Et6v5bP1bnj0IOsjCcIyvJF
 vPzJkpFS0pS8DSswNYES+jA/W8YIp/BRZ4xeZWFL5TZ/iRxUt2G7hE0EacV+yBlZdLJ+foNXrL6
 DuccQ4N29OOYHQp927uv+G9yQUh8J2A/hiOb/vQBZte5Q1wp4m0yNWX5Npt8HnszNfHMkmU9Vx1
 HGR9ncCWMrtap/UqLj6VS5NRmQ/uVVrUpsxK6fHcYH1ZXXf08zm/EjWp1GhYLdtgnT9ZoCMIQMx
 STk68ZTEPSP8reuFAUX1Oqz3sCZS4yCUhkkypuCUpGghCaYRUjEvSQmHFyDGjcoqZ/DxOZYFAuM
 6aHaz5zlS+H/z5N8Tbr8SWGHkgpDwadsPgXETGX4RSzmLiCD1J+CurChCDxdhhQI+iqcBb3f2Kg
 b5RM+2pqpDXAIHPxe/6G/+oDT/LM7fxXRchhi7pjTqZ0IOZbEcKSMc08olaqNNY1z5Uem6PDTJY
 jXQMQMj1Y8PhkZeyt8KEGkGSB5yz9yKvxgtqy+gFzwW9M6qiokp21/22pxC7v+rUQyBDA6ZiBNf
 OXRKmLQuxaf4Vrot9KxHVwvFg8ktpkXrj/1bQaVhHLMiBLFA4JPMOHHsPsKFyEnW89ydFtOWloJ
 cmI1Yd4IJFePPRQ==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
but not omapdrm's global state.  Suspend's disable commit releases the
planes' hw overlays from the global overlay map; resume restores the
saved plane states, which still point at those overlays, and
omap_plane_atomic_check() keeps them since nothing seems to have
changed.  The map now says the overlays are free while planes use them,
and the next suspend warns when it releases them again:

  WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]

Drop the hw overlays from the saved plane states before resuming, so
that the resume commit assigns overlays to the visible planes again.

Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
Reported-by: Andreas Kemnade <andreas@kemnade.info>
Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info
---
Changes in v2:
- Drop the stale overlays from the saved suspend state in
  omap_drm_resume() instead of in omap_plane_atomic_check(), as Tomi
  suggested; normal commits are unchanged.
- Link to v1: https://lore.kernel.org/r/7hld5ql626.fsf@baylibre.com

Tomi: resume now reassigns every visible plane's overlays from an empty
map, so with several planes a plane can get a different overlay than it
had before suspend.  Is that acceptable, or should omapdrm also restore
its global state?

Tested on omap3-beagle-xm (OMAP3630) and omap3-beagle (OMAP3530),
omap2plus_defconfig, 20 rtcwake -m mem cycles each: no omapdrm warning,
all resumed.  The xM also needs two OMAP3 PM fixes queued for v7.5 to
boot and resume reliably (604ef0e4d9d1, 20ae98b36071 in omap/for-next).

Found and fixed with the help of an AI assistant (Claude); I reviewed and
tested it.
---
 drivers/gpu/drm/omapdrm/omap_drv.c   |  3 +++
 drivers/gpu/drm/omapdrm/omap_plane.c | 19 +++++++++++++++++++
 drivers/gpu/drm/omapdrm/omap_plane.h |  2 ++
 3 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/omapdrm/omap_drv.c b/drivers/gpu/drm/omapdrm/omap_drv.c
index 89a6d3b4aa6f..b2cd3b5f0765 100644
--- a/drivers/gpu/drm/omapdrm/omap_drv.c
+++ b/drivers/gpu/drm/omapdrm/omap_drv.c
@@ -847,6 +847,9 @@ static int omap_drm_resume(struct device *dev)
 	struct omap_drm_private *priv = dev_get_drvdata(dev);
 	struct drm_device *drm_dev = priv->ddev;
 
+	if (drm_dev->mode_config.suspend_state)
+		omap_plane_drop_suspended_overlays(drm_dev->mode_config.suspend_state);
+
 	drm_mode_config_helper_resume(drm_dev);
 
 	return omap_gem_resume(drm_dev);
diff --git a/drivers/gpu/drm/omapdrm/omap_plane.c b/drivers/gpu/drm/omapdrm/omap_plane.c
index e3f60046afcc..a75fb5bbc71d 100644
--- a/drivers/gpu/drm/omapdrm/omap_plane.c
+++ b/drivers/gpu/drm/omapdrm/omap_plane.c
@@ -43,6 +43,25 @@ bool is_omap_plane_dual_overlay(struct drm_plane_state *state)
 	return !!omap_state->r_overlay;
 }
 
+/*
+ * drm_atomic_helper_suspend() saves the plane states but not the global
+ * state, whose hw overlay map the suspend commit has cleared.  Drop the
+ * saved planes' hw overlays so that the resume commit assigns them again.
+ */
+void omap_plane_drop_suspended_overlays(struct drm_atomic_commit *state)
+{
+	struct drm_plane_state *plane_state;
+	struct drm_plane *plane;
+	int i;
+
+	for_each_new_plane_in_state(state, plane, plane_state, i) {
+		struct omap_plane_state *omap_state = to_omap_plane_state(plane_state);
+
+		omap_state->overlay = NULL;
+		omap_state->r_overlay = NULL;
+	}
+}
+
 static int omap_plane_prepare_fb(struct drm_plane *plane,
 				 struct drm_plane_state *new_state)
 {
diff --git a/drivers/gpu/drm/omapdrm/omap_plane.h b/drivers/gpu/drm/omapdrm/omap_plane.h
index a9a33e12722a..f0b84158cbda 100644
--- a/drivers/gpu/drm/omapdrm/omap_plane.h
+++ b/drivers/gpu/drm/omapdrm/omap_plane.h
@@ -13,6 +13,7 @@
 
 enum drm_plane_type;
 
+struct drm_atomic_commit;
 struct drm_device;
 struct drm_mode_object;
 struct drm_plane;
@@ -23,5 +24,6 @@ struct drm_plane *omap_plane_init(struct drm_device *dev,
 void omap_plane_install_properties(struct drm_plane *plane,
 		struct drm_mode_object *obj);
 bool is_omap_plane_dual_overlay(struct drm_plane_state *state);
+void omap_plane_drop_suspended_overlays(struct drm_atomic_commit *state);
 
 #endif /* __OMAPDRM_PLANE_H__ */

---
base-commit: 4349abc36a28204def69e83b241e1f9ba566a283
change-id: 20261218-omapdrm-overlay-resume-25b5882ff80a

Best regards,
--  
Kevin Hilman (TI) <khilman@baylibre.com>

