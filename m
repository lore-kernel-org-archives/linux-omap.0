Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674403;
	b=bvK8gyraAm0cO6YQo4MgTlAiXPv8evejUTOYEt9WctQKjTIeXBpY+GIzS5zHhFqUB0FK
	 k55dwlCnPPTLuH4+qBZur7MWCkKtkKvFgyEPk6N4McAx+zFRDZzlVIRuCTVY1i5U7tscY
	 H6MwGvlTw2gney99gBR4IlpnfidA90j/o+StPnrKr68+0LvVZETbgkQ3pWW+KoBtq2mY3
	 Qppo7YGMgj8fcNbO8Gg9v8HvihdBpHx6JMZ5RzU8Np2FwXsXRoyn9KlBE3VwbXGzjgXZv
	 RWhMyeVJBEpSLIa4pHl+sHuUw8wUhey/uhSCWieuidZJtdfmDjDHbuInCVsBEQarlFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=wnvQRmtIrQXSppUdXeKitR/4pYac9erXixP7Hpxfri0=;
	b=PPodtj8KebTciJMKuYEDx0k+5TbaS6msVQuUM9EPcuALoRBjF/lYZ6WOzVC7YNbVyNc/
	 KyPrTLBlPs3K5lbagzeWJdgTaaecoCYfeuVEHgOQApeMj9xyo4dI9MPi/kXDvm5MHAoBN
	 YBl38urT9+R+10LYKuWoSqpxyKMGzI1yJbavRru0cfFCMTfMGQbQQ4RYLnGRY9VxFgs/0
	 9q9WETaDbUSITer11Vf54eH1D1j5tge+F1dIfhaS6Hu9WRNszlqQ3hA9M4+xr/MMUEKW6
	 BkQvJXmiHFHrR95ZK8H5sPSLLWornnffXqoIW+9tHle88WL2EiTdo9v+Cek/a4NQT4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Qu9EwAS8;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAA7606A32D
	for <linux-omap@vger.kernel.org>; Mon,  7 Dec 2026 20:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCAA7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Qu9EwAS8
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0481b35c9so25802895ad.0
        for <linux-omap@vger.kernel.org>; Mon, 07 Dec 2026 12:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796674402; x=1797279202; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wnvQRmtIrQXSppUdXeKitR/4pYac9erXixP7Hpxfri0=;
        b=Qu9EwAS8UzCzSEobeNxzRDNlSX2n+YDHLC3D+bS5T/lyk7v+UkkwQaVSTcuX6ehe9t
         evLyL0tthfPueUJ07tYJzl2rmpmQykkkaeTExrdL1ypdIfEbBNAjTnqxOExU9ICiDET6
         NhhZGMsvP+QovqpYeZ9scwY6S6ogKRYZCw5g2ViTmIK9/TNnPwE5AQNtuS40CyP75V08
         t4UNVNhaCpXyMJfsKgu51LNRc4qo9qUnPGqW88l6xjZnu63B3Ar53I6yEd3LosVhZM24
         HYMaz2+qo+25OtBVzaod9f0zifv5eE3cmhoOmTGvOYDJf0VikcpDKeQssJAPcVWmYRMH
         aUnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674402; x=1797279202;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wnvQRmtIrQXSppUdXeKitR/4pYac9erXixP7Hpxfri0=;
        b=2vxtegm9JLtYFHiK2bWAuKm0i89DrGN0nOHm14o9aGtAMgYa48Pmei0sZ+EjaO5M7h
         zmyymtRhnDNetRT4JvR0A6kX8y+5yn4AmyBvhEKg5FqKZW7Tj1D1sBzxLq52Ir9jS9yV
         EZlRjCQBTmI0lyLVw2LmRTDz8iGi94RGHjNBCwyYkcCC5GnAHljBr8Rk69I0Y3NuW30S
         weCun/a/rP175I8UdfNvXjx3Eu4+CS8GdXMK1+mEEeoxViJs8WUui9zIwVNNYEqM9X2c
         DDFuLomBYYU8ygp5BQpiuOqJaJYaIbXgVFEQAccL0uL9099/3absfa6SCWJ6bvJSZ3tw
         oNQQ==
X-Gm-Message-State: AB4q+uEkU5+FkdpKkzjT2ylGnFY+3VRFTU7EGOgrD/4/oY3gJG6SWX56
	eHC+L4NIwd3KHtkviGX94UexgeMTBImRc6vR5TvHnn6yrznRXZSZim7SCMG+rLRasq45A7aYH6l
	GiYtlkPw=
X-Gm-Gg: AZFdTZeoWwN7v0pmlS2F1PesLamtiTPrrIbe0pE/5bVN3rUNbxuy8WyngNkCtsjcX7l
	JNv/HRp61OZmDfeOr41BACx/glrHTyPql2eonH6K0YqF5+3kXXTsBtVTj35oMh7Tj40VImwXvSZ
	jj0mf79/y3rbPFKKNITNo9gHRaJSqjarLSOMvNKVOS2x0QiOkgRqabkDgk4gRTsz6qTVwTJKO8Y
	XhZzbKCAfCxLyNia4BuM8AXdo6h61eG6Ns/qdC8FZIT40y/m9wLyaafz+OIUDSRbPUUj8QrP//D
	c/oI+36Z9lSGFBaonMuPhdckAmwGUJ2y29Hzpn01RSs7NYD2wX79+bM6bzKtLQBJzOeYML0njYl
	WgArJ+MFi51t9FG4K80G/bwdrL72wQ9uFqiZr70EtSPei+oYsaimQB5a7ivs0yHj+pRp0lRwVY+
	4Eh44071DtjZQqx2bHoLlAL8b4GraxwEZNNZFmDKn7c+tpu3vni8J9wSb4v8zuq7MofC/wMgcq6
	Re92C8Mw0DYRVnbmxE+TQjdCiOLnUYvP1IbRRnjPFH/pVJB55+sVhTRhFROTdsstMAnpBrBVjBm
	Ba8S3J//f5ZrcipekVYk7fesVw==
X-Received: by 2002:a17:903:3887:b0:2f0:8c3f:b59d with SMTP id d9443c01a7336-2f1ba19ef96mr101115355ad.62.1796674401153;
        Mon, 07 Dec 2026 12:13:21 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f1b791c609sm55525465ad.34.2026.12.07.12.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:13:20 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: soc@lists.linux.dev
Cc: linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] soc: drivers: OMAP updates for v7.5
Date: Mon, 07 Dec 2026 12:13:20 -0800
Message-ID: <7hzeugn927.fsf@baylibre.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/khilman/linux-omap.git tags/omap-for-v7.5/drivers-signed

for you to fetch changes up to 7cceecc97fb4a16eb0a39483ef33aa09f21ab788:

  bus: ti-sysc: unregister notifier on driver register failure (2026-12-02 16:31:23 -0800)

----------------------------------------------------------------
soc: drivers: OMAP updates for v7.5
- bus: ti-sysc: AM3/OMAP3 fixes
- bus: ti-sysc: lifetime fixes

----------------------------------------------------------------
Andreas Kemnade (1):
      bus: ti-sysc: fix I2C quirk for OMAP3 variants

Can Peng (1):
      bus: ti-sysc: unregister notifier on driver register failure

Markus Schneider-Pargmann (TI) (1):
      bus: ti-sysc: Don't reserve the system timers on AM33xx

Zhu Jun (1):
      bus: ti-sysc: Put the OCP node after checking compatibility

 drivers/bus/ti-sysc.c | 38 ++++++++++++++++++++++++++------------
 1 file changed, 26 insertions(+), 12 deletions(-)
