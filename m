Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203912;
	b=kN4H8flHkYQf2EF3YG5fDpcZb9Xh4S162YTV0OQSY7xRXtPomZUGMqmr4Whzyer1gfJq
	 bQRq7DMerq/uXkSoPsFpx02eOyI6jMEGC/2nRvLLW5FEXd95rR0g2MyumwyImHW4B662C
	 S/6mJL/1JGlfMLbsWN8ZEwRh2oL4gKZ24s6H69Jh2V1q6Tdov6cs/w/fYbsrM6dy+6nlv
	 TlMONBck08wAT/uoCZqU6BYHUSAuL+WKMaz+R4/hd8WoX1y95A4w8C7Frsl1yHVs5Ms9h
	 dY6m4avHSPVe37xlhzdS+xynTTZoYaQN/R9Gdz23sGYeQAchEaMxDPH+m2g2riIqmSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Q+Yz1AZHTkjwQx71lPw/mE4JBgzQ6xlKx3/o8pIdnhs=;
	b=nVz0bHmuDyQYb5Zx7Abf0y3KJh4XBVHpYt0BUcWe6/m8GzD0BE6ws6m8FGEhS2ujBU52
	 +5zLWIAV4pv0I/u3K9WWZjj7hIPeBCc0ZZJu9PkzEWN6hw3bKhm6JaTjynj6TgZdfkx/X
	 kDHhKeXyPE6CZxroBjudRJ0/u43h6XkMF6Ub1fEn97XrmaAISYowslZMFMfO3cqWoyB/7
	 XgGJUJZODxcYaV8shdsFBOkfiRBHfGvROvPRgRZUHV8U2mKaHeEJ9Ue1DKRipNf4vWix5
	 xU1ybKjcC+KWApXTayTeS7hQnf/pcoF+stVE84h/5q+EeX2Mvrtep0ycN5jmtglrbYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hapVg0Zn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529D1606A31A;
	Wed,  2 Dec 2026 09:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hapVg0Zn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 538381F008A0;
	Wed,  2 Dec 2026 09:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203911;
	bh=Q+Yz1AZHTkjwQx71lPw/mE4JBgzQ6xlKx3/o8pIdnhs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hapVg0Zn11xgUic5mRy7P83hbSWn2v0WsFPGQodznf0x7vTzIe6VyGgTrZ3JHekIi
	 2Y6PBhETb30Bn6gzu4nrwz0T99E4YoTD7zd6Oi6BnAeO6sgWCvfHPbkEcbiHdHP1wd
	 5WZwwC0a1nQXeeaeF3yjomUvjjEnwUGqliKHgpvY1zXeuTjDKUbmwqOKjH+QgiifgR
	 xwy7fhxNC4o0v2ZWN45AH9xD+XQ5JYa8Lh63PPdOnDbSfXEpZqbhu/hfZW/v909y2L
	 y6QkKYNgvZZhuCSuoR5MttS55dmx69qF/Aa2BBQpSJZPfJyRrjS4AKI6wgNbKu+Lj/
	 VPZczVDT/jAEw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Tony Lindgren <tony@atomide.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 03/12] pinctrl: single: Protect group and function updates with pctldev->mutex
Date: Wed,  2 Dec 2026 09:29:57 +0000
Message-ID: <e3661508bf5b5be195e5114af378ea4b7c3d0d4e.1796203691.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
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

pcs_parse_one_pinctrl_entry() and pcs_parse_bits_in_pinctrl_entry()
mutate pcs->pctl->pin_function_tree and pcs->pctl->pin_group_tree via
pcs_add_function(), pinctrl_generic_add_group(), and their removal
helpers while holding only the driver-private pcs->mutex.  However, the
pinctrl core debugfs readers and teardown paths traverse and modify
those radix trees under pctldev->mutex, leaving concurrent readers and
writers racing without a shared lock.

Acquire pcs->pctl->mutex instead of pcs->mutex in both parsing
functions so all generic group and function tree operations are
serialised against the pinctrl core.

Fixes: a4ab10860723 ("pinctrl: single: Fix group and function selector use")
Closes: https://sashiko.dev/#/bug/linux-e32b7426-4575-4354-a2fe-409cde3480ce
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pinctrl/pinctrl-single.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-single.c b/drivers/pinctrl/pinctrl-single.c
index e351cdf50669..618f8fc6ee6c 100644
--- a/drivers/pinctrl/pinctrl-single.c
+++ b/drivers/pinctrl/pinctrl-single.c
@@ -1059,7 +1059,7 @@ static int pcs_parse_one_pinctrl_entry(struct pcs_device *pcs,
 	}
 
 	pgnames[0] = np->name;
-	mutex_lock(&pcs->mutex);
+	mutex_lock(&pcs->pctl->mutex);
 	fsel = pcs_add_function(pcs, &function, np->name, vals, found,
 				pgnames, 1);
 	if (fsel < 0) {
@@ -1102,7 +1102,7 @@ static int pcs_parse_one_pinctrl_entry(struct pcs_device *pcs,
 		devm_kfree(pcs->dev, function);
 		devm_kfree(pcs->dev, pgnames);
 	}
-	mutex_unlock(&pcs->mutex);
+	mutex_unlock(&pcs->pctl->mutex);
 
 	return 0;
 
@@ -1118,7 +1118,7 @@ static int pcs_parse_one_pinctrl_entry(struct pcs_device *pcs,
 	if (pinmux_generic_get_function(pcs->pctl, fsel)->data == function)
 		pinmux_generic_remove_function(pcs->pctl, fsel);
 free_pins:
-	mutex_unlock(&pcs->mutex);
+	mutex_unlock(&pcs->pctl->mutex);
 	devm_kfree(pcs->dev, pins);
 
 free_vals:
@@ -1229,7 +1229,7 @@ static int pcs_parse_bits_in_pinctrl_entry(struct pcs_device *pcs,
 	}
 
 	pgnames[0] = np->name;
-	mutex_lock(&pcs->mutex);
+	mutex_lock(&pcs->pctl->mutex);
 	fsel = pcs_add_function(pcs, &function, np->name, vals, found,
 				pgnames, 1);
 	if (fsel < 0) {
@@ -1254,7 +1254,7 @@ static int pcs_parse_bits_in_pinctrl_entry(struct pcs_device *pcs,
 		devm_kfree(pcs->dev, function);
 		devm_kfree(pcs->dev, pgnames);
 	}
-	mutex_unlock(&pcs->mutex);
+	mutex_unlock(&pcs->pctl->mutex);
 
 	return 0;
 
@@ -1263,7 +1263,7 @@ static int pcs_parse_bits_in_pinctrl_entry(struct pcs_device *pcs,
 	if (pinmux_generic_get_function(pcs->pctl, fsel)->data == function)
 		pinmux_generic_remove_function(pcs->pctl, fsel);
 free_pins:
-	mutex_unlock(&pcs->mutex);
+	mutex_unlock(&pcs->pctl->mutex);
 	devm_kfree(pcs->dev, pins);
 
 free_vals:
-- 
2.56.1.911.g883d8bcb20-goog

