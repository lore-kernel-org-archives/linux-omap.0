Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851040;
	b=kB2mTM6sII9bHXiLUjJG2mQj0pbzLgJJ2UEnwZDD6wxayjozYaTSVOlWOK6FPNNBU4zW
	 b6rYQRXyofRXZBf30mXcaybnyrHVCQ6GVT1Jf/XhkmLM/Q1hQ0/dPFd/Q/pk77f84WKKd
	 LyPwsNwvRsZcAt/bqRxRWYvcuBYEWIfIU8Y9EpV1o84Zpjz9AgvT/dqzRbC3Df3Fl6MgT
	 GecHOP4Cq4rJSf4CpKYEF2XNcOFaroo3GZUqUCp2cf9ZFiI73mHBcMLAdmnTLQSjWgc86
	 s7nLEC6i7fTgBQlGeP8AdBJd9aR4vITWi13BWiVtTGmCiruLGxlVLzrf1eW77T/5BPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
	b=n05ce04lDXwrotCUtMfCbzt1aQazgGS76/yp9xy8hSoXHqMKekWu/2zQ6KtoWlW7H7b+
	 llxnvFCrmcazQ7vK9t4CI56HGy1VVmYpZPCAnk4n2ajKl5LkwEYMRULKkU5/nO/nqoIRl
	 +jdEaVyr+mlKcr8dED1vouAneodAKywwVtvmLfAhKDs12qZXiCEujdHf/1cbL5cKEelrU
	 FCaWOp6AImpqGhkXEtsoTgeNeJcGgq3zTGklMhoI05recxlkIejpIo2KMHXX59qPaSicw
	 tU5qQ19ie1q3uk/4OIERHs2yKq5gaHAi/DI9b0gXBzvBWMhfmf+oYwttSw0M4iP89ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TQZWxCv/";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A63606A323
	for <linux-omap@vger.kernel.org>; Wed,  9 Dec 2026 21:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A63606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQZWxCv/
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33c10faf6easo213440eec.0
        for <linux-omap@vger.kernel.org>; Wed, 09 Dec 2026 13:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796851040; x=1797455840; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
        b=TQZWxCv/KRGzcGJgwdyMPj89+/99wd4fZovg6MCYK4cMzaB32sm9+P7rCc7lKiS+NR
         9ERBHG/1jCyaBj4FeyHpm+wHGaMkyNrQAA1osb/bsDtseFtoVqSQgzrB99Fte5u29zlJ
         ZNhOFRJ1hD6tsZ6DgppEUQP3P6z/k4bHmv5boVrqOC01EXIGEsTtGhyFJRFWrA0Evnsa
         PqeLIrB2ZuVI1eD0ZZQPJ1nLSxZZbM3gsC3f4mhazkKcB/rm16ssDSYz0YEf2/f/FWMn
         gZmshRoDJ9GGfTB7jAFxz96aDn72KBeEXReXmwpYik3m+ATRXaN5RX/X8FuZh0afupBp
         CtLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851040; x=1797455840;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKxogOx2BvHpC0fSDrE1/UCQgd9KirkQ9fRUasp57Lc=;
        b=X7obJGZwZScKSXPe6X3Xv/9WtJgq1pGywScKh3MLa1B29YGCR1tcQVBUBeJsXI5Vwa
         pQRfFgRFG7dWajXpRSwp+AuM5rynRrav8FXskPCjG4is4xxLqD+V38cwF+T6xp6q5r+x
         p2cyBBv3lYOHYRlV6axm+jC/m7+Zdj6bDnqPUoeVoCKsdZNZdBEqkjgz0F5Uo1Qf6elz
         9y7tPm8AVw/jYJTo5ZBE/mVoa8ivbuT/cmlwnhc+CzabtPoTWJe0giq+eZPgGxfFZ6Vv
         3qctxYyHI0ByzbKuthOIYr/AZ9KxN0XERJbKdcj2DOc0b4ELdgxCK3ZWeUb5gO5o4Qyf
         GR5Q==
X-Forwarded-Encrypted: i=1; AL+hErFvUzyl5EMBQS4Pa0oa+jntvmzF21j4CA3Swhwu//7BYq4Gb/Ygoe9keFroc2cbBn8+fWItpJqCKGRf@vger.kernel.org
X-Gm-Message-State: AB4q+uEztUQOu0qWT8fk9FwSNsrr+ST7Ndw+CZJtGl47fyXxgF4/smb9
	hoTTpMB1/gcJSilO2qULZz0PtD3GptIyhTbxZLJE8Oum5P0aXLW3gYr5
X-Gm-Gg: AZFdTZcIP7VKd75gcsu/2YPl9E8sSTrHhB5aNOhJvyfbeik/OMT30fdaa4L/drXP40V
	3NZ9vN+GiOLD+xUFNI+l+r2evNcXWeI4KcM8DLr5AfoW9UtzSyQMelOGweKU8/IISj5/43eoQRP
	U688TqcyPZ+cfUw0XRvvHq0fr0fUVf2yGS4lfoAoB+uuGipUaNcoQ2fL23x6rRmtCdG7HENTsgh
	nG8m4ZHKME9FqJ4Msl5vAEbAbJtPDT16ZM3vURcfvqTqy5hiDegYLO+n12A1RLTam9QRft+2quu
	UngMov9GcfQSFy+gdS2OGFNq3oUCBp5mLuRaAIULnpn5EQ7MSQQ0T242uoTlRrU3huBE9HqapEE
	dVmtGaBkc/Rf9z69yJgPPCRVTnOC9WLjEMIF5nhFkxWUzcxP050BiLeIMZLDLBgvMO53bNZAd9E
	THOTCcUquj6rquKkc+JmtyyfY4Ak/a9C6MctttVzltOAX2jsq39+mLEp9wE3sQoxyZmJenY9+Gk
	8O2K/XJbU0Qac57JyCxuT687K+VVbw3oy6SDWk6rwadvEYnyit43D9G/OrpUtUeAlp7Fi5CUl+k
	FQ8Ebtqa6hjgYsLph1Ag9LkOUYYRvG2WHLpgfzLMkA==
X-Received: by 2002:a05:7301:c00f:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-389c3b9d136mr3728852eec.2.1796851039632;
        Wed, 09 Dec 2026 13:17:19 -0800 (PST)
Received: from [10.176.29.252] ([2409:40c2:5058:c651:76df:dddf:593f:7c65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm11624282eec.10.2026.12.09.13.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:17:19 -0800 (PST)
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:45:14 +0530
Subject: [PATCH v2 7/8] ARM: dts: ti: omap: omap4-panda-es: drop redundant
 fallback compatibles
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
Message-Id: <20261210-ti-omap-dts-fix-v2-7-4b0904c4688b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796850955; l=897;
 i=j.bhargav.u@gmail.com; h=from:subject:message-id;
 bh=SmNs409/H7+v1efIkeAHUNJ+HwrPcpf9Bgf7WKxy1H4=;
 b=fh/e53DhUrwqcoXXmxS9rw0Vh+m8pdV8l35g+al7ZGp318ANlF9yFP1gkqBYnk6juwCm5b6Wn
 p24uoAyD9KTCAOeJ1ZpIuU6FU/oK9DnWuucc6VOszqikkAbeZjHNhYz
X-Developer-Key: i=j.bhargav.u@gmail.com; a=ed25519;
 pk=IqNDwUZKECEA+n8wXctFLBbYL9NhFstZNbOznm/nX1k=

PandaBoard-ES uses the OMAP4460 SoC rather than OMAP4430, and no driver
matches "ti,omap4-panda". Drop both redundant strings to match omap.yaml
binding.

Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap4-panda-es.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts b/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
index 70c609811d119..2c7de0bb02d55 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
+++ b/arch/arm/boot/dts/ti/omap/omap4-panda-es.dts
@@ -9,7 +9,7 @@
 
 / {
 	model = "TI OMAP4 PandaBoard-ES";
-	compatible = "ti,omap4-panda-es", "ti,omap4-panda", "ti,omap4460", "ti,omap4430", "ti,omap4";
+	compatible = "ti,omap4-panda-es", "ti,omap4460", "ti,omap4";
 };
 
 /* Audio routing is different between PandaBoard4430 and PandaBoardES */

-- 
2.56.1

