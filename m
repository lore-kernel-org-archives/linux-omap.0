Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174182;
	b=gQF1gGzDfskBmV+JiS0IsxnvcUj5o8cm10QSvI7CLZvyLV01TONRGSSxRnwRXc2B4izN
	 j/XPnpPuQvPVI0LHjgi/r9Rhd13zRPoJKdisBHN67Qi+QQqfi+kgK4y93wdVGkJbnrJJ0
	 FzqDbyvaa9020PT5PkxptoarJ5T828ELhn9bEv1gkdXOyQyGnHvKcGIlqIkJgHRh8Bfzh
	 cwe7v07PzS3lgVrEP9ZPhoHJ1CfDeG7irgwakrPg53uEOmxofVZtgHMRkfY2Dbyx0t51h
	 52OOKhy4yzrFN7DbcODemcdRE09ckh+dNbAjeA7PuEvNdr/O/QXnhoCPRZMZvqJzTSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Message-ID:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To;
	bh=WYliAX0g5E/3miLNcEeRkUilb9aTyGr0zwblMMBX7xc=;
	b=sJtgeoH+lsOlYOUJS82ZZO4Zi4+6HY5gxIjvlbvVyrEKRQgaK8DiqcrncTTbMcNVkzft
	 lRnOe0/qQMfFTCCzU4t6IVpkKoYzDwlXunWGE9jVmjoFwMwx0XXZNIR9iRjTUBdtEvQxf
	 WEDu5ieUbGXcAMu/22mf8UcE9ZhIuiMEDRYt/pbHfVMlAzQT79z4q150MNGLSPR5FQoqC
	 yMZQwI58hgRxR4H0IuI4YEkYyo6cKgZ7U4BVTD53/hNZhY8HNjsbZil+eT6uuFvVsWBYK
	 SvjKUM5D0eEWe4MPxz1dVb4JvLL7C7ROwYF2wplfPZKFUinAe5vflaS7w1LNkkv343w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZfYOtTY+;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84075606A32C
	for <linux-omap@vger.kernel.org>; Wed,  2 Dec 2026 01:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84075606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZfYOtTY+
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd69954c755so8973570a12.3
        for <linux-omap@vger.kernel.org>; Tue, 01 Dec 2026 17:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796174181; x=1796778981; darn=vger.kernel.org;
        h=in-reply-to:cc:to:subject:content-transfer-encoding:content-type
         :mime-version:references:message-id:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WYliAX0g5E/3miLNcEeRkUilb9aTyGr0zwblMMBX7xc=;
        b=ZfYOtTY+PU/0FRRd+ZcAmGZZNcBoyFEU6conualoosjPSFo/oIBb5l9BXHRW7qgWmZ
         RHOnJR6n8FrFRBTZjT2+aH29ShX3Hvikzw4FAI9baWewVwSytuXvJ7eHSBQFjqg7VDWd
         9nxJaH1DWFnnMvrGK1acJ05RCPLefkMKH3hiE34Wi7m2WvtSE+nWFGmOu6gDk+plXL1g
         uodAlJD6D6jxf+XmvS0PwESh7b1AxttWo+dbmFeD7DrH2DIfqE/dhjY4+xMAyWiXS3R1
         Z3hl+ST/Jbp5OEwTA+/yU+hUgv3vtfXUHAb+WSB4cABwMdAWnasSAEHQ8YbXyZawNopC
         3oww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174181; x=1796778981;
        h=in-reply-to:cc:to:subject:content-transfer-encoding:content-type
         :mime-version:references:message-id:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WYliAX0g5E/3miLNcEeRkUilb9aTyGr0zwblMMBX7xc=;
        b=woiNMQmvqbf824bggLlpX7N815vKKQRDvFlGvNjsoYbgBsAC8j03JzUMJ6yZnnssmH
         VQrmfD+MEt2RMoNFL0I2PydEgiozIdHIA4+4RUCS0py8ASSwzUOBBpFwioPu6VkXg3W1
         4Xa9ARIxDwiB4fMGjPRjFTOMwR5yYLyLvPgUthYII9aopwswcjl2cel0DsUQ7+belBD1
         atinvfmU7BbzEYE6fAmTcQ8oFKWOhs9hOFpSW1YvXOLXewGQOPAr6hiI4+P969Id1iN0
         nMqZE7UBnHfkET2gJExcEUqnJcMhecMsCYxMFQUJBL4XapS03u8AbT159CsX2LZH8jBC
         MzPg==
X-Forwarded-Encrypted: i=1; AL+hErGDXYMOPz16VujpGEemtPdT1qSQUBCeX3YEZQipW9OxdhxhvfGWvCbdH8K1cRm6wpVGszVIC39+y37u@vger.kernel.org
X-Gm-Message-State: APuU4Z8iUSqS3fbVqqEWEaDZOFkR1/K3P8B467t1V7SgGSxayTd8eUTv
	s3LijmwMKcvHnt2NjK5eQ6SEbQcwK9C8P8PoExE9tNg7a8UXVGRggRWiHKq3A1A3lVdoEdFD2HE
	lXtQA
X-Gm-Gg: AZFdTZeTcwe2PyReKnpYgxXaclIRtcyJq0u/Zc9L/26BWs8iQ6OVPnS0J0/8J4f/hNr
	U+iDH5WW2LfxAi/43MEGqB3HfVYby4IxpId3ACvH3ohRkX1jjZOZr0grPVbB/5/37e10t4xRQaZ
	8t4XncauDZA4D3BZUdaQU4GpC0uXvD2oCoKFLUTJjJcLl/KWrs/V0ihl/ksVWb742Z51yLKs5nI
	WGNDe0i+NyhJg/BKaf2lBYRITzKRlJtERP7kdwbnBPJ1+FFdY3qaJl3x0NRD3oTwS+t1sWBkj2A
	Uk+qNm4DVl8Ymq45CMHHVxLIstKo10bdCmWLYT53d+Tb2Q1Dw76Cq8KqnKFfDe33Barz0+pTZtC
	sMaJWC4vKiUxsxuv4KqBTqVftIvchP16ssrPr4YDsGWKYCWiGrW2WVU+jm/0s4kiYIxriCiM6uc
	p0B6uNLxS5B0XeXQwkgwXHNLJ+No2cdMNm3KY0lvU1aeofXBWu9u6Fr18kW9A/MEf/hK73xh3+/
	2fxO6yqyMWFBjt4Puh8rIwPXTqu511vCassBEAeae6I1tZFiLYZP//sZMgZZkCKL8Mq+H4Zbwi6
	WDL1RpjMZuVT0qVAXl0FsnHK4Q==
X-Received: by 2002:a17:90b:3c83:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b5aa21c791mr2796372a91.49.1796174180713;
        Tue, 01 Dec 2026 17:16:20 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b41ad0a34asm59790251a91.3.2026.12.01.17.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:16:20 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Tue, 01 Dec 2026 17:16:19 -0800
Message-ID: <20261201171619.4193809.khilman-81486b70ebc0@baylibre.com>
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org> <20261102-patch-ektor5-dm8168-dts-v3-8-9bd6d1d128f2@linaro.org>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v3 8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
To: Ettore Chimenti <ettore.chimenti@linaro.org>, Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: Andreas Kemnade <andreas@kemnade.info>, Christopher Obbard <chris.obbard@oss.qualcomm.com>, Roger Quadros <rogerq@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, linux-omap@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261102-patch-ektor5-dm8168-dts-v3-8-9bd6d1d128f2@linaro.org>

Ettore Chimenti <ettore.chimenti@linaro.org> writes:

> From: Andrew Goodbody <andrew.goodbody@linaro.org>
>
> The SD card lines use external pullups and so the internal pullups need
> to be disabled so that they do not cause contention on the lines.
> This bug was revealed by correcting the effective bit mask of
> the pinctrl device. Use the correct macro for DM8168.
>
> Also fix typo in comment SD_DAT2->SD_DAT3.
>
> Fixes: 86800ffe84055 ("ARM: dts: omap: dm816x: Correct pinctrl register")

This commit id doesn't exist upstream; it was probably from a local
tree. The commit with this title is:

  158ecce9c32a ("ARM: dts: omap: dm816x: Correct pinctrl register")

which was merged for v7.1. I've applied the series with the Fixes: tag
updated to point there. Could you confirm that's the commit you meant?

Kevin
