Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796885877;
	b=xu6DKUqZkojmhS4eqsuEpCNYlQVpzKuIhw2z33DgAYOvKtkgSKjJkXK4EOOvM3eSQfB1
	 1rO0Obzk+ol7T0Zje32NQnZoGESg2XARfZ9vB/0UIQv3fUKkFMWRbFTB+96ycwloSLcry
	 yEqDQWNQkS1kn+19BkS5mtDdPBQyyKYa/J3WMeiaV/WPTWYGXjbpbGk/stmJJU8F1FOJn
	 oSRZT9B+l9wdfu/PMQoEjjdUbHUNYwgkeNYTJ48UxEkORFmJzmNbAHA01/bTJoJujTLTw
	 FUXjmX+DNPsTZmi4f3q9SW+f4M8/8f1b+utwgUXjCHgNIrfjfwFlxZokqUJnP+51YdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885877;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SRyAljXahiofXcfWixrnuqIT12Eg+IeqCNlYIgEh/7k=;
	b=VM22j2DLGkJVMcBbz8q2xCX/g+Wc3MCGviIbhNFjDAHPVl0BZ8mEhNKcVx6zP+zOLMFl
	 +ijh6XXvOJH1ByCmPbpdsvfdGQGtG/4V6Y5ELMwSpQ+Z2OJ8zpOfhhpMZ7veX6QD283rX
	 lOfQ1aiVxA7sEcD3meL/mHpSO/0cufkOYceUbkluCevq8q3uUJCMATCUf1YJUr71dWq/w
	 s6c6THLEXdWCQUqmbxuOs4Bb3cK1KtLFrzEAbKz3Ht3SYAZhHvALUjtHsBM4dBimkDbgF
	 AQSYiMNZRvUWdnb1H25wXChu4XgJ+B9ENhVuDpCYB1jvtPNXSgGBLkC7aw1e5HCvweQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGMZA24q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9857D606A32F;
	Thu, 10 Dec 2026 06:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGMZA24q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796885877;
	b=ebAryyRUwlfOpUny0XFz8LveZv+k6sIiyzDomHff8JMVtopXoToGD6riubDI/y6I9x6+
	 NrkNtH8P2yH1z0SFA79v4C7LQBvZ/ZScCJ6Gq9VBvUoKXQ0YQh7pzsfMG/SlShneS+WnN
	 KU23mFjTDaKVhAyU7lnIwVTlKBrx5by43r7jct3smj+PauXfrdXGnJldcYzY3YnTPK07m
	 9tRxiuG49OQl6LWh5TQsQPaB/zdaQN1WpMvN7ne8SmblQbB1TY6iRSHNlQjXCVBBl+/a+
	 BeOg76R4IuwjbkvN/cyHLyatO3YtuYrVqfhpdC7a74SK/U2SmsIITDdKfzb3hDSG70A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796885877;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SRyAljXahiofXcfWixrnuqIT12Eg+IeqCNlYIgEh/7k=;
	b=zXEejI+rjT+g0zXRt0aV86Q9gYmtA+DixkgPKsv8CgV4t+zupqYgJXVjkNEfSJX8qpen
	 lRXv0lNtrjk3o0MCsc6xRv7Sa5FtIRqQ9rh1GkrQW9xadflGcKWT4M4srD1eZaJ3HoCU3
	 C8ukq9xJtr+GWyrxXTMOiPiFIPPDDba9lpgsJkm5X5XivDO8JI8X/U6+ZxCWLUtKHQbLr
	 fCe6gzITps/s3iBURhTDb1UEQFe3GSj92YmPg8QEdVWhpG18SV72UJbrvguLkYOIuc1/+
	 8ewi6gYJcvlx29i7VSIBVomlQLIRDz3H4tNIRtwQKOk/Cr9j6YfkAG8MECHUqcuyXVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55BC61F00A04;
	Thu, 10 Dec 2026 06:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885877;
	bh=SRyAljXahiofXcfWixrnuqIT12Eg+IeqCNlYIgEh/7k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jGMZA24qhrnd4FOwce0IAJ6q+JVvJ6l908gJPj75mVmAcPtKBjFzXQ6F0lYGEq98N
	 lTAhgXpOnNWsLJPq1hfv1tunJh0DIaxI9a0je0x5syadDUa+Ow6Petc0P7z3dcLP1J
	 vtkaIGuTIyPFIYoBUSjjUUbFq5VsVH5qZtM/qp+5KQleSiYuBYvm8jHI5AovwemUOs
	 Gs4CjelT/wLAp547kpql1gM/cotjgbraIoaHyXtRcwe9yP84moA93wM22bp4cl8plI
	 7z+IClpaawWvoeE9lLJlguW5xopoiS4SrG6mDfGQ1z9nqYFBbaFO7bXqZpiD+IzjJ6
	 5ZSiS+3lioTig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D52AC51E30;
	Thu, 10 Dec 2026 06:57:55 +0000 (UTC)
From: Mingjie Shen via B4 Relay <devnull+shen497.purdue.edu@kernel.org>
Date: Thu, 10 Dec 2026 01:57:05 -0500
Subject: [PATCH 2/2] clk: ti: Remove the unused TI_CLK_CLKCTRL_COMPAT
 legacy naming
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
Message-Id: <20261210-clk-ti-clkctrl-clkdm-oob-v1-2-3f06e4b26fa0@purdue.edu>
References: <20261210-clk-ti-clkctrl-clkdm-oob-v1-0-3f06e4b26fa0@purdue.edu>
In-Reply-To: <20261210-clk-ti-clkctrl-clkdm-oob-v1-0-3f06e4b26fa0@purdue.edu>
To: Tero Kristo <kristo@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Tony Lindgren <tony@atomide.com>
Cc: linux-omap@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mingjie Shen <shen497@purdue.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796885875; l=7153;
 i=shen497@purdue.edu; s=20261208; h=from:subject:message-id;
 bh=P0B/3hlahm22MX6J0kl245Uov57smqpDEpA3CpjBrek=;
 b=l3nhRnEt/aqzdYevlcI/lI1Hb4l+nxMynGWQFlsug6RYQIzODiTGNai6KTSEhdj3bV/vmLI1/
 N4ZRotSnyhxCrfWf+O/PgLd1ehmsaXtWImE5nB4zW9CUvwVFObbNsVS
X-Developer-Key: i=shen497@purdue.edu; a=ed25519;
 pk=rs2rPQlpawFh2T+3EKQj3jd+QRFMHIBWwdxiQd1iiCA=
X-Endpoint-Received: by B4 Relay for shen497@purdue.edu/20261208 with
 auth_id=1790
X-Original-From: Mingjie Shen <shen497@purdue.edu>
Reply-To: shen497@purdue.edu
Content-Transfer-Encoding: 7bit

From: Mingjie Shen <shen497@purdue.edu>

Commit 255584b13834 ("clk: ti: Stop using legacy clkctrl names for omap4
and 5") removed the only code that set TI_CLK_CLKCTRL_COMPAT, so the code
that tests the flag is dead. Remove the flag and that code from
clkctrl_get_clock_name(), _ti_omap4_clkctrl_setup() and
ti_dt_clocks_register().

The removed clkdm name code also overflowed its buffer. vsprintf() skips
the alphanumeric characters after %pOFn, so kasprintf("%pOFnxxx")
reserved no room for "xxx", and the strcat() of "clkdm" wrote 3 bytes
past the end.

No functional change.

Signed-off-by: Mingjie Shen <shen497@purdue.edu>
---
 drivers/clk/ti/clk.c     | 15 +----------
 drivers/clk/ti/clkctrl.c | 68 +++++++++++++-----------------------------------
 include/linux/clk/ti.h   |  1 -
 3 files changed, 19 insertions(+), 65 deletions(-)

diff --git a/drivers/clk/ti/clk.c b/drivers/clk/ti/clk.c
index efdb6ab4a5be..de82222ad5a7 100644
--- a/drivers/clk/ti/clk.c
+++ b/drivers/clk/ti/clk.c
@@ -156,7 +156,7 @@ static struct device_node *ti_find_clock_provider(const char *name)
 void __init ti_dt_clocks_register(struct ti_dt_clk oclks[])
 {
 	struct ti_dt_clk *c;
-	struct device_node *node, *parent, *child;
+	struct device_node *node;
 	struct clk *clk;
 	struct of_phandle_args clkspec;
 	char buf[64];
@@ -167,9 +167,6 @@ void __init ti_dt_clocks_register(struct ti_dt_clk oclks[])
 	int ret;
 	static bool clkctrl_nodes_missing;
 	static bool has_clkctrl_data;
-	static bool compat_mode;
-
-	compat_mode = ti_clk_get_features()->flags & TI_CLK_CLKCTRL_COMPAT;
 
 	for (c = oclks; c->node_name != NULL; c++) {
 		strcpy(buf, c->node_name);
@@ -194,16 +191,6 @@ void __init ti_dt_clocks_register(struct ti_dt_clk oclks[])
 			continue;
 
 		node = ti_find_clock_provider(buf);
-		if (num_args && compat_mode) {
-			parent = node;
-			child = of_get_child_by_name(parent, "clock");
-			if (!child)
-				child = of_get_child_by_name(parent, "clk");
-			if (child) {
-				of_node_put(parent);
-				node = child;
-			}
-		}
 
 		clkspec.np = node;
 		clkspec.args_count = num_args;
diff --git a/drivers/clk/ti/clkctrl.c b/drivers/clk/ti/clkctrl.c
index 2e4ff9f32803..6eedeb3e4934 100644
--- a/drivers/clk/ti/clkctrl.c
+++ b/drivers/clk/ti/clkctrl.c
@@ -250,13 +250,12 @@ static struct clk_hw *_ti_omap4_clkctrl_xlate(struct of_phandle_args *clkspec,
 /* Get clkctrl clock base name based on clkctrl_name or dts node */
 static const char * __init clkctrl_get_clock_name(struct device_node *np,
 						  const char *clkctrl_name,
-						  int offset, int index,
-						  bool legacy_naming)
+						  int offset, int index)
 {
 	char *clock_name;
 
 	/* l4per-clkctrl:1234:0 style naming based on clkctrl_name */
-	if (clkctrl_name && !legacy_naming) {
+	if (clkctrl_name) {
 		clock_name = kasprintf(GFP_KERNEL, "%s-clkctrl:%04x:%d",
 				       clkctrl_name, offset, index);
 		if (!clock_name)
@@ -267,16 +266,6 @@ static const char * __init clkctrl_get_clock_name(struct device_node *np,
 		return clock_name;
 	}
 
-	/* l4per:1234:0 old style naming based on clkctrl_name */
-	if (clkctrl_name)
-		return kasprintf(GFP_KERNEL, "%s_cm:clk:%04x:%d",
-				 clkctrl_name, offset, index);
-
-	/* l4per_cm:1234:0 old style naming based on parent node name */
-	if (legacy_naming)
-		return kasprintf(GFP_KERNEL, "%pOFn:clk:%04x:%d",
-				 np->parent, offset, index);
-
 	/* l4per-clkctrl:1234:0 style naming based on node name */
 	return kasprintf(GFP_KERNEL, "%pOFn:%04x:%d", np, offset, index);
 }
@@ -293,9 +282,7 @@ _ti_clkctrl_clk_register(struct omap_clkctrl_provider *provider,
 	struct omap_clkctrl_clk *clkctrl_clk;
 	int ret = 0;
 
-	init.name = clkctrl_get_clock_name(node, clkctrl_name, offset, bit,
-					   ti_clk_get_features()->flags &
-					   TI_CLK_CLKCTRL_COMPAT);
+	init.name = clkctrl_get_clock_name(node, clkctrl_name, offset, bit);
 
 	clkctrl_clk = kzalloc_obj(*clkctrl_clk);
 	if (!init.name || !clkctrl_clk) {
@@ -516,7 +503,6 @@ static void __init _ti_omap4_clkctrl_setup(struct device_node *node)
 	struct clk_hw_omap *hw;
 	struct clk *clk;
 	struct omap_clkctrl_clk *clkctrl_clk = NULL;
-	bool legacy_naming;
 	const char *clkctrl_name;
 	u32 addr;
 	int ret;
@@ -585,7 +571,6 @@ static void __init _ti_omap4_clkctrl_setup(struct device_node *node)
 
 	provider->base = of_iomap(node, 0);
 
-	legacy_naming = ti_clk_get_features()->flags & TI_CLK_CLKCTRL_COMPAT;
 	clkctrl_name = clkctrl_get_name(node);
 	if (clkctrl_name) {
 		provider->clkdm_name = kasprintf(GFP_KERNEL,
@@ -601,39 +586,23 @@ static void __init _ti_omap4_clkctrl_setup(struct device_node *node)
 	 * The code below can be removed when all clkctrl nodes use domain
 	 * specific compatible property and standard clock node naming
 	 */
-	if (legacy_naming) {
-		provider->clkdm_name = kasprintf(GFP_KERNEL, "%pOFnxxx", node->parent);
-		if (!provider->clkdm_name) {
-			kfree(provider);
-			return;
-		}
-
-		/*
-		 * Create default clkdm name, replace _cm from end of parent
-		 * node name with _clkdm
-		 */
-		provider->clkdm_name[strlen(provider->clkdm_name) - 2] = 0;
-	} else {
-		provider->clkdm_name = kasprintf(GFP_KERNEL, "%pOFn", node);
-		if (!provider->clkdm_name) {
-			kfree(provider);
-			return;
-		}
-
-		/*
-		 * Create default clkdm name, replace _clkctrl from end of
-		 * node name with _clkdm. Without the _clkctrl suffix, there
-		 * is no clkdm name.
-		 */
-		if (!strends(provider->clkdm_name, "clkctrl")) {
-			kfree(provider->clkdm_name);
-			provider->clkdm_name = NULL;
-			goto clkdm_found;
-		}
+	provider->clkdm_name = kasprintf(GFP_KERNEL, "%pOFn", node);
+	if (!provider->clkdm_name) {
+		kfree(provider);
+		return;
+	}
 
-		provider->clkdm_name[strlen(provider->clkdm_name) - 7] = 0;
+	/*
+	 * Create default clkdm name, replace _clkctrl from end of node name
+	 * with _clkdm. Without the _clkctrl suffix, there is no clkdm name.
+	 */
+	if (!strends(provider->clkdm_name, "clkctrl")) {
+		kfree(provider->clkdm_name);
+		provider->clkdm_name = NULL;
+		goto clkdm_found;
 	}
 
+	provider->clkdm_name[strlen(provider->clkdm_name) - 7] = 0;
 	strcat(provider->clkdm_name, "clkdm");
 
 	/* Replace any dash from the clkdm name with underscore */
@@ -685,8 +654,7 @@ static void __init _ti_omap4_clkctrl_setup(struct device_node *node)
 			init.flags |= CLK_SET_RATE_PARENT;
 
 		init.name = clkctrl_get_clock_name(node, clkctrl_name,
-						   reg_data->offset, 0,
-						   legacy_naming);
+						   reg_data->offset, 0);
 		if (!init.name)
 			goto cleanup;
 
diff --git a/include/linux/clk/ti.h b/include/linux/clk/ti.h
index 8b29cd7db15c..b5cde3522120 100644
--- a/include/linux/clk/ti.h
+++ b/include/linux/clk/ti.h
@@ -305,7 +305,6 @@ struct ti_clk_features {
 #define TI_CLK_DPLL4_DENY_REPROGRAM		BIT(1)
 #define TI_CLK_DISABLE_CLKDM_CONTROL		BIT(2)
 #define TI_CLK_ERRATA_I810			BIT(3)
-#define TI_CLK_CLKCTRL_COMPAT			BIT(4)
 #define TI_CLK_DEVICE_TYPE_GP			BIT(5)
 
 void ti_clk_setup_features(struct ti_clk_features *features);

-- 
2.56.0


