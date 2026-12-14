Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239275;
	b=M5UxrUquSM33H6TYrKAyv/VDLq0jEGxcAUejyA2b0k2ikSwFS4KdfjsF1tDUKoRrqa8X
	 KEWpNqpnPXcbbl3qBg31zEYC9emrLc46+YlPNtHRe4GFhNL9LZ9cUf1HJYq8AICs3vP64
	 bpB8tE/9twQn4jWZZCzMG5FA6dvedTgZ+bn+f/xIV007e7PmkECrm/ZUJMaslgOsBcAGs
	 I4EmRMdjXuBApaRMFd69P713uZaP6r7gVobvxI1x5GbAgkTLVfJWAAaUIx22VGhNOqKoG
	 hhaQwxb9FYsyQVgsyFN3Fizbwl2KGR8u5F2IH7LYIc4lctktFn8MncptZyP2r/eY2EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KwwsTT+DBlgQCv8+D+tJZa4U7c2/8KQyqt4sN9pSrac=;
	b=rjP4O5075fOYHannnGrWWTUv3vx+/0uZ1WNhT7SAEPOX4OLKOewUQnwpdPdaGd3ZY6Ot
	 1EoJfg6DvF4ECOPV15kkbkkO1TShbGbaXZ5RskXM/6JIkbQkp+OA7tJm5B4z7mthNlzHQ
	 xueR8l4ZxWROafzyO5+RP0XM9Bo3Gi7mqzGazchWQCy4oMvJw/9jy5hJ7Sc4Tuhl0x1j7
	 hcHeNOa10W2fAa0eFhOOj8yfzNh/xFTo6YMBQXaLwt/obx8uP6vdhKfXxLjaY38lCkJNY
	 6VE0aAVi7LJcbPV13+116Vgsfc98DIXVUbg0Mp/zRO6OjJOhLqwIhQxo/dfGNq/JTfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MaQ44bC3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288C9606DF30;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MaQ44bC3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4601F01806;
	Mon, 14 Dec 2026 09:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239275;
	bh=KwwsTT+DBlgQCv8+D+tJZa4U7c2/8KQyqt4sN9pSrac=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MaQ44bC33zQQH/1SQK/ymDM7EET6zW6Hv/esVmQP/Fqo6EDPYdCjodi1lWDL9mgdj
	 g10FewxaylBaOaQuTRJCiFYNNaPbDjGvCmWg8M/98Q2RR+Wea7InbemeTE3DQOOq3Y
	 ri+MedeoxZUztGOSNmzBnTK2NsDbSwXEBGMDpevqI+HNNO7rQcDN5F/9Q6kUkoz2Lz
	 6xloPLhBMbQTFDOJaKvlLR2aFgrIynpjUXEEYvUhmWbMNxFZJhwVJWpzog11BX5TnM
	 VExP6sLpfyATY3td6GLFO2yPjd/WWQgcOTKUWYHjQXC5IuOSqLY74RCS3u913rMp0V
	 +YHZOyb6MhNCA==
Date: Mon, 14 Dec 2026 10:07:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: tony@atomide.com, linux-sound@vger.kernel.org, lgirdwood@gmail.com, 
	tiwai@suse.com, jarkko.nikula@bitmer.com, perex@perex.cz, 
	linux-omap@vger.kernel.org, stable@vger.kernel.org, broonie@kernel.org, sen@ti.com
Subject: Re: [PATCH] ASoC: ti: omap-mcbsp-st: init st_data before exposing
 st_taps
Message-ID: <20261214-reasonable-herring-of-politeness-c9dab0@quoll>
References: <20261212043949.2933745-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212043949.2933745-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 12:39:48 +0800, Yuanfu Xie wrote:
> omap_mcbsp_st_init() publishes the sidetone attribute group (st_taps)
> via devm_device_add_group() before assigning mcbsp->st_data.  sysfs
> attribute callbacks are reachable as soon as the group is created and
> do not take any lock held by the probing thread, so during that window
> st_taps_show() and st_taps_store() dereference mcbsp->st_data, which is
> still NULL.  Writing st_taps then memsets address 0x12 and stores 0 to
> st_data->nr_taps at 0x114, causing a kernel oops (NULL pointer
> dereference, Oops: 0002) in st_taps_store; reading it faults the same
> way in st_taps_show().
> 
> BUG: KASAN: null-ptr-deref in st_taps_store+0xbf/0x1c0 [snd_soc_omap_mcbsp]
> Write of size 256 at addr 0000000000000012 by task sh/80
> 
> Call Trace:
>  <TASK>
>  __asan_memset+0x24/0x50
>  st_taps_store+0xbf/0x1c0 [snd_soc_omap_mcbsp]
>  kernfs_fop_write_iter+0x1d7/0x280
>  vfs_write+0x602/0x7d0
>  ksys_write+0xc9/0x160
>  </TASK>
> 
> BUG: kernel NULL pointer dereference, address: 0000000000000114
> Oops: 0002 [#1] SMP KASAN NOPTI
> RIP: 0010:st_taps_store+0xd3/0x1c0 [snd_soc_omap_mcbsp]
> 
> Assign mcbsp->st_data before the attributes are published, and clear it
> again if devm_device_add_group() fails, so the pointer is only non-NULL
> while the attributes exist, matching the previous error semantics.
> 
> Fixes: d912fa925584 ("McBSP: OMAP3: Add sidetone feature")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  sound/soc/ti/omap-mcbsp-st.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> Tested on Linux 7.3 with KASAN and LOCKDEP enabled, the driver built
> out-of-tree for a 2-CPU x86_64 guest.  With the unmodified driver, a
> write loop racing the McBSP probe hit the window - only a few
> instructions wide in the in-tree code; the unwidened window was not
> exercised - widened by a kretprobe that busy-waits 1 s after
> devm_device_add_group() returns, on a platform-device stub registering
> the "omap-mcbsp" driver - and faulted in 3/3 runs.  In a negative
> control, the driver was rebuilt with only this change applied (the
> kernel, the stub and the kretprobe module unchanged) and the same loop
> ran 1241 times inside the same widened window with no fault (1/1
> run).  The addresses and offsets above are from this x86_64 build.
> No new build warnings with W=1 and with the default options.  The
> patch was also applied to torvalds/master b83b037f934ea2bc and is
> clean under checkpatch --strict; it was not runtime-tested there.
> 
> A reproducer (the platform-device stub and the window-widening
> kretprobe module) is available privately on request.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




