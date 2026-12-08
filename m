Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743938;
	b=Sccnr4yX6D/blVm0xmYFUMym1Ze3dS1Fe5Bdz1U5UnockLbBUTGfcYipnMg2jQXOVmtQ
	 0xKCSoS1xUPZzy5Fb43+mQiyEbdmQFL9HukJJfjmC/fwQQennbLdgMKWkk6Jui1s5UWmJ
	 uyKyC+6IFE6HPoAkxjlWIqCVUT2CVCYPGiCfF+R8QAjUEqaG/cqt5tvExS0fZdtKMkkB1
	 n+ltkwaG6459r98VhZIj7riYvixIjZEUusbqKBtTQR/HZVjDupna9vMU8+YGzeHjChfzt
	 +Z5tPT8ykxevgyI1MBbmKuw6CXt4K50TN0lEUnw2WN1xj4Awln1JcvXP0SiXaxQurYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ga4lFHe5/rsufBr3VJvxwdvV+rnMgtwrUc2+Tw9zhPw=;
	b=TzC23zBvnGqGk9b12cboXckgmOXrQxE4t5+TOZ9M1HIlcJEegj5JaNWlGX2VbTBG3qOd
	 vi+UoKBn0fwF9z+zn6FR+L1JYnV+obczF22osQdXKlt4tsiRXJbvMYk/EwSu5ESiv5FdL
	 PBU4ggElih/BnsQdSHngu3dkFnsDTsUR0wBaVZ6Upx6vOtiF4KicWzeJdpZ+o+CAK2T2v
	 F/7Ud89WMFe8gzr4r8LqAFE5FaTVPlq6Ci+ZOhldPBWV8K0Z+sjjI84QSrf1AmhdCYzPd
	 nEOJTMsG5JdoQsnWJk52kQRZ7nlL4A3aPjZDPmlyybWiVZNPhlSN30yl251wN/mQXAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdzJJr7T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835E7606A31D;
	Tue,  8 Dec 2026 15:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdzJJr7T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E0D81F0092B;
	Tue,  8 Dec 2026 15:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743938;
	bh=ga4lFHe5/rsufBr3VJvxwdvV+rnMgtwrUc2+Tw9zhPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YdzJJr7TUdpByYGNUBrY1//uFmvjawSP+bpjgPOZjf51s3+L0EdTywPnZzgAbmcfe
	 O1uxvN/3Es8UriYoFKKTzvsqS1kDX6Zh4efsFDR03iIvqpekcjQD2hvDircHD3RpOw
	 MLm0ALvDSK5cm/CCmmOdmJ6m6atGZ0vy+d+WxnSgCwQHdTdV7pEarZnreti7w0XRHR
	 iRpurk9xnfY5WX+4izKe2Md/NDRuigJ5JONP31BA1qb75fR7sp8lOnadmJ406xHQOY
	 zL/DFefhdibFPKC4AiLs30P/tfffhpjSvSNLd2bBlMr7dSzBR5vkyGTwDoxFCOgmOt
	 EdmuJSc+XwJzQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Tony Lindgren <tony@atomide.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Linus Walleij <linusw@kernel.org>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 03/11] pinctrl: single: Protect group and function updates with pctldev->mutex
Date: Tue,  8 Dec 2026 15:30:17 +0000
Message-ID: <20261208153145.1241156-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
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
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Bartosz Golaszewski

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
2.56.1.987.g2ec0ab4260-goog

