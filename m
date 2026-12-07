Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652778;
	b=THWdFROYgNV6D9+44PWfW/TVAc8RdxSLQUNcEJl0kpMRGTcn00KNXFmyT8zVair6Zwnm
	 v0JIVrmBBKdoYeH2r/J5Wwhf4YFU5UuRRSDEeBJFlS/dF/hfZR8nOsFzWOvWrXmBG1JXm
	 mL1giR2Uq2k9HWQtKjrobQQE4JxzoOHP5X22kH7hkqaN/nwM7+brdss2BAewe4BYUkBQA
	 ZKoOvVstCTpIo4j+9SyvHzrdbDzVZQX37mu7oV9dlLgxi49D4War4Qguityapi7KBVfzV
	 2X9cYzbTtfKJZUxouPDsXedKJrIewRXZpstTslJHu1qMyPM6vSeZyUanFqvK2xDiJnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652778;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=C9ExT8SY53f2f/1y5sjbxTaXgT+CEgJwqIKT13AEkdk=;
	b=ORHbt+JWRs9Xlfg9/Ikzrx5IKv2Y1sZtkRfRU130UBpoybDKFwyA9pe1LBUCVKrax/zh
	 jaJ6E8CJnQipDh9Xw+QCMYT+dgGuCzzjjGZaHf2QrvyNk71O3kyygernuJs7X28MuQUSu
	 qCPnD+fMO59uxY/l2C3EDrqrUIBPfoUoF1sN2bY2/FpgQ47w7cctI51XDN1/g6mTAbP+Z
	 41IlTUjrxUVRjzdVhog+xrvbpqs+qTZ3cl+bVhC06PbQqQHoDno05HQvKYX1trujx6wmM
	 Ylirlp7bjvSb0l4yEr6zbkvAx1eDHpJL/5xsvUIeMgVjboVCc+utMXE8D5ArknuvQwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=JG8C1h2S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.48
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013048.outbound.protection.outlook.com [52.101.83.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAFF606A31D;
	Mon,  7 Dec 2026 14:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBAFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=JG8C1h2S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vQtetBmYK7QmLmUeLNnogrPgCAgdZUxCZbypm2OXETx24zlhub21jAGI4rnfvKzjHUQ9G1pk2S9z4fJRCQ8a4dGx8PCOAmmEFeiILkrOroR9eACo5AKMttrFLieuo2hFJO4yDs/JCn5hKjkuXRxVFObpwv/1sDd8N6rg7Xy3gfQU2ek2HGrtwJSzaaxlf6r3KgZq4rBwPtlX3mmCSrmcE1sXVVp/thTpPGEUq2q/8swLx6bA2JQcFhgx6HUUQXhbJu75tts/IWzfXPI6rpzS4mzr33Tj743UXQQcRDTHpKI9KpjKzHzCZ0z/wIc8Uzc/ADjq5Cclz7Jk3FyNpMe9WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C9ExT8SY53f2f/1y5sjbxTaXgT+CEgJwqIKT13AEkdk=;
 b=hTm6Wt+x2cAOzWEXV6Bb8eOOvYKGBdh+sm9gxAcd8A4G2okGL/jEqGdrReJGBbymd/RXCmbXt2jswQa6BhXj572aPodaERzw+JthPaTeSe/V6aSpIQ98JgQXDUZ0346iahcgSa75kb6Jv9WYePz6+hdR66+SQcMcv+sIHPUsb2IJaQ5k6utTVDO1AWLUQL8CeDvzVFxXW4IpTniObS6VDwfTre56CptVeWRB8dqREaJqQT5RA86EZI4uN0LR0Twd3ZDFjgCjORrfwvoHogy9pvb12hBLYAFqbt0wKKHEWuR/NKJO3VcURy5/K8QWJXnJ5Nze+9kfMibT/Q2W3/qsqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=gmail.com smtp.mailfrom=axis.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=axis.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C9ExT8SY53f2f/1y5sjbxTaXgT+CEgJwqIKT13AEkdk=;
 b=JG8C1h2Sqc55axILMoSPioyUPl8U/xO9viNeiQ3ZwZgD+pkpLC+qwL0dGosS5QV2FkN5Dn9vYgXeYGRe0hkPhNFivhxAXhyDrlebiZgMWshiI7zC2vaNdH+ZvVBD6Y/iM8+fVytGAHe0gwI+HT2hOSvRWiAptx8z2mYNz+4pz3U=
Received: from DUZPR01CA0300.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b7::24) by GV2PR02MB9663.eurprd02.prod.outlook.com
 (2603:10a6:150:dd::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:12:51 +0000
Received: from DU2PEPF00028D06.eurprd03.prod.outlook.com
 (2603:10a6:10:4b7:cafe::75) by DUZPR01CA0300.outlook.office365.com
 (2603:10a6:10:4b7::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 14:12:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DU2PEPF00028D06.mail.protection.outlook.com (10.167.242.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 14:12:51 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 7 Dec
 2026 15:12:50 +0100
Received: from axis.com (10.4.0.28) by se-mail10w.axis.com (10.20.40.10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39 via Frontend
 Transport; Mon, 7 Dec 2026 15:12:50 +0100
Date: Mon, 7 Dec 2026 15:12:49 +0100
From: Jesper Nilsson <jesper.nilsson@axis.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
CC: Kees Cook <kees+treewide@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-gpio@vger.kernel.org>,
	<linux-arm-kernel@axis.com>, <linux-omap@vger.kernel.org>, Andrew Lunn
	<andrew@lunn.ch>, Gregory Clement <gregory.clement@bootlin.com>, "Sebastian
 Hesselbarth" <sebastian.hesselbarth@gmail.com>, Linus Walleij
	<linusw@kernel.org>, Jesper Nilsson <jesper.nilsson@axis.com>, Lars Persson
	<lars.persson@axis.com>, Vladimir Zapolskiy <vz@mleia.com>, Tony Lindgren
	<tony@atomide.com>, Haojian Zhuang <haojian.zhuang@linaro.org>
Subject: Re: [PATCH] pinctrl: replace remaining GPLv2 license headers with
 SPDX-License-Identifier
Message-ID: <axa-4YumnLS6-3pE@axis.com>
References: <20261206214944.225180-1-enelsonmoore@gmail.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261206214944.225180-1-enelsonmoore@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D06:EE_|GV2PR02MB9663:EE_
X-MS-Office365-Filtering-Correlation-Id: aa0fa810-7254-47de-3c11-08df546c2e22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	AwUJAw4rUQ7wIliZKSUyPZE7Rr+XBLTagfE6w/Wrw84e9nxpS/EQrhRULJ0NTNFU/84mccqb1OS8cpAB8yFEoctoqoxmKc6W0vU84ET59RLVOjIey9yuxFqvpoc7mqmkx+TvMvrI5z/VjJ/VqJoJN55OPqXNp/S+brGfuzP2Z9i3E+p9S1T+MQxOYwCoaJ23eMxxtvXRcejyjVQ5kdobV3dlvvwQ3DJ0k5yNmemUSqiC/E/+mIfGmofJtnbStfB7SGNh+bELl71YqxC3z47Mvr2uL3aqVUL1Ap/rZ0F+3onfBzhoic1Dm2NHCvklIU+oeOCu3bGeh5C2Zc1MIs7joXnmizv8gE3QoctfmIv864j1WgvSfPrY9eqEjm+p7VzCJHZG7+o7GKgC8/UR5rri0Hs6+bXp+q4nyGfNQAdtBlTwPWnPqfhGZHuewx5jcEXAXEXbYgV7kr6c9rYxpTY2qobzKQWsDYvR54lDQWK4IM/fZ7KjGMsIGePaGnEGgy+vzWCIjHW4fr0FuSTNH7gTrtTvmZ1KZO8YLPE9ttD2m2FweGrquR+WsU4AbDIXslcOjXe/1T/RbctAZLdQGM7Xb6UJ2u5X7lWgk5+1um9d4AdNexI/Wkv1LJcxaV+GPkfs+lf3nMRQ7ARQbZ59d0vfyBavQHWC0PDPz9FmAzlO0PijF18ZB4VWlk7qi+C/N5QdHNftDyC7BXJEbtLYobLjWw==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	rh6qU0GeVQ/eIB0KJ/O0joZQzG8Nk77COT3XoihykzPUepfFKKrpdVP2oh6sqtkSgQRKWfgqxc67QYj1ufEShdfHhiurVBPj0E0X2Nnd+pf39TWirOWmTmKb6tXDoEpOauY/Cu0ys1Z9sbW+QVCkJ+1zrH1fXeNeVgyfvaoPoIb5SIj87kETx0FzC4qmugeMUSq/PKQ5/foWVSTON/PSkoqWnkBDG4/FLoekoeEAK3t3zlbKhGKEF+OeuZbs9oet2DS4bS5j0qSzmzi2B6mUwTW4wL18gryDFojbV0LSN4fEjaU+awkxC047amgoW4xZa3/ssVFj6fZUEMweEPBFo9hOj5i7E0rsv1wOJ861wR411hQADSNiAzx/hkn6byu4NsAdclQvJ6n3olSdvRXeG0YGD2qxUMlBZ/x40mXJnRIhiYxVjm8swA0E22O9f9bX
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:12:51.6589
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa0fa810-7254-47de-3c11-08df546c2e22
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D06.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR02MB9663

On Sun, Dec 06, 2026 at 01:49:39PM -0800, Ethan Nelson-Moore wrote
> [You don't often get email from enelsonmoore@gmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> A few remaining pinctrl drivers contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
> [...]

>  drivers/pinctrl/pinctrl-artpec6.c           | 5 +----

Acked-by: Jesper Nilsson <jesper.nilsson@axis.com>

> [...]

/^JN - Jesper Nilsson
-- 
               Jesper Nilsson -- jesper.nilsson@axis.com
