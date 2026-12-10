Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922476;
	b=E3A/q/7PtNuqU9Bd/nkbTdRjYBBV3FHBieE8+rDBRtXjYxUb2AfpSlT9UYHCQ1iCbt4/
	 GZ824mCoxs19lWxMZRvqbPpqjmIdAYQR9dzXTp3KnnsJZUyCOIeiVt+Y6boL6FP1194bp
	 BfovNkxpKG7lg9oM/fdSxnpFVwJXrRQWOqlcFstw/Zazb6sAQEZO2r43iUuJZub8BF2VR
	 DSCxqnBVRSi2Z9MS3QOowGV6SnK53hDZlGp5XxPa2FZGiGwhE8uOP6sfqVkeTg/CS81Jf
	 adgpBgMYtgNSq8nH9IX2wTAujJC6wUOox7kIvVHETqih564lAq0Meov9H56Dl8OGBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922476;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=9L2xtVIghE8TufZDeEr3eUNAtaJ9PT9QdpSqBD+xUV8=;
	b=NubgjXWRtnBixT33oPMOQUYWxkYFP3olo+LUjctNOsADNk3aHw6FIbei24dGPiuH6DlP
	 zckHn0R3kDADB38NtieXIbkl5YALO2dAS037EH1lI8STT9/87WNToHNpTQEkzf3XNQuAF
	 Kg/Sy7AROJJEvMTVhQx/XEXlNryQ00FvTS00cUL0sykx8HDGJ2FrOrwwU8HdirncGvYvn
	 tUL1IzqLw6fIWMCoEMGuugAd3tPKKcQrOVSR3w3HrcS29UItJ0Lqv8oLV0zoKqiaTdFem
	 22V6r3pARqQTLPWwFRv1/XuKRR/ssH8KjpMtJmkjuky/t4vfVsh/EqxQybHEYcn2VaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="gn/+6dud";
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923CF606A330
	for <linux-omap@vger.kernel.org>; Thu, 10 Dec 2026 17:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 923CF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=gn/+6dud
DKIM2-Signature:  i=1; m=1; t=1796922473;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LW9tYXBAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:ac+sU4Bi+rAYtAeDecAGmAyR4kvZ
   su9Z7V0QNVyq6sPz2Zlf99EO1qW25myW5QIyZbIE/eNwaF5VtwyIlobw74beQyet+IuF0JYDaJi
   JwFO2eKZeR9LdiLC+fb6bWtDkrE2BtmbhWLkOzOdDpH/p1yBxgkRvODgW44MYF/OunHxEzngu0J
   HfcCDxWXnoHUD13eOGhBBxREvV4AZKPMAJwCFhLqG5KKPX+7I2sk9TAnm7sdtqv58+C1iV/cx+8
   JrFFR8soaLocZ53Auq6va8vT8C4HthWaIwfkau09BsDUs64ki+Hrd+v+MoR+KTaYzWn2n8g2Xt5
   +rCTZn5rb8yxqA==;
Message-Instance:  m=1;
 h=sha256:
   aF3RPklRvdb3tXEblHdr4/K5KhmlA+hsGPsbw/DQezo=:
   VFbG/Y/mI2/TkLAouw5ZtQ6uNBmhwc8fnTBTwESNUjg=,
  sha512:
   8Jyhf22cCfqEeAW2VzJwvwcWowtyfJCEBgnFJVqE10gsyC8/13WixVb0COokvASdrLf/olFooxtWKr60EsdnPg==:
   98XJU9ygoXGOnkBJU2lOfLTohmRI6tggPwV6Hj63iiBP2JMTXLF/OnPGlUbULxAYb+06QThXvWPFDaSPEO9m9Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796922466; x=1797527266; i=deller@gmx.de;
	bh=9L2xtVIghE8TufZDeEr3eUNAtaJ9PT9QdpSqBD+xUV8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=gn/+6dudQgEqdL7laaBmLURneQ3iJL6LFDmUd7ZS8MBqh7jtOgjGiQ0vWCgJEZCc
	 a21V+Onyb80Jjzh/PIFVfomL5dDNvLMdTKknOmfQumqWyY4eZG8LXX3zOI+F1MUkJ
	 uIFfmNVWDIOwcpZ7STPd4m2GuuUB2V8tuJ+84tYbO/Jjhc5WZ7BDK7vSIVRdWBK/H
	 hbWW4qpOrWrF8z7gA0u/TD58F0Wz+aEmDDN4WcakBqprc7xZCo5xSCMEUHfUnDCGE
	 glKTtxHmv2y6G++9urgHxt6mphHdhKEq6NKXb0OPLtQfv6VSql5mKiU07MCscsVqu
	 VPP88lVqT8P2qxAi0w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MFbRs-1xeSVQ1NKI-00H68N; Thu, 10
 Dec 2026 18:07:46 +0100
Message-ID: <c34a9061-2398-4c5a-b14b-0c1cc4b29ae6@gmx.de>
Date: Thu, 10 Dec 2026 18:07:45 +0100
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
Subject: Re: [PATCH] fbdev: omapfb: lcd_mipid: Fix leaks of md and the reset
 GPIO
To: shyckless@gmail.com
Cc: linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261210-lcd-mipid-v1-1-a4aab16c4280@gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261210-lcd-mipid-v1-1-a4aab16c4280@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:MhFQpiJi+qB1H6sDSWeR0cE/wEN52A27amGjJuQuZUXIg4DRBPa
 RWmN5vBStRYtJ5NM/rLEtDI88ZTpIGUQ6tAT8xqkTsUWQdmzha+0Vemgs9DNfnr0lA4oCmJ
 csXruEfGwTtfghacJTX5UPow+O4zIhTIiExgGVq4JfiR0I9HyPbNUB9ofnpUWtqV+6j7FjW
 vLsZevkufhaQiG2Kk95CQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:tFgRPw2TQuo=;J1uXrq2lMbmCoNNCcueSszLyMB+
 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
 KhcewiY/0e18=

On 12/10/26 13:12, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
>=20
> mipid_spi_probe() allocates md and then gets the reset GPIO. If
> gpiod_get() fails, for example with -EPROBE_DEFER, the function returns
> without freeing md.
>=20
> The reset GPIO itself is also never released. It is not put when
> mipid_detect() fails, and mipid_spi_remove() frees md without putting
> it.
>=20
> Free md when gpiod_get() fails, and put the reset GPIO on the
> mipid_detect() error path and in remove.
>=20
> Found with a static analysis tool and checked by hand.
>=20
> Fixes: 767d83361aaa ("Input: ads7846 - Convert to use software nodes")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Compile tested on arm (W=3D1). I don't have the hardware.
> ---
>   drivers/video/fbdev/omap/lcd_mipid.c | 13 +++++++++----
>   1 file changed, 9 insertions(+), 4 deletions(-)
applied.

Thanks!
Helge
