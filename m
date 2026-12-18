Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612168;
	b=b4FsjkYmdiKX/IxtnPyi0KKHpctrLqhulu55IFk41Uch1DlJZl4ok+T7uWJ4yuuEDG51
	 B2av4e/LJ71Qudz0jsTnueCDNKVMtHlEMeCoG2YGEQMASNyo6ScVFb4FTNCE/sjcuKFPn
	 45UTdnhPAnhmBrBZBYC2go9jY1Z/thxHRy5xjIvFmL1DOvPZoKSZyvX6aeDn+cKeMt3b9
	 uzjo/aDbkCDd1X8HdAmW97xZgfRD02QBu22SvuHWtXxWNG/aMqt8R/gGnxigdzQpeZv33
	 DzgxE5PH+7p7lNElwGeuFGX6moQrkx9iVzUBMPpKjdHkNVBqEBJsLTRjDah0k5RrPQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=SEnsDE8ALR1ggfU6DwTj/sVIZJXse2IQYfib4rh1plY=;
	b=KYNx/+8SAG9pI2eLgYSmPACUYazduaNFjSp/aOuRMiaPQSsjkYnDCuZyYiGfEdptmpSN
	 T689X8CDq8n9OM1z294KmWr+MIIrF0DyrPVpldPAXbVoXv6FZoTP+6//rxktXT7DkFpzB
	 0AiLzabLxYhOySTYu4Y7UGN4AdgxJYzC5UbtXHZwPqmmbe409qAdV8B8o/Tu9stRrSKUm
	 FQKRS/VSfR3zbzu04YUr5JkObUnoFIhj75phqCLce3hcYxKG4x8Yb9GcXnylzCQPookyr
	 EeWJdIo6yS9nhfRgl2mAC1tejL85QTlHkklc4T8f0MtCQEf/g5hSNlbDZsJ+goNoIXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=alyOFgat;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3018D606A334
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 16:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3018D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=alyOFgat
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so1617016a12.1
        for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 08:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797612166; x=1798216966; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SEnsDE8ALR1ggfU6DwTj/sVIZJXse2IQYfib4rh1plY=;
        b=alyOFgatmYJoKU4dY845JnlS1nfTURkj/B41LB0xihGzJPKmTDyMxU9eQL5Fsk8ERd
         ha1l0dogFwObWmKaJ/Z8hmZuRNiKV7WKesgky0vbJMBWwcbtYOSAxA6LJ5FTwC6sZ5JS
         12k+zGemiGraBFgwVuSSSXafdalg0FJuJ0aqw71USLl31dIsMhMP3Pcx4IN3DZV5m/Hu
         5dgVKrvosdQasNUP7dQYjK7TtTtaMaQ0NdsMiIO8bBi78h9RfihIOdJBicALW/xPidCf
         4xy1EC1wJr0qLjdKOiPKPQ6/eCru7jj+985+bievaTxkfnQCxM5gTkpLFxRr7TmeDOfV
         G1JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612166; x=1798216966;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SEnsDE8ALR1ggfU6DwTj/sVIZJXse2IQYfib4rh1plY=;
        b=M/F9d9fMyXHpCGR/0qnSIWC3GjjPSK+BEkFZ+3gj776KuH6uH9Oz5gG8I+fS9qulIc
         7iPNj9GzX7Jd/SCV//ODj2QJiNUhXz1EPKcyodJpN9yx5vE4o2MuWH3M8rMqqNL7X9+R
         t8aNmdTMthTl/FgnbfwmqWC/uCbUbcUYcrydL2AFSYY4j8WVf1FiXzmeehUCs4muNFn1
         eNCxP6LTpY9BuHDvSfGRDPFba7DAvzQYJQ7HP9pi+v+stq4q7mvUOigQL2gFq99tCDtF
         MIW7GT2iFH6MB7FccR2jxWkZSu1EZ51Z0BDgvEsTj/CYwBjHiZOrBe6T0aFmEq2tlhYc
         5bpQ==
X-Forwarded-Encrypted: i=1; AL+hErEgZ2V0PfKmW766uLnn2EqvbtTLGq8DS3FCZT6AAHrbBA5bMZiAWU/yOqz9D95sA+S0BGdh65SHdcMh@vger.kernel.org
X-Gm-Message-State: AB4q+uGuGHSpyIBYlm+tZUq/SWFB24s1UccSU6A9RXdgeHvo7Q7l/d8r
	xfAybp74fzSn7qzc05rrB2RoOPl8NhIeZiQG3FklaZZvPZwCGGetQlCVRKgZ8UK4Hro=
X-Gm-Gg: AZFdTZcLvm+1T5vRCU94aK+J9lqmOEUdUEeOqV9ehSn29XTQ07R+7pgZwrGIpKsnLNu
	9RxE9DrjpiJ+92gnNWsEaZPPSVV/yzWA5lsJcJpvOFNo/L8ep8ytX+cunTkO8CJGHX4bOFY9PKC
	ouUX7C8ml2ocyKFvNc3BVkfwsUEaZb2rnfFYzIwVpQHT5aX9AZG3HPMAiK4P1dRc0qapmjxxHJX
	y0Jj9WrxMMmLq97C+Eqq7xhkHcqBwvs7GDadWh6C3dYLBiEgjuE26Ru8kUaHQ96wDEpNuCzic/Q
	mZlf2I/1JG2kGFq4VOtrg1a+L9ycNrrD3GER/iQql8IXAKr4H1D0V4SpYGAFymk3yIraJf06g8u
	8Xzf32Xc9Yqgx1UJ122WzHgCpVWB3cneTY6UJEgWFvv0ok8O7IyGFyvUeLqlnmKwsZIO8FBSTFG
	6qqa76kG45ZAXnfN/Q+IYTBwd35C6eT0Ylf5zY9E8Eu52Yqg8KIrTWOGQJNlASYfK3DrpPBi1vO
	fIXS2xek4mu/dCZWutxQaJkNpypICq9UA9V3iunvPD8sU/wL+lokU8fctIXWsUGbRxGkZ0LqOGm
	BdXBHoUZfY53Y4JiWAKXXUATHxysoWi9nAsa706dkpLaNi8=
X-Received: by 2002:a05:6a21:4ea2:b0:3e1:d13f:5fa9 with SMTP id adf61e73a8af0-429ea498541mr5769484637.73.1797612165748;
        Fri, 18 Dec 2026 08:42:45 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce3e1323b1asm8910221a12.13.2026.12.18.08.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:42:45 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Andreas Kemnade
 <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, linux-omap@vger.kernel.org, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 bparrot@ti.com
Subject: Re: [PATCH] drm/omap: reassign hw overlays left stale by
 suspend/resume
In-Reply-To: <289ec1f2-63e5-4233-b255-c0581a3e6b24@ideasonboard.com>
References: <20261111224015.2003c9ba@kemnade.info>
 <7hld5ql626.fsf@baylibre.com>
 <29b8f72c-f6db-4e76-8a8e-a838088e974a@ideasonboard.com>
 <20261217133941.499fd198@kemnade.info>
 <289ec1f2-63e5-4233-b255-c0581a3e6b24@ideasonboard.com>
Date: Fri, 18 Dec 2026 08:42:44 -0800
Message-ID: <7hik0qk0aj.fsf@baylibre.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Hi Tomi,

Tomi Valkeinen <tomi.valkeinen@ideasonboard.com> writes:

> On 17/12/2026 14:39, Andreas Kemnade wrote:
>> On Thu, 17 Dec 2026 14:10:24 +0200
>> Tomi Valkeinen <tomi.valkeinen@ideasonboard.com> wrote:
>> 
>>> Hi,
>>>
>>> On 15/12/2026 21:03, Kevin Hilman wrote:
>>>> drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
>>>> but not omapdrm's global state.  Suspend's disable commit releases the
>>>> planes' hw overlays from the global overlay map; resume restores the
>>>> saved plane states, which still point at those overlays, and
>>>> omap_plane_atomic_check() keeps them since nothing seems to have
>>>> changed.  The map now says the overlays are free while planes use them,
>>>> and the next suspend warns when it releases them again:
>>>>
>>>>     WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]
>>>>
>>>> Drop a plane's overlays in atomic_check when the global map doesn't
>>>> assign them to the plane, so that a visible plane gets overlays assigned
>>>> again.
>>>
>>> This sounds a bit odd to me. If the issue is that suspend/resume messes
>>> up the state, shouldn't the fix then be at suspend/resume? Why does it
>>> have to be in atomic_check? So why not clear the overlay and r_overlay
>>> at omap_drm_suspend (or resume).
>>>
>> I think the issue is that the overlay does not come back after resume, because
>> at some point an old state is restored and the overlay is not moved around.
>> Do not find my logs at the moment.
>> But with this odd fix this all seems to work with OMAP3 + DPI/SPI Panel.
>
> Yes, I didn't mean the fix doesn't help. I meant how the fix is 
> implemented didn't look good (as in, what I'd try) to me.

Thanks for the feedback and suggested approach.

I'll fully admit to vibe-coding this since I don't fully understand the
architeture of omapdrm.  I'm simply working on getting suspend/resume
stable on some of these legacy OMAP devices, and this "worked for me" :)

I'll submit a v2 based on your suggested approach.

Kevin


