Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892897;
	b=AuWei8lKyyws2B6jP4NQwxBYGZCu7ljQcGBFxfET0r12Gn2V6g/i3OVsbu7K1xBKOYFo
	 ou+Go7P3IxtLsKz7TykinHu+WKkI/EY4hw0AqzcVyiuQaP8hzTPwMZbmOVwaSIE+zHdCK
	 pSZAg/ZjrheVyV9KQtCbumKz3DWsQIPCnQb46UMjM8nmdoivKbNq/w9nKoCRlYnueOGME
	 chH1Ek2QrZk+WVS3wHr5bIpM18xw69eSB7sIqk15IQlz5a0WenbkB4MbOzahLiwpPXtIk
	 2A0f+XGJNcJiS1RSgloIhcVtmalgofFQqB67asWVMjBlBRvGLIsyDMrU9NE1lLoQ39Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892897;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o2QUbcOWMAFzXI19Df9x3nXvNS8lcr6Y/Fn8XBu0+AQ=;
	b=zECX0zH6QXACQV9e5qECqCjlX4cAnQ3+YYKV7NSW0Zj/5+MS4Iigv3Nbh/x71LlLXZ5t
	 O8Rrz+iNR72wZvM9bs1N65kFZyZN21UugjO/+FdXXyBnC9OIE4Me+Tso7VB1pefeA/8/b
	 D4hAKDD8N1JvwhSisrJWkhGwXZqzGUCXdl6hFgoIKNS+O3QEyCg8yZw+McMTx0zyIAc9E
	 NwnUNlnTwmrfyBA/miTIRI7PmvescnHWMGtjYBo4dOPQZFdNBsso36s8zW+5jj58mVW9K
	 89UI2qdpT2Q6mSVcN6wWnqgE4oehKVTrwz0+nBfap9Drh2KVlmjFyqI+ACWsKkNctOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8k8StqB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ADD606A33C;
	Mon, 21 Dec 2026 22:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8k8StqB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892897;
	b=lIHk86i87PGXUvAukBrQc+/QaocWywJjcyLuwULDCfpccE/Cm4eDIT8PadaUvDxJBQk7
	 uYr2EzV8HtP6oFmvEVAuFy7jyM83Fz8MI93BRQVV2d1wPzt1f+hUxoJxYmkkLYe3EPN/G
	 Bfai+7bhkPOWE+ZVAkwNaaV5qk+goXgZb3QUUvr9TmEIdZBmN5FwM29+2z9CJRgMDG26v
	 81t4EjwhpbWSyj9Xv95SBcY9akwlbQr0pbXol2EFRHKzw2bDYBzifFMdkpptxVLGB3VG6
	 itFSiObCp7/K06IDGyB9EIg7X/vORDqnm9qs9i768e5PyX0UvIsMhNdqQsYBKwKkNyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892897;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o2QUbcOWMAFzXI19Df9x3nXvNS8lcr6Y/Fn8XBu0+AQ=;
	b=s8zSGRvKy4Ju80gjNPgTt0SFgX6rx7a/q2zLx06A8a5802QHQjabfHYwhYSzbGaXHRAI
	 GC3V/Xf0071fTw6/P6sVvUv1KsDCLJrhkV98X82d0SWsfyKG0rYoeOoEWzmSICg8K5ys7
	 lgS0CNSkIM4zwFWcps67f0gl14n2cvsKvoZG0WvpGFU4gwSyzjnKp3a3Dv3i+nwtBRifR
	 Q9ohCSWMQ2Dud2frWUKEttzkC0qAzWoza5d+VTl6lpBdZxcrZH1o99d1y+zxxgLRBvh8+
	 CvseDtwAGC2bHJL/oeMpwtWLLBtbx2Bxw3AYZMc4+CltCAe+sDpttmXK2jJQ1onmHaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 191FE1F000DB;
	Mon, 21 Dec 2026 22:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892897;
	bh=o2QUbcOWMAFzXI19Df9x3nXvNS8lcr6Y/Fn8XBu0+AQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=b8k8StqBX1/qrvyQ/mklQ2dpI0arCe0Ja5vL098fGcdrszrM6e2wIeIK08kwElLJd
	 8w5Ye1VE6tbsz8bgDRpIjXXZAP0XLd9FhyPu/uFiDfmUTZokG/h2fgkp9lWSqAbF0L
	 YOXvJCGEeis7rarOUb/UnWV6giS7Mb1R8IdNnBT3nD+Wrud6o8bX5MwdpDeU5L8D1/
	 OBK+LKOM7IZ7M0u6EtYX6LiZGumRjoW9MFsCtto4tKRPUqrv83ItiiSDfv4M9O4APG
	 KoOsMyXe6BV7loO830Kjj80LrzYh6jezYpNG/Y3vk5tEyqMiFv9UuiIfNw5F8LldSG
	 EC8eDsai+QJpA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9E1FC564D6;
	Mon, 21 Dec 2026 22:41:36 +0000 (UTC)
From: Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 15:41:34 -0700
Subject: [PATCH 2/2] ARM: dts: ti: omap: overo: add the CPU supply for
 voltage scaling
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
Message-Id: <20261221-overo-fixes-v1-2-7de627965441@gmail.com>
References: <20261221-overo-fixes-v1-0-7de627965441@gmail.com>
In-Reply-To: <20261221-overo-fixes-v1-0-7de627965441@gmail.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-omap@vger.kernel.org, devicetree@vger.kernel.org, 
 Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892896; l=1407;
 i=andrey.vyetchnost@gmail.com; s=20261221; h=from:subject:message-id;
 bh=LWtC/cARdHBM9QjWf9Py4sf5UuKfNnEDWQHG1HhPwYI=;
 b=MPCmyCuGonIJz+F6hMDmJPKylGxvQW/rmYMjaeLLgsVPXjp7+amGdhx9ya4VTncq/WH8YxHf0
 7bN3ln8L1WnDXtkfBHiHoPiMJRzetNSuPjclHbDiHH8leY0hBwt4E3i
X-Developer-Key: i=andrey.vyetchnost@gmail.com; a=ed25519;
 pk=BY/vTaNMJOYvKhLwato2Ci6YRKgX5gQp+diwUL2/zlM=
X-Endpoint-Received: by B4 Relay for andrey.vyetchnost@gmail.com/20261221
 with auth_id=1954
X-Original-From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Reply-To: andrey.vyetchnost@gmail.com
Content-Transfer-Encoding: 7bit

From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>

The Overo device tree gives cpu@0 no cpu0-supply, so cpufreq switches
the MPU between the operating points of omap34xx.dtsi (125 to 600 MHz)
without changing VDD1, which stays at the 1.2 V the TWL4030 starts
with. That is the 500 MHz operating point: 550 and 600 MHz need 1.27 V
and 1.35 V, so under load the CPU runs below its rated voltage.

Link the CPU to the TWL4030 VDD1 regulator, as other OMAP3 boards with
a TWL4030 do (omap3-beagle, for example), so the voltages of the
operating points are applied.

Tested on a Gumstix Overo FE (OMAP3530 ES3.1) on a Tobi with
Linux 6.18.67. VDD1_VSEL (TWL4030 0x4b, register 0xb9) read 0x30
(1.2 V) at 600 MHz before this change; after it, it reads 0x3c
(1.35 V) at 600 MHz and 0x36 (1.275 V) at 550 MHz, and the regulator
summary lists cpu0 as a consumer of VDD1.

Signed-off-by: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
index dde53b9eb..b2a85e5fd 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
+++ b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
@@ -8,6 +8,11 @@
  */
 
 / {
+	cpus {
+		cpu@0 {
+			cpu0-supply = <&vcc>;
+		};
+	};
 
 	memory@0 {
 		device_type = "memory";

-- 
Git-157)


