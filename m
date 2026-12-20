Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769486;
	b=wj9fWElDykY2XFyTXwY1Z+c5tOwPuPWULE+zzGkVZLQOWn8HpGVH9qKyL2nfGhzCP1Or
	 fGNDgKWTrQFKK+FyXU/ByD75pcwTyjUxJHQ6J6JyzzNr5x1f0an7s75eiuBkifKmlGQct
	 ucoz8yiuFVT10Ne84uZOZWTYE49vt19z+EYJOuh+0UHheWot4liKx8oj+jdL6axXgZURx
	 1rsQYFSdmSMkKgfOjcFfy/v7HOj7WUArlWDvyCztgFK/M52BA0Q3RV/VkzFuf+azZ2jW0
	 GWlqmCZx/Jj72IrmyKc2Ev4nnduhzPhrO4Iw/l9YNmtZAw8jHhhjjKmEnkUmGzIsBWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769486;
	h=DMARC-Filter:Received:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:X-Envelope-From;
	bh=EL7uWAAcAOTh7XUb7AiN3Y4xGRMYixBborsqjJaNqDo=;
	b=UTaHkyA8VAWF5XmydoYPUBGN0O/El+EyQT8MbGpUk7e1kFFkK4ajmVKUUYJhNRArLoSQ
	 nSMzVYLnYIFTreDkxKqMBNyrRQ3Pf6x4YwYEPgagYHWMhsVQVTjInOpDrO4EdJz2nTVpy
	 LzEHHxZ/uPKYZcAXKdUFsEmpuDtB8WsKl/RiHWpkjUy/IZsKLrxgRUbL2dyGolm2w28mO
	 umX1Cru6XD/S7i53/SDh3r1gL10+SWcQp59h9eq+ewFfxsScfwhHy46gfOJZPbGntKcUg
	 ZaUyPWUfVHViAv6GnAZDZ5vsPr9629txUFd714aQ8QPC9AkQuRw5xHnXUMoISaVrUeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=Nsd5EzJQ;
	arc=none smtp.remote-ip=198.54.127.78
Received: from out-zbxj-a78.jellyfish.systems (out-zbxj-a78.jellyfish.systems [198.54.127.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74EE606A31A
	for <linux-omap@vger.kernel.org>; Sun, 20 Dec 2026 12:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D74EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=Nsd5EzJQ
Received: from DESKTOP-OMEN.lan (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jsgYk00Klz8sWN;
	Sun, 20 Dec 2026 12:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1797769466;
	bh=EL7uWAAcAOTh7XUb7AiN3Y4xGRMYixBborsqjJaNqDo=;
	h=To:Cc:Subject:Date:In-Reply-To:References:From:From;
	b=Nsd5EzJQ/iRGRykJcECSikt9DBdO3Vdr9+lw0xUuFB1z7KbXgD4m/60Ui4wBg6hPk
	 w4/Rn3pHDkh0C5cAFD617lwC0DpLKiNP44WSxK31aj7l0q6s1K/nYzJsB1WryJAzQk
	 hBE35ylITUYSt67g36B2SwrvZ7WBZvgX7GLml3u/vXgOzoJzYkt/rE0OfxE9QgtDVK
	 oU+3qx8zpawDbJrHMgqKJExlZlCy9KMrU3j102eohekDMhC/ThuLXQBpI82ZMi9lzs
	 JmQhmS5ZP81m0DOkCM8gNDX6FHW8OSHhyXRioSMYSmaZtYygJ+hebeq0wvJ2lrTXOM
	 uykP3AmgfMbpQ==
To: deller@gmx.de
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-omap@vger.kernel.org
Subject:
 Re: [PATCH 1/4] fbdev: omapfb: Copy compatible strings with measured lengths
Date: Sun, 20 Dec 2026 13:24:24 +0100
Message-ID: <20261220132424.11018-1-github@ilyasm.dev>
In-Reply-To: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
References: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ilyas Mallah <github@ilyasm.dev>
X-Envelope-From: github@ilyasm.dev

On 12/20/26 11:41, Helge Deller wrote:
> has this been runtime tested?

It has now, on a booted kernel, though not on OMAP hardware.

QEMU 10.2 has no OMAP2+ machine, so I booted an ARM kernel with
the OMAP DSS boot init built in. The config is multi_v7_defconfig
with ARCH_OMAP3, DRM_OMAP off and FB_OMAP2=m, so only
omapdss-boot-init.c is built in and no DSS driver probes. It ran
under qemu-system-arm -M virt -cpu cortex-a15 (gcc 15.2). The
device tree is the virt one plus a "ti,omap3-dss" node whose
endpoints lead to an encoder and panels with these compatibles:
"panel-dpi", three strings, five strings including an empty one,
an empty string, an already prefixed "omapdss,..." first string,
and a disabled panel. A static init reads every compatible
property from /sys/firmware/devicetree/base and powers off.

I booted the same config and device tree twice, on 7c63fbf3688a
(your for-next base) and on fb23576894 (patch 1/4 on top). With
initcall_debug, omapdss_boot_init() runs and returns 0 in both.
The dumped compatible properties are byte for byte identical:
the encoder and the panels get "omapdss," in front of every
string, the already prefixed one and the disabled panel stay as
they were, and the DSS node and its own children are untouched.
dmesg differs only in timestamps and the function size.

So the patch keeps the old behaviour for every property shape the
init code walks here. The hardware paths are untouched by it. The
script, device tree and logs are available if you want them.

Ilyas
