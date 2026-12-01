Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124311;
	b=b0m/XJ2qelTSUdXCGHACvlQ6bEKZeXDug2nbpAVbSzZDrEtTkMZjogK4hk2vAxSXbbr7
	 DX7mgwTDryB3CCtlx1boRqhcjYcL39DFVZubP0AyqpkMdyocn2uKaNI9HxZmZxQIGS90X
	 BEup/bx+qRQSL4cXkjNd13TQnzF0aVDaz6EdftWgQ0zWpeXABq4G5NpS0J0l+fXPcGZ3A
	 rYAql+sis2fnxmgQ3UhUt3LZhCbmRp0PeiY/617pHPY0J4i+x5GW0nbZRrFGg9AXZRLQ2
	 al/tKIJtKeBlXih6BHDAuOxwo6kb6jwNs1EK4KSXZ9ixUil4u0SaE7NjOQlQHwoV+ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
	b=tNLWLPE7o1sxM0ymOUTI56zNe6A+VHcbZ+jEFIsNuUi+hwJ8BntNKqVXWW+xrbyTKTRO
	 lyh74JaZJHHqlO9ViY3sWB/zrArXjTH1Qi/RcqEf3oFaGI7tdZTMjInZUFmouyY3GuJe2
	 YXHJu5P/f3BgaqP4UVApH1vG3wucsLx5zPNkXFRbNihR3nKnCrp4YXXuCulptVsIbREbK
	 fgPG3zv1a0TAJIQ0p+vhzPdSNFj8wTufCnxqGDNyLTDBhpcGDeBBGTFDEek3+gsU/BHE8
	 JLIsZDGXK4zx9EFoRzspL6aaKsRRlBuaIE1Q/htZjNCWdCfhB+4iHUbF2Tk9tf2c71w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWyj50Ls;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9291E606A320
	for <linux-omap@vger.kernel.org>; Tue,  1 Dec 2026 11:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9291E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWyj50Ls
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67583c777abso12250613d50.1
        for <linux-omap@vger.kernel.org>; Tue, 01 Dec 2026 03:25:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124310; cv=none;
        d=google.com; s=arc-20260327;
        b=qbT0VOkKYkwsINOdECMWWqcBQrjnb6AyJiKkO42kLXbEZcQFuDBJnB6pYhs4v9RylP
         1DAL8MX4lu4tmbGvSh3+0iO+y0AkjnoVKeUVfQi2H8VhD9Fq0vphHjM6BO9Vr2DMGsnO
         Jo7yA8r10y3RWDPbULkJB/OEUY1rRqq9GdnNX+yd2VIIek5g7sauhnhlfKrujszwgGr+
         jW/9VwCIKuyA5ZZT3PfkC9o2h7LL2k/LnYv76ZBffyoNS55jWexHZBuTRXovKLh0KKMd
         GjgJQB7xCnb9qp4x/mwx7/4jZVcV2Y7oM5/Pt8SNJChifWVIzTTOYCRcv4zQePPyGbmj
         XO5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
        fh=7Csgq4hotOrcTX/N9L9mzGiCw4Op7Tg3pn1ObZ5lc8w=;
        b=eIlIFJ+jgYPpYd6DQZ1OyGmnU/MRxg0DkwHHzPE6PnhxWx9WvfTE86e4LSMGz8m/IM
         HK+NalROyViUZGH34CArneo464qlgP753Ro8H8Vn4MDH6C7pOPWK4WsmwRaeMLQTx8oq
         nJYEhlfNnRd36uEJSni3XEDhY8XBHBYfZ9FYocNO9BPIGeOdvcdlb077BAtz0RZAnTWI
         Kai9c1aTEnbWuVHMj64ybSvKqt1c02Lo2IKICxN6+0rqWDDJJ4kB9eQll+6o3FwBuMBS
         I+4v2VX9H7v1nXoyGofSIXSbpX7O31gi1IOUANR271uQSp2/oXEiqiAhxl+JCfTl2vhX
         5Dgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124310; x=1796729110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
        b=NWyj50LspuDosWdz/ye18nzcGR6TKqV0NlOTZ4zvPCFuv2btzUizPgGcy0oTIPsWHm
         t1MMOhK8bu5++61Y/3W9v7bv0/WfkBrBOhxQMJPgudGGJCjlrfkyH+zABl9cxMTsCdNZ
         p34oGmwuJiKvN3vmv5ydaoah7ZWcfJl08GmpxWaS4qLjID4HD417/8vJfJcP55+PFh0U
         WG2UAsDVolqzTgZw8CJ/yl6KmjdyWnsVmMTc4Z3ML1hdbVB0eqa8E/eS5AqPzwr37Zch
         yNaIl9dUqAK7zSasqPZZuQgI6LIaEyzJyU9z1s7OvU5igfGdCgLylT5V9YMOZoCLlxN8
         bC8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124310; x=1796729110;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INmvP/zcfJmj5hsLZ/0Rwk+18fvRRlTNGyJAbGMavCs=;
        b=TyooN1IO03VKVyxewW9pN0l8Gp98h0RZ1ATr6zvlH7FIjfxYSp4NNBUYahtXvbIsOx
         kLwnFQNx4cg4suy4iudGKjqUtjY8ue74tOl8s9eY8kRfep+VRS6gOdTtYN4lClNDiypR
         hdNjf8+7R4dlHEeIfd8u2GJmcKuxHLAv1NqDfC+a+rBI8GBEh4PDKhP7hIjhZyaSjjE6
         AThVc9Q13HTCicNNNg8U0I7XVuwwHi7tpL3OaiC7YGO7YY6XE9eQysWyTfF12ZgnaB77
         yXtqkuckJHJVfDAqtR2KEmrg1GZet9PGmpuP6mceibLDkwi5P+PsRxmnk8u5UhPmqznM
         P63Q==
X-Forwarded-Encrypted: i=1; AL+hErGYEU9BpjFyK+0o3VE4fQm2Aiu7XPD2Xg1PzebxwFQ2cxL5HMD8sKjFotcl/fIm6pRjSSxk4pXx43uT@vger.kernel.org
X-Gm-Message-State: APuU4Z/lTiOid0VHuTD0hRE9UcHVhANafLX9lgboBhVFZ3041V3pWwZZ
	vTuMoJSfOPWC4H1DLaKvYqj+Z1D0TMY87hLPN7VKtyi/3hK9daJhpumhpqw8LrniFqRWvjmsUwH
	tR5A8HSzuCqIzdcK665U6BrurfAB+/B8=
X-Gm-Gg: AZFdTZcQVzoxjXrnnHqZZPp0tVCYVuF7ic4uoDhcuPq6gpox7iguuQHeosARBOZVaMP
	r2Oe18fq79d5W45aXLKUv83lWRZDFZAhSMLrtONK5yTA+RzhwrVtmd4FM01r/scJ38uwq1mGzzR
	AwVdDMQb5CMLH3Xa9o9h9xJMEBD7NM3qAwN6HYqua9uW8oJ9Wez1Hv6rphzjtEWAtB8wfAckRYM
	y6rApTeHJt38MufHy94pVWIFet+3bbUMRst3jc7pQV4OQwyI4sVR5vYGndUIjDDiYuSVIejcw0j
	8bjWcMiCrSsVQvCGyPykshNjoNkyzVNCZzneI9hwYewhyaXX8lKe4QsOOCD3X300EZucEx28A/0
	P2DkMu3ZuloWEdsJaXlEAJBz0JPPQl9PlvpN3YvSNycqRgnRlV345XcMDk3aI5rK9ot7F
X-Received: by 2002:a05:690e:d86:b0:67d:a565:a57f with SMTP id
 956f58d0204a3-67dec2bc8b0mr14227070d50.6.1796124309668; Tue, 01 Dec 2026
 03:25:09 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAGn_itz0tqcGeSwLE_4QnH1WcgPwXACzjucSG774j9p+tpZ0mA@mail.gmail.com>
 <20261130204048.GA368348@bhelgaas> <CAGn_itwO87x6L-eQ_9v-1PvXmf9ncQTOB1BJApNqdD1SMJ08pQ@mail.gmail.com>
In-Reply-To: <CAGn_itwO87x6L-eQ_9v-1PvXmf9ncQTOB1BJApNqdD1SMJ08pQ@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Tue, 1 Dec 2026 12:24:58 +0100
X-Gm-Features: Aa3M54r3IRX50FyYHpMyYJTcqSR14EzI3w4tzhP3ENPqaqgoBuW9a12fR17XuIs
Message-ID: <CAGn_itwuYHvbM3WsrEnams8jpkHwnPveBbrDLYguKA1MKSi68A@mail.gmail.com>
Subject: Re: [PATCH] PCI: j721e: Properly check the error of a syscon lookup
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Rob Herring <robh@kernel.org>, Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Simon Glass <sjg@chromium.org>, 
	Ye Zhang <ye.zhang@rock-chips.com>, =?UTF-8?Q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 9:46=E2=80=AFPM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 9:40=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org=
> wrote:
> >
> > [+cc Jonathan for wpcm_fiu_probe()]
> >
> > On Mon, Nov 30, 2026 at 09:34:00PM +0100, Anton Protopopov wrote:
> > > On Mon, Nov 30, 2026 at 8:59=E2=80=AFPM Bjorn Helgaas <helgaas@kernel=
.org> wrote:
> > > >
> > > > [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
> > > >
> > > > On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > > > > The syscon_regmap_lookup_by_phandle_optional() function returns N=
ULL
> > > > > only when the property is missing (-ENODEV). On other errors it r=
eturns
> > > > > an error pointer. The j721e_pcie_ctrl_init() function checks only=
 for
> > > > > NULL and passes an error pointer to j721e_enable_acspcie_refclk()=
,
> > > > > which uses it as a regmap. Propagate the error instead.
> > > >
> > > > "Properly" in the subject is a noise word that takes up space witho=
ut
> > > > adding much value.
> > >
> > > Yes, thanks, not needed.
> > >
> > > > IIUC this avoids issues like a kernel oops when using an error poin=
ter
> > > > (-EINVAL, etc) as a regmap pointer.
> > >
> > > I will add this to the commit description.
> > >
> > > > There are only five callers of syscon_regmap_lookup_by_phandle_opti=
onal()
> > > > in the tree.  wpcm_fiu_probe() looks right
> > >
> > > Actually, I think it also stores an error and later dereferences it i=
n
> > > similar way. Probably should be something like
> > >
> > > fiu->shm_regmap =3D
> > > syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm")=
;
> > > +          if (IS_ERR(fiu->shm_regmap))
> > > +                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap)=
,
> > > +                                       "Failed to look up the SHM sy=
scon\n");
> >
> > Yeah, you're right.  wpcm_fiu at least checks fiu->shm_regmap for NULL
> > before using it, but obviously the error pointers are non-NULL, so
> > checking for NULL isn't enough.
> >
> > > > and you're fixing this one.
> > > >
> > > > The other three are in drivers/pinctrl/pinctrl-rockchip.c, which lo=
oks
> > > > kind of suspicious, or at least too complicated to verify at a glan=
ce.
> > >
> > > Yes, 2 of 3 look buggy. Should I send fixes for all of them?
> >
> > Somebody should :)
>
> Ok, I will send (tomorrow). Thanks for brief replies!

Sent. This patch grew into two patches (the second is not related, but
fixes the same functions and sashiko was blaming my patch on this
pre-existing bug).

> [...]
