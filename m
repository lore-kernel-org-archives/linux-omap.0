Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831188;
	b=YnpSYduShIQ4jcA0lKeWn9Bzo5V11XV4Mf/ixtMRPLn+Lfyitgdq+zPCsIzJbedmlCMA
	 YrRJeiE8TeOAKWMtkYuHkgiCLfwpfcW7GSmANq0eWr0uHslNytjBS/4tDg66z1KV/BpKp
	 ziQ8x8iThjthaxVNUK1s6QIZbN2ktZJzLbEz5or443ZDCKCKlO8x4NwZcNIngnXF45uLb
	 I//rE10Ybc6WNh+a5nREidmxM88nLBFC62kT7TInlvnugaiJ3vyfGg4ooYJ36GweKe1TG
	 x/RDBwS8mcLRGwiqBm1l5dw0AKaKD39yDH3YGWQbSHZNVkFYbcM8YgkKzoaLcKgm2Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K8NRrHYB3XLg++FD4DwmZ9EKZ5c1GjPg+EIdmlCtrkY=;
	b=QiG2qp2uL/LmYDMNbxttbEaWxnHjgUzP5UohiFtulxZ6c77FXyNH+Aniwjy+ndS0plEG
	 7YSlFRgc10SbUlDD5Myvx+dQ1YwF822zaljxnHJcK6eOxkUZ/KETiENNr3Cqo7Qm3hU7t
	 ix+y/Rf4D4cJypIsBlz3o0V2c89fBM1JqDixp9c8wQfLkNAVi/CFw8hB8LgW8wBgfPPYo
	 b+hdHzYUrSPodnobgPbQKGoe0QFuT/+eo4bOyqh0amHGI6Z7eiIB+Cfpub3tlPpc1wSs2
	 aSCwmOTID+4Q7CgevRF04n12kgSjeqFDkey1OErq0JAZ31zVKjVAPAgaBH91MRA/14w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmcQcWup;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D1D606A32F
	for <linux-omap@vger.kernel.org>; Wed,  9 Dec 2026 15:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D1D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmcQcWup
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c516a192844so147783866b.1
        for <linux-omap@vger.kernel.org>; Wed, 09 Dec 2026 07:46:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796831186; x=1797435986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8NRrHYB3XLg++FD4DwmZ9EKZ5c1GjPg+EIdmlCtrkY=;
        b=mmcQcWup4k7j7YO1JisR/PhCzZ7KEvGivz8pBLyK13IHTcmQvFCnoVBYqXr3aw8Qxk
         wh/whL9Vi8WVJ2HpGU1TIA72iTzj8Zi9vJjfSU/047MvtGOOlEiy2iXYyQhVp5L1F+LL
         lTQ7yrg9Qp/nShNpOfjot/5KHqm8wxW8QP6j5jFRh1iBoHRxdPlWimtuvvFnwTVScE8x
         Pw8g+ORpSggdHT5xKvp5AG8dNUN3LraZZGVEmtslGiQxDPGXXz3RVFIrAOklNWS6ocUS
         zQTlJtsnAiyoRvOEsXsh4gSa7mRc0x8o7ja+2eUKLjcmBu2YRIsKHHXMm3ZdKdx+4Ng2
         fNvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831186; x=1797435986;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K8NRrHYB3XLg++FD4DwmZ9EKZ5c1GjPg+EIdmlCtrkY=;
        b=kmpDwLzGW7+qAAXILpG7Ibe/OEMu71C3HtWniFx1FLmQ1yg8gr34ZXVe9Q6ldBjsrf
         NUTPSXL+mFMT0pb0IfxsYAnla5RTxE/9helUPz8vixmOfu6k8CwJvXeXqtSScvM6B9Q4
         5f3fzzOwWxrHf4wHPGFlTRgAcEkG0OmLdmOPyHFVATBOdOA0u5mesCc0WFXdNdZfgXcG
         vQTvC+k4MEvug18YYCESzsqMjNIX7S/S+rjVKpO3psW3vWwYmhbMPRodcUnSexAZe4lE
         5d+16g7eyO1uiTP13n3LMqimkJzWuYUn+Kb9XcnBtIPv0DvVE3kiahlc6/h72p/wrYDx
         fAzQ==
X-Forwarded-Encrypted: i=1; AL+hErGBjopzKThdxZqYdbACtc7xGcGwf8R3L4cCqVZGKsvGRVWSbtfhAFDn+khwRmRsMWc1Sl+spvI54L1I@vger.kernel.org
X-Gm-Message-State: AB4q+uEXEK2Zj6glnKySk5fqepK7z0YVuQJc5MaeoTxK4XbN98HyXGaY
	aYUTR7IvBbGaKca3fj7tKmA7yOiAurASBU3gv6XNAk5SIl1J1tbxLR/R
X-Gm-Gg: AZFdTZfGLZe+FluglrdbD0I23BXznqzDYSaFLGX5Z0Y4HHZ+NcU+EwaAlBYjNn7mp0z
	L07kUiy/+qAw/lPDTc+YKD3TcNFfBhpuYUGCNs//wMIk5rUL21h7bsLpPsj8Q+z8MOh9DrLUGgn
	CCf0Zv6E7pEQeqekDWV9RPiOLJI8M6wIJ4izWGXr6qEzWnQxRJAlM7WkxINlc83FKvR9C3LKmVl
	7XgzflJp5T/UYUpMKXTrhLM8aMyQ9PVwAoDeZ1qRvGSxhlO89V7dzgdk1qCy+ewcSjbo8ylmhqX
	hBX4tGJpNp5ohTwiceC9yWVe/ZtxVupz2q/QBQFbTHND8LA8PMJHcsjQ+uzNH+cFr3VNlFZov4o
	LEBnnalLPQSndYzFzbZ131Y96x+/8HTOWNo3qqrYPlE6JxYZwEorc/5mbWOa6maZ8y77lEg0tU4
	HEsc0pHjrR66hoNlJj9dZyCPTSJDZfazvdMYjNKP8N8h4xsv0/g7Il9J3/3sGga9MvZu5RlHMyw
	fRRtfqp9zvTUT9X7+ithWHTFKJFfengdX5rEy7Y8xaoUe7NyJBGsnLiD9J18FeKZFSnbbZ7w70h
	+SqmvZjTk+KEV5RHVciMOB0LRaPvULMRb7URJU+yZTC47cqdxYtzEP8JiA4aWk4VqJNfMXweKbo
	1rLO3n9bHFM3EdDj1nNOIS9aCHv8HkWEr
X-Received: by 2002:a17:907:a288:b0:c55:9a54:4059 with SMTP id a640c23a62f3a-c559a5442e7mr199663566b.1.1796831186102;
        Wed, 09 Dec 2026 07:46:26 -0800 (PST)
Received: from fedora.tux.internal (85.191.71.118.dynamic.dhcp.aura-net.dk. [85.191.71.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c98646sm88442466b.79.2026.12.09.07.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:46:25 -0800 (PST)
From: Bruno Thomsen <bruno.thomsen@gmail.com>
To: devicetree@vger.kernel.org,
	linux-omap@vger.kernel.org
Cc: Lars Alex Pedersen <lapeddk@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Roger Quadros <rogerq@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Bruno Thomsen <bruno.thomsen@gmail.com>
Subject: [PATCH v3 3/3] MAINTAINERS: add entry for Kamstrup boards
Date: Wed,  9 Dec 2026 16:45:58 +0100
Message-ID: <20261209154559.19743-3-bruno.thomsen@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209154559.19743-1-bruno.thomsen@gmail.com>
References: <20261209154559.19743-1-bruno.thomsen@gmail.com>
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

Add an entry covering the Kamstrup i.MX7D and AM335x board families.

These boards are used in long-lived products that are upgraded to
new kernel versions regularly, so keep the device trees maintained.

Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>
---
Changes in v3:
- None.

New patch in v2:
- Add a MAINTAINERS entry for the Kamstrup boards.
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..2503a59a3b78 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14352,6 +14352,12 @@ S:	Maintained
 F:	Documentation/hwmon/k8temp.rst
 F:	drivers/hwmon/k8temp.c
 
+KAMSTRUP BOARD SUPPORT
+M:	Bruno Thomsen <bruno.thomsen@gmail.com>
+S:	Maintained
+F:	arch/arm/boot/dts/nxp/imx/imx7d-flex-concentrator*.dts*
+F:	arch/arm/boot/dts/ti/omap/am335x-emperor*.dts*
+
 KANDOU KB9002 PCIE RETIMER HWMON DRIVER
 M:	Andy Chung <andy.chung@amd.com>
 L:	linux-hwmon@vger.kernel.org
-- 
2.53.0

