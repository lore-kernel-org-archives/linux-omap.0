Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797940207;
	b=iKyGp+wUEL07bqZ+rlvncKr5IL5weiXykd5uEJEv+ppjx+++LCA8N/d1IRL3NJpN1SeC
	 beRQlmq485iHIarUksHJaYW8zLuorqDUcAVPeJXVLzbUIbOeDqtbfBtJDAOA2u59tKFm3
	 v63dvuxujX8pDX0+58XlT4tAUVd4BUq+BPCZ5ZJmfhmlbq/I33fXnHnubqByM0eySvF2h
	 VtjV1xeDYxQpaKWLaxY+4TDtKn5H/7NnkivD3ccwQszTjtzNXeL1K9vKm6GgtdDyfTbtp
	 AinUBeGm/3zun8Q5d5GmBDHDkv7oThavfpq+3hT7ABJyqPDh+AALDDy5w8yF95IP6uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940207;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ct2zgAbNYtEVKwTQvLbM48l5n0jxlDcWQkhgtvSvMrg=;
	b=luysc22ZNw5m3xvED/qcRJmhPy1DHxcixX8CYKqC8NTTbirJSqSNr9EmikmaIH8Eq/JX
	 nRiXOkmjiAQHBNAOVV4FXJ/9XH5TrWRfhtFmqPz/8HnGJLLYLsrxMJH2CsxZEldoQFBb8
	 3eT/EU8FLJJTLzYCWfDicGum+/1fox7fdN2tlTtrOMIjnXThOHzTvE0iXhJxSBuMNFgbo
	 7ywuoVWoo1/ov0+u9l7jvFLYo+Upeg2/baw2jt0ZkyUE1Q9te2sNg6HaMX/qVCSPUQEcH
	 TGnW/KJmwfTXK5AnRUsaJH9TmHsAf6cXteFcdBFSG/bxwwkYlWKlQbv0O3Nf113rTpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4siJfrA;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B93B606A686;
	Tue, 22 Dec 2026 11:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4siJfrA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797940207;
	b=VkVbopuNr7mB0O2QKGYif9N5vGXc4IIzSZs8dZub2Q0f9dNqp1ZOn1QdtmbE2jf2uKBh
	 A+7nZHdae47njlzBVwfE3vLgiUmwmNqQV7uEh/+TwM74f5FeM/zd+maHjSqOezO4w+t4L
	 bzt9PjZMMrTVHMmmodNIJsb27KrPrwb6y1gz3nYnUtaYvbCFbnfOp0gV2o8KmHVxLIsvj
	 9k1JkNcohN+wDVelNjEusKh0st11L0Wn2E5Dr/4uJkZPaHscSPuKgg2fP/RCcfXFudQkE
	 e4pAfXdIGjgBJI18iEDaQi2uq3atzBQu0eqK3dtATSCNAhzLbaMvMsX0Bx2WOZCAGrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797940207;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ct2zgAbNYtEVKwTQvLbM48l5n0jxlDcWQkhgtvSvMrg=;
	b=WmT8v8CqnIFYxFp4LSz/enspdH1NbqSGwy1eVMC56ioolxjkBkxJSR8JiPYN2Ms+t/1E
	 qSnK2+E9QPrMOA/aiZNkWg1Wn7VqVq6vjy/eUNwmJOqB6h/6kvTi2d8DiNEj4x+rwQoNW
	 x8ozJ6uxWtyZi/2ktjEorL5d92+fd7hfkw7iUPsQokS0fBpCp2puZLQBgEQYSGPd5Yt5X
	 7KtS9t46eVMTl57wVW8i1DB2YICY3gTVGXjTcDeKM7kD2W4Nr+2mRIRYVhrQ7kiwlCzmB
	 m61ekcd4Wg6hxF9tkMsyZXrGWXK33Vatbl4BybayAwKKM/eS/cOvmiN00pcADcYsk8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B92A41F000DB;
	Tue, 22 Dec 2026 11:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797940207;
	bh=Ct2zgAbNYtEVKwTQvLbM48l5n0jxlDcWQkhgtvSvMrg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j4siJfrAgYudPtxoj/Itc0CmgCJbpJdWBFy3Ih3TUzIbSu9j2PVXckHMephpjw3S3
	 89YRlhv35+mWNhOy7RcVOCljHSHWqAims4Cs7GkWWYwH72QsszmUIUldjooJDSzkup
	 rbXz7zL5pZgnfdFJnFyY/PP7CeJgDD+1hmDhCFkEdr1xl70vnofAeEB7mESuDx8ci0
	 NboPRy00/817wfndCcYSc+a1Sfz+bcFgU6+xu31PRn6Ur/6y3zWVGZb4ccWaQpZ0jT
	 V/jNoBNeYiQSnf1/R8IuHK/DRm0kSkKCXab0ehJEqEkTjPSTxTVC4XdKHIMctxbTTN
	 eSEGQXV/9KC6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4AF5056754;
	Tue, 22 Dec 2026 11:50:06 +0000 (UTC)
From: Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 04:50:03 -0700
Subject: [PATCH v2 1/2] ARM: dts: ti: omap: overo: use mmc-pwrseq-simple
 for the WiFi nReset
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
Message-Id: <20261222-overo-fixes-v2-1-8543c7e5609c@gmail.com>
References: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com>
In-Reply-To: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-omap@vger.kernel.org, devicetree@vger.kernel.org, 
 stable@vger.kernel.org, Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797940205; l=2609;
 i=andrey.vyetchnost@gmail.com; s=20261221; h=from:subject:message-id;
 bh=VRH88fG3PlIsdtRklPbfZJiOYE+GnDaQlbU9o3DlmlI=;
 b=Yh+82SWlfRTVGFPkrJmTrHDkDfaUvKpryi+6MPNvd7ahsXSDUKRtvLlqvSubVtCTRvHSkQlF/
 rAFsooeJYyADKPwfmWn2e8YHLyuIVPkXMkGMrnhrVhAX9luT+QzFGcU
X-Developer-Key: i=andrey.vyetchnost@gmail.com; a=ed25519;
 pk=BY/vTaNMJOYvKhLwato2Ci6YRKgX5gQp+diwUL2/zlM=
X-Endpoint-Received: by B4 Relay for andrey.vyetchnost@gmail.com/20261221
 with auth_id=1954
X-Original-From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Reply-To: andrey.vyetchnost@gmail.com
Content-Transfer-Encoding: 7bit

From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>

The W3CBW003C WiFi module's nReset line (gpio_16) is described as a
fixed regulator, used as the vqmmc-supply of mmc2, without
enable-active-high. A fixed regulator without that property is active
low, so when the MMC core enables vqmmc to power up the card, it drives
nReset low and holds the module in reset during initialisation:

  mmc1: Failed to initialize a non-removable card

nReset is a reset line, not a supply. Describe it as one: replace the
regulator with an mmc-pwrseq-simple node whose reset-gpios is the line,
active low, keeping its pinctrl and the 10 ms delay after power-on, and
use it as the mmc-pwrseq of mmc2. The power-on line stays the vmmc-supply
regulator. With this, the SDIO card is detected, libertas_sdio loads its
firmware and wlan0 comes up.

Tested on a Gumstix Overo FE (OMAP3530 ES3.1) on a Tobi with
Linux 6.18.67.

Fixes: 94647a30124e ("ARM: dts: omap3-overo: Enable WiFi/BT combo")
Cc: stable@vger.kernel.org
Suggested-by: Andreas Kemnade <andreas@kemnade.info>
Signed-off-by: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
index 2793821b2..54b16e9be 100644
--- a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
+++ b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
@@ -61,16 +61,13 @@ w3cbw003c_npoweron: regulator-w3cbw003c-npoweron {
 		enable-active-high;
 	};
 
-	/* Regulator to trigger the nReset signal of the Wifi module */
-	w3cbw003c_wifi_nreset: regulator-w3cbw003c-wifi-nreset {
+	/* Holds the WiFi module in reset until it is powered */
+	w3cbw003c_wifi_pwrseq: wifi-pwrseq {
+		compatible = "mmc-pwrseq-simple";
 		pinctrl-names = "default";
 		pinctrl-0 = <&w3cbw003c_pins &w3cbw003c_2_pins>;
-		compatible = "regulator-fixed";
-		regulator-name = "regulator-w3cbw003c-wifi-nreset";
-		regulator-min-microvolt = <3300000>;
-		regulator-max-microvolt = <3300000>;
-		gpio = <&gpio1 16 GPIO_ACTIVE_HIGH>;		/* gpio_16: WiFi nReset */
-		startup-delay-us = <10000>;
+		reset-gpios = <&gpio1 16 GPIO_ACTIVE_LOW>;	/* gpio_16: WiFi nReset */
+		post-power-on-delay-ms = <10>;
 	};
 };
 
@@ -179,7 +176,7 @@ &mmc2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&mmc2_pins>;
 	vmmc-supply = <&w3cbw003c_npoweron>;
-	vqmmc-supply = <&w3cbw003c_wifi_nreset>;
+	mmc-pwrseq = <&w3cbw003c_wifi_pwrseq>;
 	bus-width = <4>;
 	cap-sdio-irq;
 	non-removable;

-- 
Git-157)


