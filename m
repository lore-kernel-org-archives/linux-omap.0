Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564156;
	b=3ZJIMZh3Uatm2+a26XgVETOvWC6GXewWF8wZ3u08o5cvO5jrJI5HfhLcHDHwigyt1uV1
	 0D37AesEP1DTUgz9vKg1gRh+ZwcsffmtHYqvpPlRUdfXFzA7nvoe/OOLisLXTCykMJjXF
	 D1OOX4MMnXbo3SQCXPQ4+xQgD340Xad0zItxKrkhfyOZAPN4t/eK5lXpJZd7I/4KmIBB8
	 kTT1wnfULZldsQMX6x4p05PX7Q8h+takKa420edH+orv6c7ZtaYXX5NPJj+bitVBs8dXS
	 gKSmo3N95+YDQVYjxRYS+gbQ1ixLUEzUchkqfen5m3RZsVKpXp7CchkkMHUL6N8QfBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564156;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=4+rSU+uDnGcq15n+aSDn1fxQ3jr0/FCUE0skCx3iJVg=;
	b=1N5hN5cPNMUgD/wIqz8KbhbMhBvIFBeMnDJSIl5eQrfXNUwcOW/LW7VO5k7F0HQx0CuS
	 svl6ivKszOp7OZ+Ges9AjKQWaiRBUzSaMB2G5FLymGB1aHTm2NwMVYZHTJnaPyns9ptBd
	 oKq+vtmgR5Ll4vzz6DajpsCcGY036yYdjTreLv4R6xN/2YvLKJh0DmiMJj+l5BMYOir10
	 EWXboHwfjwyR/Q51cg+DahA6vLcUC2uTFzMzxHV3FlKO39nciUdPtN1UTNVic2+mjKm1k
	 YnfqXQkSg0RA5XJoN3qZmuWcQnQGQmZ1s3CF3qCmq6V7MQfGVoGMxUdONJg3Dke0pPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=PUbWQcel;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F56606A31F
	for <linux-omap@vger.kernel.org>; Tue, 29 Dec 2026 17:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=PUbWQcel
DKIM2-Signature:  i=1; m=1; t=1798564153;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LW9tYXBAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:ckz4Agaaoe+FyxV1hGkErjGg+aHW
   CV68kSjr1Zq1L3jXQuZepBimaOa/Mcy+tXdoUj8DgXPV3QzA3Myf7fAneLfV6NYP0H7WrqvyaO4
   wa5FuAcSklzETtRp/7Np+yRILWZdCkAU83IWp74SqHrEK0f+3opFjIKJkm9NKKROet17NtgJo+k
   XejRgeyiEEBhBFxQlQ2jYc6aS/BYeS4xk4M0YX/mIcmaTCTlYNAo9N/zbZq2nwH+yWbfYZEw4dV
   DT9ZoxCL4CuEsmikgAem65aZO7GD45qh5xVHPWS7v/hcWFCB5FIHCLwTo2iBtx0QLD5gbdqCv63
   nXAhCEbtbOtb/A==;
Message-Instance:  m=1;
 h=sha256:
   GPtH5s5QR0zJLuoACIgP7K8FL5Kk6OReVWwChmvCqvs=:
   1o1v5OxBwGUwOpmTAw1dwN65WrMgdxHzR7ZYmwPltNY=,
  sha512:
   Bl+Gi2NdIMJl72bZy5EH5Juj5+5qlxlBUs0u1mZJxGg/T/Ssvzrhual9jOAPlVnpy5nmz8dEBob6o0Z83VjSHw==:
   V1Vs4tmdX0pD6SD8xiSLvx/RwPCckbyoJOCKSHhmtJt3ubem41kews4y3NQM2RpMW7wIFGPukOFnhxTLgVNRZQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798564134; x=1799168934; i=deller@gmx.de;
	bh=4+rSU+uDnGcq15n+aSDn1fxQ3jr0/FCUE0skCx3iJVg=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=PUbWQcel+U6N7Alh9noZDbhBIcRvDyg4lX8afUNyaTcKO5XyUUk8XL7Al1oSfTkG
	 s8s7+FdtammW92I57WdVc0sQ29FVqda6caLa2OQrWm8fOhregQXEo0M9zpqScd7fh
	 l5Gv5x6GneL3kAPXkufSj87gfhXFQlzrVWUIQvvyeFTf0cO7F7/A7MULMunRiXban
	 3t9JsyqEP0QMHxRkBHbB+F1gce9KNNP4j6riZq5lPct2br/3YJtnVDFIwpgjvKNW+
	 Kj4Bz9ZH5YiqgYW3pwkCYsy7wTBVIH8+T3EvCmJ0QNGUvLQ81DjbH0HcFe+6/HT7d
	 7YazlIK+qAehs7pPpw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MAwXr-1xbfjT2QBd-009ayR; Tue, 29
 Dec 2026 18:08:54 +0100
From: Helge Deller <deller@gmx.de>
To: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Shahak Morag <smorag@akamai.com>
Cc: linux-omap@vger.kernel.org,
	Arad Cohen <arcohen@akamai.com>
Subject: Re: [PATCH] fbdev: omap2: take the mmap length from the pinned region
Date: Tue, 29 Dec 2026 18:08:52 +0100
Message-ID: <179856410466.13251.6570076171804989329.b4-ty@gmx.de>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229-p-21-v1-1-1ae98ce64fea@akamai.com>
References: <20261229-p-21-v1-1-1ae98ce64fea@akamai.com>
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
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:h9QdTuaTcpUJE9UvMc0pNNuM3IChRPQLnAnsOYUNQRsbmgOCZ35
 P1rWIy7fZRKtjuR0sntzCB94QbI1ktCf3EFwfHx27VR4pxHC4fAANaJ0gSC0SBghfYevKZ8
 tndhjRFcsptz0OAI36xsUmJM6V1Dwgnrvx/PADxuaLGDgZYrid0AyVgaZF8u+h1yDutsfGk
 vqyubHQPcGW2412g7HlIQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:W6+AZdBtPjY=;HgYfA8Zc7IdPydS/YlNRj3W+sdT
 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
 gWZgFEwGtRUg=


On Tue, 29 Dec 2026 14:58:52 +0200, Shahak Morag wrote:
> Commit 7958e67375aa ("fbdev: omap2: fix use-after-free in omapfb_mmap")
> made omapfb_mmap() take the start address from the region it pins (rg)
> instead of from ofbi->region, but the length is still taken from
> fbi->fix.smem_len. OMAPFB_SETUP_PLANE does not serialize against
> fb_mmap(): it can switch ofbi->region and update fix.smem_len in
> set_fb_fix() after omapfb_mmap() has pinned the old region. The mapping
> then starts at the old region but has the length of the new one, and
> vm_iomap_memory() maps whatever memory follows the old region into user
> space.
>=20
> [...]

Applied, thanks!

[1/1] fbdev: omap2: take the mmap length from the pinned region
      commit: 128c08f95455e47b13e11a5535530b3fd99339d2

Best regards,
=2D-=20
Helge Deller <deller@gmx.de>
