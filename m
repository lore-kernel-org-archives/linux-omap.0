Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797940207;
	b=onekmUasrssgT8ryL3DE4mkR3TPdEzIn8mOrng39eiM0PtP509f7WtzCXOQ7O9WE4cTA
	 KSt/7Kl7NJXI1ExfbZYi4FKHUXSaOiflX86q1glXaqwhUG8x7isaZ1qUNQYmq7UAnrfV3
	 dvrwbA8cYuRrOemCxsaxetJ2W1u+eDbWhhx2Ew7yRukbamjATdzbHBG2eUrorsD8AjX7X
	 gCtobqamhL5a/phxdQNqJwjz66uTNVQJ5MiWqfdQO+LoDvJvWu+o0XqLIr5U0hPusGmGl
	 1b+6zWX2Pe4m4I0xsDsJ3dCFhfClFFV9VQXoPfYrNzPNUSBQdKnCbbGUAaUxioMtNzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940207;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EaK0mNWt5mzergTJ70HESTFIqu1BpRixN/P5d2CkeFg=;
	b=lmFTap1YiI1Ac/Nmkhx99/hdofUrBweyVbkONdDkeXHWCXf2PQRJA3BwPZIayxuutCuY
	 AjDM4/H6LdkQNld4VqMC46tbSdNzVVXM5pSSDgg7vdXaW24TBLl7ElkxtOPqnI+3tqv8Q
	 MaL7DUtHpkYXIYUQIUWWFLmFtNjoxCLfuTQJyQQpSo5DLgJuibp+cvtr3WipCGRr9ent+
	 b5B1S4Zc3ZzxuX5fuZMzLA6rEuoewHxPr2wmdgb9cZ6GpRZi7u7OF1KygRJTbG6TT6xj9
	 iDMqlnjHcYaL9b5yMjt1RpJIoCCJ5m7TXp/oQ0gwu4m1/tO8dwezNmwfsMGewjZNINw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4BdkQ27;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B95F60A2600;
	Tue, 22 Dec 2026 11:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4BdkQ27
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797940207;
	b=kBgMqNwlqxEvDSQXHZH8BxMZiSmyZUpRjODIr2DMQoinA7Y0yIV4OSbd9BwQWvQl5xbh
	 mJDoMJBHjZ9k9GVpQylSXwJpqyXK4obWBUSSH74G5/S84l3dkRSEMvwjdlWLw/4f9UKoK
	 xA+4CYIEOzf5CUq0aDv1Max6TQJS5SbiweHBrFUw9ZqNPaSshdJqe1swLfBfX1xYbnNqY
	 RBSPk9ZY79tJv0/onBZ+JTW6+b1ASrO7oNEfm3sJlU+FHj31HR7p9e9YvhrjeM8XCveJk
	 j+pwERxzgFxhisHGhJ0BPY7DCM+TcYcDktVeC+7CVD1e+DIUfgNpYtza+4I30CG86cw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797940207;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EaK0mNWt5mzergTJ70HESTFIqu1BpRixN/P5d2CkeFg=;
	b=IkIhGmWSMszKZhnL0O4nQ4TC9ZsZCDLTo603jGv+IVow8kc/FQRgwzAnMmPtzct+sxZR
	 etm+/Dcg1GjTd+aouB02dklXo0ytfugMWwVp2vHjv22DdaGiDzl/1dDNQGri7HK0sS4Qw
	 mzjxZTdQ48zoFhqOrvoGP90UD48t6mlntT6mrB5+nNC5gJHpkvaktVrdCFyIPF6Os+ltq
	 wp6gmyillEZoNbaTg0bbXvRzvmUnawllmIGoqGxKdth9v9F7PnI5/oCZYqbo/FN/jGOxv
	 VlMqBAbcWYM+uD5UeqDe7R+nbbcm6DVVcihhmg9pbimmDT1WGjdmp+bdWRf4A7UA/YQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77B0D1F000DA;
	Tue, 22 Dec 2026 11:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797940207;
	bh=EaK0mNWt5mzergTJ70HESTFIqu1BpRixN/P5d2CkeFg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=A4BdkQ27HBBp+BUGsd2Ug29pWPl1BuKaMHGA8GN7AoD+Yjyc0yiGETxAI8g5RijMG
	 RROPG8kXsZ0mVFutzBiPoqueqQ0vityc5M1wP/nvVpxgNzMqSu3Xm805PqI9HF+26W
	 EjgrR1rKxCr44mqqEyDhkyKyE6SbT6FQdTbJygOTMp+ZC07ksQTmrUOTxWiVWLTwL4
	 fr6YdSPtezlqm1aFKUseQaocM9WC6LGdSK/yehp0q3cMwhbE35Lr9vy0+wpR+IDlNT
	 fLpcOA/ySAKcGcJHs3QHMrP0Vkr8Ov5IyJW+znz8EEzjc8dW5gNyMXw9y0S+fzVKaa
	 Hzuh2hQSp0n5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 083FF5675D;
	Tue, 22 Dec 2026 11:50:06 +0000 (UTC)
From: Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] ARM: dts: ti: omap: overo: WiFi nReset and CPU
 supply
Date: Tue, 22 Dec 2026 04:50:02 -0700
Message-Id: <20261222-overo-fixes-v2-0-8543c7e5609c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22NwQ6CMBBEf4Xs2Rp2gRI8+R+GA5YF1gglLTYaw
 r9b8OrxZebNrODZCXu4JCs4DuLFThHolIAZmqlnJW1koJQ0EqGygZ1VnbzZqwzbvECddYQVRGN
 2fARRuNU/9q/7g82yT+yNQfxi3ee4C7j3/i8HVKkqW9ZUVrrIc7z2YyPPs7Ej1Nu2fQGOOREOu
 AAAAA==
X-Change-ID: 20261221-overo-fixes-31d45163f219
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-omap@vger.kernel.org, devicetree@vger.kernel.org, 
 stable@vger.kernel.org, Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797940205; l=1270;
 i=andrey.vyetchnost@gmail.com; s=20261221; h=from:subject:message-id;
 bh=T2p7k2imql0jLZT1le2qzTS/v7FImCW/9Rxx8mu2uog=;
 b=HgFBSaSfo6cCXQbi6lBcJnuccD28Z+rIrmEf2HQo+7PO3jumznHL1BOBLCB8tsEshgdllJQj3
 F7GPBCzVftqBi4Re6AG3SX4kDUPPBaiQ+FxjQz+PvXaKTocoRNZiMXp
X-Developer-Key: i=andrey.vyetchnost@gmail.com; a=ed25519;
 pk=BY/vTaNMJOYvKhLwato2Ci6YRKgX5gQp+diwUL2/zlM=
X-Endpoint-Received: by B4 Relay for andrey.vyetchnost@gmail.com/20261221
 with auth_id=1954
X-Original-From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Reply-To: andrey.vyetchnost@gmail.com

Two device tree fixes for the Gumstix Overo, found while bringing up an
Overo FE (OMAP3530 ES3.1) on a Tobi with Linux 6.18.

Patch 1 makes the on-board W3CBW003C WiFi work: its nReset line is
described as a fixed regulator without enable-active-high, used as the
vqmmc-supply of mmc2, so powering up the card holds the module in reset
and it never initialises. It now uses mmc-pwrseq-simple instead.

Patch 2 adds cpu0-supply, so cpufreq raises VDD1 for 550 and 600 MHz
instead of running them at the 1.2 V the TWL4030 starts with.

Both were tested on Linux 6.18.67; they apply unchanged to mainline.

Changes in v2:
- Patch 1: describe nReset with mmc-pwrseq-simple instead of adding
  enable-active-high to the regulator (Andreas Kemnade).
- Patch 2: unchanged.

---
Andrey Vyetchnost (2):
      ARM: dts: ti: omap: overo: use mmc-pwrseq-simple for the WiFi nReset
      ARM: dts: ti: omap: overo: add the CPU supply for voltage scaling

 arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)
---
base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
change-id: 20261221-overo-fixes-31d45163f219

Best regards,
--  
Andrey Vyetchnost <andrey.vyetchnost@gmail.com>


