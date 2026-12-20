Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763353;
	b=o2LPVp4IOBj1wxYUP+1WkBvkZUgXU1eQbHSNDfTqkvbTEr4wmyuNQbV0OKb1WMUi8FMh
	 4qGXVjPodb8GEezZ0pg7cxeedf+8xjB0aR/YPwiFg1ASdFsSxvLFE1dEWt6hpXKc7Auw+
	 WWaOo2zEWw7lCUR5TWN06pRZxWno6Rq7T82sP+IzMcGG9hBTmvfQhq5hD/3cW4Hx4htKt
	 NAu0/y9BFv3v7/WTFPPCWlEeL4LVTgJWF5OmoYgaadsajLQajUjF0W6H20VJDZkmxAGiL
	 FDKrxdbFLbq9ZEgI+RzJdqCFW4VN9SnPagQw44jF1FlgbtctVlujrLn2qUR2mwVevxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763353;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=JPDYd2PaqyVKjBpTgvp4XiPFjByBTlHQRw1R4Q4vSPo=;
	b=uUbHfbIMJcNWptkDhQvlPnvwLVdpypwWpGvNErMOkThiEaIrfOUw1+TuBK8F6qjirOSo
	 vz6TYD09p5yOk1JyyLkZNXecLscRQXviBjeKwVG+uFH4E1qO9MB31IgfWx4kAqL+mQqJ0
	 XlDgpH1pZ2BGog5Tw4wgss74M+51wg70T5s+lVsrhtYXDG6CVtN6hv9LZuZKNj7K14tD4
	 Gi0xm5J9TR3YN8+Xu+aDm/KjqGVSmryYLDpNBH7N+rDhj27BNXigaedZakEEnE41Ki7Ac
	 P8kHoSkGvU5JJ7QAOi2nTPHLshbq+vkgnTNYntY8g5UJK8ESVt1DcZJDmEkSEu4dXAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b="MXuLyU/S";
	arc=none smtp.remote-ip=198.54.127.82
Received: from out-zbxj-a82.jellyfish.systems (out-zbxj-a82.jellyfish.systems [198.54.127.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35EF0606A32F
	for <linux-omap@vger.kernel.org>; Sun, 20 Dec 2026 10:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35EF0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=MXuLyU/S
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jsdHs3RRhz8sWQ;
	Sun, 20 Dec 2026 10:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1797763339;
	bh=JPDYd2PaqyVKjBpTgvp4XiPFjByBTlHQRw1R4Q4vSPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MXuLyU/SrYmL08VQWoxdFUoolo8aS4umRIYXPhLUGxxCO3uLs0+BIqMLul4INWde3
	 D5yRZQ1IKVBUK1joA16Q8C+rsPImdfT8cxvKcyz2os1q/TA2T7b2U6rsnFuVRO1Gcg
	 N/uKYpQeEvKDqJXt4Pr72KnvBZ/vc4ITz1+RTNhpjygjGbt9DrTiL/dQD7Gt/R8jtD
	 U84aWbacI0AX9XFahXTEHky1qrCicJIB1d6cT7emO1bzozBUAyM5/W7w0eRAAHqLTX
	 ri+gDVQMhVrvdGz7I9jkXcPzXXqWffaDZFQ8xrW3oky4ok/s8zI5eSXeolx6xLufFG
	 j3JCWfgEincNg==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de,
	linux-fbdev@vger.kernel.org
Cc: linux-omap@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Subject: [PATCH 1/4] fbdev: omapfb: Copy compatible strings with measured lengths
Date: Sun, 20 Dec 2026 11:41:11 +0100
Message-ID: <20261220104115.7415-2-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <20261220104115.7415-1-github@ilyasm.dev>
References: <20261220104115.7415-1-github@ilyasm.dev>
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
X-Envelope-From: github@ilyasm.dev

The OMAP DSS boot code prepends "omapdss," to each string in the
compatible property. The prefix has a fixed length, and the original
string lengths include each terminating NUL. Copy those bytes directly
and allocate the destination from the same lengths.

Require the property to end with NUL before walking it. Keep the
allocation size within the range of the property length field, and free
both allocations if the property cannot be installed.

Link: https://docs.kernel.org/process/deprecated.html#strcpy
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
 .../omap2/omapfb/dss/omapdss-boot-init.c      | 105 +++++++-----------
 1 file changed, 43 insertions(+), 62 deletions(-)

diff --git a/drivers/video/fbdev/omap2/omapfb/dss/omapdss-boot-init.c b/drivers/video/fbdev/omap2/omapfb/dss/omapdss-boot-init.c
index 154347e5dd..f3b8256b0f 100644
--- a/drivers/video/fbdev/omap2/omapfb/dss/omapdss-boot-init.c
+++ b/drivers/video/fbdev/omap2/omapfb/dss/omapdss-boot-init.c
@@ -16,7 +16,9 @@
 #include <linux/kernel.h>
 #include <linux/of.h>
 #include <linux/of_graph.h>
+#include <linux/overflow.h>
 #include <linux/slab.h>
+#include <linux/string.h>
 #include <linux/list.h>
 
 static struct list_head dss_conv_list __initdata;
@@ -29,83 +31,62 @@ struct dss_conv_node {
 	bool root;
 };
 
-static int __init omapdss_count_strings(const struct property *prop)
-{
-	const char *p = prop->value;
-	int l = 0, total = 0;
-	int i;
-
-	for (i = 0; total < prop->length; total += l, p += l, i++)
-		l = strlen(p) + 1;
-
-	return i;
-}
-
-static void __init omapdss_update_prop(struct device_node *node, char *compat,
-	int len)
-{
-	struct property *prop;
-
-	prop = kzalloc_obj(*prop);
-	if (!prop)
-		return;
-
-	prop->name = "compatible";
-	prop->value = compat;
-	prop->length = len;
-
-	of_update_property(node, prop);
-}
-
-static void __init omapdss_prefix_strcpy(char *dst, int dst_len,
-	const char *src, int src_len)
-{
-	size_t total = 0;
-
-	while (total < src_len) {
-		size_t l = strlen(src) + 1;
-
-		strcpy(dst, prefix);
-		dst += strlen(prefix);
-
-		strcpy(dst, src);
-		dst += l;
-
-		src += l;
-		total += l;
-	}
-}
-
 /* prepend compatible property strings with "omapdss," */
 static void __init omapdss_omapify_node(struct device_node *node)
 {
-	struct property *prop;
-	char *new_compat;
-	int num_strs;
-	int new_len;
+	const size_t prefix_len = sizeof(prefix) - 1;
+	const struct property *prop;
+	struct property *new_prop;
+	const char *src, *end, *p;
+	char *dst;
+	size_t num_strs = 0;
+	size_t new_len;
 
 	prop = of_find_property(node, "compatible", NULL);
-
-	if (!prop || !prop->value)
+	if (!prop || !prop->value || prop->length <= 0)
 		return;
 
-	if (strnlen(prop->value, prop->length) >= prop->length)
+	src = prop->value;
+	end = src + prop->length;
+	if (end[-1] != '\0')
 		return;
 
-	/* is it already prefixed? */
-	if (strncmp(prefix, prop->value, strlen(prefix)) == 0)
+	if (!strncmp(src, prefix, prefix_len))
 		return;
 
-	num_strs = omapdss_count_strings(prop);
+	for (p = src; p < end; p += strlen(p) + 1)
+		num_strs++;
 
-	new_len = prop->length + strlen(prefix) * num_strs;
-	new_compat = kmalloc(new_len, GFP_KERNEL);
-	if (!new_compat)
+	new_len = size_add(prop->length, size_mul(prefix_len, num_strs));
+	if (new_len > INT_MAX)
 		return;
 
-	omapdss_prefix_strcpy(new_compat, new_len, prop->value, prop->length);
+	new_prop = kzalloc_obj(*new_prop);
+	if (!new_prop)
+		return;
+	new_prop->value = kmalloc(new_len, GFP_KERNEL);
+	if (!new_prop->value) {
+		kfree(new_prop);
+		return;
+	}
+	new_prop->name = "compatible";
+	new_prop->length = new_len;
+
+	dst = new_prop->value;
+	for (p = src; p < end;) {
+		size_t len = strlen(p) + 1;
+
+		memcpy(dst, prefix, prefix_len);
+		dst += prefix_len;
+		memcpy(dst, p, len);
+		dst += len;
+		p += len;
+	}
 
-	omapdss_update_prop(node, new_compat, new_len);
+	if (of_update_property(node, new_prop)) {
+		kfree(new_prop->value);
+		kfree(new_prop);
+	}
 }
 
 static void __init omapdss_add_to_list(struct device_node *node, bool root)
-- 
2.53.0

