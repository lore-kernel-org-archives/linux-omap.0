Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892897;
	b=DghpT3MsLzdQY2LZEaY0E/5m8IzeH8bF3g6ZOdZF2DajMl2hl2hTyjUqMpfmDCjtGg7R
	 Xr9ROdRV/Nt/4cJr8UoTtm7SdG1lTcQZkMUbr3JzAj16O65BrrILTu9TQpmWJ1uEsI10N
	 hgMvE/yJYQM08Bkz2VjL8idMWAaj0JZ8fe95Rzj3LvZrr6P33NsHvlYKXvqXt+BRJC/8x
	 avN81ncWEbsd/BhCt5l2KYLyhlLCoo9KJ4yB2rypZL0Eg214S1DPsJsxQ5M2KwxAp+Yag
	 RqHoLByPORGyXk7Q5CuYF1aC6Qe+raMOx8zQH1lB3rLdYUy4D+wb8KX99SdtYqYXPlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892897;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0u/vInDYOavidCUWU587gnE+kLgiSM9N3kqPxUCOoAA=;
	b=vPGPLTfl8kPM50ulOEL9oBpGkZsJpLGdiaIxiK5da6B4/rIEa/baVVY9ft2JopvucQnZ
	 mijbQGdXQaaocrn/vC08BrCu6sz70qrCwWKSumVABgjjUgr7gVRqHKhGhpimL1diNUuDP
	 gC+sQLiYlT+/nQSPdOboOBrLiC17JwQKRsgoQC7Ons1F+Ut2nDH9WMJO2/k3TxE1lYiEi
	 njT63opQy7fJkD6pn0pd8nIgzb9tMiYaSkRwGUyOq1pr22kBK8+OYk2exrBziVKbM9QAu
	 BAwcw25iumoFZfBJjKOGOBWu2PvWYZnvKfWpz/L9ykAU4xXNtvZlb1BkdDbsu3f+G3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFbJpyv0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AD1606A31A;
	Mon, 21 Dec 2026 22:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFbJpyv0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892897;
	b=Z4J4funRd5q6zRITOcuf+8iV0QwPXJOglBiEhNj7L77YcDFvoRQq1LeL9M5spn1DVwEb
	 +YZ9tSmoCvgOvURsN4RzdJ8k4AqQ2ZJdx15tROTQo6C33b7Sn1seBL3xInrqMdFyxYkPS
	 pbRzfo/WHgEMMlNt4OxIJQYX3JslIsVAUfbYH+Ug7uBlxObGrBcrqsdP9rvW88QPOGyS8
	 YxPNyFnfZrYlL+90pNP0hxe++pvLspgI5RARlYWH3osPlAIVCq2P/yaCikwgj+pwYnpcT
	 yEs9t5pL6593dehqsJK0zqly9XgNBz0rXgl67gvzBJ0IJFJePdSY0ESERpliSnCJ2yQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892897;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0u/vInDYOavidCUWU587gnE+kLgiSM9N3kqPxUCOoAA=;
	b=K/iZCkwTjIqtwUbMnqcs1QPsDU4OJUj+6e7oS9jFa+9wzacoLdMyY4Bg/1GvF3cIgUG+
	 2pKMp/81zJv7tfPP8CA44O/TRvOfzm/55Dlj6opfezJQ+6cH53n0BSHGlELebN9W/+Vu/
	 7RPQxfkRfRc4mdD8zORE4MP8nlpj3G6rgFk0lSvL17x+l854ctouYStMfwwnh7+jrSS7w
	 iqT/8p9cdPKpK27TcmWbrWDVqJJtPedpcjyj9jIxmPcEbA6VsbiAz4TKBDBFfRq2++Jt0
	 xb57CpL5MZyC7kq5tMdXZUkCS/rx5GZy04o4fDNOZs11Mio3d1YB6pgy1PH70t/6RdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 996EB1F000D9;
	Mon, 21 Dec 2026 22:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892897;
	bh=0u/vInDYOavidCUWU587gnE+kLgiSM9N3kqPxUCOoAA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=AFbJpyv0+hare+JRaKHc7RTj9PoFNgGhBjIgKSQ1ZpR90pg+JI9S/1dzOrWAA1VZ2
	 02WEivSFyv9698SFQr7pF3ECgUzQgtR/xudLjFIqMFOIj2rB6LnJxoIYyArOdb/cN4
	 ge/NVbE1Fwq0YnGwokpziMN6GOJSeQfjjCEFzF+Ka2x8baMXjFg8p/qm3wDbk3ZnRq
	 SSq8xbBLTGEKi3KU4gDXQazj8mHBXi/ezoAgGCWWkmzKkUC4d7RghzegTGRworT4X8
	 3SP98I1BPtWg+ymKSSDW9xxjPXXsUBvah+e1DDPQlMaptuQgEPhQoG2K3dqrMwt8C0
	 pN8Hb53fc/MkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2A7A2564B7;
	Mon, 21 Dec 2026 22:41:36 +0000 (UTC)
From: Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org>
Subject: [PATCH 0/2] ARM: dts: ti: omap: overo: WiFi nReset polarity and
 CPU supply
Date: Mon, 21 Dec 2026 15:41:32 -0700
Message-Id: <20261221-overo-fixes-v1-0-7de627965441@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMyw5AQAyF4VeRrk2idUl4FbFwKWphZMpEIt7dY
 Pnl5D8XKDthhSq6wLEXFbsGYBxBP7frxEaGYKCECiRCYz07a0Y5WU2KQ5ZjkY6EJYRic/wNIai
 b33p0C/f7ewH3/QDobxTVbwAAAA==
X-Change-ID: 20261221-overo-fixes-31d45163f219
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-omap@vger.kernel.org, devicetree@vger.kernel.org, 
 stable@vger.kernel.org, Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892895; l=1256;
 i=andrey.vyetchnost@gmail.com; s=20261221; h=from:subject:message-id;
 bh=ww/wBABD2uQ05t54ozaj/Lgwseio/6pq2ePh2sPvV2Y=;
 b=rTLFpp0qlTKk/mMLBE/BJIEkwNZDEehMMSNViEOQ3Q9m3fR1emfxjqRZT69uYINGTiuNQyTQ1
 EESKVxb8vzQDuuS8PBjD1X3epyufwcmY00U6gREoUFAtULCK5Uo5Gxt
X-Developer-Key: i=andrey.vyetchnost@gmail.com; a=ed25519;
 pk=BY/vTaNMJOYvKhLwato2Ci6YRKgX5gQp+diwUL2/zlM=
X-Endpoint-Received: by B4 Relay for andrey.vyetchnost@gmail.com/20261221
 with auth_id=1954
X-Original-From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Reply-To: andrey.vyetchnost@gmail.com

Two device tree fixes for the Gumstix Overo, found while bringing up an
Overo FE (OMAP3530 ES3.1) on a Tobi with Linux 6.18.

Patch 1 makes the on-board W3CBW003C WiFi work: its nReset regulator
lacks enable-active-high, so enabling it as the vqmmc-supply of mmc2
holds the module in reset and the card never initialises. A 2015 patch
read the same regulator the other way round and changed the GPIO flag
to active low [1]; that was not merged, and it would keep "enabled"
meaning "held in reset".

Patch 2 adds cpu0-supply, so cpufreq raises VDD1 for 550 and 600 MHz
instead of running them at the 1.2 V the TWL4030 starts with.

Both were tested on Linux 6.18.67; they apply unchanged to mainline.

[1] https://lists.infradead.org/pipermail/linux-arm-kernel/2015-October/376698.html

---
Andrey Vyetchnost (2):
      ARM: dts: ti: omap: overo: fix polarity of the WiFi nReset regulator
      ARM: dts: ti: omap: overo: add the CPU supply for voltage scaling

 arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)
---
base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
change-id: 20261221-overo-fixes-31d45163f219

Best regards,
--  
Andrey Vyetchnost <andrey.vyetchnost@gmail.com>


