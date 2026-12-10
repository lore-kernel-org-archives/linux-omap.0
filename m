Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890703;
	b=olIwM1qJSyxB4wtnb3sAsZPq/K1YP5RkKnSnOio3WzysYMJlIAX83WLt4BxVSl3qQRer
	 hJS3tB5qkUtaiDv5gdkr08Uat2jDLQT93GhhobnpI0Ehes3PM+pN3fAAWSQhi/BGXwoDp
	 iKSc8WpX7OyhzEZr+LaJklVc3FpU9JWlnOEVrWeE7hB5OEK8jFpvx6q3IvdtYHEgO8jyP
	 2pkeO10jeV42T/n4a4iEQhGwqCxTJXs4pxBdfXzLQ92Csbn2xKOwJZ5G0uPtTjsKGZg7n
	 S99JsqQYK7LBo0loZuHZA/sAe4rqQO494BLpWsX7qYs0PdzEBeuZasXoYQ6sUiTilHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=ZRY0t2mtdHIexsEwdnsb+xqT2UGddiyBTC1rTMm7LEg=;
	b=u/XLnbaYTawn9mZM/W9C4LpzN5sLcGlGDemdyipROru/LZ7u7BajpnqbFEMYA4WYfkg/
	 pk5UGVNTaV/IgVNGNJq+GwYiKM146aD7Qhzr+ubuUxMvy5tYESOPLtJx/7GBFpvgysx7k
	 Np6yF/GCsaYwpNv3cT51BtFOaRzbC+xCaBNIFCBfdf2znCvfRMDrYGsVwxAfs5ynTYcJ8
	 XrP8UK6knJZofic0IskZKqOY2qNYgUc3kKve0z9cunE7tZFj7/pScJt6ld3Yyanj73q16
	 DZHn+N2PpWGvMCwb9FM6vKD7sJuAl9+3QmzrgNM6ReXeVQf5nXCktzICJoxEVIkrXTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=HqtTvFPB;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460E5606A329;
	Thu, 10 Dec 2026 08:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 460E5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=HqtTvFPB
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jlQZJ2LmHz5B7RB;
	Thu, 10 Dec 2026 16:18:16 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796890696;
	bh=ZRY0t2mtdHIexsEwdnsb+xqT2UGddiyBTC1rTMm7LEg=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=HqtTvFPBpTZtLI93r+XyNcfKluC4wmVywamZC0tWvA5OMcgEM+fukZPazmItOQZWh
	 0RhyS8RIJV8bF7wmBeIo2of88ob229XAiAY5v5LX+lpvl8n1ppcX9R9toif7AYISMs
	 Y3QStKkOLTV4+OPEA/YTf2WvyemcpNjiCfsojFpqZwkYu8XZGQPA/fiuIP1Jo9LNfv
	 1Fl8yKcvn81rIqtoSYpVTFFkNV7KNd3DzHylhOhDu3/LfQhtSz29xRk6Vn4zMODb2o
	 gUBdCR+ZRlXAMHmO0k2nhbREXB7CHiYT+fA1QthEWRo+8aVQTO0QK6RuRs3DFASOUZ
	 F5OdVCIHQ01TQ==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BA8ICih017249;
	Thu, 10 Dec 2026 16:18:12 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 16:18:14 +0800 (CST)
X-Zmail-TransId: 2afa6b1a6046b9c-a4b16
X-Mailer: Zmail v1.0
Message-ID: <20261210161814912HQ4inLah5W2gbv43xPF6J@zte.com.cn>
In-Reply-To: <20261208191514.GC12361@kernel.org>
References: 20261127121734430rp7P_HaHukJyZYs7OMQjx@zte.com.cn,20261127121741073W2BoV0DVn2BMW3wTrqImO@zte.com.cn,20261208191514.GC12361@kernel.org
Date: Thu, 10 Dec 2026 16:18:14 +0800 (CST)
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <lee@kernel.org>
Cc: <mfd@lists.linux.dev>, <tony@atomide.com>, <linux-omap@vger.kernel.org>,
        <support.opensource@diasemi.com>, <patches@opensource.cirrus.com>,
        <ckeepax@opensource.cirrus.com>, <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2MiAzLzNdIG1mZDogZGE5MDUyOiBCYWxhbmNlIHRoZSBwYXJlbnQgSVJRIHdha2UgcmVmZXJlbmNl?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BA8ICih017249
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 10 Dec 2026 16:18:16 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A6048.001/4jlQZJ2LmHz5B7RB

Hi Lee,

> Suggest da9052->irq_wake_enabled = !enable_irq_wake(da9052->chip_irq);
> With a supporting comment perhaps.
> -NOSQUISH - pop a new line here please.

Agreed; v3 will fold the assignment into one line with a short comment,
and add the blank line before regmap_del_irq_chip().

Thanks,
Shao
