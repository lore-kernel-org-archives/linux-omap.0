Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499435;
	b=A6QY6Q+k2GxWXn1vMnBQAvp9F+G4ezK/0y/Qz2bXucrNY9Rm94zOTcV3pFGX4SFQNLSe
	 GH9diAfyh1FZhpXXFSrjYyQicYScExA3yskvRls28HKY4A/SZeZQqIAmyTyHBi43JGxO8
	 DQiVGE5lnSGxRVMhxfVRh/Zs2f+1E66+t9ETuUu90CSaAtN+VIUo/YxTwssx8ZJtnR+61
	 4a7AKtQSN/xCnyd37VUsLD1eHlwgZ1TBUyZeLAZILKnY/K1c0v4Z408G4qmJrL3DOmBfN
	 joI8vSSurREbcvPAZCqtgzskx7LkN02fLbq/t1GQayiupuPObO7UilGdMtvsTNav8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499435;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=qNSb4ZyG0Mg1uXWJxyEHO6Wcw3OUp/+cH0qBrVdJvhE=;
	b=m8VnWCHYbHU1rhqODjZTUl9lmq9VaOvdW/sPLYRjAdpGGtUyit1wOpaNDw9cBIOxJqWi
	 kUtc4j4Ifp9wXWsiIfw9l/Va9CkQejSHpSmiAemyKCPBamwu1/fvyi8iVeDUCkYJYqdzp
	 MYkU9pQBWCQZFy9ktOJfypWiO821IJEVqp5pXor8gwUojj/hmfha6S71c07usnM0SZoIQ
	 K9aTMI7nsU7wM5J7vNBiNtAYWvo6yuBZ4Lq4OFFscsglCUKaCl+mSjwiuErWdFjPtnfGY
	 DKCsTyqIsbyg/e0FwLDWsACcqq/ryJnqPniSwwIDWqUve4tfabX12hLPW95cURdbwUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=hnGz+lr+;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BA1606A31F
	for <linux-omap@vger.kernel.org>; Mon, 28 Dec 2026 23:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56BA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=hnGz+lr+
DKIM2-Signature:  i=1; m=1; t=1798499432;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LW9tYXBAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:ZLKsTolpQ7E+UtESAzzhZVXirdwa
   RV8EvFi6f8dRbx63szRjKHDoRZvGdUTaG+ZdFic2dhQDoOJIVN8ZbIu8pQxP0anXuRjUvm0RtTp
   +Ydg1w5bsLTJ/FEPQU2m5IZeqipnMp8R7AbDsniIu3MfSCWZUKaR4xtQRu1RDRKbUhGer8JXOkt
   UnHfktg6SXdqpvyFbwmw+sN4MwYW21Y00WFwlLNvRRxtTHh6EgGMYnruFDCGVjwGDHnWGJvOV0+
   sneqnbgolbM51v/8ouSn9Dt1VqOjiiM42warl1SASJs1iDj23I30dpQIHhClSvdPW7zNMLZsSdJ
   dM/yq0VGjIStaA==;
Message-Instance:  m=1;
 h=sha256:
   HNxwG8lAWtS+Nrx1eF5AH+r3ypVPJLiqSGC3FMUAvKM=:
   j9g1aQw7vj5N2soJIlqUY0aHpv9ufnn6wlfjTYDMw4s=,
  sha512:
   3FCd8VXoHTZaLpzUlh461QZCqH0Z4kKrqkyYflG7lGAFLmtmN8Y2wB0DwCWIp/fV6N2U96M8RlA0aG6Vo8qB9w==:
   T7F/zFcli67GbsVaYawDc0sWLT2p3KXLDAkUMbKIMVCn1HpkkV06JTu8dnd2Mc+ozhcM6fZiSplXpN3Djn0k7g==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798499428; x=1799104228; i=deller@gmx.de;
	bh=qNSb4ZyG0Mg1uXWJxyEHO6Wcw3OUp/+cH0qBrVdJvhE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=hnGz+lr+LsHCvcUd0Hg8DzxNdFryybjhrsgbMv8O3du72O+PQ+IXZaoe4k4sOSr0
	 OiPmaH0Fc3sDep489oAyjUrPl68fBrRezAbCuadLy2RKaHacxxWKEld6484crAeW7
	 MWiOp6ANfrhMQ+XMa0oUZaVGJj0VhvHhtLuJnMKa5lf46b5YSg/xecpPNE4wbk+O0
	 jQhrwu8Fw2Nwcq3NF9PLoocVRhtb7zZHFiTI4dyNpPrF75NFCTapoWIftnKlhyeHN
	 LQhIhBA8sg9n1JkIq1k/t1voqnkq9Z4K0Fq79656iT6y4+WJuHCWhwQkAppc0rMb5
	 AncEFEzp1N2jOvkzaA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Ma20q-1xnjDr2fBs-00MtKT; Tue, 29
 Dec 2026 00:10:27 +0100
Message-ID: <3c1a487d-2e5f-4329-bbf3-62a7f08f28aa@gmx.de>
Date: Tue, 29 Dec 2026 00:10:25 +0100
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
To: James Poulos <jamespoulos113@gmail.com>
Cc: tzimmermann@suse.de, linux-fbdev@vger.kernel.org,
 linux-omap@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261228081652.222726-1-supernitsuasnowpee@gmail.com>
 <721399ae-9673-4e93-bb53-68430cefde3d@gmx.de>
 <CAL=YPnUJVaMH23dNdbd+WXk3waKwqAqos_Y+YhBOLpjssQzSaw@mail.gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <CAL=YPnUJVaMH23dNdbd+WXk3waKwqAqos_Y+YhBOLpjssQzSaw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:EIPPAxlmnE1RAhUorUjRNjxwasPmlZ9Wqsw29VH/BaflTTdOUcE
 boxJlwxi7ufbgQZu5p4J2vFfZoLbXa2q+mtvrwwDUr3O2C5npu3IaNi0RvGnFPk2gexghqw
 6rvwY9thLeLGuEUjUhw9MCJEgs1P212Xq8y8xYtrRljX5MNABkwzAMNVdt1DpSKezrkcgHZ
 VbfW9ctpvu/V5aarz6pew==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ZRqdqV5CdqI=;druCc+iZGOtmXP2qGyVu4g9xSZX
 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
 RgV6Rej6/3Euju7HSQz/5KN3

On 12/28/26 23:52, James Poulos wrote:
> On 12/28/26 11:24, Helge Deller wrote:
>> I really appreciate your work, but I want to have such code tested on
>> real hardware. Too often I had to revert similar patches.
>=20
> Hi Helge,
>=20
> Thanks for taking a look. That makes sense, and I'm happy for this to
> wait until someone has tested it.
>=20
>> Isn't OMAP an embedded device? If so, then there are usually no possibl=
y
>> conflicting other graphic cards, so there isn't a real problem either..=
..
>=20
> Agreed, I'm not aware of any real conflict. This is only a cleanup for
> the TODO item, not a bug fix.
>=20
>> Maybe someone with such hardware can test it?
>=20
> I don't have any OMAP hardware myself. If anyone on linux-omap has a
> board running omapfb (CONFIG_FB_OMAP2), a test would be very welcome:
>=20
>   - the display still comes up as before
>   - there are no new "can't request region" errors in dmesg
>   - the DISPC, DSS and (if enabled) VENC ranges show up in /proc/iomem
>     (read as root)
>=20
> If nobody can test it, I'm fine with dropping the patch.
>=20
> For other drivers on that TODO item, would testing in QEMU be enough
> for you, or do you only want these changes with real hardware testing?

QEMU is fine, but I doubt that QEMU emulates those graphic cards.

Helge


>=20
> Thanks,
> James
>=20
> On Mon, 28 Dec 2026 at 21:24, Helge Deller <deller@gmx.de> wrote:
>>
>> On 12/28/26 09:16, James Poulos wrote:
>>> The DISPC, DSS and VENC drivers map their registers with devm_ioremap(=
)
>>> without requesting the memory regions first. The ranges are therefore
>>> not marked as busy in /proc/iomem, and a conflicting driver that maps
>>> the same registers is not detected.
>>>
>>> Use devm_platform_ioremap_resource(), which requests the region before
>>> mapping it. The mappings were already device-managed, so their lifetim=
e
>>> does not change. The component framework releases them on unbind, whic=
h
>>> allows the regions to be requested again on a later bind.
>>>
>>> The register ranges of these blocks do not overlap in the omap3, omap4=
,
>>> omap5, dra7 and am437x device trees. The omapdrm driver already uses t=
he
>>> same helper for the same blocks.
>>>
>>> Remove the DSSERR() messages, as the helper reports errors itself.
>>>
>>> This addresses part of the "Request memory regions in all fbdev driver=
s"
>>> item in Documentation/gpu/todo.rst.
>>>
>>> The code and this changelog were generated with Claude Code (Claude Op=
us
>>> 5.6), which was prompted with the text of that TODO item. Compile-test=
ed
>>> only, on x86 with COMPILE_TEST. Not tested on OMAP hardware.
>>
>> I really appreciate your work, but I want to have such code tested on
>> real hardware. Too often I had to revert similiar patches.
>> Isn't OMAP an embedded device? If so, then there are usually no possibl=
y
>> conflicting other graphic cards, so there isn't a real problem either..=
..
>>
>> Maybe someone with such hardware can test it?
>>
>> Helge
>>
>>
>>> Signed-off-by: James Poulos <supernitsuasnowpee@gmail.com>
>>> ---
>>>    drivers/video/fbdev/omap2/omapfb/dss/dispc.c | 16 +++-------------
>>>    drivers/video/fbdev/omap2/omapfb/dss/dss.c   | 16 +++-------------
>>>    drivers/video/fbdev/omap2/omapfb/dss/venc.c  | 16 +++-------------
>>>    3 files changed, 9 insertions(+), 39 deletions(-)
>>>
>>> diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c b/drivers/vi=
deo/fbdev/omap2/omapfb/dss/dispc.c
>>> index cbe3cc545131..3c2c0c3423f3 100644
>>> --- a/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
>>> +++ b/drivers/video/fbdev/omap2/omapfb/dss/dispc.c
>>> @@ -3902,7 +3902,6 @@ static int dispc_bind(struct device *dev, struct=
 device *master, void *data)
>>>        struct platform_device *pdev =3D to_platform_device(dev);
>>>        u32 rev;
>>>        int r =3D 0;
>>> -     struct resource *dispc_mem;
>>>        struct device_node *np =3D pdev->dev.of_node;
>>>
>>>        dispc.pdev =3D pdev;
>>> @@ -3913,18 +3912,9 @@ static int dispc_bind(struct device *dev, struc=
t device *master, void *data)
>>>        if (!dispc.feat)
>>>                return -ENODEV;
>>>
>>> -     dispc_mem =3D platform_get_resource(dispc.pdev, IORESOURCE_MEM, =
0);
>>> -     if (!dispc_mem) {
>>> -             DSSERR("can't get IORESOURCE_MEM DISPC\n");
>>> -             return -EINVAL;
>>> -     }
>>> -
>>> -     dispc.base =3D devm_ioremap(&pdev->dev, dispc_mem->start,
>>> -                               resource_size(dispc_mem));
>>> -     if (!dispc.base) {
>>> -             DSSERR("can't ioremap DISPC\n");
>>> -             return -ENOMEM;
>>> -     }
>>> +     dispc.base =3D devm_platform_ioremap_resource(pdev, 0);
>>> +     if (IS_ERR(dispc.base))
>>> +             return PTR_ERR(dispc.base);
>>>
>>>        dispc.irq =3D platform_get_irq(dispc.pdev, 0);
>>>        if (dispc.irq < 0) {
>>> diff --git a/drivers/video/fbdev/omap2/omapfb/dss/dss.c b/drivers/vide=
o/fbdev/omap2/omapfb/dss/dss.c
>>> index 3624a7fbdca8..172298a3cff2 100644
>>> --- a/drivers/video/fbdev/omap2/omapfb/dss/dss.c
>>> +++ b/drivers/video/fbdev/omap2/omapfb/dss/dss.c
>>> @@ -1066,7 +1066,6 @@ static int dss_video_pll_probe(struct platform_d=
evice *pdev)
>>>    static int dss_bind(struct device *dev)
>>>    {
>>>        struct platform_device *pdev =3D to_platform_device(dev);
>>> -     struct resource *dss_mem;
>>>        u32 rev;
>>>        int r;
>>>
>>> @@ -1076,18 +1075,9 @@ static int dss_bind(struct device *dev)
>>>        if (!dss.feat)
>>>                return -ENODEV;
>>>
>>> -     dss_mem =3D platform_get_resource(dss.pdev, IORESOURCE_MEM, 0);
>>> -     if (!dss_mem) {
>>> -             DSSERR("can't get IORESOURCE_MEM DSS\n");
>>> -             return -EINVAL;
>>> -     }
>>> -
>>> -     dss.base =3D devm_ioremap(&pdev->dev, dss_mem->start,
>>> -                             resource_size(dss_mem));
>>> -     if (!dss.base) {
>>> -             DSSERR("can't ioremap DSS\n");
>>> -             return -ENOMEM;
>>> -     }
>>> +     dss.base =3D devm_platform_ioremap_resource(pdev, 0);
>>> +     if (IS_ERR(dss.base))
>>> +             return PTR_ERR(dss.base);
>>>
>>>        r =3D dss_get_clocks();
>>>        if (r)
>>> diff --git a/drivers/video/fbdev/omap2/omapfb/dss/venc.c b/drivers/vid=
eo/fbdev/omap2/omapfb/dss/venc.c
>>> index ed283029ad95..c9082689cd44 100644
>>> --- a/drivers/video/fbdev/omap2/omapfb/dss/venc.c
>>> +++ b/drivers/video/fbdev/omap2/omapfb/dss/venc.c
>>> @@ -806,7 +806,6 @@ static int venc_bind(struct device *dev, struct de=
vice *master, void *data)
>>>    {
>>>        struct platform_device *pdev =3D to_platform_device(dev);
>>>        u8 rev_id;
>>> -     struct resource *venc_mem;
>>>        int r;
>>>
>>>        venc.pdev =3D pdev;
>>> @@ -815,18 +814,9 @@ static int venc_bind(struct device *dev, struct d=
evice *master, void *data)
>>>
>>>        venc.wss_data =3D 0;
>>>
>>> -     venc_mem =3D platform_get_resource(venc.pdev, IORESOURCE_MEM, 0)=
;
>>> -     if (!venc_mem) {
>>> -             DSSERR("can't get IORESOURCE_MEM VENC\n");
>>> -             return -EINVAL;
>>> -     }
>>> -
>>> -     venc.base =3D devm_ioremap(&pdev->dev, venc_mem->start,
>>> -                              resource_size(venc_mem));
>>> -     if (!venc.base) {
>>> -             DSSERR("can't ioremap VENC\n");
>>> -             return -ENOMEM;
>>> -     }
>>> +     venc.base =3D devm_platform_ioremap_resource(pdev, 0);
>>> +     if (IS_ERR(venc.base))
>>> +             return PTR_ERR(venc.base);
>>>
>>>        r =3D venc_get_clocks(pdev);
>>>        if (r)
>>

