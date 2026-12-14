Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259284;
	b=G1ECvfpJ+MKBn6UQAYi/2GiUQB3DbB4Bxj/GdDmGBcwFDmHRJadJQH9hosrLzG0zUjS1
	 mwtINwGlw4uQiUo12K9Ll28ypTq7uYo9nR8PjPpzSTuLuqi3/9YvAPa+ImwMrhD3Qe0uw
	 28apokkGyrPqC2od8infNQ1e7DVh8LXJnxmrpGMWqKkpsMNRlWIfWSYeC4hkfJyfR/D/g
	 BZxPhBs/il0PafBMyuKgw0ic9YkHWslPmLkMCT5VWryJ/PVPfsNIut1PwUTnmvxiry5+e
	 Agj4kNy31vDu0QNC7YKaPbxF9Pb/7vulGLhV9X2yYlMqdAL/SOksD35qLeFWy7Ukaww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=U5rREZM6k8gcsuabsIGIFNXogkBvTnfBOMvxf9IL7X4=;
	b=M+GWlEcl0oQLVrqcoNm+j1AS2zJRadlPSY1nE/KCd/H2KU2xweKISV3ERifpLozmymOa
	 uXpD98swWxnmCS5mYIYkJhlIri2FqZLcBGwvvkRHz/z6C5qxa/8r5Vy1evUTyvZyZI12K
	 fkFV+HVxcIkNaGhY5fLCV/CG3ZulKbC8RDn/Y08Yusd4aTGoTgVkvwUxe16nCpmMEWuwL
	 vibt8AgGDzXlm4AKi+XdlKJ9HclQo28OTMPV1R5vvSpzmAnlS0FIvY3JcUNYkwI7YlsYO
	 Kxv7FE8lnzB8uboeZ8D7wLI0h66phXP9WJV14W3vkcix46wdkQfyeWwddqF6zwSylAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fWFocWja;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3917606A32D
	for <linux-omap@vger.kernel.org>; Mon, 14 Dec 2026 14:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3917606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fWFocWja
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso31429715e9.2
        for <linux-omap@vger.kernel.org>; Mon, 14 Dec 2026 06:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259282; x=1797864082; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5rREZM6k8gcsuabsIGIFNXogkBvTnfBOMvxf9IL7X4=;
        b=fWFocWjaNWUyI2cdNF0GNiPbRrtowtu0apCJ7X1UK6LAPE3D4S+Tvd+pcu9CfX8CBs
         32NVsiV990Uww17Lgd+hi1hqhQXUDxxa+qe3RcU1pNqPkMQc6Y8HEPGwNO1VrPdiTJXQ
         x5CAJ7RIZaR/5pn5v+BspOiYcyZX4Bv7cU2u3RsTqF6BeMNbTqpbhjdLtE2+jAzvvvoH
         wGd+iXhuQxQySYcT1wVeDVi+nrF40wfFWY/prbd0yQmssknDF9aojMNWOOU8iyulnaM9
         UQ0mAdCTtTmjpynmmqtqeLvwoprVVmLHlSzJVbYBSxKRMtrN0Cu7ZBNg7eSSJIxINCC3
         6ivg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259282; x=1797864082;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5rREZM6k8gcsuabsIGIFNXogkBvTnfBOMvxf9IL7X4=;
        b=BDQBPH9zihXYAcOFeTEHsqq1AV2M6vjfq/+ezLWidLNnNqIySBkqop3FXQp15tdq5p
         exSMGEK5xSbQTryo7Gx1v1+WTE2AaSn3GpWXGzWMDFwW2Q1b730QRRC7QF6+NWAQVttT
         8jpA/MK2cSyJMhDofSmV4G+m144LCoIn9ZlnzYbOy+qkFFh9GpeM0l3ZUvsjiG1xQm0J
         z0zaoLt+h5WK3uI2xPrnZC9vetFb4CTG3cSRfc9XHGo5P48Pc4KOFUrSrZHUXdNSiuYC
         0eVih8Ci9r7ipopbxvm3NrYnn2U6b6/CT5U41j0N7pupm5QOobLz8WfuLd1855P2o4I4
         NXOw==
X-Forwarded-Encrypted: i=1; AL+hErF2zCsyghKo6A488VuxOxlIXfdoj+kQlMF5s4T7WgYSWpgk50Cz1hvZt1P50Vi2Y4bZ75l41s30Bipk@vger.kernel.org
X-Gm-Message-State: APuU4Z9a7rOUW3fFvaRqefNXb6qQ1NT+O0r1AII/TGcD8yUcJkde9oaW
	pmlz5Rpm9cbCHI2iL3bRqWOCy6Qp2jnjRujWQju3ydF9uj2pZpISh3admJ5TOYCf/CiIhE09mDR
	WX1OD
X-Gm-Gg: AZFdTZcvouxOsKK6r78yT86xR81Fj4M0t9WI7JWFghi9orh0UvzbN4SuPcyaDRPIvvc
	qE85r+KOzUWx3vck4IoP2tBCws3mPXU+hckjl5i9HMe74bjQZZJx29yMt3FVZpD/gDzAra9S4co
	yXSxnDLrIvlSiYpV2mQ/I3hJurLoVLm2KyWoXKHKovBRiEVW5O+Od5ksKiUGy/2IngML02E7/in
	ONkkvfoDVGDsB4GoO9U9rMXnXxTDuTSIu/AfH4RKSHgXtyqATJ1gls7ajAgpZDrjcgQulH0v0zC
	BlP3AudQa8gs/CE6GQLWba3IHlymbIQGUKmhH8U+d8LMcqLfE+n7GxQVR4PkAwRQJet1HPbjnlN
	a8pB22WW470zLNlbp2FBbAYXggs8NF/He+54ba3eqspLDURKHJ5aRAV2qFS6qwEAa2Q5WV2OWRq
	CsPmHkM+Nq8LGcAZ7z6/BXjABJ4Bo/qdt/FOdJaUc5DhcvxtYp6i7+CLkv5Sn9Iu2eSZ1gZzMOv
	keZt3HN354kX8MtccXD8MKzbxeFjixRhCVxcas6NpAtryNqHBwmkzKytkXKPw/LeyLB4Z8s9hzK
	5lL2ZImmybLPNQ7pWIualNPAQl++x4zeDldyYiw/OOa4Nx2UR7ijWOI1lSkpqla5m7edaQBoBHL
	Gi/wrenc+xSf3eW+ulcdmGmQSQneYw6QxGhCJ/DCRaaKwN1mD9vKEtF/9WqI=
X-Received: by 2002:a05:600d:110:b0:4bc:39f8:eaf4 with SMTP id 5b1f17b1804b1-4bc39f8ec8fmr73019255e9.4.1797259282144;
        Mon, 14 Dec 2026 06:41:22 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:21 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:40:59 +0100
Subject: [PATCH 04/10] hwmon: (pmbus) Add virtual register for the VMON
 average value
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
Message-Id: <20261214-lm5066h-support-v1-4-d8d49ec150d3@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=1603;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=F7UCYUU/YbmL9fuSulx9cfAETnuolAxaRFQ2BQg0DRA=;
 b=6ilNwJzRly5PeTgR94D8sP/5LCePOojKVuky4pc5RvT7Sqec59BJGcjSCeKsPji27jogN6oWC
 XW/g/Z/gtxfD/XaNQ6RKEeq7SgVOfZESptg2IPfZUek7PuDIcfEeTGZ
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

The vmon channel is the only voltage channel without an average
attribute, even though chips that provide an auxiliary voltage input
commonly average it the same way they average VIN and VOUT.

Add PMBUS_VIRT_READ_VMON_AVG and the matching in*_average attribute so
chip drivers can map it to their manufacturer specific register. Chips
which do not implement the virtual register are unaffected, the
attribute is only created if the chip driver returns a value for it.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 drivers/hwmon/pmbus/pmbus.h      | 1 +
 drivers/hwmon/pmbus/pmbus_core.c | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/drivers/hwmon/pmbus/pmbus.h b/drivers/hwmon/pmbus/pmbus.h
index 5525c048a810..120d324809d4 100644
--- a/drivers/hwmon/pmbus/pmbus.h
+++ b/drivers/hwmon/pmbus/pmbus.h
@@ -191,6 +191,7 @@ enum pmbus_regs {
 	PMBUS_VIRT_RESET_TEMP2_HISTORY,
 
 	PMBUS_VIRT_READ_VMON,
+	PMBUS_VIRT_READ_VMON_AVG,
 	PMBUS_VIRT_VMON_UV_WARN_LIMIT,
 	PMBUS_VIRT_VMON_OV_WARN_LIMIT,
 	PMBUS_VIRT_VMON_UV_FAULT_LIMIT,
diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus_core.c
index 82dac2c6c579..34c65132aa46 100644
--- a/drivers/hwmon/pmbus/pmbus_core.c
+++ b/drivers/hwmon/pmbus/pmbus_core.c
@@ -1904,6 +1904,11 @@ static const struct pmbus_limit_attr vmon_limit_attrs[] = {
 		.attr = "crit",
 		.alarm = "crit_alarm",
 		.sbit = PB_VOLTAGE_OV_FAULT,
+	}, {
+		.reg = PMBUS_VIRT_READ_VMON_AVG,
+		.update = true,
+		.readonly = true,
+		.attr = "average",
 	}
 };
 

-- 
2.43.0

