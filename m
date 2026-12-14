Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259282;
	b=yxnh3eJeh6A0yit5iJwMFYeZ1gfzuefeGZFgemAeK7FNgtY3/DeGr0Fr3oYelf8WZ+50
	 yVgN0nQaSwHlgC3i/Eb0jgS6CtU4Fivlqx+1y81tI4vRMdkgLcT7yeR056MPRcaCbCbMz
	 1U4ljKay4wT62tzmPLsgB6SAvsZdr7F6DaVvFt6jX8miqainS9JhGboFnKZ529BbWmduW
	 g3+4VOvWu4qS4+ZAONxXfMdfrRPrLkMyiyfgEYJiAtBPKFyge7TKLveEiysESOjiBkf1f
	 e942e0wYOgVxsTubX84NCo8xcyj8V07qoCXMA+likdva5LYv5fF92XdkPpw/AMgHvMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nY2f2I2ukQN94DcWXoseeCPb08Rfrt78s/BMJgaIx7c=;
	b=3IsnMDYvvdeEf9M4q4eSuwvHpL9Qgw8eW9CYduTm+6C4SV9HZtH6Qua7wfnc6TMHSUp+
	 p/JxOdP4hzhg0BNenKhxJPPRKMPE9QoNMXzUqJZW+ugTsXbmYjLlDll47wjVFX/FcUExU
	 fZJCPAF0BdvvCktB0VfSc7PSrzwyXrK2keHMQSFxOlcPeJg+5Szz12o3f7OjSe8ZfXuwd
	 uAmzHGSqEvicc0YlcRztgsmbOziOaAUtgbneN6tYzxH2SKtZBAkIUouvdUBB/6c5KUQnH
	 12dA1NrF7AgmsVby5u1KpVifD+sxRkPV1LgGpl/6Oy+tM7/IadhHWrcBxDy9SKp28Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z7P0Nh84;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BA0606A680
	for <linux-omap@vger.kernel.org>; Mon, 14 Dec 2026 14:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39BA0606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z7P0Nh84
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490d59c3edaso66071f8f.1
        for <linux-omap@vger.kernel.org>; Mon, 14 Dec 2026 06:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259280; x=1797864080; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nY2f2I2ukQN94DcWXoseeCPb08Rfrt78s/BMJgaIx7c=;
        b=Z7P0Nh84H1j77oMiGu8hfbAdBwLnlc+HOLx+0vPa+A/0FBu+VOw/w29o/ohAM3qFVT
         uZuFqP7WV/g+cb0wkivdQbFLV0+AK+8KTMP+zpq1IjBMOIdsmNZjh7HtipS5JcN1vwkj
         Quk5TVH27ptOXbRvXJxzDalkx9wv9bnhOmqU458PIo6X3a+bwvd6i801sMnHY+ILv5JQ
         vtCXmJsQOiTiLYkXsCtxNnFsodAyoxhYME/azs67ZrILl9RORo3TtuT1G56Fq8BGVYUx
         twtvrT9tM99HOzPu4464/0453TaRf+sIzWew3BAW9vYADCs22QZkjeotoIF+ibDbdIIg
         FwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259280; x=1797864080;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nY2f2I2ukQN94DcWXoseeCPb08Rfrt78s/BMJgaIx7c=;
        b=KgY8zLBn6B7y5KJ2RgnxRkreMaMrAKKTliMmUK9kUF2hBjXFCf+wTF0NYD/ZU7bfef
         Z0upZIscYNS9BeEdlmiiM8NHq+qi9zec6q4sYzCj02v8WTiRSUFNHLMMXOZ//WoeTBbD
         w+CxZsOdHQjfZempZ0W4Db6elZnnQMLWoY9h3KRnk+QoqV8uFBau3HXeMl6mhNPNUfDm
         RzkSK6QZIgSdTWZaDo722Qd8ofboFVl6QUJQ8TO6DnPaEaHA1ESLxseydSReD07munZm
         XFl7X7iz4qHtXArU8AfdZbtuTA7f/Y34fQvBK5XOn/M5feXxngDBffbHGaVxHVVl1aW5
         UG3w==
X-Forwarded-Encrypted: i=1; AL+hErGNbbaPDV2qTQwVv8CZW6RMVG/168H2qs9hVyTiG8Wym0JfY2xlO0c2H1Jro/E/MU/NClKq82KBLyTr@vger.kernel.org
X-Gm-Message-State: AB4q+uECwGUrZ59Q1nwBt7KbplajhBLByA0rgwfAzaosfHSj/AvtrCId
	XxsHTHEKbu1UCGNTjoQyZc2Vnp8Bj24lyRrsHrpLVT5VYWwQX6Y3FMyix17R1U3IoK9/2I9T3DQ
	L5aDA
X-Gm-Gg: AZFdTZe57cmZ9KV6VrSJI/a6D0CJj2mh8MP9PeC3CF+aQR9k8l0lKGVpdj1EHRPcZky
	sh8u+ylNANn5nOwUJI4pVJzDMZJEKObV6XuAbTavu2KX+Kj237KvJJQz3jNyS8pKay+w1uzMkW7
	x6dXm5mnRewckTXRTCqS5P7dgl5CV6qkCpgHCdLOhPODXom638vZ+3w+5RH4SeZewPCEQ1Lx5ca
	XRddAVV8wXV01FNrxnm3ClUxAln3GYj/GoUxPnIxmONNsjnQjyu273tKB5L6aRQ1+u1kx3nT7MS
	360498P/fSjxx59iGwevSlUMjCBkXu5/Nx1pIZhU7MnLbcnv+PVa7xsAe8wMImjkDWUo18ih+3j
	IgDVAVMyqknpRY+FcsYTTFDLGwbKB0WTzkJ5axHZYM+/7YSWuKK7OoKd5l6/OxhPN5U0HAg7318
	uaQKpdOa4cSsLRUej3bPCL9BP8jy5gJ4rnt8N78uywVSwnBk3GKwdp9LvO7iAHZ7dkKgLSAZgdD
	OHMefvbrAugQ+rys8ygw2KGwqzrfZKBlh7R6L6d2XVfXm3rNMLlmvaHFRhrRhUOWPT2x9M/UwHx
	fQurDvR3JtqRFi9sYVIhnICDnb7mhzbJtB6l3tKG74zLaUR3Vsy+KR8zHEa8HWp7dGE94KRORMw
	eCs/9rG5zDqW0uRaHQJ38iqr+pDktRpWLSXYkKg==
X-Received: by 2002:a05:6000:220c:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4e8a4a10a73mr486228f8f.4.1797259279511;
        Mon, 14 Dec 2026 06:41:19 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:18 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:40:57 +0100
Subject: [PATCH 02/10] hwmon: (pmbus/lm25066) Do not scale telemetry with a
 don't care bit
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
Message-Id: <20261214-lm5066h-support-v1-2-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=4439;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=icAshvnzZdGm+SRLPkIQXMRqXZ8UK9KjIxbmev2YTb8=;
 b=IVb9BgNemZEKcCkahIfOglCi0LWptn7s91d8PsHqPFyGIXa5SS/jKLb+s+Dm4HK3k+lchlTnm
 SCN2+TrsNrqDvXT57kF7y3S9Hbd/5OmLyefEg3OsLfGsxQuTLomJ7tA
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The current and power conversion coefficients are picked from bit 4 of
DEVICE_SETUP (the current limit setting). That bit is only in effect
when bit 2 (the current limit configuration) puts the register in charge
of the current limit. When bit 2 is clear the CL pin selects the current
limit instead, and bit 4 simply reads back whatever it was last
programmed with - on the LM5064/LM5066/LM5066i that value even survives
a reset because DEVICE_SETUP is backed by EEPROM.

A board that leaves the current limit to the CL pin therefore ends up
with the coefficients of the other setting as soon as bit 4 happens to
be set, which scales the reported current and power by roughly a factor
of two.

Only trust bit 4 when bit 2 selects register control, and otherwise
assume the default state of the CL pin, which matches a cleared bit 4 on
all affected chips. The 'ti,current-range' property enables register
control, so boards that describe their current limit setting keep
working as before.

The LM25056 is not affected: it has no current limit configuration bit
and its bit 4 is a plain current sense gain select which is always in
effect.

Move the decision into a helper and document there that bit 4 does not
stand for the same thing on every chip: it selects the wider sense voltage
range on the LM25056 and the LM25066, and the narrower one on the LM5064,
LM5066 and LM5066i. Only its mapping onto the PSC_CURRENT_IN_L and
PSC_POWER_L slots is common to all of them, which is all the _L suffix
really means.

Fixes: a86e9ca4eda2 ("hwmon: (pmbus/lm25066) add current limit configuration support")
Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/lm25066.c | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/lm25066.c b/drivers/hwmon/pmbus/lm25066.c
index 742244b86570..89c4b6e39e80 100644
--- a/drivers/hwmon/pmbus/lm25066.c
+++ b/drivers/hwmon/pmbus/lm25066.c
@@ -51,6 +51,11 @@ struct __coeff {
 	short m, b, R;
 };
 
+/*
+ * Alternate coefficient slots, selected by bit 4 of DEVICE_SETUP. The _L
+ * suffix is historical and does not stand for a low range, see the comment
+ * on lm25066_alt_coeff().
+ */
 #define PSC_CURRENT_IN_L	(PSC_NUM_CLASSES)
 #define PSC_POWER_L		(PSC_NUM_CLASSES + 1)
 
@@ -463,6 +468,34 @@ static const struct of_device_id __maybe_unused lm25066_of_match[] = {
 };
 MODULE_DEVICE_TABLE(of, lm25066_of_match);
 
+/*
+ * Returns true if the alternate current and power coefficients, the ones in
+ * the PSC_CURRENT_IN_L and PSC_POWER_L slots, are in effect. That is the case
+ * whenever bit 4 of DEVICE_SETUP applies.
+ *
+ * Beware that bit 4 does not describe the same thing on every chip: it selects
+ * the wider sense voltage range on the LM25056 and the LM25066, and the
+ * narrower one on the LM5064, LM5066, LM5066i and LM5066Hx. Only the mapping
+ * onto the coefficient slots is common to all of them, so key off the bit and
+ * not off the range it stands for.
+ *
+ * On the LM25056 bit 4 is a plain current sense gain select which always
+ * applies. On all other chips it only applies if the current limit
+ * configuration bit (bit 2) puts DEVICE_SETUP in charge of the current limit.
+ * Otherwise the CL pin selects the current limit and bit 4 is a don't care
+ * that reads back whatever it was last programmed with, so assume the default
+ * state of the CL pin, which selects the same setting as a cleared bit 4 on
+ * all affected chips.
+ */
+static bool lm25066_alt_coeff(int id, int config)
+{
+	/* Every chip but the LM25056 needs bit 2 to put bit 4 in effect */
+	if (id != lm25056 && !(config & LM25066_DEV_SETUP_CL_CFG))
+		return false;
+
+	return config & LM25066_DEV_SETUP_CL;
+}
+
 static int lm25066_probe(struct i2c_client *client)
 {
 	int config;
@@ -556,7 +589,7 @@ static int lm25066_probe(struct i2c_client *client)
 	info->m[PSC_VOLTAGE_OUT] = coeff[PSC_VOLTAGE_OUT].m;
 	info->b[PSC_VOLTAGE_OUT] = coeff[PSC_VOLTAGE_OUT].b;
 	info->R[PSC_VOLTAGE_OUT] = coeff[PSC_VOLTAGE_OUT].R;
-	if (config & LM25066_DEV_SETUP_CL) {
+	if (lm25066_alt_coeff(data->id, config)) {
 		info->m[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN_L].m;
 		info->b[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN_L].b;
 		info->R[PSC_CURRENT_IN] = coeff[PSC_CURRENT_IN_L].R;

-- 
2.43.0

