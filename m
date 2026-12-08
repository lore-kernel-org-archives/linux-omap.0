Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750621;
	b=0wuhzbkaW/thZQtyvaXjGP26PG0YzE8CX7FLRvsx2zJhNyK9drue2SiTbg7kxoMtYT1H
	 Bf66QU7jnHevXrHA6samqsfg4qQ9LErYEGfo3AjHpXK6BXXKGpbO/YBGCZrRrOgu3IXB9
	 StFk+JXNVHB+E6NbuyDGmAJoOLgQH6iJc5ZzPWfb5M0MvzoRFgotuwvpN5tkQKJ8HunhX
	 ClLwUXPTYzUXylWXjTzVEvwqyclBzRboMBoRsBtPY1ihJeE/WPyJ00/WSNlUT7n+JrDZf
	 AsO2jcIksoqeRQ50X/fnQwF/dhmXup8wewzHSDp7twQWbQf3Zvim0T2u126chAKtGow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750621;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EGU74yVf2vu1S1oiy8QT8Jcnt9Bw3t6J5k5Ei9B+JSk=;
	b=J4jCIl2HFogIR6LSuyv29wRV2cfKWf4+LirhkfpqpjeCzkEWngfqFmDVFASYdvKnb0+I
	 UYuXLBTBkSm0D9GJBLGhhlSYM7t+TtTpYBduLt3u+GPUry8Zv9HZZ8+epHdEFmuTHG5R0
	 HOaZeIkRWOf1N5L/Asq3PbZ9ER8Gcm1U22JSL2gVutgPZ+2Q8gRcqtaaq2VsSdaEh1c7L
	 m6ojS+MaRrgokOnluQvtsBoL0ZBooBJsY47lBqaAVG4k5RdvuWvPsSqbUjOUoQXQajpD+
	 7OqNSRbUNqY6oQWGLEAGpDBkIwKLRBdTHb4m9bQssmxAJwN7iQRbFwf06KWr3HkOptg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvMaWMec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46777606A31D;
	Tue,  8 Dec 2026 17:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvMaWMec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F12371F00936;
	Tue,  8 Dec 2026 17:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750620;
	bh=EGU74yVf2vu1S1oiy8QT8Jcnt9Bw3t6J5k5Ei9B+JSk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=gvMaWMecycEa2fG57DRPkh+5kRHA+8su02ROclkKMqaG3bpTfZ8rNuQtxm5alfTpi
	 BcwKPVn/WlZWK7SX0Z2MFyuhWxn8B3zzwdQQ3vzbePlYuF0WiHfoZVpfS/95yBQEa9
	 jn0oqfVwDaRAUNgx2TvzQGe00CT/wWlqDJlAah7Xb/oRJbb0ib9lxtVis9xfZV/mR4
	 OxTrVeeX9e9GOshYxW0Rzee8lELHD5gyu01e8xSAfgGjDKTLlW2iu9RrHetyl3kD+m
	 32my87SzJ+nahlmdswIgO47LHEbTuoZr0rh56pqy+mpcMmlCENsEmIiMxh66N2E3oe
	 N3b8VsZaqx5uw==
From: Brian Masney <masneyb@kernel.org>
To: Tero Kristo <kristo@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Mingjie Shen <shen497@purdue.edu>
Cc: linux-omap@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261208-clk-ti-composite-pofn-v1-1-5d9584d0746c@purdue.edu>
References: <20261208-clk-ti-composite-pofn-v1-1-5d9584d0746c@purdue.edu>
Subject: Re: [PATCH] clk: ti: composite: Use %pOFn for the component node
 name
Message-Id: <179675061407.189647.10349157253156180843.b4-ty@b4>
Date: Tue, 08 Dec 2026 12:23:34 -0500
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
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=317; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=qHX+HoXe5Qd6bB0vp8HIU/gZxDRz2Z64KIMtQngWj24=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIlbMUda3e/EfGzMLhqaiQbXCMUvvyBkvHE1C2v7/fe1
 IxqilzXUcrCIMbFICumyLIk16ggInWV7b07miwwc1iZQIYwcHEKwEROmTP8j3l80jWMO9bNcYbQ
 rZuK86U8rrzdkScc92d22ou4wyGT6xkZllSqPzx/57Hoeddb1+4kOfF8OHCvfMKVMu2OOQyuiv0
 5vAA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Tue, 08 Dec 2026 00:49:19 -0500, Mingjie Shen wrote:
> clk: ti: composite: Use %pOFn for the component node name

Applied, thanks!

[1/1] clk: ti: composite: Use %pOFn for the component node name
      https://git.kernel.org/clk/linux/c/25716b8a2178

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

