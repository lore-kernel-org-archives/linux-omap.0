Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771387;
	b=3ciZg45IgtjZpVfmseKggzzziprV0XLYDQNtg+g8alZHaKYeN8XHHZ3eVECHTzfLFyru
	 mZZHevYNNN8CQ13oK99PAkGr4s5e3YQESEIzzBNJJjE/SvTiZ+dF/w4rlm3QX77sglEEh
	 y/uUY2rt9KhciGMmIoGNB/UgMJEAaN/Qnh2RBeb3FROvHjstMiKMPFgUkp3cwsI2UARex
	 LRr7f3vFWAa2h3afiSSQ+IV4chxGpS2yPzy4T8MpjZHRTav7XGg4zxT0CUXR1mguyOZOB
	 ILjEFYmKQzSUFRTFZ/qtOgCaYtKsT+Q7ePYrtsm+8/HafCw4tBtpaU3BZ5BDcWtFAsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771387;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=vroFI26gRBatHr29Fp82vnntfWCYBnNn/BBXUnXrLvY=;
	b=pHf2esEOOM9fAgSLaMyKBB71tqj767sbzBxuglu+KeDN+/3rlYnUkxM3Ski7vcvJUMDf
	 jfk6q9G4EDqpfQsnQ/ikLof902YkQxPBa9UpuD/buO9tftXQrLuL23uHKsyJkurtuXVkM
	 +YKaMYMQzSsimxynEwHYvJ0ZyJ65w/afhz2xXXHk6cIzIxsFquqqe6rpH/+vrfSeGRuF8
	 DXJFtBsV/avyLHWKDULAxZAArGrVmbRVMFySR6gaZwEP7M1QvioLyBAjEBvTI0D3xfTWG
	 1aw6DlBFj7hcpglckI09S9Qto5iXcGpB75JzJhAP0iinYqwOvbzltLQYj2NZCgNFKZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=kDO+4+3J;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA583606A31A
	for <linux-omap@vger.kernel.org>; Sun, 20 Dec 2026 12:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA583606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=kDO+4+3J
DKIM2-Signature:  i=1; m=1; t=1797771384;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LW9tYXBAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:qOu9OTEaomIYRTlFvoRlc6FYlXv4
   B0JZis3EnFjd/vdH9LMBKWSqH7LerksaEcNJct0PHUYqxE6Iu0aOU3rTqnye4exDEmZfviqJMDW
   djdOx5zmVCwV/8aUEMrTTvrZrOii3nEDEmcFKuzHuGPcxt6xymF0sizsAl747GELf2VFqlxr9KD
   YwRY7pthZrfzNYwhN8Pg0ct8qMT3U3we4bPAEqyscA7lJPuoXzrx/SZ3Gcaxsen0FQoSmrfmDh0
   bGov08TQCs/zSNn3/nrT3/Ft55NwFgGfxkAMUiSM0PBR0MBWG2kkSxlHU3BLshaXV92yBw8yTLX
   Dh8pNIl/7driHg==;
Message-Instance:  m=1;
 h=sha256:
   uHU45U7pu0t4pPjmVLLrsone/x2dRgr12wDQzPujWvA=:
   vroFI26gRBatHr29Fp82vnntfWCYBnNn/BBXUnXrLvY=,
  sha512:
   BMsW72VTuDjn2FYl2+RRuvkICK2Npca1unQGP6DVtWsxJxbBaTWsuDq8VIFtEVAtGf5QA7QxLfzsc0Km/FCfeA==:
   sBx6+J3fadfECeyGEbHujlGXrQhI6D8XDY4mzlxsa1IOJ5qqEwefw8ZtDTZr4mOYE5sHRlz7X7ErcZWW07J7eA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797771374; x=1798376174; i=deller@gmx.de;
	bh=vroFI26gRBatHr29Fp82vnntfWCYBnNn/BBXUnXrLvY=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=kDO+4+3J58zsB2NI599smXGgcCx3HOZEySyeiprSNt/LrMqeI+eF9JRBTiO9c66Z
	 WbrRas+ydG8/nNhUU7AtVC5ce9u7Vscg9T1axeyE+RvAggR/rTJ1ooeuRyA2vAz82
	 o5US7Y0Bke/oNxtiS11evDQI51j9U56/KSSz3RD+Wp8BKzjGnrslhjqAvGyPNZeqr
	 yMl4rzXaBFQyb3OwxPon8ARFLAo92Cn6/aufJ9EId0SBW5rDyTqFv7VhTepMxRvLE
	 I4coaTGMDhhvilEC9GhGegzwQ0BBLpF+yGSlV0hMt1Dfh2SbJrGz1dUQ4KrFGVmV7
	 DKHVBIC+YfOjTr+ckw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MfYPi-1yKus14076-00eV1m; Sun, 20
 Dec 2026 13:56:14 +0100
Message-ID: <3cadc7ee-cbd3-441e-a75f-114f0dbd3560@gmx.de>
Date: Sun, 20 Dec 2026 13:56:09 +0100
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
Subject: Re: [PATCH 1/4] fbdev: omapfb: Copy compatible strings with measured
 lengths
To: Ilyas Mallah <github@ilyasm.dev>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-omap@vger.kernel.org
References: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
 <20261220132424.11018-1-github@ilyasm.dev>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261220132424.11018-1-github@ilyasm.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:n8zo4yMULTqTkDE6Fi0vUqMml4685hj1p3f/5tz3e50UGUezuCo
 KweCCE4TdMzhO4dKLXjB0JHr3szruACnRIP8uopC6mhddCHQf0swlpJTU0DU2teNQaWICOH
 X1FAUlBbq06wk/Jbw4CWx2+oSjSbd0taQHqLFsgUWbSk3R2qWSq9v/gEsWfqekQWg7AgxKc
 ZW7N6CUtCKdGShpqLgq8A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:fY865GSyCOY=;aVu/6kiq3gEQaV49Z0H16manWWt
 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
 BIoPcS2ZjNEprjvIKa+n0urhIiEU7d9cK

On 12/20/26 13:24, Ilyas Mallah wrote:
> On 12/20/26 11:41, Helge Deller wrote:
>> has this been runtime tested?
>=20
> It has now, on a booted kernel, though not on OMAP hardware.
>=20
> QEMU 10.2 has no OMAP2+ machine, so I booted an ARM kernel with
> the OMAP DSS boot init built in. The config is multi_v7_defconfig
> with ARCH_OMAP3, DRM_OMAP off and FB_OMAP2=3Dm, so only
> omapdss-boot-init.c is built in and no DSS driver probes. It ran
> under qemu-system-arm -M virt -cpu cortex-a15 (gcc 15.2). The
> device tree is the virt one plus a "ti,omap3-dss" node whose
> endpoints lead to an encoder and panels with these compatibles:
> "panel-dpi", three strings, five strings including an empty one,
> an empty string, an already prefixed "omapdss,..." first string,
> and a disabled panel. A static init reads every compatible
> property from /sys/firmware/devicetree/base and powers off.
>=20
> I booted the same config and device tree twice, on 7c63fbf3688a
> (your for-next base) and on fb23576894 (patch 1/4 on top). With
> initcall_debug, omapdss_boot_init() runs and returns 0 in both.
> The dumped compatible properties are byte for byte identical:
> the encoder and the panels get "omapdss," in front of every
> string, the already prefixed one and the disabled panel stay as
> they were, and the DSS node and its own children are untouched.
> dmesg differs only in timestamps and the function size.
>=20
> So the patch keeps the old behaviour for every property shape the
> init code walks here. The hardware paths are untouched by it. The
> script, device tree and logs are available if you want them.
Thanks!
Helge
