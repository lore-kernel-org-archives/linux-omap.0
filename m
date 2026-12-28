Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798498382;
	b=PtNKQdhL6eIvI8v8rv899gzhIXOW/vw8o3+UNTdsLXcoCZB24uiloUP7S8NBJoj6Iq/X
	 xkPfDQSEutUddXtCAZuOrLxatkTgtsig1xPXvizyoy8WaBoLPYUfICXaQNi4E6WsLiAat
	 O+wwecFmFflCjBA97Nst2MRIlxJcNKbYs6GJ1QOKo4j9Nv/9ugg2w01LROz7OoUIQn+j1
	 Mt+GH3khocVuG2zEacRF7VeGybIBPUoWvQyb0lGC+RlU3opzqDLVJovHoOng6t1+LrGtc
	 OJysttaB4u5BhonR9eot/2ePMsmCbOpdxNVgLvn1NQPv1JGL7j/4u+H6464L6dCgPRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=70Lp/8n3+YS3CEsRkV5gz2CzCV4Yc4/xALzoXu9kghE=;
	b=BZzjKm2r4fIvPMR3XFD2bhlkpsRZomGdzm7nNiSSCT8d5zVWd95tmTaVkY2rZWUWUOMc
	 WI+CHsr5D8+tYl1/5k6D9Ns3ZJhqD/6e6NGfcN0aAhDX8IgAhbpBV18H1tdjx+57/wFVa
	 UEXz85eRmdyBc2XCHDZI3cJs5Xnej4QZBwPl0fBEtD7YEwEiqaPoplZcAjIYEoZApomMs
	 M28czLO6KpkP3+aLCb+Vw5ddp9glIgKz9+Ng4+egEiAkqp3VLZ0LtwbzWYnd/rVfY1cGM
	 qLXAtcoE83moo3xz48Z/qLjcSQfi2DCMU3fPVHy69Ug+OQdk3786p8nJcWOi0kJxgjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s8pFlt/d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245E5606A335
	for <linux-omap@vger.kernel.org>; Mon, 28 Dec 2026 22:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 245E5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8pFlt/d
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3c31b235ab3so45171461fa.0
        for <linux-omap@vger.kernel.org>; Mon, 28 Dec 2026 14:53:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798498380; cv=none;
        d=google.com; s=arc-20260327;
        b=doEQcJRLnDBLZ76KQVqE1D0bJ9y8aOWbdRBFSWxc5fnxt/gc97UgKUm61OFwWjVttV
         yUzMaAgHdxNMJb+Eiyv4sAoxrT+BMyDkwM8dNAiinedOV4pWdGf/ZrXZNAAkBrHYG+a1
         /LN85sk+IrrSOU6JoF6F1TOwyBLqHq86OWU7PQsUonLESICbrBvc808nn1yTPtVyyskb
         M54f+mSmkg0D17xI+iMKkDLgEonJ3Y+bVCmfykJ4pSHy3iHTUZK+NIHU0YrVh3PWuRVO
         MnP4pNvj+p4vZ4XRbYCWmEM2iACPQpMOFmiGizL80DZ4GzmIURcfQvv2BBrPgQhRe4U/
         2vww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=70Lp/8n3+YS3CEsRkV5gz2CzCV4Yc4/xALzoXu9kghE=;
        fh=xx2R39ea/YJhTpulSJ7NEPsYtr7ypqYN1OzVg6/PDdg=;
        b=aFAeUkYLu/Wzcvs1mn08s9I3JBRJw0ee6R+wZmONrgeg0UZdQd9gITVJ2qKKAZ0xPb
         msV4YR/J9b+ZP2T/546EYMkvKtTHOMnKiaptpQKOWV1j87ZXj+ES4kxHefvFgD+0a9Rl
         e670q98GrL0SEMKuwn8WRXQ6g2eizDkqCswZQuXcGxUNUv28xipFe5PfMmn1JAwhOysm
         BG6tu9t66UQ5RiRS9eRZLBrR06aiKGKAJZMXwlOP4rfR4q+ti474BigCldsCvEJownFN
         E0/3HTE/LOkl7KrrVhbX6W3UYiagD1dyHDsCnAcFZVl9PA0z+pwy/tTTwo/mkqEqZFVg
         tIug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498380; x=1799103180; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=70Lp/8n3+YS3CEsRkV5gz2CzCV4Yc4/xALzoXu9kghE=;
        b=s8pFlt/d8wH+rSwjK6WZ7qBow88+1GKV4Txwg1HdPtLvu53i76lt/QIkNd91qnLbJZ
         gxNdEtPDujISsG4wumV1/MQ7dCF9tpwkkBjDzmKJ3QObc1BbDCLh48cBcym1kRs4q4WJ
         zCjoN/djHwboRS9s8sqRfhWIUni0RG2OYHuEYtjnQyvVyiQvJM23K2yKV3isOqsww3x/
         Hb0dP/4RhR/ovWgfogyFhx2majJnh7/J+zoEi6lmBze32L7UGisd9TPsKYgzku6hZtQn
         hZDyf1MlZcRDwbMsoGv2TK2s+rF6mCaVTI51CFCqjpTSdOSTZYjUD+dkSogGhKa8lGjA
         eiJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498380; x=1799103180;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=70Lp/8n3+YS3CEsRkV5gz2CzCV4Yc4/xALzoXu9kghE=;
        b=MdTu3KNfMt+koLSsdSEp248+lE5a9zGbIF+SAEs/e1Ps0aNd4fZgH0cFIaVdBtBPf8
         K+ehLUWMBHgXyP9uU6ZkjB1hG0wSYHPfIUTdmUFI18DbYlsDj7uD3iDV1+/J3pQMfT4F
         1YTAWxTjUG49GtY42EtQ5rO50SExIeUkAam4yR4Z9+SOpMM/D/7wjOumuXman82qRn9q
         I3UH7UdeMnKq/SimZwxSXzGgJKjVJXrqRPtGxYkNu7TIEqdoTV4ol3eHKaLUMxmz1i1E
         HdOpVchXpK3F0DlCvn5IlITFqsRs547S/q3Z+aHVMyGigWhtq72x/E7FSruJu8SAZcFW
         PXIA==
X-Forwarded-Encrypted: i=1; AL+hErE8WtuBYNFtKvOyheqXhFazI6PTq28NGXiM3uii3CcvL+9tpNkgKOa/ZgeM+tQ+vtCBE5khD/DNl7aI@vger.kernel.org
X-Gm-Message-State: AB4q+uFR7qPPXImH5fUWIbRjQpvGzQ3uQ63rZ5vTtPIFOgcs1wKAS+7/
	r+3qhR7c2QVm72oXUVf6N2wzGl/HxrLh+/5sD54Un7Tca2y3LmNTLLUe39dA8hRFeM+YicgwtKQ
	YBnXAknQDjhZUIAp7x4GgtHzi2+TNGZE=
X-Gm-Gg: AZFdTZdhuRmF/AsZXykk4iXJj4bUD8DaETgHRTrk+VuCSIsgv5CczIBOlny9ZWDVQ8A
	zhZDF5I39UTlQLLjMOGuI6tdRiRUHiyORa28E04jviEE80ytVtRxVChZEoz8bxBc2YO7ToVlVc4
	A+F0eVv40f15WcQNcatVnfXs8UQyeLiivrxgvb+8nBt5KOppz904tTVxKR1j8G9u/d9xxyE9eEx
	tQw/ppk7JcZvO8m+oWD9QViKpoIL0OCmIzpzXnGDbPyQ4QH8MfGHJRbEQR2txBFS0jhi8mREZ19
	+hZzMYtwPT4y59nI3PAMsI4U+yr//yWBwc0f+AY2tHf0oz+uWGYZW4kqf5xv/wySsGY5Ru2psFI
	rJ4BIXxvg1vbveZyjE7aGhD/hYUrbpvswH82XH4Mk0aZPepDR7BnTCOR8p1treyj1+G5x4QQB8l
	ugR0Yn0NFC2262Qg==
X-Received: by 2002:a2e:a98d:0:b0:3b8:71a0:72d8 with SMTP id
 38308e7fff4ca-3c1efa31233mr45197451fa.11.1798498379916; Mon, 28 Dec 2026
 14:52:59 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228081652.222726-1-supernitsuasnowpee@gmail.com> <721399ae-9673-4e93-bb53-68430cefde3d@gmx.de>
In-Reply-To: <721399ae-9673-4e93-bb53-68430cefde3d@gmx.de>
From: James Poulos <jamespoulos113@gmail.com>
Date: Tue, 29 Dec 2026 09:52:47 +1100
X-Gm-Features: Aa3M54pFksa9GZ9Qd5jS6Axx5Pr5dE6K89GsTgbRp5wsF3wXFnLiS6tMEslYtkc
Message-ID: <CAL=YPnUJVaMH23dNdbd+WXk3waKwqAqos_Y+YhBOLpjssQzSaw@mail.gmail.com>
Subject: Re: [PATCH] fbdev: omapfb: Request memory regions for DISPC, DSS and VENC
To: Helge Deller <deller@gmx.de>
Cc: tzimmermann@suse.de, linux-fbdev@vger.kernel.org, 
	linux-omap@vger.kernel.org, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

On 12/28/26 11:24, Helge Deller wrote:
> I really appreciate your work, but I want to have such code tested on
> real hardware. Too often I had to revert similar patches.

Hi Helge,

Thanks for taking a look. That makes sense, and I'm happy for this to
wait until someone has tested it.

> Isn't OMAP an embedded device? If so, then there are usually no possibly
> conflicting other graphic cards, so there isn't a real problem either....

Agreed, I'm not aware of any real conflict. This is only a cleanup for
the TODO item, not a bug fix.

> Maybe someone with such hardware can test it?

I don't have any OMAP hardware myself. If anyone on linux-omap has a
board running omapfb (CONFIG_FB_OMAP2), a test would be very welcome:

 - the display still comes up as before
 - there are no new "can't request region" errors in dmesg
 - the DISPC, DSS and (if enabled) VENC ranges show up in /proc/iomem
   (read as root)

If nobody can test it, I'm fine with dropping the patch.

For other drivers on that TODO item, would testing in QEMU be enough
for you, or do you only want these changes with real hardware testing?

Thanks,
James

On Mon, 28 Dec 2026 at 21:24, Helge Deller <deller@gmx.de> wrote:
>
> On 12/28/26 09:16, James Poulos wrote:
> > The DISPC, DSS and VENC drivers map their registers with devm_ioremap()
> > without requesting the memory regions first. The ranges are therefore
> > not marked as busy in /proc/iomem, and a conflicting driver that maps
> > the same registers is not detected.
> >
> > Use devm_platform_ioremap_resource(), which requests the region before
> > mapping it. The mappings were already device-managed, so their lifetime
> > does not change. The component framework releases them on unbind, which
> > allows the regions to be requested again on a later bind.
> >
> > The register ranges of these blocks do not overlap in the omap3, omap4,
> > omap5, dra7 and am437x device trees. The omapdrm driver already uses the
> > same helper for the same blocks.
> >
> > Remove the DSSERR() messages, as the helper reports errors itself.
> >
> > This addresses part of the "Request memory regions in all fbdev drivers"
> > item in Documentation/gpu/todo.rst.
> >
> > The code and this changelog were generated with Claude Code (Claude Opus
> > 5.6), which was prompted with the text of that TODO item. Compile-tested
> > only, on x86 with COMPILE_TEST. Not tested on OMAP hardware.
>
> I really appreciate your work, but I want to have such code tested on
> real hardware. Too often I had to revert similiar patches.
> Isn't OMAP an embedded device? If so, then there are usually no possibly
> conflicting other graphic cards, so there isn't a real problem either....
>
> Maybe someone with such hardware can test it?
>
> Helge
>
>
> > Signed-off-by: James Poulos <supernitsuasnowpee@gmail.com>
> > ---
> >   drivers/video/fbdev/omap2/omapfb/dss/dispc.c | 16 +++-------------
> >   drivers/video/fbdev/omap2/omapfb/dss/dss.c   | 16 +++-------------
> >   drivers/video/fbdev/omap2/omapfb/dss/venc.c  | 16 +++-------------
> >   3 files changed, 9 insertions(+), 39 deletions(-)
> >
> > diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
> > index cbe3cc545131..3c2c0c3423f3 100644
> > --- a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
> > +++ b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
> > @@ -3902,7 +3902,6 @@ static int dispc_bind(struct device *dev, struct device *master, void *data)
> >       struct platform_device *pdev = to_platform_device(dev);
> >       u32 rev;
> >       int r = 0;
> > -     struct resource *dispc_mem;
> >       struct device_node *np = pdev->dev.of_node;
> >
> >       dispc.pdev = pdev;
> > @@ -3913,18 +3912,9 @@ static int dispc_bind(struct device *dev, struct device *master, void *data)
> >       if (!dispc.feat)
> >               return -ENODEV;
> >
> > -     dispc_mem = platform_get_resource(dispc.pdev, IORESOURCE_MEM, 0);
> > -     if (!dispc_mem) {
> > -             DSSERR("can't get IORESOURCE_MEM DISPC\n");
> > -             return -EINVAL;
> > -     }
> > -
> > -     dispc.base = devm_ioremap(&pdev->dev, dispc_mem->start,
> > -                               resource_size(dispc_mem));
> > -     if (!dispc.base) {
> > -             DSSERR("can't ioremap DISPC\n");
> > -             return -ENOMEM;
> > -     }
> > +     dispc.base = devm_platform_ioremap_resource(pdev, 0);
> > +     if (IS_ERR(dispc.base))
> > +             return PTR_ERR(dispc.base);
> >
> >       dispc.irq = platform_get_irq(dispc.pdev, 0);
> >       if (dispc.irq < 0) {
> > diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dss.c b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
> > index 3624a7fbdca8..172298a3cff2 100644
> > --- a/drivers/video/fbdev/omap2/omapfb/dss/dss.c
> > +++ b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
> > @@ -1066,7 +1066,6 @@ static int dss_video_pll_probe(struct platform_device *pdev)
> >   static int dss_bind(struct device *dev)
> >   {
> >       struct platform_device *pdev = to_platform_device(dev);
> > -     struct resource *dss_mem;
> >       u32 rev;
> >       int r;
> >
> > @@ -1076,18 +1075,9 @@ static int dss_bind(struct device *dev)
> >       if (!dss.feat)
> >               return -ENODEV;
> >
> > -     dss_mem = platform_get_resource(dss.pdev, IORESOURCE_MEM, 0);
> > -     if (!dss_mem) {
> > -             DSSERR("can't get IORESOURCE_MEM DSS\n");
> > -             return -EINVAL;
> > -     }
> > -
> > -     dss.base = devm_ioremap(&pdev->dev, dss_mem->start,
> > -                             resource_size(dss_mem));
> > -     if (!dss.base) {
> > -             DSSERR("can't ioremap DSS\n");
> > -             return -ENOMEM;
> > -     }
> > +     dss.base = devm_platform_ioremap_resource(pdev, 0);
> > +     if (IS_ERR(dss.base))
> > +             return PTR_ERR(dss.base);
> >
> >       r = dss_get_clocks();
> >       if (r)
> > diff --git a/drivers/video/fbdev/omap2/omapfb/dss/venc.c b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
> > index ed283029ad95..c9082689cd44 100644
> > --- a/drivers/video/fbdev/omap2/omapfb/dss/venc.c
> > +++ b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
> > @@ -806,7 +806,6 @@ static int venc_bind(struct device *dev, struct device *master, void *data)
> >   {
> >       struct platform_device *pdev = to_platform_device(dev);
> >       u8 rev_id;
> > -     struct resource *venc_mem;
> >       int r;
> >
> >       venc.pdev = pdev;
> > @@ -815,18 +814,9 @@ static int venc_bind(struct device *dev, struct device *master, void *data)
> >
> >       venc.wss_data = 0;
> >
> > -     venc_mem = platform_get_resource(venc.pdev, IORESOURCE_MEM, 0);
> > -     if (!venc_mem) {
> > -             DSSERR("can't get IORESOURCE_MEM VENC\n");
> > -             return -EINVAL;
> > -     }
> > -
> > -     venc.base = devm_ioremap(&pdev->dev, venc_mem->start,
> > -                              resource_size(venc_mem));
> > -     if (!venc.base) {
> > -             DSSERR("can't ioremap VENC\n");
> > -             return -ENOMEM;
> > -     }
> > +     venc.base = devm_platform_ioremap_resource(pdev, 0);
> > +     if (IS_ERR(venc.base))
> > +             return PTR_ERR(venc.base);
> >
> >       r = venc_get_clocks(pdev);
> >       if (r)
>
