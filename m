Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763353;
	b=R9PFvXP1VcuGUglAiourwKK/LXtKmBBRFC7uhTJwRYhbwjZYqCjNjGowWhMDV01xNi+V
	 al+N5F+T/cMADI6TiunBl0wfqRCeGWnRVXgT1/+dUm6HdRhV8T0JDhCY//TlJ2zJ7lqdM
	 45KvjMCS7yo2N/UcNbei/OG0X7CV1Y6zyqIuKFkdADQdSVhp9L831PI19LyONmBqiLySc
	 vVduemFIAAd31wUNa0/9rnEkOc0jR7LUYlsMUWF4LChye+j5VM4B4MBNIXXgDRuy/Ovy2
	 IXM0DMI7fvJXpAdVP3c4jJuEDRxnZKGEhz969I5XBQdQuMDMt3TvOEfqQGn8Uf8lEEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763353;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=qC3ElP73Rvgns7HaYexYVZ0kEj8tRWJhzud51dRWzEE=;
	b=4dWIAYVpurD9M9vrpy3JXDyJPXoow5N3YcbzXcV77Gfa95m4YF1Y2VRyMezuLuBQra4Z
	 ypzLwAl+8TBvGG9Hm/GsPsnKPPy4WLHqIDHvFyYcJLydbZtIznIyud4GgJkNEZ9cUDN6P
	 40BpmNd9ggPdgITyBM5By03FWhCI+wdQxhs43lW8sNbNyTsdwz3cJNMJouqmsjzxcnGIf
	 htDb4N6Xba5wEjOvK5P3/2YObu+1iPkxLDp/mmMX5JZXWsvFqtfMfV95GrTxQwM77FVg0
	 NpdQBnwh0etck/25NvQxqgNEs7PiM28hquNmX2lWlz7/oAXa3kx54Nl1fFrdI5nBEFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=OjJ+qnfS;
	arc=none smtp.remote-ip=198.54.127.132
Received: from out-2z4y-a132.jellyfish.systems (out-2z4y-a132.jellyfish.systems [198.54.127.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDF9606A31A
	for <linux-omap@vger.kernel.org>; Sun, 20 Dec 2026 10:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CDF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=OjJ+qnfS
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jsdHq5Vw4z8sWN;
	Sun, 20 Dec 2026 10:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1797763336;
	bh=qC3ElP73Rvgns7HaYexYVZ0kEj8tRWJhzud51dRWzEE=;
	h=From:To:Cc:Subject:Date:From;
	b=OjJ+qnfScGfoQWjtVyQ/lSy+eiYSRgoHhsImP+uyYlTUMiVKr8OFV9q2F/sNwMGrA
	 E/3OVZD6j2NDWUCzYhhyG5TuaDVHB3rRIyf+quHM3JoAR/dFQmZboVWQzygLW1R+qv
	 CxDYRo1+OtXEcsNoYCCpcHThSatAMdh6sH6o/1/KtunnEW7fBZ8YLT8oGcN2PHYSlw
	 /v/QpTGCaA72eydMOkWhRgwJLqJS3zC3zpbiC0ln60RBMFbYGQLlGCUpc5U+y6lTrj
	 be3G/7kNVvnBXDuk8qTC3dGTgK3j+DtnQgJhogXTu9f4h8HS0h/7tLPTBpJhlIPzmH
	 eeMpyS60EYc8g==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de,
	linux-fbdev@vger.kernel.org
Cc: Antonino Daplas <adaplas@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-omap@vger.kernel.org
Subject: [PATCH 0/4] fbdev: Replace strcpy() in OMAP, PVR2 and I2C setup
Date: Sun, 20 Dec 2026 11:41:10 +0100
Message-ID: <20261220104115.7415-1-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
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

Remove six strcpy() calls from four framebuffer drivers. OMAP copies
measured byte ranges when prefixing device-tree compatible strings. PVR2
reads its boot option values from the tokenized input. The i810 and
Savage drivers bound their I2C adapter name copies by the destination
arrays.

Built the touched objects with W=1 on x86-64 and i386 allmodconfig with
the needed drivers enabled, and on ARM omap2plus_defconfig with fbdev
OMAP enabled. Checked OMAP's property output and PVR2's option parsing
against the original code in a local harness.

OpenAI Codex assisted with call-site analysis, code, the comparison
harness and drafting.

Ilyas Mallah (4):
  fbdev: omapfb: Copy compatible strings with measured lengths
  fbdev: pvr2fb: Parse boot options without copying them
  fbdev: i810: Bound the I2C adapter name copy
  fbdev: savage: Bound the I2C adapter name copy

 drivers/video/fbdev/i810/i810-i2c.c           |   2 +-
 .../omap2/omapfb/dss/omapdss-boot-init.c      | 105 +++++++-----------
 drivers/video/fbdev/pvr2fb.c                  |  10 +-
 drivers/video/fbdev/savage/savagefb-i2c.c     |   2 +-
 4 files changed, 49 insertions(+), 70 deletions(-)


base-commit: 49a3e21d494c7a13ace9a20c29ea732fdef72593
-- 
2.53.0

