Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719452;
	b=CDTjHtpSaoy0trrKIFg1W28fTGm4c3EE5MrQcLALGetAF/uhBTYuFvMPjAjkWZd1zLHF
	 ag0SHw7w4BSbmUEnvbymjQ348n1QCaHwI2ndtawO6dxlM5Cd0GZ0AfZkqfUny26kAyxln
	 Fckohot40oQHXXnH9T+sk/NAPNA5eMpV1Vm0TMegf53CFMelJEdC5McrLZyVJGtJQk99a
	 Cta+51yp3NCdkgoH9sNv9TTa4AQh6cyARVzycVV004pnr7Qdp6TBFMsZDCCt1yAfVAXuT
	 H/+MgyYic85LDnUR7zFnUfc9a3jlPXI/IdZjVX1yylWo5tqizLgGzFNIsJtvJddFUvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719452;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=rLyhTFqx46bkDNbNI1VtW9esklrt/j7QrK9+1jPtMiQ=;
	b=k0po0Tir0zxJvPxsU7Mk1pJ4r4ZWbBK0aKZrktngZRYHB57hoE8E1d2jbRddkpCX2U20
	 HEEIlqLF+FcdPd8eefmikpiaYnQO0kKih5L4mpe04f842ZWNnfZk+RSRdqqNWYBK/jqzd
	 qKUSGSpUwwXp8z+DoHLHOPcu+e0Bci7co91Ra3qVeoN19Y75KR5xxkRDdSh+y/ypqc/mn
	 Wp/C0TdCcdX5OND2Guuf6lQs8TvaYCvWoKKrAAIj3alUA/Wz+JbUtHrdxhjPu8AcJNdQQ
	 sX8TD3S5asLDQCfbUydsmPtUhTKldMui6GWiC4X8jBKXfbqXCUukTDScl3+8vVQv8Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=ank53ytz;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380F9606A699;
	Tue,  8 Dec 2026 08:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380F9606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=ank53ytz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=rLyhTFqx46bkDNbNI1VtW9esklrt/j7QrK9+1jPtMiQ=; b=ank53ytz1AQtOQY+6+BeKVU9B8
	v+VnQLcvGIFPQMw9PkjLyLpNJ9JCfRXSHo1p4z4sVB3guTEQ2DLLlEm9unZ7tyR5OtbakfCyxwMbc
	OVb/4MIo0JtsAx08rW82aSa5Qe0fJpC5vdS4MS4OXWXdiyDUx0PQZj4wb3qhrWrJacavEBaGpAUXE
	IBP+g457Z5BX/S97WNBxjsXPW2OBfGJyrYTImOVH9nlLCwd69O2Pwafoez6Z6L0L5o6vsNeesDVHu
	PjDF8LBM6tcRoB8qaPY4UWePIRPOC+JFn3DARmjG0kzBCY01ZFMptM42wK3N/+Msj1rqsH+IiF2xu
	UV/Xbtpg==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaqns-0007Px-1I;
	Tue, 08 Dec 2026 09:44:04 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xaqnr-0005V3-2q;
	Tue, 08 Dec 2026 09:44:03 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Stein <alexander.stein@ew.tq-group.com>,
	linux-omap@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux@ew.tq-group.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] ARM: dts: omap: am335x-mba335x: add missing GPIO hog for mPCIe connector
Date: Tue,  8 Dec 2026 09:43:47 +0100
Message-ID: <20261208084351.1402365-3-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208084351.1402365-1-alexander.stein@ew.tq-group.com>
References: <20261208084351.1402365-1-alexander.stein@ew.tq-group.com>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

Add a fixed GPIO configuration for WAKE#, W_DISABLE1# on the mPCIE
connector X11.

Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
 arch/arm/boot/dts/ti/omap/am335x-mba335x.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts b/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
index b90ad8dfc06eb..d03937b2fe00a 100644
--- a/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
+++ b/arch/arm/boot/dts/ti/omap/am335x-mba335x.dts
@@ -522,6 +522,21 @@ expander1: gpio@20 {
 		#interrupt-cells = <2>;
 		interrupt-parent = <&gpio2>;
 		interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
+
+		pcie-wake-hog {
+			gpio-hog;
+			gpios = <5 0>;
+			input;
+			line-name = "PCIE.WAKE#";
+		};
+
+		/* PCIE.DIS# is connected to Pin 20 W_DISABLE1# */
+		pcie-dis-hog {
+			gpio-hog;
+			gpios = <6 0>;
+			output-high;
+			line-name = "PCIE.DIS#";
+		};
 	};
 
 	expander2: gpio@21 {
-- 
2.55.0

