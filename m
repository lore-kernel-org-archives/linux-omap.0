Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453503;
	b=RDQAoRkK4Y5yTyjSxM8svNwXTA3afhtsc5G/lQL1DB/19xG4mVdaSUSkqIOCkfLgMAfs
	 JaxixXFxpbi10Tt+JTJTApy7i0Iu30sO8v7zF0oIHz78Jje6Cg0jfo48w2Rl7tw41Ii0M
	 asAlmCWITAC1FGd0ni8D3XQuGsljbKOhS7UKtTVD2N06co8FaLadSN0hzsevxQv/BX1z9
	 5YTqNYEbvBxW3zITrK8w3Lmunb9hA+mqg+n0NYIlLbW0eac/CtPjBV8V59x/nnbu5+Swf
	 KNKdoIKjYVVevhJHDnASO0yjrOZaA7j9YNmKiu9eQg1X1rxTxOsz/VY+GHRb0lrEl8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453503;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Fbj5i2dL3fkEWjTVEnvRXLjGbVxXxBHtbcrk21CYtsI=;
	b=Losc/k7fjsCY6Mkkvn12Ko9az8B3vYwVEJkhEf/76LVBsjKsdQ8mOb7Nd3LccyURzlCz
	 mo4/XL65EaKAKFTbdqor8fAahsaSemvNljJhO5E68HnxbknrbGwWhtEn6XsaLh6z2DOwf
	 gwFhJZ6n7X0iGIwtPX8denHxWnwOBkVgId1zUWHmGOMrb+UCotPalt4XzqMb4kAiczMo/
	 w60j8A9BkAVRPeYQhxfEg6SkM2OagAzEiI72Fa9qcHR1Fl6yusSdUx8p8WPj2hT7IbGsW
	 jSD0R5yqabCo8MGo2AdmuELCL82A+C2oBC9687PdxcwcLHsrhnAxVfSmCoOASPsVX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=JRwD61nQ;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6E4606A682
	for <linux-omap@vger.kernel.org>; Mon, 28 Dec 2026 10:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6E4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=JRwD61nQ
DKIM2-Signature:  i=1; m=1; t=1798453500;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LW9tYXBAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:T+OvZ/3AE0XR4WY/LT7m9d9jQxJh
   Pc/yh5K1UlNfpz2M6sNRLNDZVBpNEzl+QwcXvVR4jynDEy7aq4XwO6d+QFFwPuCJA1Z5AZaaOED
   TPCNtLFArkGM3Aap+4nasZkbK8LYNxMMMaLpJwoA6wXPdF7q7EhLrM4z0YOs7ymDosctE3+CU4L
   YfwXeofAb3zfc7D5yGz4uxXV5xMpXQ/42ksqXBNrqDFHeHlITxryn0lZ5/UR4HakQOn/J9/G6pw
   f+lGrMCD+yxtJZzCv1Brm0SvVOUnBx9b7rky/9OysyWqd7U2Tvs7KsUaN+fjk5rUIV/SDJnf3zF
   6xhhWFtcq02Icg==;
Message-Instance:  m=1;
 h=sha256:
   r1qWtJ/wauL5hg/1jKv9U9NfD5w5EMP9dBOMzOwZBr8=:
   w41S2qGkKcGQMxqEs/uzJO6/AUraEatU7/+pqJ+QRDc=,
  sha512:
   txgeD1e1S1Jq/bmhJhoZ+6pBAceLQ+mgfTZ8QyjvwA26ZWDQx2BqQB3mUknYjQJ7eiIPlQBEak4jkE9ijScpmw==:
   2YG7PM8Oh2YgK2IvA4Bqev0BbEIka5E8Nm/3tp3cCA0kS2Iy2D7eIU2OzMl3uGffS9/XqGX78o/6MH8fF4SMeQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798453487; x=1799058287; i=deller@gmx.de;
	bh=Fbj5i2dL3fkEWjTVEnvRXLjGbVxXxBHtbcrk21CYtsI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=JRwD61nQGM6J2aebVJGwMKKGXkBnmuZSYrPpbo2mY4ReM3PedUuOXuWjcKqW/g8A
	 5HQ5En/6oSHgHGyWOKTkLDR5njKb1C/UUCNkA1H6E4vV9PqPAUuW/Ro7GkebNG2U1
	 2QN5SYqBBc99iGTF85rD3zVYM5X8jJmU3tNqzz3/N6udoA8F2yjkzxCk1zmhay/Ve
	 C4TIlTX4GnDC8NNuZImZU6pYafXBUo7n53FdWp70SimQWgWINkpWvuICxuEILRs7I
	 L8Y649/+mDtC6TEaHJopXxttXdpBzEznaQZ/2R4PufiS5J5YlJxNG2sGz6MH7SEXX
	 9rv/GNNF9QZEhrIVpA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N7zBR-1yLbdU0JAx-016GGH; Mon, 28
 Dec 2026 11:24:47 +0100
Message-ID: <721399ae-9673-4e93-bb53-68430cefde3d@gmx.de>
Date: Mon, 28 Dec 2026 11:24:44 +0100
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
Subject: Re: [PATCH] fbdev: omapfb: Request memory regions for DISPC, DSS and
 VENC
To: James Poulos <supernitsuasnowpee@gmail.com>
Cc: tzimmermann@suse.de, linux-fbdev@vger.kernel.org,
 linux-omap@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261228081652.222726-1-supernitsuasnowpee@gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261228081652.222726-1-supernitsuasnowpee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:dt6HXBSvq1b8CCV/kPenwn8hwoikW+i26U6vL5dh2Qa7a81HYiQ
 whozEFX9a4AO9UAPISBS551X+MEgqSmbCBBHQWXaZL4sDnvhB0MF+fgxqbTXT1XpYPfnWcc
 0ZHdIcGxl1OoTgYcMjV9DlLgHRLFVRREiCdWVMXTzSktG/b3SmXVmslHO6pYR62VrmqPrOf
 93NavR4tTUfouz+JPemCQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:0yw7qk3TWMk=;7w96HFoEaH5kaFTbTbiQAfHX/fe
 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
 w/I=

On 12/28/26 09:16, James Poulos wrote:
> The DISPC, DSS and VENC drivers map their registers with devm_ioremap()
> without requesting the memory regions first. The ranges are therefore
> not marked as busy in /proc/iomem, and a conflicting driver that maps
> the same registers is not detected.
>=20
> Use devm_platform_ioremap_resource(), which requests the region before
> mapping it. The mappings were already device-managed, so their lifetime
> does not change. The component framework releases them on unbind, which
> allows the regions to be requested again on a later bind.
>=20
> The register ranges of these blocks do not overlap in the omap3, omap4,
> omap5, dra7 and am437x device trees. The omapdrm driver already uses the
> same helper for the same blocks.
>=20
> Remove the DSSERR() messages, as the helper reports errors itself.
>=20
> This addresses part of the "Request memory regions in all fbdev drivers"
> item in Documentation/gpu/todo.rst.
>=20
> The code and this changelog were generated with Claude Code (Claude Opus
> 5.6), which was prompted with the text of that TODO item. Compile-tested
> only, on x86 with COMPILE_TEST. Not tested on OMAP hardware.

I really appreciate your work, but I want to have such code tested on
real hardware. Too often I had to revert similiar patches.
Isn't OMAP an embedded device? If so, then there are usually no possibly
conflicting other graphic cards, so there isn't a real problem either....

Maybe someone with such hardware can test it?

Helge

 =20
> Signed-off-by: James Poulos <supernitsuasnowpee@gmail.com>
> ---
>   drivers/video/fbdev/omap2/omapfb/dss/dispc.c | 16 +++-------------
>   drivers/video/fbdev/omap2/omapfb/dss/dss.c   | 16 +++-------------
>   drivers/video/fbdev/omap2/omapfb/dss/venc.c  | 16 +++-------------
>   3 files changed, 9 insertions(+), 39 deletions(-)
>=20
> diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c b/drivers/vide=
o/fbdev/omap2/omapfb/dss/dispc.c
> index cbe3cc545131..3c2c0c3423f3 100644
> --- a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
> +++ b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
> @@ -3902,7 +3902,6 @@ static int dispc_bind(struct device *dev, struct d=
evice *master, void *data)
>   	struct platform_device *pdev =3D to_platform_device(dev);
>   	u32 rev;
>   	int r =3D 0;
> -	struct resource *dispc_mem;
>   	struct device_node *np =3D pdev->dev.of_node;
>  =20
>   	dispc.pdev =3D pdev;
> @@ -3913,18 +3912,9 @@ static int dispc_bind(struct device *dev, struct =
device *master, void *data)
>   	if (!dispc.feat)
>   		return -ENODEV;
>  =20
> -	dispc_mem =3D platform_get_resource(dispc.pdev, IORESOURCE_MEM, 0);
> -	if (!dispc_mem) {
> -		DSSERR("can't get IORESOURCE_MEM DISPC\n");
> -		return -EINVAL;
> -	}
> -
> -	dispc.base =3D devm_ioremap(&pdev->dev, dispc_mem->start,
> -				  resource_size(dispc_mem));
> -	if (!dispc.base) {
> -		DSSERR("can't ioremap DISPC\n");
> -		return -ENOMEM;
> -	}
> +	dispc.base =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(dispc.base))
> +		return PTR_ERR(dispc.base);
>  =20
>   	dispc.irq =3D platform_get_irq(dispc.pdev, 0);
>   	if (dispc.irq < 0) {
> diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dss.c b/drivers/video/=
fbdev/omap2/omapfb/dss/dss.c
> index 3624a7fbdca8..172298a3cff2 100644
> --- a/drivers/video/fbdev/omap2/omapfb/dss/dss.c
> +++ b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
> @@ -1066,7 +1066,6 @@ static int dss_video_pll_probe(struct platform_dev=
ice *pdev)
>   static int dss_bind(struct device *dev)
>   {
>   	struct platform_device *pdev =3D to_platform_device(dev);
> -	struct resource *dss_mem;
>   	u32 rev;
>   	int r;
>  =20
> @@ -1076,18 +1075,9 @@ static int dss_bind(struct device *dev)
>   	if (!dss.feat)
>   		return -ENODEV;
>  =20
> -	dss_mem =3D platform_get_resource(dss.pdev, IORESOURCE_MEM, 0);
> -	if (!dss_mem) {
> -		DSSERR("can't get IORESOURCE_MEM DSS\n");
> -		return -EINVAL;
> -	}
> -
> -	dss.base =3D devm_ioremap(&pdev->dev, dss_mem->start,
> -				resource_size(dss_mem));
> -	if (!dss.base) {
> -		DSSERR("can't ioremap DSS\n");
> -		return -ENOMEM;
> -	}
> +	dss.base =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(dss.base))
> +		return PTR_ERR(dss.base);
>  =20
>   	r =3D dss_get_clocks();
>   	if (r)
> diff --git a/drivers/video/fbdev/omap2/omapfb/dss/venc.c b/drivers/video=
/fbdev/omap2/omapfb/dss/venc.c
> index ed283029ad95..c9082689cd44 100644
> --- a/drivers/video/fbdev/omap2/omapfb/dss/venc.c
> +++ b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
> @@ -806,7 +806,6 @@ static int venc_bind(struct device *dev, struct devi=
ce *master, void *data)
>   {
>   	struct platform_device *pdev =3D to_platform_device(dev);
>   	u8 rev_id;
> -	struct resource *venc_mem;
>   	int r;
>  =20
>   	venc.pdev =3D pdev;
> @@ -815,18 +814,9 @@ static int venc_bind(struct device *dev, struct dev=
ice *master, void *data)
>  =20
>   	venc.wss_data =3D 0;
>  =20
> -	venc_mem =3D platform_get_resource(venc.pdev, IORESOURCE_MEM, 0);
> -	if (!venc_mem) {
> -		DSSERR("can't get IORESOURCE_MEM VENC\n");
> -		return -EINVAL;
> -	}
> -
> -	venc.base =3D devm_ioremap(&pdev->dev, venc_mem->start,
> -				 resource_size(venc_mem));
> -	if (!venc.base) {
> -		DSSERR("can't ioremap VENC\n");
> -		return -ENOMEM;
> -	}
> +	venc.base =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(venc.base))
> +		return PTR_ERR(venc.base);
>  =20
>   	r =3D venc_get_clocks(pdev);
>   	if (r)

