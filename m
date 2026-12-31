Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686910;
	b=YueWHXkCHR0v6+zlLg2wENMUyZeaB6KLrM6sWUGfSwCRGTBEki/muvWLkLA7grh/r/ZW
	 3wkN/UgL7BvQDZ1OBpE2jsOBBMOdztnabB0L7B3TcSE/py2Uot1OcEGJ4shcz5ekfPSE9
	 S8x1QfIE+GXgdJItArGsav2Vbptu6U2Z88CcaXaDnJAPAsv0M6r/zime/fhSk767bLD5C
	 JLvDKzvPH2PXe1bO9ZxEuy0rJBrTi3+TEfDvrg/ZAv+50btXuGgkQnxJVd7ghvjxsQSxQ
	 1Bfpt8Dy7r6U7OMXkCdLA6C43bRLZL2XZDTtgoIUmGZjnoOCb0pc9pSLxA0HTyFx3NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q3n1e6GvIuQNp2kjCMjjNJQGV6XY6970RygH76ZvyOg=;
	b=k/4hcI8xyF9vKPBn0w4gbqqF89Ycn/YNXyfWTaa6yhzmEonjfwG4ju+UaIza9ZGX8JtK
	 7GzL1m2tzwWE71p9OHwVQlor5v8lHIKFXQ8LSg0UhzocM4rdT+Ots6hsoKq67CH1gu34f
	 5jb3SYFyYbiTIOScSk1COJsbqsJHSjkMed2zhORaLHyCFa5w7+TKCIoGiTTqbBX1g6fwz
	 3JpZlAvE8W3DlN5f97sDia/fUhtDHhMGlDT6gTlNGHjkKDuPECcoApUwAiIjk3RHGING+
	 mOohTSJ0/Ge/bMeRusbFJ9OMtp9ATaJ04dsBWgEfwOEW94bxPnrtgj5d1nzypV3gsQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIHTw5gf;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2095E606A687
	for <linux-omap@vger.kernel.org>; Thu, 31 Dec 2026 03:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2095E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIHTw5gf
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f23caebb97so5142503b3a.3
        for <linux-omap@vger.kernel.org>; Wed, 30 Dec 2026 19:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686909; x=1799291709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q3n1e6GvIuQNp2kjCMjjNJQGV6XY6970RygH76ZvyOg=;
        b=sIHTw5gfeBN4iL92xjFpaIzLAdF0JeumFSF3RZUH+5nZPLSmvRFjTv5d+9vKqM5Bz9
         DsmoC2p+KLUClh7uk24iSvGRMP+2Mj9Z+oyX4Y0tIlbrJqf3UeX0xmZ8imOarZuY3S0g
         Jo77D2hiqDQwSDtiMtOjfJ0nPBL1W7hFaW9lOPS82jiPd2bGy5vqEs8L256MnTYWf1Et
         cX74jDa9asfoZIe90V/+Mm6HMwGqpIRZVWlkjG2qJ/vs14hP0jqRaUV0AD4/xMdE4ZvN
         ca/KIkkXAkGbgXeFuQfXQ0m34Jem5NdFLPPTeluR+m6Wzwsm5ZO2Nv06V3JcdJbpftBn
         /tWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686909; x=1799291709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3n1e6GvIuQNp2kjCMjjNJQGV6XY6970RygH76ZvyOg=;
        b=naTbPwDlulQQbMMR4vkoouL3Zm0maBUOpLDDhtVe+5ryFj4H89Jlsc86HwPrYU5qIF
         PwzWz0ZVmpFEjF6U6UPZCo++FMAANa6ZcdxmVemqK2tg89lzt0HIdZKwM9ht0U8rzeF7
         CpQFdZ7f8j4MXSCX5GmJh1EzwNP7O5P9I5OTnEjtDbG+6xaGiaq94cZfiuW5LiE9A6/Y
         OgbkV0M9EqlXIQf6RmTV41nzMgxpvTVmCiAVKm5FAkThe84egeKGLnUZofEOjgqmvOsN
         C5aaVej8KCQhOoQtH9rDxyTMhTh+Wwzn0bIPpttHgpjgx6w+YunnIVsIV75X397OMp7C
         6MQw==
X-Forwarded-Encrypted: i=1; AL+hErGw7v/DkXFZb19gc2G66Kluox3BxPBbIYmct5HQ53RKts5kVi0yNlLV5StHeF+snD9T/Xwuvxa1MQnj@vger.kernel.org
X-Gm-Message-State: AB4q+uFL8mGJOU3p3kaB1yMJTVkd8A0ck2BXz+kU23x/GiDPqTHdQZqg
	d4GRj612RRC4BygLh6zBr5xxq/Z8Nh7zU1EwcMraFLnducSNsCeTuxjd
X-Gm-Gg: AZFdTZcZ+2eYsbPfRD2PR9MWNZh6gMAuAlETAK3rz7NtXjqPNbbKt1SQoQflXlR+ltu
	9lJSts5sfAqWGohKOJZMEaEzvU+OyYovCA+Cu8c9mq8b0EIFgVrvZnHnkRoxLxQDMXR3VJ63ca3
	vGo85fcnUUAZnN9+UD9IR50sSNZ+cKEKgoZ9bunYR702xiwRuMo5373PJMGL8gn6sQ/Cb/xuN/A
	BocbNKDz6RmKV4Bm1uE2zacVKk3mUJezfyu2z4W2WetC5xSXu6cj7iM/kN5ZPmwfACAZ3J6l5ei
	uPQTLE+42Ok154eI68bkfpYgRq99rD9NwnEPmHxhpM8YTfj/8Qm3w/bt7a7ZhA6xU0dTalNN5Fi
	4h8nMiJmQ2qcItZxUmqw5+buWkQ0hCQ4C6/OicMX2cIzZRZVsgaxsgkFtPERHj3o7imxDgYMBwo
	FITfRmEv/yonMjNHCQRm5B8G5/uGHsmT+CPb0eORf9OyN56SGaKxHgBAetn8P9pzz2/iRMxbWWQ
	jBg2ZmLQxwftyCEkCf8LsNVB6QQBLIdvVlwndAinmbDy2APaWAqsmKbQp6y5Atbw0D56EhgHe6Q
	GMGKcoj7teXJzwC0UJQrzpMP9fzgvwXuSoVKsi1ZWIiGoau/dfXHvumBqykDbo/PadT5Z+hGPSC
	wEKDbfKiTaouZWwAvmcBdO5AU85K/qqpwMGOCx9LW6XjdPLHMlnzUPCcr/pIDhMjNMXCKE7+M5Y
	4=
X-Received: by 2002:aa7:9063:0:b0:8e1:a567:6aae with SMTP id d2e1a72fcca58-8f274c0ebbfmr22947025b3a.8.1798686909466;
        Wed, 30 Dec 2026 19:15:09 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm25561267b3a.10.2026.12.30.19.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:15:09 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org,
	andreas@kemnade.info,
	khilman@baylibre.com
Cc: aaro.koskinen@iki.fi,
	andy@kernel.org,
	bavishimithil@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	rogerq@kernel.org,
	tony@atomide.com
Subject: [RFC PATCH 0/3] iio: adc: twl6030-gpadc: Provide voltage for the Galaxy Tab 2 ALS
Date: Thu, 31 Dec 2026 12:14:53 +0900
Message-ID: <20261231031457.56-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

The Galaxy Tab 2 7.0 and 10.1 connect GP2AP002 ALSOUT to TWL6032
input 4 through a 24 ohm shunt. The channel selected by the current
DT exposes only raw temperature codes. The shunt needs either a
processed value or a raw value with scale or offset information.
rescale_configure_channel() therefore returns -EINVAL.

I would appreciate feedback on how to represent the dual use of
input 4. This RFC appends logical selector 15 for calibrated voltage
while keeping selector 4 and in_temp4_raw intact. Both select the
same physical input. Is this preferable to describing the pin mode
in the firmware?

Patch 1 documents the selector, patch 2 adds it to the ADC driver
and patch 3 switches the two tablets. Please take the driver before
the DTS change. Old firmware retains the original raw-only route.
An old driver cannot resolve the new selector.

I have no tablet for hardware testing. I traced the firmware and
driver paths with Coevon. In a separate QEMU test on x86_64 and
i386 I used the actual ADC conversion, rescale and lux routines,
with simulated register reads, trim data and completion. The new
route converted code 2048 to 624 mV, 26 mA and 398 lux. The old
raw reading remained 2048. These are software test values.

Both board trees compiled. The binding passed dt-doc-validate and
the two DTBs passed the targeted dt-validate check. Codex assisted
with the changes, harness, test runs and patch descriptions.

Carson White (3):
  dt-bindings: iio: adc: ti,twl6030-gpadc: Describe input 4 voltage
  iio: adc: twl6030-gpadc: Expose TWL6032 input 4 voltage
  ARM: dts: ti: omap: espresso-common: Use voltage for ALSOUT

base-commit: a999f037d999464714494a93d3c784a0b8014c43
