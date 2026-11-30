Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796070857;
	b=mwllsKnzmd9KnYX2gDOqOG4sGnNknXAsG+TFipfVX60iiEMV1rvVeeLTf0U/h3hgkHmc
	 6Vre0bbg/cGaeOykxGz9f9pKILgpjUbS0OdO3ExZCaj4/rN3w3VsqImjJwztPezjDkAce
	 eunGdWpDaERxcBywSIzQ6rjzRcAjDeqA4qywUezVZ8/iMY6WDhn+f3yBiSu4Udb6zrh+n
	 uzZn8fs/hiZ1zPGOBQh3XPiEWPHnOTRjHUMUjVuN2W0XMMztmpRyH6ePWj3bkD8juxOz3
	 s7Hd/SpM3nzE9DNDPL0ggKGQZqevCyZ2bt83yS6MlTK6yzjYGGMvsCSd5WT85FdDEJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
	b=NvCiVLJVFzYOXhOORW4Z0a0xfiVDYyoC1kdjob8F72YL3oUq72TRNBJdX/gDygTpDFj+
	 ivpCQ9Iha9XFOnyq6qULy7a//6KHuA9g68SQB6O7tu71GoaKWZX+0nFRtcf9HaOOyW+rS
	 ZGSQJRJsFztitqort5j/PJcCCA4DwvNnD+25lXb2uRD9F2hK4hKzTFFLM5Nss3a3Mdtsh
	 VffweApczTeF9sf76I0fAdt3PHRVFvtqSd534XmTlbWU8mjJqvbI5YuKGS9sjanj52Crb
	 a0i2CUYK2vj8FwlTo5MWeIBkn0CxMxb/STDICysqbjNHIEJGtehHCR1LPeFTtDmz1sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHqx4m9+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B49606A320
	for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 20:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8B49606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VHqx4m9+
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67c0bd676eeso7613045d50.3
        for <linux-omap@vger.kernel.org>; Mon, 30 Nov 2026 12:34:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796070856; cv=none;
        d=google.com; s=arc-20260327;
        b=OnhWBOY/ikg/r342CLlir3RcGNC1dc2E95fHg8wTMPJov10zEysIDlgI65a6y2WPmd
         5q63q652IL7jWtL0koHtQhlIG/lbMV5oJx1OMmf8fh5sPUXCkHCvLoFSOGOuV7lBWKEj
         JegbthcqjdIUrrsfdVmjTKxqkXDYwhxT2ODD/Fzvog/JcpTU8BcCiEcOYoeruWnHePLa
         xcP3RbsLgQMzu8n6wX0sYatyvIcO8rpUzrsUUh43uouC3BeJPUBKafyikBzinUEz66Xb
         wv5KKjBEqsTJWMW0NdoxMv/WuxG5vcoOL8T9lnH1ohdSQxzMldULU/p98Ur3iNGajMvB
         4uvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
        fh=xqwdm+4bEDS9Gsb3JlEYljLRsoruRO7wsB69fDKx9cY=;
        b=mtCq6DNF4k9m0UwBu2JHiTAtye4FwxlopEuKOxKLPxACN4i7iiYnAzC/xDL+wAX72+
         fReVIVUUZa43mlKWisbs2m59bA4GKxqg4QyyXxogAmfnFNYAHd5eUqHG7LYwLLb2Q/fY
         3RR1f69UUCfvVKrsfgvfJtxrlKLadAER3CJOjmUp0/U5mOoXB5OKFWQaK581wPkJs5DW
         VKtEuNHfP++5ZnY94buTW/eiei8nXP+PZYeqGpdN0h4HDJg6z6JB9YvVNW8me1ZSQkmO
         lgLL7s3EWS+7J9FDZwmepua8FMRf52gGv0Tex45QBEg823M00ZHYI6aaHXUyO+EPc9YN
         4meQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796070856; x=1796675656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
        b=VHqx4m9+mu63L/gNFhJ3XqykZ84rdjH9nJR8npwSz7MbnanxU553mtZYQl/xkXYFld
         kF5h/z3YAUtjQP9Q/H2vRU6c/Gb62vaXEzAv6F0U6GY8qxffYDxRY3py1Z2xhUYCAYsC
         eEwd7cTJkT7iYQUjX8SNSg5PjuvCwRtYxQNMp/NthqqpRcuPbaozr7vxYHWD7DbWqSis
         rigieELGRruzviJMuumPDkPcmMO7jqNUuqLFV74u9W/i73IBSQFKNZk3o6gvK38oje9/
         i0gHg8SFQMDZl6ri0yXPa5y+31TKzNir9IsaKppM2Ysky+ADuoWUAj9oFVgHpu2pgixx
         AZXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070856; x=1796675656;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Npdb+awPj/E7wopvo/A2y7wvWzGDpA479SeOyg+yUeU=;
        b=mPJQHIlwdrip9UwYzDcT31CdqIxcpyKhVVpB0w5QzFl5LBUWzknl+BU5BuL97kJKTc
         Wgkd2SJL/CxYCg35UMVFquAvsw7EsadmZJH05UvDi37b+FAeVGRB9xreVEv8UJKKvEub
         iX+9T22MCkaff56dvpaOAu/xul+4L02a8DDWzG09Xii3G+s9rdY2h7sPIwiVo9CKI8sp
         fVCaoW/QKaz3f1769vrCg0xjDDr2YLXAs0d7pGYrZ5j0BB7l1WPuksh42UxOKMnKhsuS
         ijsRBKkWBHubt63AAoVnWF8lAhLPtSkgmfLkh786auv8q3wWmniVSdE0oqFpLhUKs7jC
         YtWg==
X-Forwarded-Encrypted: i=1; AL+hErFQMkkNSyrtBHsfYnqqXTH9NxRIJGWKPzo+ddhb4XCuQUsP1iVniQL8+SuMqrCQNyfpMwdUx7qu690q@vger.kernel.org
X-Gm-Message-State: APuU4Z/5qkVQ9EJVTHk5TkYrjktbXoeKe0/zjGAqKAkwAZ0iMnEbNrWV
	QkBm/SPhUusAIpHPyCObSQdgr9NlV8BYiLPUd3iQkf+JJS9SRuu2W4ZxBKDNR+FhuZjrg3x6Cmj
	0ETekhGFvurN9m/4mYnWWi0KT3l4mrUk=
X-Gm-Gg: AZFdTZd/EuLUrRkJVr9Os8BvOre35yuc7/AugblZsE8L/y0g6qABr2gat5wP8pYwYad
	fGbMCo2YHRATgdtDwuU0qlgyn1vYyrxfkEtGbk8fucf6fD7YM4Fc8Fwe9Vhtq223tYXO3YNvTDL
	GYSqtcmq7c+Mv/WeoZV85hdofH4gsVjoxOlPjnUqToVQ22IwLv8k6x5FZ82cI+rlPIoFk/LTVoU
	2axOi28YgbYmp5fo1VMC61XoH3BE7X9JRAbNZ+AjdIdxUcq9j9f50TLDcXMp5l+Za5NXAy5aMYv
	pI5QeaQ5jM97LYjrHcpXh0oM8fueyNzaJRDbg0cKPLiMU0viEbLPoZHTgNLx+wAWYQY8b0kL0T1
	zoj+cbh7PIx7FJPsw7hxMAF/Gm8UlXktgQE+G5lwUNUSGuQvMKu+q5HYKI+XrxUp7GDw=
X-Received: by 2002:a05:690e:4511:20b0:671:26c4:3ac6 with SMTP id
 956f58d0204a3-67df43fbb7fmr10043610d50.37.1796070855473; Mon, 30 Nov 2026
 12:34:15 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127101915.1348807-1-a.s.protopopov@gmail.com> <20261130195911.GA249424@bhelgaas>
In-Reply-To: <20261130195911.GA249424@bhelgaas>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 21:34:00 +0100
X-Gm-Features: Aa3M54oRN6C0kjcWE1hHFLcYho2QDWANRvgyKxHbUdUEY51_KpbVLyyjtURDuAY
Message-ID: <CAGn_itz0tqcGeSwLE_4QnH1WcgPwXACzjucSG774j9p+tpZ0mA@mail.gmail.com>
Subject: Re: [PATCH] PCI: j721e: Properly check the error of a syscon lookup
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Rob Herring <robh@kernel.org>, Aksh Garg <a-garg7@ti.com>, linux-pci@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Simon Glass <sjg@chromium.org>, 
	Ye Zhang <ye.zhang@rock-chips.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 8:59=E2=80=AFPM Bjorn Helgaas <helgaas@kernel.org> =
wrote:
>
> [+cc Simon, Ye for possible similar problems in pinctrl-rockchip.c]
>
> On Fri, Nov 27, 2026 at 10:19:13AM +0000, Anton Protopopov wrote:
> > The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> > only when the property is missing (-ENODEV). On other errors it returns
> > an error pointer. The j721e_pcie_ctrl_init() function checks only for
> > NULL and passes an error pointer to j721e_enable_acspcie_refclk(),
> > which uses it as a regmap. Propagate the error instead.
>
> "Properly" in the subject is a noise word that takes up space without
> adding much value.

Yes, thanks, not needed.

> IIUC this avoids issues like a kernel oops when using an error pointer
> (-EINVAL, etc) as a regmap pointer.

I will add this to the commit description.

> There are only five callers of syscon_regmap_lookup_by_phandle_optional()
> in the tree.  wpcm_fiu_probe() looks right

Actually, I think it also stores an error and later dereferences it in
similar way. Probably should be something like

fiu->shm_regmap =3D
syscon_regmap_lookup_by_phandle_optional(dev->of_node, "nuvoton,shm");
+          if (IS_ERR(fiu->shm_regmap))
+                  return dev_err_probe(dev, PTR_ERR(fiu->shm_regmap),
+                                       "Failed to look up the SHM syscon\n=
");

> and you're fixing this one.
>
> The other three are in drivers/pinctrl/pinctrl-rockchip.c, which looks
> kind of suspicious, or at least too complicated to verify at a glance.

Yes, 2 of 3 look buggy. Should I send fixes for all of them?

> These were added by:
>
>   63113d4fce6c ("pinctrl: rockchip: Add RV1106 pinctrl support")
>   dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
>
> > Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-a=
cspcie-proxy-ctrl" exists")
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >
> > (Accidentally bumped into this while working on BPF stuff.)
> >
> >  drivers/pci/controller/cadence/pci-j721e.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/c=
ontroller/cadence/pci-j721e.c
> > index 822602836b12..fdae51e368e0 100644
> > --- a/drivers/pci/controller/cadence/pci-j721e.c
> > +++ b/drivers/pci/controller/cadence/pci-j721e.c
> > @@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *=
pcie)
> >                                               "ti,syscon-acspcie-proxy-=
ctrl");
> >       if (!syscon)
> >               return 0;
> > +     if (IS_ERR(syscon))
> > +             return PTR_ERR(syscon);
> >
> >       return j721e_enable_acspcie_refclk(pcie, syscon);
> >  }
