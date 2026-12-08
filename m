Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796708976;
	b=aKLT/FHiLQIcGZEADEr5mSRKbHN/2vT+lBP5TBOuzlZDhzdmadnhQDE8TyJyl8BihmSH
	 Fe43G2BF1snh/cwIU8vOaPCyaHQ2Oo33drwiG0b/UEUUKT7EoMSDtC3a7bOHd8Yr1SRdc
	 cSaGQU140Ws6hAn1uNMNyFrjaNN7eu35xq9Zl8vJBHfM7R1MPBk87JUWtc+fOOlArGTgx
	 GgkXtXYTUKXXtUFHx7maGheG0ZcIsMx16slbWOHzC/QV4eNjlgKD2kwyA5pbywCIWfYdV
	 HAQ81xu2GW7Q809f4D8RaRHPv4K+eyIZspxWv4gTMzpoyuUINz2fGbRD4ukTgvFYPSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708976;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xv8Xo6rIXguu0p9wjspyIJhOhq0uYQfOmPlq+ghqh6I=;
	b=5XqgOxFkrg+nKlBgpdJoClfO+Qsm/hDT8i1aRppIgC2XPTTtwUKYoF2si03ZQjHhiej/
	 CWCgTiFTADZstOn4PwA+WRaQdafCHGZn5L1lualNj+9SBKZMnRv2JLI9FAe3XK8Bc7Vp/
	 xbLJFYX9HDqCwTADGecGtLsiowju9hcrhYsS0pEVUQ7kHN/uJL0v3DUoZfxH+Lh6wXZUv
	 2ynLcP4BczhbV8YcrqwzBclGsgoonhEECXIcB/0BrQchfuSQoQRBOQ5ifUlHcLwqPo2Je
	 MZrL6qWsBBqZ2cPwrCpo+CxYh4SICZyy4REPkI8ca1yygQndjEET2q39ltC951Zd1sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iPkisA/p";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA200606A31D;
	Tue,  8 Dec 2026 05:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPkisA/p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796708976;
	b=2QM2nU+R13IAWMSiyEjJW+skbPhj9itI/KGMuvYlflNWrbXmePS2i5IC+j+I1ecjTJgK
	 btEQcR6O5xR4TlrxiqO+SL2PEJ11kwzlgu85x6jed03ijfOUsgSI6G/AkZEhtGz8JpLkX
	 ltD/EcEnY/VTz/IiSoiK3gc1b6nAKnOykym7PRdUFsd1R0f6l3KUdbn1ymzD3xm3QZ+1k
	 U0hXXDfxYxNvSTAvGDdNRTpB7lusB2fW2Kn5rBcDXILWjpvq1kflGyBmdB5rt6wu5vdsG
	 whZQVtgKpAjmxCJQoUMJ2q4YjdrlKxfP1glLhx9RmLr702ZqrSZ3N+VDxPX3Xt+Nznw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796708976;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xv8Xo6rIXguu0p9wjspyIJhOhq0uYQfOmPlq+ghqh6I=;
	b=oOe7VlBL10dp9ZPR6Km2eHGpSEvFu0T+G1lLGAF5tsoqXnzb7pKWg1rW36nQK3029k54
	 dT0Hle9UOiSvx6tBI3Cowy7atOv5d8kW9F30OBNPndu14ctKLF2YEyvUlesnnECP5ESoW
	 07MA7yIQEcx+mLSzHRbX+8DY7sfuwav3RWqcbAe+gmPFsSAQO9lVkGS9DsA/TXlE16/w5
	 V2wXoy5VRdWM5vfasp0IqW4JdL6tPJOPN9Z/FZORVYGLQPuejuXJOReiGQDn3sOnYQvN1
	 RYHfFCQgy1YTC6vjJ4WjX/+hpWAppH/HeK+Cp8ZowzSX5ZGCkZmkQdGwbZzymyRcePw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 13F8A1F0092B;
	Tue,  8 Dec 2026 05:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708976;
	bh=Xv8Xo6rIXguu0p9wjspyIJhOhq0uYQfOmPlq+ghqh6I=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iPkisA/peiLAhNV/EFawIvoC4LGi04YPvxjIQKHVY85hr6MjP5yoXWz+Ka/pfSwyy
	 igbZjpBOJqbb8DjZoAwHVwoqA47QJ6AcWj5emIEj+dyIQYT4LJjJ9+vpZuKg28O0FO
	 6bJQaXlthEgXb/RBN/GcR8t63Pr7IbvNmoIFwi8tsNlOi3A8W0hA1/nAhPhoONgTd0
	 zzU2KruV0sDMZ2J89AYcU/DfwQomcrwizKl3CPa+8bTDqEuOEjzD5zuShn7WaLzWN6
	 pCJqqERiA5GGyw7vTNvtg96ifX72harIgdKlhYLeyf4wwgHWKpuQkisHW87b6a0taa
	 aUwkKCP1vNGHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 933935115E;
	Tue,  8 Dec 2026 05:49:35 +0000 (UTC)
From: Mingjie Shen via B4 Relay <devnull+shen497.purdue.edu@kernel.org>
Date: Tue, 08 Dec 2026 00:49:19 -0500
Subject: [PATCH] clk: ti: composite: Use %pOFn for the component node name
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
Message-Id: <20261208-clk-ti-composite-pofn-v1-1-5d9584d0746c@purdue.edu>
X-B4-Tracking: v=1; b=H4sIAF6aF2sC/yXMTQqDMBBA4avIrDugwQbpVUoXOk50+pOETBRBv
 Ltpu/wW7+2gnIQVbtUOiVdRCb6guVRAc+8nRhmLwdTGNqbukN4vzIIUPjGoZMYYnEd7Na5rh57
 YjlDamNjJ9vveH3/rMjyZ8ncGx3ECZTU3eHkAAAA=
X-Change-ID: 20261208-clk-ti-composite-pofn-652f84bace6d
To: Tero Kristo <kristo@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-omap@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mingjie Shen <shen497@purdue.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796708975; l=1151;
 i=shen497@purdue.edu; s=20261208; h=from:subject:message-id;
 bh=akn5HeTGfRINXOz77mNIhaDN4UzjruM4wt3H2dp7Qno=;
 b=7AFsfb57sCKHe8VXWByB0NM0w8mFDfnm//ldjvbxLUmwulAW1QDLBME1w+trFWW3wSnp75jXW
 7CtYf1vBJLdB2BNel59In7NT1sHj8jEj0wlZ6DtG+xukt9HPMqswB8s
X-Developer-Key: i=shen497@purdue.edu; a=ed25519;
 pk=rs2rPQlpawFh2T+3EKQj3jd+QRFMHIBWwdxiQd1iiCA=
X-Endpoint-Received: by B4 Relay for shen497@purdue.edu/20261208 with
 auth_id=1790
X-Original-From: Mingjie Shen <shen497@purdue.edu>
Reply-To: shen497@purdue.edu
Content-Transfer-Encoding: 7bit

From: Mingjie Shen <shen497@purdue.edu>

Commit e665f029a283 ("clk: Convert to using %pOFn instead of
device_node.name") converted the parent node of this pr_debug() to
%pOFn, but left the component node printed with %s and its name
pointer. Convert it too.

Signed-off-by: Mingjie Shen <shen497@purdue.edu>
---
 drivers/clk/ti/composite.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/ti/composite.c b/drivers/clk/ti/composite.c
index c379bbdae25a..c97d5e5202ec 100644
--- a/drivers/clk/ti/composite.c
+++ b/drivers/clk/ti/composite.c
@@ -128,8 +128,8 @@ static void __init _register_composite(void *user,
 
 		comp = _lookup_component(cclk->comp_nodes[i]);
 		if (!comp) {
-			pr_debug("component %s not ready for %pOFn, retry\n",
-				 cclk->comp_nodes[i]->name, node);
+			pr_debug("component %pOFn not ready for %pOFn, retry\n",
+				 cclk->comp_nodes[i], node);
 			if (!ti_clk_retry_init(node, hw,
 					       _register_composite))
 				return;

---
base-commit: 843d45aa0fe3ed801982ef30a7cc50be4dc5c390
change-id: 20261208-clk-ti-composite-pofn-652f84bace6d

Best regards,
--  
Mingjie Shen <shen497@purdue.edu>


