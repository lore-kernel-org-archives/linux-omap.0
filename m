Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616131;
	b=JjHfpIjvVsOTvA3O8LqtYOpcOzaSQLEgh2EVekJ/eekFP3d8Y6pQWOVJoHc1IwvWoIo/
	 6IbxzWa1kBC3Wy8jkvOaAVGpmlOKd2S9nA4Y8Yb9uqA/eEcJ5hgE8eHaa9bX6LuKaiKKK
	 MyilL6RRGqSDbcAg5sTZ5lh1pusqqg9QBZvAySanVsJJ7yKqEPLPotfVHoRmdnQjXO5Gp
	 tA474m3MRE6cuhFK3wHSAi94FGZGguoviXTkcrq0ef7kk/t46P74GEUQ41TSuwiJByuhL
	 8D7pkp3zKm1GKejNVqELFIIP7uPPP2Eq7JGI7CB1cG8Mht6i5nuseG/fKKNEGrgDbXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=i+1NGFSDLMQijDWmGgNGDYndvTXh0fBALRqSnNOMIM0=;
	b=jvC0bO3R7NhnxjrB1X0665SYiAbTPHG598Co4IgUscufHywSUZe1RIsUV/DaSJ4fIoEa
	 OIYA2JThgElY1ejg4fS7QjEp19+fRY5O/jIsKxVFtem3PKLW55DExlRDQpNfzebkY2KUh
	 fyQxhBaTgqU27lnrpLgz1yLnpsty0ynZclWWZOoWoTNuyabNATOs9h8NoS6FyUBA9XIWR
	 G50RZB09pcs8kzF6qinS11cMxxCTVHFFld+uJ2ASbuofnWVMqwMLeqyodpm1yvf+kQbml
	 3VSLWZdaO9THbbEBwOzAS3wUqzX3Xf8Wi4hZnHYqO75cI8n4UZmoGfP2+QTsNljFA2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aJQdt+mC;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B731606A32F
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 17:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B731606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aJQdt+mC
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so970329b3a.2
        for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 09:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797616130; x=1798220930; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i+1NGFSDLMQijDWmGgNGDYndvTXh0fBALRqSnNOMIM0=;
        b=aJQdt+mCxWVmCN3CHS14tyOqJwhKZ6U0tyHNL/mxCtpKSZcFE3+st7CHJcMQMLP0Ha
         Ra0F27VJYtf+t1K7i3unxkqWQoyZv9ROuSexiwa8AB8Mpg5CVBJDprKog9yw30ux+KRq
         VwK0bjHS7+JNG6FKnoqL3UX0OeCFqgoAhT916PXfXIjPdVW3AFSswhYeNbJAPufuN1Kr
         mi8r5Wy6K4r2y9NKeHelAJJjmaPgDPTKMKmEJKyfA/sirlNjICy3YYff3odWsbSM1CJA
         3IvECh+qAN5paFrmP3Hs2eN5sl32goLeoWMCtMrfaQEh8jl8NS9h6ZO5IVW6ZJPD/2G0
         /QUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616130; x=1798220930;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i+1NGFSDLMQijDWmGgNGDYndvTXh0fBALRqSnNOMIM0=;
        b=AGmWEv/yeV29DUrND6e9yuDIO9okpdUZoTfUQPnJe2Nim2535efn7FEndIKA/FhTs2
         qgHEf6o8vzZji0dCFTjYrWbXhrmPC4tmM5hq5C5F6+OzJEuPh6CiuXHRxVj6AfwhRvAM
         niyJleOxfX86B8XTK+DssCqJHC7+D/TSsdxzRfSDaBKclr9kaWxjhUAj0lg+MWjX6I3m
         M48V0YEYONe63ebLiOvwd1D4rDf5cyQH8+3lGBS2iZlQgiOIvGY5prjiy4Ze60Gmwvsv
         VLaudrkdotwkElGdyaWk+s4x4eZfEnYXLRdoChq/l2a9lm41yt/T/QDyCis2ksHq4zAk
         T3dw==
X-Forwarded-Encrypted: i=1; AL+hErGOifbMkp4ceSptfRQHbHV9XtKk7anpqoytRNQIA9RqdbiP3UHECJ1M6ITJVKJnvmypbKOwjhtz/vMT@vger.kernel.org
X-Gm-Message-State: AB4q+uHpPf5z5vpS3hC/Xtlok56ma86PibGB47+WR1I1vTcltwL4VulW
	00IeRtXj2z/cu2B+9/zyDIHzeVJpBkextNwHk6EM5gpvO4zJt9LXEYKikCeQPLjWiEQ=
X-Gm-Gg: AZFdTZc2hoPwtakh8GDZBVpIKNxhZT0hdxKRaXqhUpPM0rn7DwuPQTfqpeiKBCrLmcv
	1vo3FKAN8eWsg2UdTDY7p1MD/fw+xubglxc9UqQT512DX2C4iheTUkVAXFGvSLN9P1WBwB9JADJ
	8oQ/fEAHRmcnjs9OjtYHNNBia91kToN7uHHTGMqwqf+anaKeFfb8pqiWLs+qN17jAWOuJ4EF8ek
	bAhQ8tLweogZHgFWjRu+XX8yWSRZuJjI7T88EYER7hGSO/koatzLZziFBzjHvlxNzAxIOSeudzw
	3iR4PjxeLgxiCcuCd65lHnshRPPABeFau+dGWx6Z6gV+yatS4lrfKA3PWK1xjy5SuLD97fH9mGt
	7fz47II1KP+3A3+6wR79nurQu6iJChQcIlnT5u48RTm4VNOUPmy7sPgrJkL+CyHUqhXrByIBGer
	MFYERbTzcz8M2YnbfrRn75Uf8lfzNFybZoxkjFscVRCupI+jC58w35bpfI13S9fK+/M6Y9mCHJ8
	1w4d01Hw4HRZaufU8Y5NDO6/+RRKT6+JDYUbSgItOjflJ3ilVeu6hvxoe/iDwPmq4u6pZXdPq1q
	Qk4EuKRdGnCF9qr8/TJ94pXEusnPtxgISafDgOAM4AZG0bGG
X-Received: by 2002:a05:6a00:b8f:b0:8e2:89a4:d2f1 with SMTP id d2e1a72fcca58-8f22c5a86b5mr2317688b3a.60.1797616129543;
        Fri, 18 Dec 2026 09:48:49 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d2e1a72fcca58-8ef7a1b61f2sm11527735b3a.40.2026.12.18.09.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:48:49 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Subject: [PATCH 0/2] MAINTAINERS: OMAP2+ tree and AM33xx/AM43xx PM drivers
Date: Fri, 18 Dec 2026 09:48:39 -0800
Message-Id: <20261218-omap-maintainers-v1-0-a422a3e440cc@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAPdxJWsC/y2NwQ7CIBBEf6XZs2sKNpb0V0wPgIuuCVCBNk2a/
 rtoPczhJTNvNsiUmDIMzQaJFs4cQwVxasA+dXgQ8r0yyFZehRQKo9cTes2h1FDKqFzbXzpyymg
 HdTYlcrz+lLfx4DybF9ny9fwbid5z/SpHDYzOhDZ6z2Volv7cYbICxn3/AEpzv8KgAAAA
X-Change-ID: 20261218-omap-maintainers-8f0734ef8baf
To: soc@lists.linux.dev
Cc: Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=769; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=vI/jrNse1NLL3CNFL87XSxq8SZS/JgoiOTUX94OfxMM=;
 b=owEBbQKS/ZANAwAIAVk3GJrT+8ZlAcsmYgBrJXIAQ1c0nTIqaQEb0H3PB0nvFZiwWhVEXUisJ
 xIJu3hORW+JAjMEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayVyAAAKCRBZNxia0/vG
 ZZ5FD/9ePWDFWCttRFZms3DxYn68Z3F4pVETZkd97ndrLClyFJvxFaVKu+IHK7EZfC7pLlwtyiH
 pIkU5Q/qyVKYjhJyCZRZu0KBPKQQBVYFxFGLlCn+phv4IjhbLV9ISvkN4mbqF5Ynazo8q6GKbkP
 wDwFDppE3M4vzHlfDCaa1+pT1yWw8fG2MggIJlqfXcV3kla+IsuR+MsbVr3g6c0f8BPTbYBBC9Z
 QbjuwCWJRoG8CukAMh8nWQ68MNwND3aRGEB7nhq/X3ePVZuP2nFHSjmqC+iidl5Hy9CkHVl9MjL
 24iYYUTW5lILJJrzRvBp2wVvKp7k0vYfHHxpZBrO8EyWEYuwMKV9ZkX09yEcUJ2RbiivCz+xs48
 JjF2KrWdsDRBqCCV07OBXeSLTtU0SKiOVO1DmmZCJ53g1R/YoUNA4N0y9tfhNRTXjDiLh3gV1Wm
 Em1f/qLSCqz7JDGkE458Na0Jb1oUIk/G5Nj+oE195Cvviz2onnFjhzVkq+lSx5l0BhqWKBZBqSv
 3hlDRzxqUmRYHxyE/Q+VwqlhyQ6KV+NzVYXglClIAa75xjo7Qw2o6rsq0do9AO1nOx+B0rPJLzQ
 B8mDQSDlK1rMMqpmtUmdDe887qLscgUb1bUn5TzPF2+0CiXmZ0z98uQIsB+gKSN3+B4hJ8YkwzG
 s/43yr9oi4q3jMw==
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

Two updates to the OMAP2+ SUPPORT entry: point it at the tree where
OMAP2+ patches are now queued since I took over from Tony, and add the
AM335x/AM437x suspend drivers under drivers/soc/ti (pm33xx,
wkup_m3_ipc), which until now only the drivers/soc/ti/* wildcard
covered.  Nishanth agreed to the second one:
https://lore.kernel.org/r/20261217204730.iw4clkc47tqdfdox@unsent

---
Kevin Hilman (TI) (2):
      MAINTAINERS: update the OMAP2+ git tree
      MAINTAINERS: add AM33xx/AM43xx PM drivers to OMAP2+

 MAINTAINERS | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)
---
base-commit: bc71431221f5ba8bb33918399552636e059c2c45
change-id: 20261218-omap-maintainers-8f0734ef8baf

Best regards,
--  
Kevin Hilman (TI) <khilman@baylibre.com>

