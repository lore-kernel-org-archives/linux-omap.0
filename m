Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796071618;
	b=U/egQyHAZvZy5wWxsIP1Cr8fbyie2fXpsV/ro+H4UvUAX2fxJ3dIqSS7pUfLsdibWb/b
	 XjuNkxKQ0aedff4zZpnkHJzLy25lzBhl9qfCvqhQsH3qVZ2GZiSQG9y2jyKVerZJ5UN85
	 Fwos0ocIcqxmOctPi/5eteA+UCl8ILdSl6IVymW/Se4jSPrwtEi511SGV1AFhzkb0NS+W
	 pETE6zbhhpy3MsnOjv0PiWFweEmGh/OqW7GyWPJ4NDoBvnYkyo6bBZPUGyTmTWLr3MfH+
	 AYZI4EIBcC5vUIZazTnya9ndYf8llAQ8QE4BLQUCMS6zNomJkPmlUER0KnTigvyGi1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
	b=Z3IyIvFTiTrCIM9h3koQgDeAOXf7jTiKH/ZfYPdqzdShx7T1PwsiHcsD9e/+dlwZSkMi
	 +0kCT4ZWja9t2IEIvgOLAX+Q/JxiFOd9Kkh7+3CMitJoMz1mVa6YB6boLnlBxrNv+Zn03
	 4c6QLtbjAhqnc0hNzc+5PAxGhDZbOl/3Xplm6SxMUvkQoaDFmXqj5jeFpSFn/QFpy+s+v
	 YiQ0fpnURS08uGMxg3Hpt6NQnC++kbFmlVl2fIvXwqBlbyD7pmpXdfmEFjewHsobhJOfr
	 UFMEf2OoayjzGXXIBRVR8si4sPYwBHwjJHE1Q9LI4LohUfaFwMSIC+tOh1RgjdiQeaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4Heqj58;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6D5606A31A
	for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 20:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C6D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4Heqj58
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-6767d92cde6so11896415d50.0
        for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 12:46:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796071616; cv=none;
        d=google.com; s=arc-20260327;
        b=pjZwJOnNBEVgvuyM7VsufH3n3nONU0/tnTIpAT5WS+yN/XHZP+IpwxzHrv6tdgN7oZ
         iOigJE1tEHDwslJY0gB6MMObuP7FsVTa5OSsnibgnsaVceT3m2rPCNn0Y0efA4DePqza
         xLNtWG1pu1RvcqraE8zPdEYSHyv4uI7gxxUGlRsig/Tf811X3v2uw7grCTcZLgfNg5PK
         SyJ+deyDN0+mne+F9ayrGOHVsp9Y+RHYsQnZhPU/D+7kh0q9ZMHezvH3gR9ZZK7qkv3O
         Fu417bb5xzGleMoxF8hUry2AE7d/uaA9Idj7Wv8X8c2gOTpjO6rqr1SlvwcJMD9svYwJ
         b8Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
        fh=V5xQKsj95xSrBdZ6jihhfRmT9G4OXliG1cdbhh+5CqA=;
        b=NeGjdYvWbCO4AgZ28fClWqnv4Yu2hUjOM4Thp5Ggkdr18FuQbjq5fw0gb+jCvaFT3W
         ijbXCv89qnIv3U5WRQxO3e92YiE09GwCLwQEKba9xp4ocvoMRO/rkHw8F3PUG7iiNc9U
         DAdoidf2Dfy5itd9EwxhOhxGm/kj6ATXQ0hj1BG4GE+2RnGuffAgsZddA/z4kFe9mR5o
         iznAYbn7QNyxQabdVCON0eD6Zgerwk7ryxzChGgf+XZMF52G+gCRHSbX9M/jeLW3pG1n
         /tliznoYibyP5PGKkiWHORn+VVf2Z8OlWDf/0uUcoPnVpK/ARxKijZCGQ+9YQWpucQJp
         1/kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796071616; x=1796676416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
        b=c4Heqj58OLOWnnWvQLlRVslGPnmbbjyptgbmNHPIACWf5shRJxgw/fToE2TRjLF5My
         n6xafyBSfWJthEjGjtvIT7tGzrc8cPM5/gigUcw+pyh9zDA2MDJvglt4U+JQeL4kdV/w
         6TZPwoi9PZFKa0wVRqAM/vDkSWOyOPwoUKu+5srYFPJ5vqAHXBaDkZQlbUfixUm9p2Hx
         wNB5/7BPomAfIfAPl539w3LccgzPaAx/Tnf0IrglYMW9aRbBVutnsTmsVlZYjL/4X5CG
         7HEOk6e5GVkkFCu3bQNqlOh1KGriSW4vbu5Yet01viu/RiBtbIJuUGxQFgf0+gAWxZSv
         cFZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071616; x=1796676416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J34UZwSY8MGo6YZvD2+Mi6TCibDeTLDB6hFioApGqT0=;
        b=twsdOwgPwwKKWXJSbI4UH/NCmTbxG6i7IUPw6gXTtV4GhfZ5dzmQo1A1PEk32pWXeZ
         BkiACldF3vhgYHSBbtTt+p5EkgF1MRIf67xgHoqcoVc1ndEWW5GvKBjOsxsmlSLRHGkY
         OdUJ5A60W27QNo7CZJQz7H4itT1DSCYkF3HiGtgrbGV7cloQ7po78rTbuPohI0Knz/7Z
         DK9bf7HkGqnD5ARpizPprabzczwz1LtiAfDEuVKXlnny7UeunZspDGjFoHLJ7bnQWe68
         jRLv8GDoXmQvXqs91BztuZ8w2l5QB1IdO881SRZcDgX8IfGz6ryDsIdoxdCypFylUkKP
         mO1g==
X-Forwarded-Encrypted: i=1; AL+hErFy1o+yPa36bpnGte2A+OCCSkO8ZIsANYRSy6voFT1wPVfc8BLP/FjJP2vEnJAXHL6W35wUzAEX/Mrl@vger.kernel.org
X-Gm-Message-State: APuU4Z+s6UZ34Vgu0zLi9XF0hsP0P4p1mDZSJSwAd1iJrO5gI9rq+OTb
	4y0v7Fi3ZqejBjRWIhH/X3bJRk+VvklsoaMWn6POcIr6tmJWcwjZeMV/dIJc62KX9GFuLy51Gr9
	CgCofcXN+AOswwFe11bdO5byO1wcJhck=
X-Gm-Gg: AZFdTZetBn0zmwYPqueDEtvNTMWZ5X1w0KhgRivqHLXE3xX0R7ARGiFHSAjurDm5BGi
	Ang51RjPR5o+xGWqtCTNNYiyEB8leKjSrGc+zBg91Bso+zPuvvsydrCek1u3FMH+DJ0DIcNGIFQ
	7ym3u/yD+9EsurvUINGqB6oQ0P6mny5yXYNx3Ni8Ms2/1YKkKt0K4J0UyhjoJH4U4ph0OoBBciZ
	CZEjC/4w6qIV36jYrWDs4IstTMseEhPnDw22A6ZDxyXw26AKp/cF80D/DvRrC63ets2vMxssEX2
	Gx/m8MQqyRAS95SdYjzg+2ThS/U1ie43Ynawkdl/A8Qmdebah5kGXCuC1f+GwgpzeDT/oH6nfKp
	FzuQEsSceo/DNJf2BrxnogeacPpHSN/MkhZWi6yaCrxpMRrp+pI7Bugp9YPqrokRYMvO2wDRp8X
	byDe7uWhv4DCJ0
X-Received: by 2002:a05:690e:134b:b0:67d:a6b9:dff with SMTP id
 956f58d0204a3-67df43faa4bmr17312138d50.43.1796071616380; Mon, 30 Nov 2026
 12:46:56 -0800 (PST)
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
 <20261130204048.GA368348@bhelgaas>
In-Reply-To: <20261130204048.GA368348@bhelgaas>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 21:46:45 +0100
X-Gm-Features: Aa3M54quOGZJ4pTcZEy_93GT1JprsJ5PFTwyhNEdnEyKsursgFioMXnmYUBnC9c
Message-ID: <CAGn_itwO87x6L-eQ_9v-1PvXmf9ncQTOB1BJApNqdD1SMJ08pQ@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 9:40=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org> =
wrote:
>
> [+cc Jonathan for wpcm_fiu_probe()]
>
> On Mon, Nov 30, 2026 at 09:34:00PM +0100, Anton Protopopov wrote:
> > On Mon, Nov 30, 2026 at 8:59=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.o=
rg> wrote:
> > >
> > > [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
> > >
> > > On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > > > The syscon_regmap_lookup_by_phandle_optional() function returns NUL=
L
> > > > only when the property is missing (-ENODEV). On other errors it ret=
urns
> > > > an error pointer. The j721e_pcie_ctrl_init() function checks only f=
or
> > > > NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> > > > which uses it as a regmap. Propagate the error instead.
> > >
> > > "Properly" in the subject is a noise word that takes up space without
> > > adding much value.
> >
> > Yes, thanks, not needed.
> >
> > > IIUC this avoids issues like a kernel oops when using an error pointe=
r
> > > (-EINVAL, etc) as a regmap pointer.
> >
> > I will add this to the commit description.
> >
> > > There are only five callers of syscon_regmap_lookup_by_phandle_option=
al()
> > > in the tree.  wpcm_fiu_probe() looks right
> >
> > Actually, I think it also stores an error and later dereferences it in
> > similar way. Probably should be something like
> >
> > fiu->shm_regmap =3D
> > syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm");
> > +          if (IS_ERR(fiu->shm_regmap))
> > +                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap),
> > +                                       "Failed to look up the SHM sysc=
on\n");
>
> Yeah, you're right.  wpcm_fiu at least checks fiu->shm_regmap for NULL
> before using it, but obviously the error pointers are non-NULL, so
> checking for NULL isn't enough.
>
> > > and you're fixing this one.
> > >
> > > The other three are in drivers/pinctrl/pinctrl-rockchip.c, which look=
s
> > > kind of suspicious, or at least too complicated to verify at a glance=
.
> >
> > Yes, 2 of 3 look buggy. Should I send fixes for all of them?
>
> Somebody should :)

Ok, I will send (tomorrow). Thanks for brief replies!

>
> > > These were added by:
> > >
> > >   63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl support")
> > >   dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> > >
> > > > Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,sysc=
on-acspcie-proxy-ctrl" exists")
> > > > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > > > ---
> > > >
> > > > (Accidentally bumped into this while working on BPF stuff.)
> > > >
> > > >  drivers/pci/controller/cadence/pci-j721e.c | 2 ++
> > > >  1 file changed, 2 insertions(+)
> > > >
> > > > diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/p=
ci/controller/cadence/pci-j721e.c
> > > > index 822602836b12..fdae51e368e0 100644
> > > > --- a/drivers/pci/controller/cadence/pci-j721e.c
> > > > +++ b/drivers/pci/controller/cadence/pci-j721e.c
> > > > @@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pc=
ie *pcie)
> > > >                                               "ti,syscon-acspcie-pr=
oxy-ctrl");
> > > >       if (!syscon)
> > > >               return 0;
> > > > +     if (IS_ERR(syscon))
> > > > +             return PTR_ERR(syscon);
> > > >
> > > >       return j721e_enable_acspcie_refclk(pcie, syscon);
> > > >  }
