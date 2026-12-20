Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797742940;
	b=0ukGzYKjIKY+n39xwoTJC6OQ+6mN3r0MZDrt/GyxvquvxJGCcoRKZJHNXs9md4AudKzm
	 UYMa4EkQy7tNe5v3AI/xhJ4nCSXnZzyzGXbRzBcItNVey47BJN6uSlBAwVGhBvVtqLC93
	 cEOsoXyDWUDyFQrkTtF6Uxc4WDDL1Q5SuVdJIb1QPZ06MjkbvgSkESaQyto5Pfr1p4SJw
	 UiStfSE8RBEINsFnZM6mlkevKuTbRUzBzJoQG0kk99m0spCemX1Bx8BWOvsBO+aLoo3ep
	 cudVqvYIQ6RqBq6Rri+dW//njKhcx3hKk3hBo73hh6GoI/Jy+fxHBvnP+0kitppvFVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797742940;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=//gJ+5ni+/ABXhvmWszaBYe7B8ikXNlQRKYuQAfip7U=;
	b=AYkJd/mGddgIo0kIILVWo+NVkkvTVR9AeHo0jfh8maV3Ijiqug8BC0YRWUxomJONfb7Q
	 lttUbPRPWukcsi4g7CoWikGjFgOBYBJ/J9ZWBiHi0Q1Eal+HbvTzn/C1jNls/9czMPD6w
	 M9lb+Lz4bybs7uowYqqGM8guak/VMRvkMvUo7DQqBW+ZY367UX8OLx4B5l+8wKMBtofE0
	 IhhOLtleN//o3cm8SydQpd8gWqhKhNVjwdNh6fBCElKA71VW8u/80lY0MkR5SJ97bkzpw
	 9xax5mXSZzseo89oc6ETZlzXEBPYf5usRbjtGpOEQNS+IoQWM78shI4VSKHkZ23/JfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=tlnJxfee;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA6C606A337
	for <linux-omap@vger.kernel.org>; Sun, 20 Dec 2026 05:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA6C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=tlnJxfee
DKIM2-Signature:  i=1; m=1; t=1797742937;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LW9tYXBAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:NCdrtq1KXdYSKjfQ6a48I9ldYiEn
   n1XN+WSrAiS2FsLrUY9gvjMzoQXwYAkBpMDxrPlr5UWhbVZAVPFdxbrCFMZMb2xm0Bk0y5ySc6d
   t+12dLfGEKQ1MXBSIfL4ttbCgslHUVD+njeldp+XKVx+7x7iFH0HU2b2PnlJCLiCErXY2mB3wod
   IIKLRp3tFaQ175AWXC4iahb/2IPDv+B9T3M0JlzzmvKHgSJcwbL14FQkeovDLT1bCqDs8J8Xz2O
   jKvq9wA+Z7SdrxwedJuTwOz2Ev8In20ButoTZusEViKXsB8Jlyx/9++d/syasGzv4wF0GlbW8qp
   hc4yYjHyXcPg9Q==;
Message-Instance:  m=1;
 h=sha256:
   hevcGMsY2fAmJGoTppYkzEpdjvNxzbJ6PuqiXiUd0Js=:
   //gJ+5ni+/ABXhvmWszaBYe7B8ikXNlQRKYuQAfip7U=,
  sha512:
   G+pR83yO2BS9ylqPbOKnoF/xE+X6/WxYwhBOVYQk5DAhy4oz/si7piNakAiXktx9UMBV2uzPVyxGl4I+SNcnvA==:
   d8t86OTSO/vzDBKZjKRSrK4rRGNUpsUuF9NDsSARYqYv29daub+dy++oVQ1MEcUIH75QOpzAlCctxVMowXSlvw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797742919; x=1798347719; i=deller@gmx.de;
	bh=//gJ+5ni+/ABXhvmWszaBYe7B8ikXNlQRKYuQAfip7U=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=tlnJxfeeTZfKi0m0B9fUou4Ye1PjWbG8vNs28X5yFCCZWLi2guFuyA4TuZjiMH3V
	 fozxnBqNc9qLa+RI0TWe+v2/bQuv1awUcdewzEfVjXq52ANg4NYeIQVUOLdOAgSwB
	 UwAxQts7DXd9aabEPavfMhjpvSkSRTQ/fNujTCq2g8WoPcYoveE9tCrhv0NKE8+yP
	 psuob1nkFgnFREAfnzcw0hj6VRSbRIicqoRTL3KOri8AB9Y5jBFNfYQmDSpqIkD8A
	 lvhys6B+cNMEQk7AApicOYkA/uCUjgJc7mMMndFF0wUbffDBDVrORxGn8yCVOOM4b
	 Aj19u3xpxMcKbK0o6w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mg6dy-1yJSky3tBm-00eCPG; Sun, 20
 Dec 2026 06:01:59 +0100
Message-ID: <ebe97613-369c-4794-8c7d-49fa355aa8c0@gmx.de>
Date: Sun, 20 Dec 2026 06:01:53 +0100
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
Subject: Re: [PATCH] fbdev: omapfb: account each mmap only once
To: l1za0.sec@gmail.com
Cc: zenghongling@kylinos.cn, kees@kernel.org, linux-omap@vger.kernel.org,
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>,
 stable@vger.kernel.org
References: <20261219132035.2168821-1-l1za0.sec@gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261219132035.2168821-1-l1za0.sec@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Og9TyrRcNOBsePivrY9fVJyGK9rrwZnxt6hfkCuBIs9HflfLEdx
 WgQzzAseNnYiby9gsq5lxNeLw4ZY1LBvYveAgt9cmQP73QD2jVBW2Bi5omw8vEDiJuiM7/n
 m37jfZRlQGm1aLp4dlEyM9VcZsAw87+sh1u98cSUjTKmg2g/2QmGggpZ42h1u/jGhntkAPe
 1bf0r2+ECvjg2SkqUwO5Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:vpoeAXnmfZ4=;J1BHZYl0k99etf6mtxXSizAZ78M
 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

On 12/19/26 14:20, l1za0.sec@gmail.com wrote:
> From: Haocheng Yu <l1za0.sec@gmail.com>
>=20
> The region is already pinned before vm_iomap_memory(). The second
> increment on success is never balanced by VMA close, leaving the region
> permanently busy. Remove the duplicate increment.
>=20
> This issue was identified by a tool developed by our research group,
> which combines static analysis with LLM-based analysis to identify
> potential bugs in the Linux kernel.
>=20
> The issue was identified through analysis only and has not been
> triggered or reproduced at runtime. The described failure scenario
> and impact are theoretical; we have no observed runtime symptoms or
> corresponding kernel logs to report.
>=20
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 7958e67375aa ("fbdev: omap2: fix use-after-free in omapfb_mmap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
applied.

Thanks!
Helge
