Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338841;
	b=00yuWUAt3cIBCIoP7ZtLlv5EEzUgrvRuncz3AdaF/9T80umE7ivU1jNfw1MvIPfTg84z
	 IRXJgabU7YRhigyyJiDJtmfIepb1Fygiz+n69awruaPhczfd71QN1glJR94SDj/nS3qLF
	 zZoMdmge25fhlLFt17dA65iu0ffYitSjhrpRffYQ5Z1DPoNJ4jJOXZ7bbSwjsbay/Qc7F
	 L29Dxpl1nOjgjosLvXonSv3+cyItLlcCD7AdqKAzt1etu/OALO2A6nDJBgssHDeKwJ6z+
	 dCEiVMEQmgH8XcGOt+uE1ZGymBs4jhvkTCux46ZjM3ZeOjBgm3z7jzB29WID3nKrm2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338841;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ies8yjJJwoAuGncuTZzipKZBQvFIhCYJJROT4o0J53U=;
	b=S4r9mFfz7EEi4PGQ8/Vx1IBlAmDHLwMAFnkoU2ryM33eNLt5v0irbQzszOHR3aTEk1NI
	 EDmomt92NKh9oXnvFJmnCQilnStmzZ4L/eapxuBo77jhH8UifIDEXdJRc1lyq97OAvDFz
	 rs4vVUaGKFKBU1mrokwSfE28tbvaezkWOz6XMza9GMfLdTWM6ZqCK9keVQEAjxJTqxw2n
	 fViMXb7q2tzqjPCE++/YES8fn9iFPU3wxPdogdpPYhuCmkzVZcCITReX4yShdwMUxkLw6
	 B6cZcqQoteZhttcIu8cdaUvz+RdIYa/p7hiqJKrBF5YanhX0+U/i88OILDglNmPqEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLFC6ccT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CED606A31D;
	Tue, 15 Dec 2026 12:47:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLFC6ccT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B9FB1F01569;
	Tue, 15 Dec 2026 12:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338841;
	bh=ies8yjJJwoAuGncuTZzipKZBQvFIhCYJJROT4o0J53U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WLFC6ccTOE30RpBVP1lHTbCOAeaMkXHiWTCSusQ6Z812oojJAg2sgZR95ql4ZZowQ
	 t2IStgf2I8liKWKp6PeXr/IbegyjO6FAd12DRwXck/bpDtR+ZAYqaWUdEj0zNrTOzL
	 /ZOxIrv0cy6KI/P3pRXD7QM+l6+efQhD0oQRKbymsNjyMMDbostJu6AJ8LZMXxG/tW
	 TmlEVYEXEy+VoREslAzdO5/6GyaaYKhNRTkmI5Ei2GX6INw1tgUE+PcXl/5Kh4vkFv
	 sbeyAjFErf2+dhU13fRkFoULDABcr5WMtRxTh1LSvRFRMGQIddOoMBfSPBkawhItLT
	 nVEGruzBW/tUA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org, aaro.koskinen@iki.fi, andreas@kemnade.info, 
 khilman@baylibre.com, rogerq@kernel.org, tony@atomide.com, j-keerthy@ti.com, 
 Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, linux-omap@vger.kernel.org, 
 liguangshuo@mail.sdu.edu.cn
In-Reply-To: <20261203061919.586692-1-202300460064@mail.sdu.edu.cn>
References: <20261203061919.586692-1-202300460064@mail.sdu.edu.cn>
Subject: Re: [PATCH v2 0/2] mfd: Remove LP873x and TPS65218 child devices
 on teardown
Message-Id: <179733883711.61910.7610002721577338309.b4-ty@b4>
Date: Tue, 15 Dec 2026 12:47:17 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Thu, 03 Dec 2026 14:19:17 +0800, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> Pair child device registration with removal in the LP873x and TPS65218
> drivers.

Applied, thanks!

[1/2] mfd: lp873x: Remove the child devices on unbind
      https://git.kernel.org/lee/mfd/c/6fa0fb19cee8
[2/2] mfd: tps65218: Fix potential use-after-free by child devices
      https://git.kernel.org/lee/mfd/c/b00b61cf34b7

--
Lee Jones [李琼斯]

