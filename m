Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.250.43.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768739;
	b=UM/xPMERGp5BJNUTOdLMWqbPEZW4vaRPC5FmdroyNyfhfrKWz2+AR9xD34zfni4tWLjv
	 OwIZs4HvEu2th1YklLG6wtB45CecpBTDmwKtkKkBPcaCW3tLYpJghTMazdAtTudFrc7EF
	 c1YulGMuBp+5Y4fet4jRIFHJhgxv6m7JWHpaYBfqdCceEUayqdtW5pLRktw94n9LwZ9pI
	 bzeG7vhAvPdy1hsW+IaUsniDW3HTNLs//NAnpJPMc5c9Xy5emZlMXHErVlTkbu+PMSheV
	 rL6D+/52ROVMus4hcJcnKFAY5MJtZsemPhv9GxlaGMnVtXYhs0q5G25QnrsVAB92OAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768739;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=9J8YxF7yvCI4Vw4mE/I1SZMSKRPuT6HEYlyMsu9rSKU=;
	b=FkCtgLdz8aFohbaQYQZJWKq7GAzgY356zCrBR9M7sp9L9Ks5ia28ZCi/38+6JLo/T9EF
	 9TFIuNkokfNPij47HPRkcAtF1z8uqEty+oUJRlnbW289aXHqvS95GAu8OeJHJGOSuPLfv
	 XD0tWx9bjwbfdYSUGVHcrxhJSX2z1rtwgc2e1qBAlZIzM3mMAzt05byCwcD8d1oH83PrA
	 f5YFuDQ7x4sebo10bGU/Y6ZKSUMNsA/TcmpTBT/avEnmaqnIGdNBF8m/Ie+bshPwcLZLs
	 6To4fceIHg7oDL8Hfjn4Ejyl4oqbP5YaCpuiMwcfZ74b686Ac+O+w0jr/CPiBowTG5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=kSjrlKU9;
	arc=none smtp.remote-ip=63.250.43.98
Received: from out-2uec-a98.jellyfish.systems (out-2uec-a98.jellyfish.systems [63.250.43.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B9F606A31A
	for <linux-omap@vger.kernel.org>; Sun, 20 Dec 2026 12:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=kSjrlKU9
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jsgHZ2mcqz2x98;
	Sun, 20 Dec 2026 12:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1797768731;
	bh=9J8YxF7yvCI4Vw4mE/I1SZMSKRPuT6HEYlyMsu9rSKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kSjrlKU9lpoFhLiNXa8Qv+k7cwh00rF5BrS+9L1fIUSkLEc2qPw8VWkQybNlShh1I
	 UMXsL2eck3mAw+fl/nynP+mhwRXGQsUwa9OQA9ZhTzx/FZdGNkd0RpxtUm+TOgn9D3
	 q+CAHa25hxjs9k9v3SRVYmxjDiBFRnHl9C9I6lR5xl6/ZCnVI1MuAYAvy26fsxygja
	 CkcgqmWW03FNflI97yGCwifrRQar6vwqLED6L02u8e5MOg/+Iel3IgNPEkedogu+re
	 +AKoMJATS0WKs6EzFQ6iqxYqqUwJuK+RK4dVtCeu+bHvA9va3T4G2myjIfWIYfm5Ua
	 i0sdO9bakRoyw==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-omap@vger.kernel.org
Subject: Re: [PATCH 1/4] fbdev: omapfb: Copy compatible strings with measured lengths
Date: Sun, 20 Dec 2026 13:11:58 +0100
Message-ID: <20261220121158.10516-1-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
References: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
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

On 12/20/26 11:41, Helge Deller wrote:
> has this been runtime tested?

No. It has not been booted or run on OMAP hardware, and I don't have a
board. What I did: built the touched objects with W=1 on linux-next
and on your for-next, including omap2plus_defconfig with FB_OMAP2=y and
DRM_OMAP=n (clang 21.1.8), with empty diagnostics. A full kernel link
and any boot were not done.

I also compiled the old and new omapdss_omapify_node() in a host
program with stubbed OF and allocation calls. Both give the same
installed compatible property for "panel", "panel\0encoder" and
"panel\0", and both leave an already prefixed "omapdss,panel" alone.
The new code installs nothing for an empty property or a NULL value, or
when either allocation or of_update_property() fails, and frees both
allocations. That checks the logic, not behaviour on real hardware. I
can hold this patch until someone with OMAP hardware has tested it, or
drop it if you prefer. Patches 2 to 4 touch other files.

Ilyas
