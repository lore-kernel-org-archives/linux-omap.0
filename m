Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.217.193.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156511;
	b=CoEvb7NWjOujcCh/nT/ekxcKxjJ6RtisWuwoJQAtyOLFbpHnLPpAzCZjqGcXyJ5+gQQu
	 Xcbt7LO4i0v2PMHnzrn2zJ8FocF3ENYkaAZ7FWTG1YPZaKhB1dB2iI8fWgCootVf4nkGn
	 7C/0FzyBYnGFNvpdBSpCgsxwmsRRpTBDaM9iA1sXihDOCZ0wS6/AS14z6932Td08WkIU2
	 hS9zdKw4MXVUI8qveWn6zjQnz5WWi+xb8lLUl2N/yuf+dAJwNQdLI68xSLu2cNa+j0znr
	 kepWUedDDKkLxYcE52yGZuRGjYfVuu6AXyp7sV4gMwaxukC2Lc/epHDdH4vmsyHvGxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156511;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:
	 X-Hostingpalvelu-MailScanner-Information:
	 X-Hostingpalvelu-MailScanner-ID:X-Hostingpalvelu-MailScanner:
	 X-Hostingpalvelu-MailScanner-SpamCheck:
	 X-Hostingpalvelu-MailScanner-From:X-Spam-Status:X-Spam-Flag:
	 X-AntiAbuse;
	bh=wlkFxh4faTYtIRQmhtOc0GTd3ueOgA58AKDsdB3kHbU=;
	b=Zx0SH9fUJ/qycxIjsd68MDOvuLxqXbN05zDqnux6x4oX+/jiwLZrwPfhe/7V6O6U37t0
	 X9/SgFM61lKQRXuNqL/7yVnUwyP3TpSGqrMeFsX9cCshj9vnwKr9yghFy8v7LMI3JI1/e
	 NtJmioYODUVt8FSFQ3OCACMJeX+4exXCk+nRp78dz/elRYGDrffp9lhjpfcg0/eybbAX7
	 SVnbuYIeNDfJ5K96M4+zqppbJ9VvHREb7TUeGz15son8+W7CKPrx4j5TsfLFA9Uj2jrFc
	 qxRYstRbNW0+IPzR1rwxnX86+rMu/r8V+51vvOhmi4vDLWa9D9rSKS7OF+6UnAJINPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bitmer.com;
	spf=pass smtp.mailfrom=bitmer.com;
	dkim=pass header.d=bitmer.com header.i=@bitmer.com header.a=rsa-sha256 header.s=default header.b=nlgk4tJK;
	arc=none smtp.remote-ip=31.217.193.162
Received: from wp23.hostingpalvelu.fi (wp23.hostingpalvelu.fi [31.217.193.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16438606A31A
	for <linux-omap@vger.kernel.org>; Tue,  1 Dec 2026 20:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16438606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bitmer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bitmer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bitmer.com header.i=@bitmer.com header.a=rsa-sha256 header.s=default header.b=nlgk4tJK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bitmer.com;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wlkFxh4faTYtIRQmhtOc0GTd3ueOgA58AKDsdB3kHbU=; b=nlgk4tJKjL0ac+DmIHLCiqDX49
	eYslbwJJim+MJxOX1JelEWuJVZ2fyZ/Yc0GgSyxJWQaZjs/BpDFTu+V/pgwokjzft00VppZmJgnBh
	04uF0HTnvrNzpUm3Sb21ypAnRDDPmy4a9/rLIVbRljM+ArSihW+lB5flKLJYw/G2gcHMzzCc3rXpM
	lxvlhOBDWkHPRDOdMY2Ic8FxIkI1pRIQfDeq4pNmoS+P5LwxaZ5kHkldBBDeElSmoQ8Y+G3DttLbA
	2G2foOn1WrFlTrw7mrDoXUnuT41M+AQpWRmE98cWSYvHTecaxv+JMjqp93+l8cpAsDn3Xq0YYaL9k
	i+DU7P2A==;
Received: from 91-153-158-177.elisa-laajakaista.fi ([91.153.158.177]:52106 helo=[192.168.0.14])
	by wp23.hostingpalvelu.fi with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.97.1)
	(envelope-from <jarkko.nikula@bitmer.com>)
	id 1xYUM2-0000000BI1a-3MyX;
	Tue, 01 Dec 2026 21:21:34 +0100
Message-ID: <9c60a3a2-c296-4ad1-9f50-e60a3740985a@bitmer.com>
Date: Tue, 1 Dec 2026 22:21:29 +0200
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
Subject: Re: [PATCH] ASoC: ti: omap-abe-twl6040: fix device node leak in probe
To: Yuwei Chen <2522445001@qq.com>, Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Sen Wang <sen@ti.com>,
 linux-sound@vger.kernel.org, linux-omap@vger.kernel.org
References: <tencent_1757DD1E485ECDDE2BF777AD450553E8AB0A@qq.com>
Content-Language: en-US
From: Jarkko Nikula <jarkko.nikula@bitmer.com>
In-Reply-To: <tencent_1757DD1E485ECDDE2BF777AD450553E8AB0A@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Hostingpalvelu-MailScanner-Information: Please contact the ISP for more information
X-Hostingpalvelu-MailScanner-ID: 1xYUM2-0000000BI1a-3MyX
X-Hostingpalvelu-MailScanner: Found to be clean
X-Hostingpalvelu-MailScanner-SpamCheck: not spam, SpamAssassin (score=0.511,
	required 5, ALL_TRUSTED -1.00, KAM_DMARC_QUARANTINE 1.50,
	KAM_DMARC_STATUS 0.01, TVD_RCVD_IP 0.00)
X-Hostingpalvelu-MailScanner-From: jarkko.nikula@bitmer.com
X-Spam-Flag: NO
X-AntiAbuse: Primary Hostname - wp23.hostingpalvelu.fi ; Original Domain - vger.kernel.org ; Sender Address Domain - bitmer.com

Hi

On 12/1/26 4:23 PM, Yuwei Chen wrote:
> omap_abe_probe() always takes a reference on "ti,mcpdm" and, when
> the property exists, another on "ti,dmic". Each pointer is stored in
> both the CPU and platform components of its link, which is still one
> reference per property. A missing mclk frequency returns -EINVAL with
> those references held, and the success path never puts them.
>
> Release each node with the device. An absent "ti,dmic" still means one
> link and takes no reference.
>
> Fixes: 5ef75e710b49 ("ASoC: omap-abe-twl6040: Add device tree support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuwei Chen <2522445001@qq.com>
> ---
>   sound/soc/ti/omap-abe-twl6040.c | 15 +++++++++++++++
>   1 file changed, 15 insertions(+)
Acked-by: Jarkko Nikula <jarkko.nikula@bitmer.com>
