Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977331;
	b=puIJCVMgUIt5SPWa/+rOZyy/mRX7LzjU3FKoS1t4rQrnig/Wg0+qFdug8MlIHA3V8GHa
	 iV3fJVhOwwbsZkkdpRbV0RSsdXq3Tk0D+R4Bf9mLRKsU5g4sInHKILkvMyYlS9X9pYnHW
	 GH5QkFPNfIwV2zV6pyaEn6bMYmAWk8W5bpNvb52zKvkRzVKSgrbw5uDLXeBo09KXa4yFT
	 t46Mg5P6zt24pvRngfbyYcHwV+HpVJVvTl7ZyW9+hiJ907RTAzRuzM2MoY87VCcD61jvi
	 5DJVbWXeydjbSYK6COYVsoTiEhMfNy3I+H7TF9MMjhOM0ectngKdQKoViAzbO13iyqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977331;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=xvMhuowrtTVTcWOQtAG4T4YVrD23AmXpjCBkSJLfZrA=;
	b=DgoSJ80lp00ENxTrUHAcrWHfAr9fzb+OvoDicOURADnbRf+94hnu88XU9OnHAmjnzuu6
	 Ngt5MIXMVPpEmMRtLeioyC7CPDtFVAWApAJ7VONgQoDY8ZfxjLp8rOUfepNmqYa3eLXSc
	 v4UiIdMkMxDZOZtTmHcvw4yObg0yrzcOXuA28CSPouaNjaoNk1wW5+6sN5Eb31IZRTTlw
	 RKGjvEl+mAbigOGhA1MLzpGVwR8q+brpPk9ExgGPGdWtH9E+dfExAdcCHIOmVyOD0TR0i
	 MGBoLh6LcfxtSBiknGhxkQHRh9b2bfxiyWV8IbX6gtr+VXRNfUhlyzijRuCq3h+YZHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Bk7ASD5Q;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2833606A329;
	Fri, 11 Dec 2026 08:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2833606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Bk7ASD5Q
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id F206E13803E6;
	Fri, 11 Dec 2026 03:22:04 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 03:22:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796977324; x=
	1796980924; bh=xvMhuowrtTVTcWOQtAG4T4YVrD23AmXpjCBkSJLfZrA=; b=B
	k7ASD5Q1pbz/zWpwUl8EzAeduYB8qPYqb/OHGyY4jiBS582wiSlUjUJhF2sAY/Qm
	6M2rAmdWmRvh+B2+V8PXYre+8OexftOlX1vSuBjwfj9Lq33oaYViptRhID+nj12M
	vo1HccSshZh4c2le7PQe574GiG2SNlQIcTAWULD+Xt/NEnJKVcDo9gSm6m7o6v5F
	L9uksLZyCTN1oYhMkP9BA+HQy7XZxJbc1yIwsF0IJ4/hKX2YM6XQVmFl31CjIBVJ
	zK+XM6AGqY3cLBnAF1oyBPSF3u/BIHDS3bVGVyIc8EojUWjMK1/9kpwMf5aZ7dF9
	Z4mX085lwcL7sDa5UuxuA==
X-ME-Sender: <xms:mrIbawXJ8F990Il8GrsxfbxXsuh1LWaT0ReKCJGHzyIPHL42OSQUrg>
    <xme:mrIba_boSrBqcuZgVcRwU4WnFrdhQmuZ-8X7oUUAKqyEDUhUrhv1KhEzVtwC8G3Us
    LV5vMA5FemXxB4QOX8YAyrF80nEKidkoplXIVyCfa2XN6ZsFzy2Y01m>
X-ME-Proxy-Cause: dmFkZTFrS5VG+TRruEgIbA2tTILTHn9EfbZ9VTpYCYFQhKGnb2z/+ra/ZqkGIgYdhBp7LH
    vDaPsfGOhQ0pf/FYr0VJOWF4IhXbLpK9VF45N9ahij7ekYO4Yw3ckvKkvcPIW4eus5QMT8
    VIhbcAnPN08uvkLLj5iAhHwaEXgiwDkxS6R5UgCi+NLcNVi05GHSeUnxc1Deuyl9u34a9u
    RYQLVql7vViwNXE22y/udekFQDG3N1mqqWAuV5SwwvJvq0z3IjHm/rKEn4al8TBUhc/Jjv
    PuKru3R8biiZoKuQqo3A3h1kquYWIjzUPXDBKtF2fUZuS34evo6fgvm0/mjmrNdyc3s+HP
    vuhHphKITibevF+9qgCu1k5TTROeCYKtsL85eMjO7kKZ2sK3f0EiywwwatHiY+Y/19mVbS
    Xkz+NIQN1M9yNYb3YkFlkLVh4o3lOGLAGLJmRqr28okqvQlDGUVUEqzqcV1W0hgKDBpCIk
    +Z3oD46NQkeFNP7hdvWGbXdhhBRiA1K0XzeLJW+GF6Vn/htmvkVWbddN4D9alHhk9JpKTQ
    d7aCXBQCL2Au8esZYi13NOsetPcKUcgjId7+zhDSVinkwA0MBahvhZ9rcaWKObFgPHbVy4
    3cslUjlFdCqb9XLHuaoTOW+COcrllmhw/eXhIFoqI49Qpi+orM3XYZSO7vXQ
X-ME-Proxy: <xmx:orIba66yJzY2DxxRTffWH4X1SiRTsBbJMvKhwLO4y7ees7_PfprICQ>
    <xmx:orIba_BYvsxSwtGmRwYkP2I-IOnWAZutkvOcmVQugZqhYREw9H85nQ>
    <xmx:orIbazyupyXM4c-NTCJG0nenaHA6jfpYjqxkM9k7jeoBHReoyDhmRA>
    <xmx:orIbazsPCPVdeCex1Y6m3b101dYfimNNUTQyZnkz9Vavzkl_E_xZiQ>
    <xmx:rLIbaz6sqR7Mzmn1h5ujZK3JeVa1N3BItvtI8zicW3qxKhpVURdDA8Eh>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C8446F8009C; Fri, 11 Dec 2026 03:21:46 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AxgH15-eQlSk
Date: Fri, 11 Dec 2026 09:21:26 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Qingfang Deng" <qingfang.deng@linux.dev>
Cc: "Paul Mackerras" <paulus@ozlabs.org>, "Jaco Kroon" <jaco@uls.co.za>,
 "James Carlson" <carlsonj@workingcode.com>,
 =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
 "Guillaume Nault" <gnault@redhat.com>,
 "Julius Bairaktaris" <julius@bairaktaris.de>,
 "Roman Smirnov" <r.smirnov@omp.ru>, "Sergey Shtylyov" <s.shtylyov@omp.ru>,
 "Linux Verification Center" <lvc-project@linuxtesting.org>,
 "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>,
 "Simon Horman" <horms@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>,
 "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>,
 "Russell King" <linux@armlinux.org.uk>,
 "Aaro Koskinen" <aaro.koskinen@iki.fi>,
 "Janusz Krzysztofik" <jmkrzyszt@gmail.com>,
 "Tony Lindgren" <tony@atomide.com>, "Andreas Kemnade" <andreas@kemnade.info>,
 "Kevin Hilman" <khilman@baylibre.com>, "Roger Quadros" <rogerq@kernel.org>,
 "Huacai Chen" <chenhuacai@kernel.org>, "WANG Xuerui" <kernel@xen0n.name>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
 "Helge Deller" <deller@gmx.de>, "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Michael Ellerman" <mpe@ellerman.id.au>,
 "Nicholas Piggin" <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 "Shrikanth Hegde" <sshegde@linux.ibm.com>,
 "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>,
 "Alexander Gordeev" <agordeev@linux.ibm.com>,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>,
 "Sven Schnelle" <svens@linux.ibm.com>,
 "Yoshinori Sato" <ysato@users.sourceforge.jp>,
 "Rich Felker" <dalias@libc.org>,
 "John Paul Adrian Glaubitz" <glaubitz@physik.fu-berlin.de>,
 "Andreas Larsson" <andreas@gaisler.com>,
 "Andrew Lunn" <andrew+netdev@lunn.ch>, "Linus Walleij" <linusw@kernel.org>,
 "Arnd Bergmann" <arnd@arndb.de>,
 "Ethan Nelson-Moore" <enelsonmoore@gmail.com>,
 "Alexander Sverdlin" <alexander.sverdlin@siemens.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Nicolas Ferre" <nicolas.ferre@microchip.com>,
 "Eric Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>,
 "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>,
 "Thomas Zimmermann" <tzimmermann@suse.de>,
 "Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
 "Nicolai Buchwitz" <nb@tipi-net.de>,
 "Birger Koblitz" <mail@birger-koblitz.de>,
 "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Ryota Sakamoto" <sakamo.ryota@gmail.com>, "Kir Chou" <note351@hotmail.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Fernando Fernandez Mancera" <fmancera@suse.de>,
 "Paolo Pisati" <p.pisati@gmail.com>,
 "Carlos Bilbao" <carlos.bilbao@kernel.org>,
 "Catalin Iacob" <iacobcatalin@gmail.com>,
 "Stephen Hemminger" <stephen@networkplumber.org>, "Jan Kara" <jack@suse.cz>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jes Sorensen" <jes@trained-monkey.org>,
 "Mingyu Wang" <25181214217@stu.xidian.edu.cn>,
 "Nikolay Aleksandrov" <razor@blackwall.org>,
 "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 "Ard Biesheuvel" <ardb@kernel.org>,
 "Niklas Schnelle" <schnelle@linux.ibm.com>,
 "Halil Pasic" <pasic@linux.ibm.com>, "Mete Durlu" <meted@linux.ibm.com>,
 "Sabrina Dubroca" <sd@queasysnail.net>,
 "Julian Braha" <julianbraha@gmail.com>, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-omap@vger.kernel.org, loongarch@lists.linux.dev,
 linux-m68k@lists.linux-m68k.org, linux-mips@vger.kernel.org,
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-s390@vger.kernel.org, linux-sh@vger.kernel.org,
 sparclinux@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-ppp@vger.kernel.org, linux-kselftest@vger.kernel.org
Message-Id: <5823b925-52ef-462c-b0ab-d5673c2e9e42@app.fastmail.com>
In-Reply-To: <20261211040148.10675-1-qingfang.deng@linux.dev>
References: <20261211040148.10675-1-qingfang.deng@linux.dev>
Subject: Re: [PATCH net-next v2] ppp: retire BSD-Compress
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 05:01, Qingfang Deng wrote:
> On an x86-64 PPP-over-PTY test link, bsd_decompress() rejects the first
> compressed packet with DECOMP_FATALERROR. pppd logs
> "Lost compression sync: disabling compression" and the link continues
> uncompressed.
>
> The decoder extracts each LZW code with accm >> (32 - n_bits), then
> shifts accm left by n_bits to discard it. On 64-bit kernels the
> unsigned long accumulator retains the consumed bits above bit 31 and
> the next extraction reads them back. With a fresh dictionary, the 9-bit
> literals 0x21 and 0x45 yield 0x4245 for the second code, outside the
> valid range.
>
> bsd_compress() stores and compares the full BSD_KEY() value in f.fcode,
> an unsigned long with the prefix and suffix in its low 24 bits. On
> big-endian 64-bit kernels the four-byte f.hs member of the same union
> overlays the zero upper half of f.fcode. When bsd_decompress() expands
> a dictionary code, it reads zero for both fields.
>
> The core decoder has been unchanged since Linux 1.3.33 and the encoder
> since Linux 2.1.67. A 2024 review of a related sign-extension problem
> suggested making accm an unsigned int.
>
> Retire the unmaintained codec on all architectures and remove its build,
> configuration and documentation references. Keep the UAPI option
> definitions and compressor registration interface for out-of-tree modules.
>
> pppd prefers Deflate when both methods are available. With the
> BSD-Compress module absent, PPPIOCSCOMPRESS returns -EINVAL for that
> method and pppd omits it from negotiation.
>
> OpenAI Codex assisted with the commit message, cleanup, and reproduction.
>
> Link: https://lore.kernel.org/netdev/20240812084312.14127-1-r.smirnov@omp.ru/
> Signed-off-by: Qingfang Deng <qingfang.deng@linux.dev>

Thanks for your patch!

>  arch/m68k/configs/amiga_defconfig            |    1 -
>  arch/m68k/configs/apollo_defconfig           |    1 -
>  arch/m68k/configs/atari_defconfig            |    1 -
>  arch/m68k/configs/bvme6000_defconfig         |    1 -
>  arch/m68k/configs/hp300_defconfig            |    1 -
>  arch/m68k/configs/mac_defconfig              |    1 -
>  arch/m68k/configs/multi_defconfig            |    1 -
>  arch/m68k/configs/mvme147_defconfig          |    1 -
>  arch/m68k/configs/mvme16x_defconfig          |    1 -
>  arch/m68k/configs/q40_defconfig              |    1 -
>  arch/m68k/configs/sun3_defconfig             |    1 -
>  arch/m68k/configs/sun3x_defconfig            |    1 -

Acked-by: Geert Uytterhoeven <geert@linux-m68k.org> # m68k

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
