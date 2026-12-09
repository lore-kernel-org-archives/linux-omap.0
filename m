Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850992;
	b=ug+SVvSjueJNDx7HpSi5hPlEiyLKw+pC+gyTfW/wSc6Cm28AQtdFBkEFFidk7a8z1H5T
	 p+BZg/jzwgjD3x/ncc/tLshuBPEQCDfAXhEzCbIxaVv5drKB/LN7ro49if5/RJL+ih4jy
	 FEUxT8T/FCxqjQBnNnt+6KLU5v5m2uDqfMY3f8oyjbrFsPhdaITC4qT0p3oRcRxu2VMhg
	 0Vfoq7BlHVXZqPbfB5vVdpce3xKJdkaI4pxqK9Adl72drfxPHWi6phyxcDNKxNbJkBxZ+
	 NISsSiZuTBbBcEm3mOsSlwOKS2s3GS2trXCI4QIFx2XN5myu5GzB1WTT3hK6dzu5sAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nCKlINStfEqmzV0eKS8C8N2yWwcg6J+QZVr8a0fBgYg=;
	b=tR/o2VMxy48iIy0u5lFCuv51j7G7MoG3MIBoMPYb2ducGxupA0zgR8aRVjQeGewrYCcp
	 Z7yFrZr3mM7NyCk7bIaNTmYAhU81KzkjG4VOJYKb7YBwv7PgGTwH0JbjBCYWFunfSG+nX
	 swXVf9Q7DJMsolV+aiHyxBiatHFRVJ8WL/9kZwxY+WzC78x0TzOt9Qxrk7okhP8wqz8Fk
	 rvs9coqjPxx2rZl9L5mHCDYjFGCNQVlg3dy2IPFrEpdK6ZKtUmySYtZHwzJGnQELSqvJn
	 WyDPkPa+QcxiWHoKdIY7mYtimr1NBM/W8fGUpba2PBSbRZVMKXNbknnWDgoWcZFs1Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSwiiQ3P;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07019606A323
	for <linux-omap@vger.kernel.org>; Wed,  9 Dec 2026 21:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07019606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSwiiQ3P
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874781f6easo215302eec.3
        for <linux-omap@vger.kernel.org>; Wed, 09 Dec 2026 13:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850991; x=1797455791; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCKlINStfEqmzV0eKS8C8N2yWwcg6J+QZVr8a0fBgYg=;
        b=MSwiiQ3Pd4dRd/FdV3W2fD1OaztkCd1EBwaqDDj+Xpcpe5xAj0N3X4/+ha7cUk/tOi
         ba8t3r4/T/K9/kLLKwAJXXhNJsFEDrqXerxXJXKl0F8Ngr3sTjeFiQzaj4MVvnrWtOP0
         ExVurYulupLrmGNKV+0zs/x9nqHfDFgJxaWdUc7Msk7nje5NJVdIHZ0qhvP80N3ExiqB
         vl2Ei8YibUJW7OKqInIXao6NSJyfUq05LuBwGWZyGWk6L28vAnm/9vPJr/db4MAXNhp2
         bFmitDLC0di40+Xy/2bDkEvzIPtsvGY4fmrXQ7zOZLdyEt8vCL/mEfHAXKbG+ZdLokpr
         VaUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850991; x=1797455791;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nCKlINStfEqmzV0eKS8C8N2yWwcg6J+QZVr8a0fBgYg=;
        b=M0PGnPS1lWUCxiqXmeGDws3K+xVEys088FamNa9gmRjeONgK0u4B2ZdhwZmjvyV75O
         SW9HsKVP9fmV7rT+shxVm2xIutteevJonS6gC2sJ9ZaShcB2BIG/gUHZWLKGUFQkKQYo
         8wYyRcz8szmSLOKaeOOhJ3Ue3/vFMu29wMna6Jb2PS1O4QTpq/E3WtQYaOIo5WYViC8h
         EfvvmCTc3Iif0r5v+GQW0/ltIvR3WT2uHuQ3px7Di8EmrJqyC37JJoKHA2xB5EdnZGmu
         YsLFsnsjYOCvqJH+dV8KFdS6GzJA+N5LWoEt5Ov6tm6FLJzERf9f6LPkNYYDMGp9KwK3
         WhYg==
X-Forwarded-Encrypted: i=1; AL+hErGiGVuNeEQ5/P1XfaxPWORSWxb/+kAqIppTJFKLFbzzBXGafMG/YTnQLR2KLDTs3qgntJA4iASjxu3v@vger.kernel.org
X-Gm-Message-State: AB4q+uE7AFSqaO9k5d38PJ4np4kpOxagbHgk7IjVkWGAr6409NjjxoyL
	l3Gmeo268bgiAQzq6Tq+J8N0YFgoGzzF4tuGQ5uEhAk5eGKfhsbRtutf
X-Gm-Gg: AZFdTZcm+41+F9hSvNLddG1DKUhLKIfCfi47WmeEkcpMzHD7lX5QKCOfNhglfkqD6jU
	VFtKaVhpOJlqcY/Y462eTFHkvbT9DyDU+Y/4PYHirMNTNhjAt1ms6pGvHYrfJFLSqWUYkCqYpih
	YN/pQaoSk0qUpTVxRR7+dUGLzujNO3eE7INop4B/rJVh/x9sR3xC4Ja+rNSTqB+WCDUFMDqB2Hz
	zwo3BLr5diVea1cQ98vkOUqYa7mS1CCJYx4n4WQwFPyHQW7aex5Ps+0fPfYXZN6SPzXdl5orz5t
	osEzZAVWPH8jA7OLBeMepd7J62mpGHaA/xSbug30Eu7yLGw5IjJXs3Ps02R07tw/Rv34Vkbrmoj
	O+837IDmunXIKdSJHZ+ExRYs8q0r7ZgSKRabtJV7y86F51/8xUQvepUTWyad1wcfyQyOSDvJ3EF
	MbKFw+dI4OIpfDAveAX/LFV0xboiQfks4fSHQMJK8lH48NEBewqN6X3pFCzXaU33yKjM8/DCGny
	rPuaFDTjBQdHjpEw3CBfxfer4J/iZMRM9rN97k5xSBhX7Q5GNj8DOqq11cIHxXXKqUWb0HIaG3s
	h9wNvxeH3Cmddlxd+ZTNz4nTsP18tiyufaYXTt0B4w==
X-Received: by 2002:a05:7300:a94e:b0:36d:cd5d:d809 with SMTP id 5a478bee46e88-389c3a8332amr4982815eec.1.1796850991165;
        Wed, 09 Dec 2026 13:16:31 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.16.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:16:30 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:09 +0530
Subject: [PATCH v2 2/8] dt-bindings: arm: ti: omap: add EETS PDU001 and
 Newflow NanoBone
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
Message-Id: <20261210-ti-omap-dts-fix-v2-2-4b0904c4688b@gmail.com>
References: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
In-Reply-To: <20261210-ti-omap-dts-fix-v2-0-4b0904c4688b@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Mark Jackson <mpfj@newflow.co.uk>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-omap@vger.kernel.org, Bhargav Joshi <j.bhargav.u@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=992;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=5WrVHBzqWY7QDdZBR/faJ9K+walJIwAhIWosDWrRIvA=;
 b=u4xeyEx1P5K7xiimAalse/UoHu/N/NoXXgVA47f6FXJiN73cWTrviG6WtwNLq4NWL8Qzr3f8S
 s1iK/HJF4FnCwcwGWFxeQUn1ttKmxaHnpNjyV0b6iBBGY2LalhFNrwU
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

am335x-pdu001.dts and am335x-nano.dts are in tree, but their root
compatible only lists the SoC compatible "ti,am33xx", so it does not
identify the board. Document "eets,pdu001" and
"newflow,am335x-nanobone".

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 Documentation/devicetree/bindings/arm/ti/omap.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/omap.yaml b/Documentation/devicetree/bindings/arm/ti/omap.yaml
index f694dcbf23486..80fb9c3a95df5 100644
--- a/Documentation/devicetree/bindings/arm/ti/omap.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/omap.yaml
@@ -105,7 +105,9 @@ properties:
         items:
           - enum:
               - compulab,cm-t335
+              - eets,pdu001
               - moxa,uc-8100-me-t
+              - newflow,am335x-nanobone
               - novatech,am335x-lxm
               - seeed,am335x-bone-green-eco
               - ti,am335x-bone

-- 
2.56.1

