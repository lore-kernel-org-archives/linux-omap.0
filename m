Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.217.193.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170903;
	b=G7AQpyDrse4AxL0z8BXimcZ2xxHiNZtpamEjAzQZ22dbUrYcKgoRRX13Z3ZPPjzCM1j7
	 iZv9/5xK6dRH6uu1Xh+sUq1klHgYuEw5W1JVukGdCV3b0EOlydC8aCGURNiCimwQYI6vz
	 TnRCs1MFpQNaOWN0P1zDU6F/3OB8bDuPPhxiYCRMd5vNi+QBKr8TxzuzraVosvnA6QuwI
	 3wDQysx4ODMfui2V3cQf+KWqP/GeTG8RHkAnik0nlinDulww+vEcAM1dpCV9d9vEQjTq/
	 zTfY5KU/5NV29Bw64SQzHCxhyHtseINk6K3noOt+a8EZA/Ra6G05qEya+I6SreS2qvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170903;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:
	 X-Hostingpalvelu-MailScanner-Information:
	 X-Hostingpalvelu-MailScanner-ID:X-Hostingpalvelu-MailScanner:
	 X-Hostingpalvelu-MailScanner-SpamCheck:
	 X-Hostingpalvelu-MailScanner-From:X-Spam-Status:X-Spam-Flag:
	 X-AntiAbuse;
	bh=LoyAaHKLmpLzb++8VEKjGyIVuxa/Ts/VekjtRaQ7TL8=;
	b=Sdu34MVOz1NqnjeI5r/wmWnsrLqaBmcx3/CVpo0qByKqeA3RMFab1cYtkwfnYi9vvutg
	 3aaOxrYlAZvjOv/CsDY4w74dWS9JD6MGyA36A7yB27z7EKkrg46ayUrYCoJFZAqb7VUSL
	 ZnkWQdaq7KIh1wqn7tiP9cq9w2+zSk9IDxnR5rkGjFTff6uTbQp26HTw2qS2Fzh1fLdii
	 ZLeF4cz4DOL03J7c/4L+jL6eefwpBnD8B4txeZZAJsOWrxcOS2LojlIZR1JXhsk/NWs+b
	 B9jhtutlhXPV8KTfw//iDUAJiU1huJbLOGvekYIJYEqH4U/vSO5Z+bMiLQ8T1ExpvfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bitmer.com;
	spf=pass smtp.mailfrom=bitmer.com;
	dkim=pass header.d=bitmer.com header.i=@bitmer.com header.a=rsa-sha256 header.s=default header.b=g5b9OYOJ;
	arc=none smtp.remote-ip=31.217.193.162
Received: from wp23.hostingpalvelu.fi (wp23.hostingpalvelu.fi [31.217.193.162])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03326606A32D
	for <linux-omap@vger.kernel.org>; Sun, 13 Dec 2026 14:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03326606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bitmer.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bitmer.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bitmer.com header.i=@bitmer.com header.a=rsa-sha256 header.s=default header.b=g5b9OYOJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bitmer.com;
	s=default; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=LoyAaHKLmpLzb++8VEKjGyIVuxa/Ts/VekjtRaQ7TL8=; b=g5b9OYOJUWkDG+Qj8umQPIpqvm
	iex9jI2XtC6l2kF0MxMP59NJMgUtj3t8zoLrW2w0NdNG8UOWfXbNaa9dZ8XzMujQeErVhB6EC5vBn
	faaUzysjl1dqUkF9ZN94vo8yGNwqF64Z600824nPkh6J/NJYSkqfDsYiLLiV876+Jab8enNw1eTzq
	kp1VC6LzTyzT2/GsfmizMYN+H3i3F5HiwAkWxdsOAbZlOC6/g7I/KfZJR0flm1ZvYQNcyKyhhA5pg
	Uy0xwSzQlrP9gMp+JmO/sKNYYIvJBtNHsa08LV1k2agqlXXUxuru3BrpVocQ2x4VZTVmP4cG+Gb6L
	zBIFbcow==;
Received: from 85-156-96-66.elisa-laajakaista.fi ([85.156.96.66]:52758 helo=[192.168.0.12])
	by wp23.hostingpalvelu.fi with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.97.1)
	(envelope-from <jarkko.nikula@bitmer.com>)
	id 1xckFB-000000096oV-2y1p;
	Sun, 13 Dec 2026 15:08:05 +0100
Message-ID: <f7600a3b-405f-4eb7-b04b-065e405b3799@bitmer.com>
Date: Sun, 13 Dec 2026 16:08:01 +0200
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ASoC: ti: omap-mcbsp-st: init st_data before exposing
 st_taps
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, broonie@kernel.org,
 lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
 linux-sound@vger.kernel.org, linux-omap@vger.kernel.org
Cc: sen@ti.com, tony@atomide.com, stable@vger.kernel.org
References: <20261212043949.2933745-1-yuanfuxie@stu.pku.edu.cn>
Content-Language: en-US
From: Jarkko Nikula <jarkko.nikula@bitmer.com>
In-Reply-To: <20261212043949.2933745-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Hostingpalvelu-MailScanner-Information: Please contact the ISP for more information
X-Hostingpalvelu-MailScanner-ID: 1xckFB-000000096oV-2y1p
X-Hostingpalvelu-MailScanner: Found to be clean
X-Hostingpalvelu-MailScanner-SpamCheck: not spam, SpamAssassin (score=0.511,
	required 5, ALL_TRUSTED -1.00, KAM_DMARC_QUARANTINE 1.50,
	KAM_DMARC_STATUS 0.01, TVD_RCVD_IP 0.00)
X-Hostingpalvelu-MailScanner-From: jarkko.nikula@bitmer.com
X-Spam-Flag: NO
X-AntiAbuse: Primary Hostname - wp23.hostingpalvelu.fi ; Original Domain - vger.kernel.org ; Sender Address Domain - bitmer.com

Hi

On 12/12/2026 6:39 am, Yuanfu Xie wrote:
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
> diff --git a/sound/soc/ti/omap-mcbsp-st.c b/sound/soc/ti/omap-mcbsp-st.c
> index 7c0c23296ec4..fa44bfd76636 100644
> --- a/sound/soc/ti/omap-mcbsp-st.c
> +++ b/sound/soc/ti/omap-mcbsp-st.c
> @@ -348,11 +348,13 @@ int omap_mcbsp_st_init(struct platform_device *pdev)
>  	if (!st_data->io_base_st)
>  		return -ENOMEM;
>  
> +	mcbsp->st_data = st_data;
> +
>  	ret = devm_device_add_group(mcbsp->dev, &sidetone_attr_group);
> -	if (ret)
> +	if (ret) {
> +		mcbsp->st_data = NULL;
>  		return ret;
> -
> -	mcbsp->st_data = st_data;
> +	}
>  
>  	return 0;
>  }
Acked-by: Jarkko Nikula <jarkko.nikula@bitmer.com>

