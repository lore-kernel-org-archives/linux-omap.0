Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618469;
	b=Yv+shWcX09QJIMZn2kz3SVcIamhc7YA2Z99H+NxAVLfv+Vaqe7IAO/Log7Q5udnvoX9x
	 7lZslXcfZrYwLfmEVseVJMPUJN9hMOHPAOL6+twp5bOD95iG5kmY6Ivy4TPJmRIyLcMDs
	 Lj3ILd/wY16UkmRt8gwyLEmZ2TjUo2FwZHzUn73ntzJD3UBv79b+0pkg2hLBeLkFb6pEM
	 kbuaDSPjgoZFT0YpM6plvy79Cv8e56NqyaLJLIqAlwgCdjDZ5KxPQbI6Jlt8UKia0+9HZ
	 qvgtHnDV81i/8ryLWep/KCXNZOlgdeYxn8wPRmCrliNwaF49Y6odKlsSImaqeIN/Rmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TY05vKnk2UyE/OzfSqxwQFEBzIUy8J9l4Oq6w2Quzgc=;
	b=USjo1TUMadGRvXp/SSbCRV/rSk0/Qs6F336JVtQUOrT5AnAfZdEepR45tY77WB2dycwG
	 5hyodntdg80tTrI3IsQjZDujJcUCvLHhC4c4wgGXZ3EFpHBd8OAmWjF82s7prxecQaeuO
	 ELtzTa3fj+XD4VsNWic2WYpMwOE8PTMGAll5AwB84QBPsvKQKtMVwjkWglg2aBrRruZ9R
	 h9B/MeTzeLbDPEouyJXUUg0M0uQKdgWxlgPSh/yKmzCn5llN9azXD5V3zUwSj3AmEUz7+
	 UnRt0eRy5CrkFghRcCQg2R7LuUErZNKplf+S/jeZcsHIp9mO0Md9KQvHMn+7WhWJjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gMBBXGmE;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D33606A333
	for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 18:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D33606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gMBBXGmE
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b99151950fso1315536a91.2
        for <linux-omap@vger.kernel.org>; Fri, 18 Dec 2026 10:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618468; x=1798223268; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TY05vKnk2UyE/OzfSqxwQFEBzIUy8J9l4Oq6w2Quzgc=;
        b=gMBBXGmE92mlWebLPpnKnxDqJAeTTQQi55zgCtDbsFPqOFF/uPLFpDQh/yceBSz6xl
         HpxOzt7iYUuJPqqwXCTaPFITG5UjqtG10SScF9BVYAbD8jsmgdGtfVs+Qof7B+LT3Pz3
         zRex52IcTEwyhdowjo5tqwwvmtr60vGRtTJX4UD/TalTnGum9mu3PGu3e+mcb/6yJNvG
         61RrKF/kdsdNROpvR6bwfyFxhEn/75M0LVVIuQCpXE1MhTfSZ1Hra6BIwfai7OYoxpam
         JPdu8hrk+QM+copGv+UeQl3Jwhhu+4J6ZHkG2DMP/flqonu7pEIzYwpMQ849rlHqV3Ve
         qxUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618468; x=1798223268;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TY05vKnk2UyE/OzfSqxwQFEBzIUy8J9l4Oq6w2Quzgc=;
        b=x+/9fTCNlqwcD95jHDQwllx0D6b/L/CYZNP7pgxAYO7t08eIR545Txj5EJBm5xWzwn
         2EiPVaTdAru5Qa56vZJSfqWTruZDRC0PZQ46grUYlvoDWtiU8wNcW8e1aoEB8TbVa6Bj
         9lCiM7OiwADxG+Q2UVDnCy9X4ojqHjn3ul/mxhS83xgb74ufE/0SqQXeInVd+36nM4WH
         Iom2Huw6yuYylDhrv2xSYjZWY0VUkBXT7FZwNQvWgtypHaIG0Jljo05Mg2sw4YewdG43
         FrT1nPW4eFskE22MUKjz+AlVtooL/nIdexkQ8P8YKssRuj4HK2aagv4V7uzt3hG4glty
         mfKw==
X-Forwarded-Encrypted: i=1; AL+hErG/zKnPAykY4BNOvEaTxibHEwig+i1OhspiNOZvWQgsYaF/14+Cu1bvbx5C30dEKlWAD25bb7VDUk/h@vger.kernel.org
X-Gm-Message-State: AB4q+uGSBQVYWzBUsETQxw2QSCe76TjNarXfV85qjqNIMXAaThRoiJal
	iWLYjIBwHpRS+1yhXgbXUUS7hJYqg611BkCaIl7HJkuG9qrCWrFvJbfdXRFbRnInJdfSKv/1/x/
	PpvvbAAl0T4G8flOXEn6YA6JfK2ugsaH0jg==
X-Received: from pjgw19.prod.google.com ([2002:a17:90a:4613:b0:3b5:ce85:7e6c])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4a8b:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b98f6733bdmr2839831a91.16.1797618467917;
 Fri, 18 Dec 2026 10:27:47 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:47 +0000
In-Reply-To: <20261218145747.13760-1-s921975628@gmail.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218145747.13760-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182747.2253251-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: j721e: Fix runtime PM usage counter underflow in ctrl_init
From: Priyank Rathod <rathodpriyank@google.com>
To: Yiwei Lin <s921975628@gmail.com>
Cc: Vignesh Raghavendra <vigneshr@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>, Aksh Garg <a-garg7@ti.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, linux-omap@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hey Yiwei,

FYI, this looks like it's already covered by Hans Zhang's patch[1], which
also switches pm_runtime_get_sync() over to pm_runtime_resume_and_get().

[1] https://patch.msgid.link/20261210101806.1932694-1-18255117159@163.com

Thanks,
Priyank
