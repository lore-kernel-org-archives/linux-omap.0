Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686445;
	b=tZZ7F/0qaiu0bfQGH66t9fp1eiGILBcd6omwaYtOmHvV6NgJ0XZVZ41RDRs5i99Y3S9V
	 WlM38TvlbzN8VlaZBXtTdDb7MrzQH70lr8gtOQ7fgufgFnq4iJzqCHWZxa2foMIsmrQpY
	 hqhullL7EWZEkvpPJ5qDJr1rCSvjokiUxY/GhwgXde3frLTGqnJplF8a8n34r0Z/Ij2j+
	 BLe181OwFT+QrJ1rtN0Y7YNNSYx4dmFBCDpP0Ihtwt0vhMiaRT5Txe9Q+88FosDRybJVy
	 ZgUUfRNCPHKjG5CZfI5Vv0xa6kTcGkYmLBIFq0DZJRbMWEA5cMNAG2276JD2ShFv8mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
	b=Pj0OI+mdSrWIFnMRinQE5u7eq2+IQQE8WehKO79kN4Q9Ap3QkEHYTX10UuNNJaikKA7g
	 0bGNuDPJgK9q3YmL+4C0y8+lfIm+jgYPGFga1S4iaf2Zy4QsU3IWiuS/lfHLvaBH1bHsj
	 60lP7XYGngLL8D6a8yuTfvJM/+va4YJ6sWpqLAT+RDGVZmNNozXLKhPqK1WR+dTnpIaeK
	 PV+1yKSqca8/ok7HQKEToOPB/8aotmD8XWAkaPCA0GoHLU71IOwMtdPO0pMpDxEIRJGSg
	 ed/Z7Ld1fNPaIbtiYZlKEeNdCWz38TaMoUQwNQbfUkx3KiBxgj46dGJ7Ssh2CmzxcdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Buotd/61";
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7969606A332
	for <linux-omap@vger.kernel.org>; Sat, 19 Dec 2026 13:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7969606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Buotd/61
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3ef831928so1501212a12.0
        for <linux-omap@vger.kernel.org>; Sat, 19 Dec 2026 05:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686444; x=1798291244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
        b=Buotd/61HnQHzl8NyFyBWIS9zc01gwnTTvMvQIBh7wjlibZIn4/leEelBI4F4zawIQ
         7RTFtr8GMJbLPHt3LiFPiX8I4nQhfQi3By3hB2LRU+ajOLmrTFo8xU315qtNN5ngWlSF
         wHhOFgkWiP330o+Y5od5ASTcl4JK1Fn4tAPuSqJGNeBYwAbdGGZZY0THC4IyhzDFHybY
         qM3wVYPa0+kBdgQ47sQjYyliMtsFUSW+ByJFpmaTJSGNNAvhwQt9AFFacXMsMdeIEnPu
         1VoLu8DwP45Wvu16LiDF7xrOvKWAUNtJEZLbRHVLvPznpCR8UJRnhxsnwDOZv/0CygYC
         aqdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686444; x=1798291244;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
        b=zxVSCYcmHuFrrddlEG008xOrJ9EP2K10j6+EJbazBFH+f/aPz46D3sIJKRG5xmVm1y
         PStD0ddU74lmzE1RSZDKCSjJzfq3xD7o0q+nyJYw1lsSWO93uQY0GR8EvQysvxDR8owk
         OqpCiWAqTXErJHyIjrzNhIVQwmzp4b9SJ1SWY/v+nytJ5S0C6QRD6pUE9ktYLAYE82Q3
         7aK5Jbi1eBXm2Fgprkij79t9i65zUsyAosTklUZ/d+CNxVsP5BQIeBPlh3waWwnEBN2N
         6dhBbg+7qSF39RJLuCUhadxPOy2Be+oMKrUo3zxHEjg+qoTNz7nR8RRe0N3RTrUdpQxY
         n18Q==
X-Forwarded-Encrypted: i=1; AL+hErF0pDr55MejAF7rIyRBRISG9maHSpOgCDLuWSm/N1BK7MqZmNWIcMItKOYGAsaNhNwKJhjO13ul9vTa@vger.kernel.org
X-Gm-Message-State: AB4q+uEyOVZK+ktEzsANViWFsfDlYPFQdcVVGWZhNHR99DF32aKh2DgK
	jSrgCUbOvJtJd5H5JTLJQgISCrE0Pc0kp/6H2p1BDb8qtCbZyqdu+0MPmEAaeaxP0Y9q4z2jitO
	9Cg==
X-Gm-Gg: AZFdTZcmm8AKJXErGwmP19VWJ4yATvr3qLlCSpqO+J/4m2qz6v9d67UEA+qAC4JGA0V
	GL6cm6dYtHFbJYbTxq6QRNvfIlZCz1iFit9OcjOeee97nSOjeeYuU8j1R+tiHUYVjFiKc8Jj0MC
	u6RClT6BqVkLSN5edotWtWyQxPv/P+rDLI6Y/xOW6CLiLUlA78yIgf71FIPIWw23vOMrvQ1e8lk
	daclEFAQx20Ja0ipkmFSXgjCbeKicmuT0JAvPakwxcWFnuJBY1wxxtFMLxdp8lu6PY4taaqzsXE
	ckUZrlyAJ9n6i+6cc79UQzIGlk+kMmX514rHZcGV/2y1Wsw+7DsMXS/4At5kHXH1zkTWcqel1gn
	fYExy4AFXex6wyDxOfNMhOmNNY0EqRIxPQ41a9Mt2PJhlG2ZA5NtJXPm52DzYYk2obDWUkcEgJG
	U70M9QBM2WONUGu/SyXqgcU+ZHI/SSPF6k7s9MnpuFuIbCelidoH1J7N0hynj+HVBm9tPEV+H3h
	USbM40KCUdFInkkYxOCzjbOhQQndZRFP1MLrvRvxemZRTevDoXE2Q11grchR2cGF/Qh4ckVN8hM
	wwHu8LRHhePp5lQu62aFuCPR+i07WCRLoGPEAGjTWPMlx2B11Ceqund52Ic=
X-Received: by 2002:a05:6a21:ed0d:b0:42a:36fe:7377 with SMTP id adf61e73a8af0-42cd19959c9mr1524007637.27.1797686443941;
        Sat, 19 Dec 2026 05:20:43 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34aec5sm1540019a12.22.2026.12.19.05.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:20:43 -0800 (PST)
From: l1za0.sec@gmail.com
To: deller@gmx.de
Cc: zenghongling@kylinos.cn,
	kees@kernel.org,
	linux-omap@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] fbdev: omapfb: account each mmap only once
Date: Sat, 19 Dec 2026 21:20:35 +0800
Message-Id: <20261219132035.2168821-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The region is already pinned before vm_iomap_memory(). The second
increment on success is never balanced by VMA close, leaving the region
permanently busy. Remove the duplicate increment.

This issue was identified by a tool developed by our research group,
which combines static analysis with LLM-based analysis to identify
potential bugs in the Linux kernel.

The issue was identified through analysis only and has not been
triggered or reproduced at runtime. The described failure scenario
and impact are theoretical; we have no observed runtime symptoms or
corresponding kernel logs to report.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7958e67375aa ("fbdev: omap2: fix use-after-free in omapfb_mmap")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
--- a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
+++ b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
@@ -1119,9 +1119,6 @@
 	if (r)
 		goto error;
 
-	/* vm_ops.open won't be called for mmap itself. */
-	atomic_inc(&rg->map_count);
-
 	omapfb_put_mem_region(rg);
 
 	return 0;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
