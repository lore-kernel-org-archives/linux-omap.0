Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320362;
	b=d6Q75r2DYvIZKGCl0qE0Oozy0unt9ZjmaC0XHPPpqKqldSxkgz+kWeQXt6bNG9UzcsaV
	 IvDIzvLAmdzE9vlRUuyAsrxwx/9D+t7MSGy6Y5qwglifH9LfU9OHfuCk7rvwhOAi8oSwr
	 yAaPeE5NsNuk7hmvHStNG+no5qPDuMQqtgrH0cXGMyXtDbwKN7Kz92Fn8G2HKBF3arbCX
	 QP/xXBvUXzRJ9OrbDpHAkPkhcYInp9VtZWfJhsQtm/Fw6WXOZlE0Z0wB8VAvgdwcQdh5L
	 DBN3LARJKN9+4o6LMBiDLvnAasXxiIPdF99FW5AHRHb1vKN4/JbXUUfqp9dmxfepHGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TGM7y2jaSZtwube5QZ2lrvUbkoQteBLda3yScoPGKgs=;
	b=32489Ys0WuqfGg82977jXiRcyXj8UwseUAaEUA7atdhcaSpePRUKHZzJ+G1Uww7Yp+lG
	 EyjbCZhZ/1MXb3ULn9zSC7Y7eXHLF1Wx9d5s07GcDBPQBqQ43ciqOgAnA++b+QNIy362P
	 63kv2rIShc/0JKbplr0BPMWYwWGNGImL4fXnncVSLB6ZRiJhTGfrYCM4xxy6p74nRwzRt
	 8liE1TUg3jXDzqTvs8wA2RbYyTC8JUdtH3LlwEhn4/iTPYCnV13Y32xYLb3zQ3xB0Cmx6
	 TPjI3UTDmtoEdYi6FkAUFIEbAPzH3guxxKsK/Mq92q3vdj0zqX8T3AuIdXYXW0rF5Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3UEfH9J;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCB2606A32C
	for <linux-omap@vger.kernel.org>; Thu,  3 Dec 2026 17:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCCB2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3UEfH9J
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so79000a91.1
        for <linux-omap@vger.kernel.org>; Thu, 03 Dec 2026 09:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320361; x=1796925161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGM7y2jaSZtwube5QZ2lrvUbkoQteBLda3yScoPGKgs=;
        b=j3UEfH9JIf0r8OW7XsNYPt7GYcXKZMefuWxUXYt9qwkssooX5ZiGPIzYrCt1jQNAln
         ufjTHr4dYICeiqDH9MW8ynzUr4Cd5Egh2h0xOGMrXsl0BWTrCQZcJ/r36XYdXG1F+3EV
         y4FymPxpabE4ohzgAj+S7vGUrZKmfCRB6MN5EeFAr2MJAhklAFZpHkBbJOMs2cPiPptH
         ps8Hex44Brdg9nSzNWCcxX9aBi7Lh2ZvlsEbD0laRD1hxVJEp8qgjutwdZY8Qr2vuQaS
         tKtlEM+gzXtvlEkmSxpTq7+NuTPrqbPIDIHcVPto+w78BGDpp5AwhLjbyiNRhvyim/Vm
         9C4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320361; x=1796925161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TGM7y2jaSZtwube5QZ2lrvUbkoQteBLda3yScoPGKgs=;
        b=lF1ayHqOHQMiYEoDyA1dL3vRL2v+gvr6CkVSC7eAXMsE6DVsdY9FRKl+xCMwjzBmj+
         oTnA7MdtCEY2gvE81QLil8Kq0z0PWxGv1JWElrJfbrJrnomg865D9oPVg9ix1odhq+1o
         AkFSPWTjQ+8+y5XfqfoLUzJfXg9a7JW7whMCA8CSlRCpQ9Lg5xu4PN2Mu1YO3MxRtO72
         bSb1VVPbPkpUjeVafQLO8b9k+plvbaQ4GIPcaMITuVPRZ/b8ZXhKP4eK8lirJLzh0SX1
         6/K71uJZFNb9goI/6uUwzjn9rL9CqqVc8g9IgXzBYklt1A9enhUitGtnicZnGrWf+OVv
         juEA==
X-Forwarded-Encrypted: i=1; AL+hErEOBBEZTtiDiYkZmcuny1SZfD/5kVP1tTbtv4f9a6Gk3hTfeFscJR8uwcRKp5yEsm4qiffXvO4O4Y43@vger.kernel.org
X-Gm-Message-State: APuU4Z9dKkmSFbG9yoev6xEtzi/WniwcOZaisYlA3D54Url/cQNUiUl7
	pjAlU+sdCM6v8sTO2IUZceS3mcU9tMLeLrtRQo6aRhSPqqVYsNh6xlVOG/rAXczn
X-Gm-Gg: AZFdTZfqtCXYvJJzjbXodSO+6aykRCd7IHW+tODHuZRZtHnfoSSdw+WG1IUj5Uq3dIe
	djjpbPQb8/0xLKRov/qJmQT32DMqhPe52DgpbQFF3G5V6YzE84mhhoLaBQC1tCebz527s8+XWmt
	wj1hXnBHV6+pUlzQJ2iVqbNhA2vizmrJLBZ/yjNpUNfcxPkbgQQk/KPzkH46Zo/QBZTlqOb5HAu
	4Lkx5ZS5zvSJuYwJhApc2bdR0a5uotDR0vVVvNKUSVel/qabpcvZtLWhz0N+QswT9E5J2iE5Pkv
	hugzKlqACtsW/ORK1RYw0RqSN2rPH69PbfaLWI4rCe8z8T6PC5AkFHpjaL8DKaeENC443bQh5dd
	d5tWg/M+lh2EeYSO8/4TeTuzedaYLnHUIiO4sPR3ySGh+ReBAzy0RrTvA8PXXKaIVxlfIjjAlQe
	+tuGIglIJtwtVkf/KKdnLwte99QMkJygcPXYOyhTdxn324z6fX+RxS31/lRA0l+YvBI5sma5rVi
	jODOUUXVRSIiH6cjOJYKtJn/fkcLHiOQC2dWpSifGaRLMu9kK2AmrNdltpgEzyeyAj41hMDl8fK
	a7qOtT+jGOslQGwjvbzTNEf+pIu9TcTwHTgGWt3wksalKhhwJA==
X-Received: by 2002:a17:90b:4c86:b0:3b0:9bfa:72ac with SMTP id 98e67ed59e1d1-3b5cb6a5761mr1749552a91.21.1796320360784;
        Thu, 03 Dec 2026 09:52:40 -0800 (PST)
Received: from localhost.localdomain ([115.73.20.187])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm5597590a91.3.2026.12.03.09.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:52:40 -0800 (PST)
From: Nhat Tran <nhat.tranminhk2@gmail.com>
To: afd@ti.com
Cc: nm@ti.com,
	ssantosh@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] soc: ti: wkup_m3_ipc: Use the device's own state in remove()
Date: Fri,  4 Dec 2026 00:52:32 +0700
Message-Id: <20261203175232.57338-1-nhat.tranminhk2@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cb290ad3-b88b-4917-9561-57948f3ee1da@ti.com>
References: <cb290ad3-b88b-4917-9561-57948f3ee1da@ti.com>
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

Dear Andrew,

> Good find, but this fix is incomplete. You'll end up with the same NULL
> dereference in `wkup_m3_ipc_resume()` should we go into suspend before
> firmware is loaded, same for debugfs access before firmware.

Thanks, you're right. I tested it on v1 and resume crashes too when
the firmware is missing.

> The core issue is that `m3_ipc_state` being set is used both to signal
> the core is available, and access the device structure in functions that
> can't get it through other means. It would be betterto split these two
> which also solves the issue here.

I sent v2 with this approach:
https://lore.kernel.org/r/20261203174139.55646-1-nhat.tranminhk2@gmail.com

I changed a few small things from your diff:

>>  struct wkup_m3_ipc *wkup_m3_ipc_get(void)
>>  {
>> -       if (m3_ipc_state)
>> +       if (m3_ipc_state->available)
>>                 get_device(m3_ipc_state->dev);

m3_ipc_state can still be NULL here, e.g. if pm33xx probes before
wkup_m3_ipc. So I kept the NULL check:

	if (m3_ipc_state && m3_ipc_state->available)

>>  void wkup_m3_ipc_put(struct wkup_m3_ipc *m3_ipc)
>>  {
>> -       if (m3_ipc_state)
>> +       if (m3_ipc_state->available)
>>                 put_device(m3_ipc_state->dev);
>>  }

I left put() as it was. It should drop the reference even if the M3 is
no longer available. Also m3_ipc_state is NULL again after remove(), so
this would crash if pm33xx is removed after wkup_m3_ipc.

>> @@ -601,7 +601,7 @@ static int wkup_m3_rproc_boot_thread(void *arg)
>>         if (ret)
>>                 dev_err(dev, "rproc_boot failed\n");
>>         else
>> -               m3_ipc_state = m3_ipc;
>> +               m3_ipc_state->available = true;

The thread starts before probe sets m3_ipc_state, so I used
m3_ipc->available here instead.

Best Regards,
Nhat Tran
