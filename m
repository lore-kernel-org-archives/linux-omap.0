Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853733;
	b=s0aDLveHPlOPqK0erJunLDlMAsbp1T1YaGe4JmqwPuJqgWq9T0W4IujByF83x7tLfhR5
	 jhcCHcKON8BsEn/0J46VOpXA4uN8g8+pVf3sjpJmCWycQYwHgB7ejgpODzmCUHq4qRMiu
	 AQxn6wIPexO0g0zzfwLus8u9q0/6hrC8U2rB8xnWNsrqyMT/wUxe/tBa4D+yL6cTPO19B
	 BzdelMDtXDaQIJDWjwuo1/zmi6TmeMoqTEv9I1/1PIQgSmXgARoPxXlHJ+xmXmE7GumTS
	 NJifmh/hRYxXwDX2Qk1nXWbeHS64/8JUzSx5eGL0fbXVwT/PZlue+WhhS3mCNGErfFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mQapT6Xc41Z+8UshLGYHg+HUe5OFbvYbUKoHpFV1DrY=;
	b=SYRl6aEM4nW7lYz6POruUeldZHL9iPU9q8rXtvHLCCvyoEWBMs5rhoSKeIhvYHz1qOlQ
	 E0tZFLTktoqdm1SqgvBfxMZ2tB2/vlomeuFkJEK44fR++zVTMhrezXmJHOHf3TK9XkXyU
	 3sF4DGFEIcyzHAEgT/bKYxwmiETZdk5XClA9KdRaBKP98Y/AlpnnqcKFtyZY7NFD7VABz
	 VlFPATkx9uskmbTPffQ0ixsKBGfdRut4XcMFzLYGYzCCd+XeazTsg+IPkBeP0h0aUQdid
	 EufNSRMnvs2CuuRAqf/fcV4rvL1t19MkmM5uhrgo2a+jCjTwv2W/JIxPVSwJ4zopDTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nsczE/Ue";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7937606A335
	for <linux-omap@vger.kernel.org>; Mon, 21 Dec 2026 11:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7937606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsczE/Ue
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1915795a12.3
        for <linux-omap@vger.kernel.org>; Mon, 21 Dec 2026 03:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797853732; x=1798458532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQapT6Xc41Z+8UshLGYHg+HUe5OFbvYbUKoHpFV1DrY=;
        b=nsczE/UefO0qIrZiHuTJHHjMaZzsdg+hjiGVz4KwP0yd3lDGyX8j4WCnorNjR4ICf7
         2wM0vIkZX1+fNINZGvR08FfedSseymcbQe/nbb+uoNtjM42keZqaMS+qAlOgMhpC6WO/
         yCk1ECGmGKPi6aGxwt7oqGqxm1D7ldmbBRYl9S5ovhqxqi40fgLKuhWGyQx/r/1YptbA
         4UlAcW5PF6RjdoBUIabZRWZ8a2BSj0GSLI/G/n2D6u/3fmBLJG6oWEF8rufWjH4VbYr6
         OwEdENucGdsiTCNxHEyPoG+49IxhAfciKcyHAfarX0JRxsH2mq+g7UCScCtutEJw0Xr8
         B03A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853732; x=1798458532;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQapT6Xc41Z+8UshLGYHg+HUe5OFbvYbUKoHpFV1DrY=;
        b=knrf+R5sb+f7I6sBgB+KMoPkr1Ytc0q/GADVYt12nY6cW/o31Cd0tBRpCInMpYAGtP
         jN/GyD1fzJRUNQ+j3yt/aM/BAVQt6hJbiH4TamCTElYkD5J7Yu2qpsMBxPuPSAhGZshw
         RkkmggBeM7YM3tMF9TdtcoMywwtrmkLeA91cSPA6tVrlCuR/ZB+C9sWcgnhiUVGETzAi
         IL/TKF5Je9KTOnwG177FrUd+0IgFzjjQWTgbhhMBuQvX0ZZ6HZChSPqMGl+YQh4fcRb9
         MnarlIaJpCB+3bfH5TFSltTJnFOT+3XpRttWqmfEqjk78v9Q7Y1i8nf1eD1RbrbOoS8E
         /o7w==
X-Forwarded-Encrypted: i=1; AL+hErEr0rcVag56YKiFkV8oU+b8WvRlH4fl9SzVOSIDiaLQHN/6578JQ3M58mA0WIF2EHGXgf6vMmLuOB2l@vger.kernel.org
X-Gm-Message-State: AB4q+uEaepIVl7E60ncDBVK/Vv332T9ejtrt36gvmU+gkQBxFF5ksQkP
	mJQQ+fglR1FkZorLH1GEobrWcqwSF5Nmqqv//NpkTw3kUct+/jWk3E4=
X-Gm-Gg: AZFdTZezTm49tnKEklmZnezPrvj4GQXR2b55hoZvPKD0EThoyIHdY8m3yN2fDgZc/BP
	MAEbvdPPmbMbnl32Y3YjtaN1JupBr9ujXsoJFcbD6tDfzlWi8MiACC0oV8/Gztoe+/E5DutnSOL
	nfdQYcRwOOE2aI277rw5YO1qQtYblhWt29f+NCiEVHf2uu1vsdN82ajyyqP/JjaZo2rpLi6FW2K
	RAoKR26eArVvhss0mobY9UB5NpmTaYTUchfdKXcQFXBL2ViNirhBpSy0WIWaqp3mgvdVBFuZdkc
	ozHMdfsAAQsUjfh+UdJVo1KVRDdRJQ1mwMBKKsLuz5ClA+oAO1asJ1RElIYbKLCW9ZXKSER6DcR
	3GtHwRzxYNdl/DXPJRmK8VqpKnExbAzhWbp8PLEM/UUc52czKQUYQZi7cJbgG8jcGD4HcsuMDSQ
	1IhGhvalduTB7SvcKP/yhb/5jHWniKtXxNJIWCTR05f3B97kZgjeNFzblA7AwK/IkDdidX2jZXJ
	b9hjnry8VLNu1PDGp5lf3ZMi+bE7IWrWEKBcrfJ/xbGHTGR2r+1PLdT2qyrkwYR3xT6+n46G7VG
	lLhyYiC9WHutCTxaN7lm06/P9UODCAxEFquQdR1XrwS57tfDfsuiT86Y/vcd4Mg5oPTMXvWloaS
	weJr10XOfC1vxyaLngYRmDYSyqlMZ1xq8HCk=
X-Received: by 2002:a05:6a20:7f9e:b0:41c:2370:1961 with SMTP id adf61e73a8af0-42cb797ea14mr5334097637.75.1797853731900;
        Mon, 21 Dec 2026 03:48:51 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:896f:a0a7:24c0:52b7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fbcfsm5604312a12.25.2026.12.21.03.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:48:51 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Jarkko Nikula <jarkko.nikula@bitmer.com>,
	Sen Wang <sen@ti.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: ti: omap-dmic: Don't put the clock returned by clk_get_parent()
Date: Mon, 21 Dec 2026 19:48:45 +0800
Message-ID: <rc-900-20261201-vc-412-4fdd91e4168d@gmail.com>
X-Mailer: git-send-email 2.50.1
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

omap_dmic_select_fclk() gets the fck mux with clk_get_parent(), which
takes no reference and returns the parent's own struct clk, and then
calls clk_put() on it. This drops a clk_core reference the driver never
took and frees the struct clk that the mux's clk_hw still points to.
It happens on the first DMIC capture after probe on omap-abe-twl6040
boards, which any user who can open the capture PCM can start. After
root unbinds and rebinds omap-dmic, the next re-parent passes the freed
clk to clk_set_parent() and puts it again: a use-after-free and a
double free.

Remove the clk_put(mux). The mux is only borrowed for clk_set_parent(),
and the !mux error path already does not put it.

Fixes: 573eda59c772 ("ASoC: dmic: Fix clock parenting")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_SND_SOC_OMAP_DMIC=m (object only, no new warnings).
Not runtime-tested.
Trigger: the first DMIC capture hw_params() after probe on an OMAP4 omap-abe-twl6040 board (any user who can open the capture PCM); the use-after-free needs a second re-parent after root unbinds and rebinds omap-dmic.
Found by our LLM-integrated static analysis tool under development.

 sound/soc/ti/omap-dmic.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/soc/ti/omap-dmic.c b/sound/soc/ti/omap-dmic.c
index dc54162f2d6b..12ac311ee970 100644
--- a/sound/soc/ti/omap-dmic.c
+++ b/sound/soc/ti/omap-dmic.c
@@ -345,7 +345,6 @@ static int omap_dmic_select_fclk(struct omap_dmic *dmic, int clk_id,
 		dmic->fclk_freq = freq;
 	}
 
-	clk_put(mux);
 	clk_put(parent_clk);
 
 	return ret;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
