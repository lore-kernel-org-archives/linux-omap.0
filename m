Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796885877;
	b=ywEQ0r8otNEPRfO5VmxY8b4xKZxm0CQI3efwaM8mXseGXvwVRB1i1djSION9brL+5BFh
	 paCchOR9AoQ53vY/nLtG0HDQmTVn0TAbep9CmEyzmPjeuIodAw+AgBNVttBCd1qtQCRCr
	 lFJ+o6h5/+SxQC7FLq0Ktj8UgV2CZZAGxSiLDSP6Ct5EYPDugGvkUofVLaE3URq5vl3ys
	 BGqSiApyssKxzjEy8g/yJSFpRdXo1BRzDiKnW+o7N/EIaoMT0TGO8g5aDrS5YHgE2amCD
	 /owG2Z0WnCVWKgfue8zpkjJJ9VJ1WSDNextDC5by6/8YIQYjbzwdo87gbiAdIeV1FMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885877;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XP3OTntXf9fp1rgsek3oi7HoAUGQoceGm7JSFEZvwhY=;
	b=rTnNCKJwmyV1Hsnp1EJNMRfa+0mbdaKKG9bQW1+FfdkIlycgM4CpIXMfsckOAGHwy9HE
	 0lv6zeUHQi+xRRTFne/2iUyLrGCjCZHe6cjbdIkv914sIAArZ0DISOUyqR8UWGhSEd0U4
	 zPnWFA/kjFd3ELdlRNhvUyhFZwwPMI4ReE7yfvRzaNI3dYpHFS2rKioddONXKI8t5yKn4
	 IJDXZEOTRGtBqyT4b1ThR2nZn/VD4E/h3NolNMqA8QuOymgNuC09D7WoSPvvsFulY4VxT
	 cmJOyw82f0xve6kdn6KbOKWE/GhwJ7gmaIG2YajZmChVARHJMkiJT4wHzBzMK3x/Kcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kp0mwyJm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8F1606A31A;
	Thu, 10 Dec 2026 06:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kp0mwyJm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796885876;
	b=O6pfi9VNgG8epDyBS9Yl2kouoBPSSAsSihX7z5gqg1tCU7qY/bSOEHsXntRD+uGvtxxw
	 cScQKMDVYH5kmljhC8+UHDQtD0H+mfUAQAne4droi+Ye5CLtqjUBcy+pwzCrQ3d6NJPi6
	 IjR6qYbPYXlDB2JYYXTgBxovgbb6goKnNNsBY7mcFkRi0ksB+dvX1HxNpP9JZvPivxemy
	 5a6gQZ8Scby6HMoTaVuonBcml+rz2mSk66hyarZ2hZK6YFh3MdlQyOxe5gJwNi1/M+wqM
	 SdNnBN9p7TOM4TmVNxHLu1CULaQWgDAw9M6/8Gi0KQgvsBkBzqm67fSfTaZJIKREUhQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796885876;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XP3OTntXf9fp1rgsek3oi7HoAUGQoceGm7JSFEZvwhY=;
	b=uXxRphKxsXprfwsdkM8qdnpgrnNscziXlVVuAXO4V9mkI9YTFZ7KZGYk2ehiokeZqNVa
	 Z82gnnkfdYLE4WitKTsJbPMivjmIo+7A+Zkq16xdVDEupMtnB2rn9JNOeQU2aoC8fFTI8
	 9SElhq9FCzo0orFSzPXjC2hV5/qHnDeV4xWZaiGzr8EvRnxvRxZMsdlXHuktxnci+Gs6U
	 JhxwzQvFt7D3yuc+6FxgDTJB7dig347IbfaKuyqAMVQcFB+9hXksyV6rfeTKLZqg+9iAG
	 CkCC2j/Oq+tUCuxwKI/cX8/+MojKwR18kzmZKeRWL3wlMeI2FGGV+YfflzpGmNpaFSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 004EA1F0092B;
	Thu, 10 Dec 2026 06:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885876;
	bh=XP3OTntXf9fp1rgsek3oi7HoAUGQoceGm7JSFEZvwhY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kp0mwyJmSt8wYm09g452C2Mw0UgWxLLHn6kYgjqfqUq99+/fnYnJA7P3pggTUbphj
	 pWBUhM4vCO9uDZQbojiYIABs5Y7gMx7XCpTCqWv1TroUBd2+7FhL1pJHusyr7b1OZx
	 0AKc7MLLDTvPoiH/Ccx3M1uSDYuz1oh/q8p1LSw2b8ViYPPj02TPUmM0+AIs8oTjHv
	 1c1y4/G75sK/LlDpmtxJdVLZxFjc2e6UklK9A2UGRXPkezFrZ/Au8ijUixTWVnaBR4
	 C4tC5FR7xXWeYKTYSxdxXjK4tMk5nVlK11WTnN4CKdiIjMbhQCWEmc6c0fpxOseaY0
	 fMdVoNthAJcBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5502351E29;
	Thu, 10 Dec 2026 06:57:55 +0000 (UTC)
From: Mingjie Shen via B4 Relay <devnull+shen497.purdue.edu@kernel.org>
Subject: [PATCH 0/2] clk: ti: Fix clkctrl clockdomain name fallback
Date: Thu, 10 Dec 2026 01:57:03 -0500
Message-Id: <20261210-clk-ti-clkctrl-clkdm-oob-v1-0-3f06e4b26fa0@purdue.edu>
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
X-B4-Tracking: v=1; b=H4sIAEFNGmsC/yWMQQqDMBAAvyJ7diGJJQG/Ih5i3Oq2aiRJiyD+3
 aQ9DXOYOSFSYIrQVicE+nJkv2WRdQVutttEyGN2UEJpqaRAt7wxcYFLYSkcV/R+QKubxhpr9EM
 YyPke6MnHb931f4+f4UUulR9c1w0wVoPKfAAAAA==
X-Change-ID: 20261210-clk-ti-clkctrl-clkdm-oob-a633a7a76407
To: Tero Kristo <kristo@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Tony Lindgren <tony@atomide.com>
Cc: linux-omap@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Mingjie Shen <shen497@purdue.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796885875; l=1235;
 i=shen497@purdue.edu; s=20261208; h=from:subject:message-id;
 bh=jtOUxIE/LBpstiMHUGz4f/0i55kX9sZKrpNI1rqXRGs=;
 b=FBomupqdtm+AE4spfY6xbyBkC+lRlbZREHLD20sQ1RhEu7sAQZqh/fW/FrM0/DiIAhhnIlF7e
 NRl3StblVBtB198OrxOXqfjegqHbGKENtK1atP0F3d8KrTbq9h2H51B
X-Developer-Key: i=shen497@purdue.edu; a=ed25519;
 pk=rs2rPQlpawFh2T+3EKQj3jd+QRFMHIBWwdxiQd1iiCA=
X-Endpoint-Received: by B4 Relay for shen497@purdue.edu/20261208 with
 auth_id=1790
X-Original-From: Mingjie Shen <shen497@purdue.edu>
Reply-To: shen497@purdue.edu

Commit 255584b13834 ("clk: ti: Stop using legacy clkctrl names for omap4
and 5") removed the only setter of TI_CLK_CLKCTRL_COMPAT. The DM814x and
DM816x clkctrl nodes named "clk" then began using a fallback that assumes
the node name ends in "clkctrl", leading to out-of-bounds writes.

The first patch checks the suffix before replacing it. With an existing
DM81xx DTB, the driver can register these clocks without a default
clockdomain. The second patch removes the unreachable compatibility
code.

Built the TI clock driver objects and affected board DTBs. Tested the
clockdomain name handling using a local KUnit suite on ARM QEMU with
KASAN enabled.

---
Mingjie Shen (2):
      clk: ti: clkctrl: Fix the out-of-bounds write in the default clkdm name
      clk: ti: Remove the unused TI_CLK_CLKCTRL_COMPAT legacy naming

 drivers/clk/ti/clk.c     | 15 +-----------
 drivers/clk/ti/clkctrl.c | 61 ++++++++++++++----------------------------------
 include/linux/clk/ti.h   |  1 -
 3 files changed, 19 insertions(+), 58 deletions(-)
---
base-commit: c3c3f8335c27dbba9bdd330ff30250380f67fac1
change-id: 20261210-clk-ti-clkctrl-clkdm-oob-a633a7a76407

Best regards,
--  
Mingjie Shen <shen497@purdue.edu>


