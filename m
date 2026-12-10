Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937781;
	b=hbYU7OpomVmUmGWwmxO2r7Gzjd0isOFAV9duTEShk02drVUDDb7lytd+7fsSOYeoPI6r
	 4yUOfMfk+Ped9WriEFj5854SxKifIkCZ9egX3F5eiSjmtteCHpN3WZpL10hZotkIVxOKp
	 QrRbIUjh8ZaXhBVcSlb+B6ssHFZToUiD3WvySctTxiA9EyIt0J57uXLY26QH72H/kCRcq
	 v02YHkzL/AR2Oj9zZF3OKmeg67Mv9kRApGmUo64qUmVepj2W7QW8zKtYepNanAf5yX3+o
	 aw5uFQ8kznx9P0S+jkT3r/LKeH/c4b3rkYLp6v6/mnqs58EPyM28rJO19lq9X0NePqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nAwdzx9yZ1AIAAQPlzysXb4Ijqt6KvYuJExBD9Vy6tU=;
	b=0g5q+h0yp2e38LOE+LSK7eJLutzzHCdXj2z40cDDI3qWlQiOapfFRNDpPx6lHWeDL8tI
	 pOQZU4sru46bBh6hnc+sFAwXCCwCsofhKgk+i/8VKSTTBW2+Yx/Qi+wxN49IU6SgOQ2v0
	 sXB92N55FpHZR/izJN8sacR3oys1477ZSnuXM+w+Aic7e57lNzpYUgbBgpkKfEj9hC8lf
	 E+P24SAl98h7jhJzi/fyaEPBq1t18FR2UrHWsxV55Il78F3hhyrvoMprsr6rYZ+BMVB5q
	 IZfLCcklFu3fu/Y0+ezS/kHVJiQbEBOesgIa+AQanYTYnP6506nzKXmq1OA1fw4oKhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNqdfcSN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B449A606A31A
	for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 21:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B449A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JNqdfcSN
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c505a0acbc1so1583066b.2
        for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 13:23:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937779; cv=none;
        d=google.com; s=arc-20260327;
        b=CJaMhrJgRE6Hw+EKwUltQVJqsQebAhxnld+CwNnYg8JmiKaYF5+snb+aqUyT1Wh03G
         68YyokdLSaYtEEL0HyqRnhykTFapIGM/p/77MKAcnpXj9srYhpDT6054CVLg4ap1dMBF
         opmKcAvhr+RftIVFSHPJDFmLVMsZMGmKQqCXDKVDiqThYt1XOuqn6n731rh8xUDH1ZDD
         jagqnSUOISZUz4NnhBi9Tcz7ZpPHqOPiK7XdH37+WzCUN1gbXczmFqInYnBzbQVzP20f
         cJYZAXZEkS0q8Dn11o8WIEsTJyy3oh9VYDdAUTcxPD05yWvXonqApdmauFCAV4EmK9JN
         SgDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nAwdzx9yZ1AIAAQPlzysXb4Ijqt6KvYuJExBD9Vy6tU=;
        fh=NlnJbEZ3q4GvSg8Lkh3zphPVgK/jEl5FaYVI9zd34Hk=;
        b=F6/aocWx/jTkzhvC5cO8HdGoPLky3GualT1R1ozehxEC/nBZtkWjzGrMLuWC122745
         4+BHDBf/6jlbxwktMn/+0d/oCqWMGVhIjcQlwMdTr2VZ1ooFlscP2HBvxNmn2HowQKlG
         upTfVNxYGcw1nNcjH2wodbhLmOB+/RIfD40pXs8+BVQdbkVcqJ982e0rD1jijuB2dXqH
         zeurLiAjz37jIWoORBfybn8QjGUmSsmIx8Md34350Yvl7QKlToHtImZTva6Ok+ZahYhj
         xPbCXkU8Sh6n8AQqBas9T0llp8IalSlkcnUbTiEnds+rJrEj0EUrV4aACy1U2XnNZS4p
         4Srw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937779; x=1797542579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nAwdzx9yZ1AIAAQPlzysXb4Ijqt6KvYuJExBD9Vy6tU=;
        b=JNqdfcSNkop08cJPXdQ4TOAF/f3cZ6iTtx9D8cuPWnWTO8cAaxcOVtThynYn/9LJpI
         ENFlPo8uNQYYav2arQ3EmeEjZgt+WTI99vFoqLvaejgcbnobP8u70/toy2Gp57UJ3QgR
         m1aadx+R11hPtpX3goxpPu/6B5pAeeVi45WThytG1P2PxppoL74qaoE7P1wzWL91rO1H
         81PT07RG/UgrubmPi1OFFL+5tVfjlrSFuyiyvHeQJGViijEnEwlZcMRlU3gQE9xtEXPe
         re/4R1Jc4zHIF48iZBOawfvnxpYiDa/TBwh6yKb8S4gzJhIv/93HlNCImRzwoP/IWrM/
         5JTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937779; x=1797542579;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nAwdzx9yZ1AIAAQPlzysXb4Ijqt6KvYuJExBD9Vy6tU=;
        b=Ko1ShJa1EsiyWBNgi3a5DACbmdvTn0tsPxQzQN4phUBHVdjMprPHM/1NRuITKHV99E
         hzFrek43O/k1+MBjSzy4HeK0dVGmwDDYZwHml/tess0o5uFSV97paQDc4vDEZQFgGHif
         ZCp2j23KDQWOCvqbkl5mP0AtcEHkPT0ZuBrkGssvF4RW0cb1TPxRrCnlnUZbsR8PJwEM
         BDovEUOcgc1e6NmAfPpPypfxIhqsdHrdE/v8H926ZPf7z9VuIHvJFKvg7zJxvoWjchzZ
         WjeFfYs+abYLm+iXbRip/hRDKDysC852/NlIAG4vXbKihCbc2OW3Tra/uZ48wbpkhIFb
         Y4fQ==
X-Forwarded-Encrypted: i=1; AL+hErE+uDd+j7N+B1X4z19ZM7iwDxbnCTU+L44+71eHkIjXN8YPet6LWJrQGAfzSR8ojraQAzC9dTnmSjPB@vger.kernel.org
X-Gm-Message-State: AB4q+uEcqvkLpCsAXTey/WESf05DY52HhhDvsILPhR/jI+u2CuN52u0D
	HNd3NYAE0reoVYIYhAFzNXD3bDrLo3E4i5w2ovAymfuNTC061vhu1mDJsUVpUk1exCLRbeFodn1
	56/VnUIh5MtdE1gGbsWyB9U3u8wMNxt0=
X-Gm-Gg: AZFdTZfQzeQlsJp0VpWQP+7YMN6U/nFSSIjonC8QFOne+3eoOaWX3UVNfRKEc/V8oto
	lAvEJpUcae8coQpPPjmuaMmPDaqFbaQtChlepCSdsnx78KNd4V3e/g/s2VYcB3OhYtIx+r4zDGk
	Cgbvzpu1FuogYnEgHgrmF5Epb5iJP2nw1jEBkav1oRLwan2KiZAUTH7rCu/nBGKUauSSa+oEcwe
	3dd+HNxBjHBdROWH6EbMixqFoqwBMVey9pnmnJfFu81c7UrXou2ZgSb2K60zOdXNIbi2huX1rH4
	TP00Sb4wOZciTztpGq3ZrzC+wK9oE/DCK2VtJ/c77hzX0yAoN/MDZvyRH9Dx1QSF8Xw6eQ2yIS+
	SmEt+vEvDkbPHksyBA0LvOJoHTJEKsxBgn5kZG/SEI8EedOz1i7Xx1fExAYwLM2rxGofvkxM=
X-Received: by 2002:a17:906:704f:b0:c52:3341:b4f1 with SMTP id
 a640c23a62f3a-c55d0ccf3d5mr32471166b.1.1796937778893; Thu, 10 Dec 2026
 13:22:58 -0800 (PST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
 <20261210-ti-omap-dts-fix-v2-5-4b0904c4688b@gmail.com> <20261210-healthy-tricky-loris-fdc2fc@quoll>
In-Reply-To: <20261210-healthy-tricky-loris-fdc2fc@quoll>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Fri, 11 Dec 2026 02:52:47 +0530
X-Gm-Features: Aa3M54rr6JgCdDCPHfF24ISwPrIjrglE_vb1-f6Zex7Hyep4nQSUlKzi6eT3YfA
Message-ID: <CAOWyW_74rf_Bju4+sxUfCKwY63U761GC1tN4qFFmbpq6Ezs6pg@mail.gmail.com>
Subject: Re: [PATCH v2 5/8] dt-bindings: arm: omap: document missing OMAP3,
 AM35, and OMAP5 boards
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
	Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, Mark Jackson <mpfj@newflow.co.uk>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-omap@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 10, 2026 at 2:44=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Thu, Dec 10, 2026 at 02:45:12AM +0530, Bhargav Joshi wrote:
> > +      - description: Incostartec board variants based on TI OMAP3630
> > +        items:
> > +          - enum:
> > +              - incostartec,omap3-lilly-dbb056
> > +          - const: incostartec,omap3-lilly-a83x
> > +          - const: ti,omap3630
> > +          - const: ti,omap3
> > +
> >        - description: TI AM35 SoC based platforms
> >          items:
> >            - enum:
> > -              - compulab,omap3-sbc-t3517 # CompuLab SBC-T3517 with CM-=
T3517
>
> This should be separate change with its own explanation.
I will split the patch with explanation and send the revision shortly.

Thanks,
bhargav
>
> > +              - compulab,omap3-cm-t3517
> >                - teejet,mt_ventoux
> >                - ti,am3517-craneboard     # TI AM3517 CraneBoard (TMDSE=
VM3517)
> >                - ti,am3517-evm            # TI AM3517 EVM (AM3517/05 TM=
DSEVM3517)
> >            - const: ti,am3517
> >            - const: ti,omap3
> >
> > +      - description: Compulab board variants based on TI AM35
> > +        items:
> > +          - enum:
> > +              - compulab,omap3-sbc-t3517
> > +          - const: compulab,omap3-cm-t3517
>
> Best regards,
> Krzysztof
>
