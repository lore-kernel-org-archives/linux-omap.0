Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682892;
	b=pJSTxKZhJbs7OygWgn/eFfFqv+DSvI5islx+vMw3lq3UiG71ZK7wSR5zu4fxXrjOE1i4
	 zXSGR+Dqv2m9c8Y9dGJ3FqpEnrGctvYTYBqMyPhdMw4K8ehUCh6U8UxlqMBVMRgdvmXNU
	 6NHXYkzaFZmpQpzf9lESA6+xl+7pF3OSj+1wsbnXEzZ5cT9B4Us6teUDR89s4S1YRifJw
	 dsqX+TkTQT6X1RaFJvY8greM7fNSNjcWIcu5q3kdQZ3S3y9o4K4hj1/M45d55Yi7LgEE0
	 21jEp70/MaNY9ynuWeaBB8h7YM/O19FrGh9sI53tIMOuGVTYbMOi2UJqeQq5H9WgRAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=taqlvweIoSd0PjNeuG31Y96uWnhBGRBysKj3kn26zd8=;
	b=BViNsvwDPV2gBo8v1rW69zfe0llEnbHV42tGS5Udbhz/PFK6RsyAktUlPGq0s1I+hav2
	 XmYPsuHDtUrJJ4tA3jSvvi97CkVxAywEbolZZxJ8RkKLZ9B3E4q/1aR6BYGPrN1f8NI1V
	 u262eOw437QU/sTH3aPlzM7azS+2tXKvOxOitEZI08yi11EMyo9C3y0QVl0WFZ0BfKkmT
	 zhknK6biaxM9cIJ7R5f1/h/rbyXSAPNKnXI5eq+BzlLCz2DK5YUwsUQUPcRdTiUDtzoKg
	 z/fMl6I2sJLu1OzmX4cIyFfuJXQ7jwsuMz0ooVlBHlArZZTfg/0ASpKc0TE8H3Uqu+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QiB3ZCVr;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26684606A32F
	for <linux-omap@vger.kernel.org>; Sat, 19 Dec 2026 12:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26684606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QiB3ZCVr
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9c302ec1dso72165a91.3
        for <linux-omap@vger.kernel.org>; Sat, 19 Dec 2026 04:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682891; x=1798287691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taqlvweIoSd0PjNeuG31Y96uWnhBGRBysKj3kn26zd8=;
        b=QiB3ZCVrRZ28B+k7BINEozGVSLiTma+GAKCzxOPVaMhz6tLAtdSxFb42y8To21VTiC
         YdvpzUMcwEpp/2jWPS9ksOBUemFOFC7ssFJkBzK1UFiB9FU1sNYXSUKAa72B3PUKwGbM
         UQdVU1zbQpj4qmMzby9RmutnMvPw0SerwjIhRTdE+h/k2FxIUGuf+qQ+JIlyxNqcR5MH
         VyHTbMY3G8nS9aJgvY/g6PlAgSYMeULD1Y6W4jsVDFdNPkSpoi8EeTce5hJOI2rrNQ6V
         6PMRW36iOb8C59J4dvhFjqWgFLct3r9YlsqvbPogZhnDjvLFqJcPNN1j2gdzE6uJgczW
         TEHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682891; x=1798287691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=taqlvweIoSd0PjNeuG31Y96uWnhBGRBysKj3kn26zd8=;
        b=I27eZCHUR1S01qkafPtjvzkZOf9gQY1UzDYn8eOa0MY3y7BsS69im7bEJeHfXP9+uq
         rhQQS8oK1B08Jl2oY+mAbHNLjJLzOtGatw8Q8kFqZEfILbhlp3hP4vkLo+HcoFD/+Jor
         UwIIl3JqwvUId6qdRpxvDIMnjfgfF1vKyV18B9UFwof5Kj9dw71VrzvyQP73RZKXzhTm
         Pc76i1pJ46WctcU5WRwhFM54xRXlEl9VYHjl3kOX1EHmrLJqPa8hB0c+nEzhmLrsdHnQ
         Y51SKX2DCAWkrt7lzMU6NGnyFxSlxHpNu7/DGf5ZKnmpr67SYi0ChUDs8fzyrnpFkME8
         BNqw==
X-Forwarded-Encrypted: i=1; AL+hErF33DM2/XI60m3DkzMYEclmnv0eXpjqD5s8wC+ChCBitorf2WsZtGqHCBJ9f2JvU43rIFgtYda5YGsT@vger.kernel.org
X-Gm-Message-State: AB4q+uEKi5HtjXaDn+JrxC4V3bGjeRuN4bMl2p9ECvkpjBMcHT8PBxQ1
	VqNTB10VStNetzj8+EuHv9QCEnRkypcyHBoL/eaodoCFneRz1Rpfpvn3
X-Gm-Gg: AZFdTZdkoHK+nmEuNTGVpmWnPHPTFNqzNrrjdPc/hzlsVVwRHJLhRZz8yVNoRP5E4+A
	jfCq8qsY8z4c/VmztwTDBKeh+tdXIXuE5/Pa1/IfQc+AZRgf6B3Cuq4F+gs2QwNJEkHKHb7U1+0
	WkXpkmY7M93M3rapuNcR8Lpj1EP6x5zxI9af7ctUmMPPvthlltkeoQNTlu4las+QD/FNjYB4xNn
	KaBfJApX68BCDM7ESaQSEzepeOqXrZROk40kp09mXfgRn820olij4jsg6U0a9qvLS4Zixi1PU8n
	o2lQI4HOfWjvGKEnk0b4s1WDUjjYpJZqHbp6THONzlohWzeNt6KvhQioTN0Na/Bk/vkwdz4p/V0
	1xnfA1Bua0/TffpPsHii8TAX8qYPmBD7ZKtG0vf3c9GWQn86KAkxbQTWdULIApd3DfVS4GEQnKp
	+r+AHBbkRXz9THxQmNfwNNzeaBuXKV35u5S0Ja2tyKLLrzMOIIrwhWaFb2+uk9H8UqaP0mUS5AR
	oHWqQIRO+aVArNgpGZT/9+ACV3k7hAkBURsakK8t67UAD0gnNzSSUMYW3Y/VdOBRV+ZrElpQIZP
	MX+TwU95tpWyE26sAnOdnqEDcBeKbdaCEcWj5R4q4yo81haI39QfttaGb2LfX93PLM8K2H8nk4u
	5LVNGKMFF97sGg0ZHuvZ96rRtAJY4S1jnyWa4k3/AY6zGgrTSPfyUPZYtVblMH8hES8AQdxYIyA
	==
X-Received: by 2002:a17:90b:588f:b0:3b9:4cab:8d4f with SMTP id 98e67ed59e1d1-3b9b654cfddmr1130193a91.3.1797682891344;
        Sat, 19 Dec 2026 04:21:31 -0800 (PST)
Received: from NV-9MNJ414.tailae2068.ts.net (2001-b011-2019-19df-e520-541d-525d-362e.dynamic-ip6.hinet.net. [2001:b011:2019:19df:e520:541d:525d:362e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm1184580b3a.51.2026.12.19.04.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:30 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Yiwei Lin <s921975628@gmail.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] PCI: j721e: Fix runtime PM usage counter underflow in ctrl_init
Date: Sat, 19 Dec 2026 20:21:21 +0800
Message-Id: <20261219122121.2657-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218182747.2253251-1-rathodpriyank@google.com>
References: 
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 2026/12/19 02:27, Priyank Rathod wrote:

> Hey Yiwei,
>
> FYI, this looks like it's already covered by Hans Zhang's patch[1], which
> also switches pm_runtime_get_sync() over to pm_runtime_resume_and_get().
>
> [1] https://patch.msgid.link/20261210101806.1932694-1-18255117159@163.com
>
> Thanks,
> Priyank

Thanks Priyank, I missed Hans's patch. Please drop this one in favor of his v2.
