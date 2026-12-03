Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257144;
	b=Slgalr4en1Rs1ceZffIiAkrglhmsR1Ffwq/zSVxwK8ibd1mOEiR29ZRvmfLRMqiTAk+T
	 qtutMH1b3sElSCTlUnwl85Orkot0LF+Dn/JNGRliFK3I2SVrC1Av3lXnzaoUN1aq7gRdg
	 eaIDMCkGo/laI2ZxF9xpwkEuKElNXBfMJqqHjetcMrAuOtkqoSwGH0LMged1AOYBzPVs0
	 0W4bYGpJEGUBeuimnHjq9QPG/AYaCAmBRHfvGyYJ5WrLE2OTaZK4i4Bylfox+IqZ6s2mn
	 gbYe5C04v+EXTCATukIbrtb9RKACpDzti0ltJ3y3hi7l5C0MSJxjAIPW8n0FgdozCJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=AphRSwF0RxeknpOr7V2wqCBHsBcjvK1nCe7AntYSvAY=;
	b=LCGrqNuqgs14UiB6WCJ/66CwTMHHKk7eTu1S05fyod2yZJ5anTl3VarbO29U2nykx/kK
	 MwX6h4gBPkCUJFQp6dsSPlKKdYSReiI8+i2J+h5WyRZXkh1LS2698h07cK8kuFH0HOMI/
	 ZEwg+fGWWr6L4NH9xaMU1E346yUrhPuC6JV5Df1RPXoGvs1ksjJ8co5ETtdLZaJAazQpL
	 RiK+OIobYCNFIVhJJtvexlTiqX3DOBsUl01gah7Nt2oR2Z0evZFNc3EKS9q+55LNnEb1C
	 iSzAZ+bOuOpMV4DDe205lhCjR35wykjFHI8UJuGywkzNuidpW4pHouIFnFj8rGtjOUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=S4uvZYxw;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC73606A322
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 00:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC73606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=S4uvZYxw
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso6009461a12.3
        for <linux-omap@vger.kernel.org>; Wed, 02 Dec 2026 16:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796257142; x=1796861942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AphRSwF0RxeknpOr7V2wqCBHsBcjvK1nCe7AntYSvAY=;
        b=S4uvZYxw8VcyO9grMACoOCnJEcM1o1jutlURK1cN/qLK1Mwsf3vq4jwhJyYTb3caLx
         wUYGuLAqE3j3uxgOUUYOTPRzMu+NyYXRqgomwu/Tu5OpUxwqfuYObrKImg5F3zk6g/QW
         4GO8ykqhlH5V0IJ98g+jmJB4dEJv1mThRXPAB+REN78MtwZ6THh5wP32lhFYUqbP3O2L
         l6in8hk77zhFyJkAf5yOu1njjar6y88ZWP9DsXnNyJFFiNV8XfPVvAvVlARshOqLfXGW
         tDrN8VFnpDCdzjumLvnZXUGICC52qzkpbJffX2TfR0am0em4i8KYRSgkTYPvfxuVfL/r
         P/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257142; x=1796861942;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AphRSwF0RxeknpOr7V2wqCBHsBcjvK1nCe7AntYSvAY=;
        b=RH5SlnHS35jjjzhzlfzXa9EwTQxWWb3N1zjLJlq0gEekQ25ARKfZNnmOv+uOOx0H/k
         zsOt48FRGDMr5iK6iQT530W9MHinfjLLz4h/xd++zrOnfS8t+nZm9CAKv1O/7612r4Je
         lKsSp4zM6aASNZX1pUNlzHiUpfuav5yzPQQQNo9dmnORZypr7nbZkR0wVICkoHYooVrL
         LUiQrZGUaX6DieH4+pNxIIvHbg8LMcrF8I5fdGvszH1nNQAhcxDv8QHHMi+u1EvXbD7U
         VmFxab5e1wuTDqUm8QbM9gfChB/rJ1du+6b94sfaRQ7K9jc1R4QiRM06oqojp1S3S9rK
         KnVA==
X-Forwarded-Encrypted: i=1; AL+hErGpvCTopt8qzgiHhYayXgAyViXL9Nlhxt/I/wt3mw/VY4agwIFmlbTSzuvy01uyLGFKb1K6wMsjdejx@vger.kernel.org
X-Gm-Message-State: APuU4Z+QPjDn/awkSHq6YC/B/9a5TkSGQnODgHBwEHIf70fFyMkmJ9d6
	VHV0fMN4fApVIWnjBdxW8nDIQcukPLK3NH+28Zc4LPgClen6EsUH0T5oVgqtQRPcx9C6xxBUNlc
	lhpju
X-Gm-Gg: AZFdTZd1sUxNl3uWe9dtOFvb5f9tsjDTY7zgyoDq6f6b4TUzrBu+YvWbdNGFhzJvIIT
	CE5viRm7twfe68e4uiC8WvKl/LNk2oqZss6jGCPCHE3kiELUXzhF8R+Ds9xUMdqLlAvbOESmE4k
	vkEPAvJJfuPZd04w8a6pE1G6GOPIBG4HZjq4SP+0nzZjaierbT7yg+kgT6/eUmbk9ZKW4UqkjvI
	Y63n983nl6qTt8G46iU4I45d6DRYvctDzYo71ZoqeD6lXU0QSioYLQdJqhLkx7vFFtDCFH0sTp3
	+GsKiU5GJcff5asH3OyUfrT5nZwbSh3aziLV+esnfxuhvFOQxHJiDxKvhb3QLBLMz9SaOSR2xKs
	qjJDvWLAcrpBbG8JjdfPbOZZOhjV6ZTm60dpGeRtFSXhhzZI9VgZD81LPrqmLoMXWOiEa+MSBy4
	fbbjKxJjl3LvQbwdeWuciXCt4RTab14j6C5Saf2WgggGb71NtQtbgQFVf7XtC8NLL1yL2KiOOiL
	bc272J+wlK5ZM7tkyQIZmylAGRZp6y2nets30s8B2TAzXXqL3Ai1/sazT9p444xkiOXhDe180EZ
	wp+kHM5ucBlDXuRvWNAlWGegiag=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b41cb3e4b9mr34193609a91.58.1796257142499;
        Wed, 02 Dec 2026 16:19:02 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c7d10d11sm1389871a91.6.2026.12.02.16.19.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:19:01 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: aaro.koskinen@iki.fi, rogerq@kernel.org, tony@atomide.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 linux-omap@vger.kernel.org, devicetree@vger.kernel.org, 
 Andreas Kemnade <andreas@kemnade.info>
In-Reply-To: <20261130213825.3927544-1-andreas@kemnade.info>
References: <20261130213825.3927544-1-andreas@kemnade.info>
Subject: Re: [PATCH v2] ARM: dts: ti/omap: omap4-epson-embt2ws: Add
 temperature sensor
Message-Id: <179625714161.852619.8594892084072690357.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:19:01 -0800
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Mon, 30 Nov 2026 22:38:25 +0100, Andreas Kemnade wrote:
> The Jorjin SOM on that board has a temperature sensor.
> Type indentified by looking at default values and register width.

Applied, thanks!

[1/1] ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature sensor
      commit: 5e299f153a87c8bce75f29f3e6773c5f52c3d345

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

