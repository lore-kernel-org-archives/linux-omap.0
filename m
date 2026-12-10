Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897067;
	b=fxUHXo29rupPG9fCMXoAgfG8uOd1WB717DOFvW5bRBksyDoPqJvQrEqr4+fmihXoPyz5
	 p5SnViVR23JwksjfNAs5aei3U2jSLLbA1hSuC4T0bKWnm8SaUqdLBNZtyWkQ96DHldX0B
	 c+yHjXOxXTxfzAZwMSqSuuU+X6ia5DGGmksU1lSvjL1sM0vN0gpV0UkKBjcfg/y0bE18P
	 mvwBCD0X4bWgRbwptfjee25w4mEJ4HkDsF8xL1RltEEz7eQyC2yPOVL3vwPpgx4NNY9/s
	 VMgSyQjDusVqdJILv5rs02Z/ss6yG/9R8mU7VNkqEKFFUed2aqzD90o6G/IxC9r2Reg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897067;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Jw5NL71D6KtZWtLK9di03bBDBcoVc9210p/4owHMScI=;
	b=YojtEKviIWDj4cgfFs/KC48fpO5rU+7X4rRty0/hmaD6hV7mtgBtrO3N1ePKpcIQI1hF
	 8SJsne9k5mt3y5xkM6Z+RQ2mTtsH1JX6KYNZKF9bm+IDk1pLvtVubPtN4PfL3PY28z2kr
	 9qg31+jl8znzAunMRg5uOngVkj3FenZjUwND5RV7Akjcjv2x5rB/+ohHq0ePOSP29EJy6
	 LWh3jRGxGLsn5HeLi8epYEJ6uQsq+GvAhatVjbv4CpU5kJcKjAmaF8aNONiPZw4iLVkF2
	 8oWD2TeIaP3JLGiMYz7jiKjrcSom6NnoJptyhE/Xr4i9x97+8jHUrtB7JHIpLDnDpTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=8xUcd4+n;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BE7606A6A7;
	Thu, 10 Dec 2026 10:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77BE7606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=8xUcd4+n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=Jw5NL71D6KtZWtLK9di03bBDBcoVc9210p/4owHMScI=; t=1796897065; x=1798106665; 
	b=8xUcd4+nA0Wx/F4tDDu3SptHAZai4Hf7IwhNBjjmldHR0MJJCxR/jRVLiFwhIdgV5iRPI3oSn11
	iywGrr6as8PO78SBkWTyMChwFaK8m/dK4orr6pf3g+RKJAVRs6qIvx4gslXd/n/6tNbdWA4UJO0eH
	5jUO9W4T3VoIbW5HBqmObvV1qYSj+y5lbwdrJgncMa/1ZIKn9R9/h7iw9z8RRnmg73xx5GrUo6fub
	OoiB3aaCyUB6cW+2KrcaPPIZ/VqhS3Wv89koyBltG22I5r8qWf5iMvlOu4IPnHBg53xU/19Ms0uTu
	YDwO7AvJZJlHFxd+nnigLJfjabUyJ194W6LA==;
Date: Thu, 10 Dec 2026 11:04:18 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
Cc: "andi.shyti@kernel.org" <andi.shyti@kernel.org>,
 "linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
 "linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>
Subject: Re: [PATCH 0/4] i2c: omap: Fix interrupt storms and overruns after
 bus disturbances
Message-ID: <20261210110418.0c55f5cf@kemnade.info>
In-Reply-To: <012bdfe979d7f120ade8894259b25cc6eb49baa2.camel@siemens.com>
References: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
	<axmwFl7xqDSX1x76@zenone.zhora.eu>
	<20261209210157.5a830e99@kemnade.info>
	<012bdfe979d7f120ade8894259b25cc6eb49baa2.camel@siemens.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, 10 Dec 2026 08:23:59 +0000
"Sverdlin, Alexander" <alexander.sverdlin@siemens.com> wrote:

> Hi Andreas,
>=20
> On Wed, 2026-12-09 at 21:01 +0100, Andreas Kemnade wrote:
> > > > =C2=A0=C2=A0 i2c: omap: Abort the transfer on persistent wrong-dire=
ction status
> > > > =C2=A0=C2=A0 i2c: omap: Never move more bytes than the message has
> > > > =C2=A0=C2=A0 i2c: omap: Fail the message on too much work in one IRQ
> > > > =C2=A0=C2=A0 i2c: omap: Reset the controller after arbitration loss=
=C2=A0  =20
> > >=20
> > > would be nice to have someone from TI/OMAP reviewing these
> > > patches, but the i2c-omap driver looks almost abandoned.
> > >=20
> > > I'll hold a little more to see if we find some reviewers.
> > >  =20
> >=20
> > well, Sashiko found issues, I was just about to add me R-By, but then I
> > found the Sashiko email. =20
>=20
> did it? Then I must be embargoed by Sashiko ;-)
> Didn't receive anything on this series from Sashiko up to now,
> otherwise I'd address the issues.
>=20
That is all strange. I found it in the web interface. I do not unterstand
the rules who gets which report yet. At least I am listed as Maintainer
for that file.

https://sashiko.dev/#/patchset/20261203080245.572992-1-alexander.sverdlin%4=
0siemens.com

Regards,
Andreas
