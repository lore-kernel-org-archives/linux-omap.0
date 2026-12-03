Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796289234;
	b=ZikaxyspClCyHaE3m6IvJLQK2CSPbkOt/B0eahe+JhO1UxqR+HIhQ65VVYjLadYajm0I
	 jPYQI2D1b1ELK82vKSUDUwN9nnsTbP1jDSsxtvkiMYIs0HjFUohovxSKAcNqL1dxQugHW
	 DpD1L6guNvpaA02IN97Kf2NXr2P+gpytmJSLoz3tO9KYYWcGFFEF2Q2F4ksPL4VJ6HW8a
	 gjosVMH1Q0J6OXais2XnCFZBtxhbvht6NJqMQzog8IphRmUm3GAUM67SCCFdXGpXGU026
	 gia06iAHyXm7wd7ktpShAWukGvgkmndacMVW2fw/DMKmfc9AxoX4chSDIRa7UeuuCaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289234;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:CC:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=L9pb1VdHom+uDocl+0t+urzBrveyuVnKGTcJPsHE04g=;
	b=GDkyz49pSfllm+FDTQjzwunrhDiJNxGwKLVttN91RuCZ0Jz86OLKF5UqivejKVOywt27
	 TcISaiqgANVGKZtQZfogr58TOdmxN9IHClJD1jHifE1rUNqiD3z8vTidaBf9i3dPhJjzL
	 2WSsHYHIV05Ir0SFA6tgFSdleKdYycgtK6ltuDuKDq0XnbTvxm0yExvi+cmJsVsNF8Xs0
	 OtIwzYzjdqJTes+L2lUdGhN2xLHBxg59Tgeg6p/qnHfpu1tAj5iyVRUCsa/q/hm3M7gDr
	 e7NxlKyUs34CmFz+JRPFBz1RuVKapbrueRVNh+XKUM2WMPtamisI2QrZsYSS8dVT46Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=doCRVY1v;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=hUaoFQCy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34684606A322;
	Thu,  3 Dec 2026 09:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34684606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=doCRVY1v;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=hUaoFQCy
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jwhX639738;
	Thu, 3 Dec 2026 03:13:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=L9pb1VdHom+uDocl+0t+urzBrveyuVnKGTcJPsHE0
	4g=; b=doCRVY1vF1G4oZe7DqAMUEs6ACij1ihcWE3DymR/hbb6MgqJhyjrrkJX9
	dM3JKe1DKNNOepftUkZRbqLCQfEj/UJh465bb+943h9oUo8fi50j6R+tOXdYgqou
	LGYxgRr2CtdRPDHBVY+AAl/42gBs9T2UU1TxImWhwCHymXvyVJB5zuklqe9dnX4H
	3oB+8hLC6u4Ia/Zun+tj5drKfNJCOYgoazYcFR3/WGZiUyw/Hu3xyoE6gwjK2YsG
	ThzrB6WRjxroBS1n9Z9zLZPZWX3A+Hf+7KmyRnZb4SamMhN409jLbtKxN5GcTG1h
	wzRtmn0f8c8I3VTs+qWLzZsb69I8w==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013022.outbound.protection.outlook.com [40.107.201.22])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jay941wmt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 03:13:35 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lT1CQFj4oyGnpcY89JgqHUT5S3PpNV9jKOuMCRhIUKipU2mTKif6yGsyuyTq5KFmn3Px1cGP3NPm3TCuExxFK/hkWF/AQ77Xb4t4RlOvs+1dOXBEqxeBonEPmVfXOxfrv2Jaf51sEf/4+ZEL5gn9KkO8mP+D6myIy8eqk8Na6OKtOei+fi/ulrfTGV8i2FmOu7r7pYz2O79re+ZxfdStbucXGtlEa2cOh429Xid68w8uk9gOUjuIesv2C5t25S/1rS+eCHm94NpySy/fRxXJNIdF8qsqqt1swnmQTLJSCfB4pjcmiRnkjQLRzF0tz6fvyM4o0DkOKmwvJbZ3PYZ7bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L9pb1VdHom+uDocl+0t+urzBrveyuVnKGTcJPsHE04g=;
 b=GkGvdGCxx5rLnsrebEr5zH7sIoJnWazB5h9W2Fljbyd37RQ3XKsCkdar+ul9YtXLy+9Z47AWAdw7BCpKr0CuzSIybPOuPaFdxJv658+GcmNaw0Xxix2nvQxu3vKWwwAoVPb0TKshFkK7a8TCku7Z9RATkyFXpVev8ER+Lx/VysQCmjD+k/nLTt17gyexwSSv/d/cZps0cQU2Qz5SCEi5kLBiFAs1Doeok96WPB+sth3KWCDFb4T8YAYhaw9JO/CjYXDLdnDevRwyx5I+cT5wKqdpVu1o3IKHOjSInbNgtwIE6P9Cz9mxFfCKPmMiV05JxAHMwjrD5OZHZbHaPEjDvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=siemens.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L9pb1VdHom+uDocl+0t+urzBrveyuVnKGTcJPsHE04g=;
 b=hUaoFQCyqBmL63vRNTr9fSqt9P6wlSzocTrkKN6AT5KSJlX+oakjraB6+36Z4LeO3eRDHcg/pDo1I7Ixqbeno0ZLFHK0ff1aHJXBeMlkckNB2M+mrx0sTN00W5VePSIy6KnGhsHfLNWrQzo/hsDrOJ+bFiOKOkQXh+LdMxDZX+E=
Received: from PH7PR13CA0016.namprd13.prod.outlook.com (2603:10b6:510:174::9)
 by DM3PPF1BDA8E55F.namprd10.prod.outlook.com (2603:10b6:f:fc00::c0f) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:13:28 +0000
Received: from PH5PEPF00000031.namprd04.prod.outlook.com
 (2603:10b6:510:174:cafe::55) by PH7PR13CA0016.outlook.office365.com
 (2603:10b6:510:174::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6 via Frontend Transport; Thu, 3
 Dec 2026 09:13:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH5PEPF00000031.mail.protection.outlook.com (10.167.243.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 09:13:27 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 03:13:11 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 03:13:11 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 03:13:11 -0600
Received: from [10.24.68.238] (uhda0492258.dhcp.ti.com [10.24.68.238])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B39D6eG2309879;
	Thu, 3 Dec 2026 03:13:07 -0600
Message-ID: <64474f41-6ac5-4286-91eb-9dd6557dd5e5@ti.com>
Date: Thu, 3 Dec 2026 14:43:05 +0530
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
CC: <netdev@vger.kernel.org>, Roger Quadros <rogerq@kernel.org>,
        Andrew Lunn
	<andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        "Eric
 Dumazet" <edumazet@kernel.org>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>,
        Karl Mehltretter <kmehltretter@gmail.com>,
        Kevin Hao
	<haokexin@gmail.com>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        "Aleksandr
 Loktionov" <aleksandr.loktionov@intel.com>,
        Ilias Apalodimas
	<ilias.apalodimas@linaro.org>,
        Murali Karicheri <m-karicheri2@ti.com>,
        Grygorii Strashko <grygorii.strashko@ti.com>,
        Mugunthan V N
	<mugunthanvnm@ti.com>, <linux-omap@vger.kernel.org>,
        Lukas Stockmann
	<lukas.stockmann@siemens.com>, <s-vadapalli@ti.com>
Subject: Re: [PATCH net-next 1/3] net: ethernet: ti: cpsw_new: bypass ALE in
 promiscuous mode
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>
References: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
 <20261203080514.577407-2-alexander.sverdlin@siemens.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <20261203080514.577407-2-alexander.sverdlin@siemens.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF00000031:EE_|DM3PPF1BDA8E55F:EE_
X-MS-Office365-Filtering-Correlation-Id: 979f919d-59cb-44ad-e8ee-08df511db11d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|23010399003|1800799024|4143699003|261009223027099003|3023799007|18002099003|22082099003|56012099006|10067099003|261021123027099003|261021135927099003|261021121427099003|261102123227099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	chw7s1M9bHAuOhlxc3EGpvXIc8HKp3SsZRcEMKQSMh462CNoGr/sMaCoxW8oKg6X3eGtYBc3apHqs2mJnkZYG7aIUJw27Qz1zup7N4iSWN/BZgVAI4qAA6AKeh56L1/rkuGFfWwWL6dDTPtKzLyV2hC9NttEim1bOJPOsdz5RnaFUz6WIBy36+EIdbeEuyAJ0UZhTPph1v1yDY46S4waEDZuBgpbHAxVC7pvDe9lUxZaXJPmZF2LOxzmiOoTThCOK9/oguQoD0jeXm/umeoidf/Ckgo8ELI6jfV28QnE8FsJbUtbXtPXxLFEOTkwrOIVLbX0OptWh8a4e4TJh0C8R7KmHEyTXdc/1JbQud9SZyk0pAB8qnTWvVoE3zYWUlXBxPXwYKt+qEvojJrZmrbDXVXIxU/9UeAIjBsdhHj1g47Pw1579YMa01COagoyIyBivo4Ifax/gK6V2bqv+p1yv4JvVZKRz8LzzXHaE+yzs3pOu0nzeDSJHXwIURLlV/gYykabgQI/Mns4/rOd4fImn94T7e1/CJqnGeKxZ4pJ9PDjaJTceicZmEm5f3XsmQiPwfa0BCgNdQ+8O8D74Q9oe/yiCj5SjrsQrG7LbbFvp0uwHXlg33hjm+6nlabp3ZFUOreM1oZ5XlDwWnEe2yT0ruIIMNsDrCL2t+2G4zoPMWovBr9JuL/J9Z130qe/EEhNXwxYdnmJWRk3tTIqBm/9vw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(4143699003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	l0p9CO1JmfJGuTGpwdOogoGYcuPaBbZXlDS/zUxfPt0UwcdjiVi5fGXRseG1D53cWWC5snUU3OEQhYX6RwEm/jvJjmCOSgiGFlLSOx+jwmAoIrTDb/4u9qlVQXIwHO4+dzdKXxsC+0NsdnfrQi7dhJSegcLD9T5ioLDHM6R8tOnVE4AAganXzcOjoJmrnQWAjTq+895BbOMQ8mYx2JDqfSNWIB+x+a7n8QZmI88KAUrYN5DsbQL70Z53bVNbVk/xDweGJf+332guu67RnoI/Ac4Yg3er8Fz62xJB6EcNbaVhHIZfUKS29GnYKWYfQ9b8o5LDrJu5gSxFNeha3CmmT6lJgmrxProqo/EkO7v3WwGb1fqaMSixbO5MAZK7fMSHS21fwg9ziZ5ghO35UFbKV9R7OQzQ174IWoZcQ+ewvsxh/NJtV/MsylF8tLfptDqZ
X-Exchange-RoutingPolicyChecked:
	EZPCNg+dC2hlylGQj38+A4iStFKg/xxoL7gwOGNhIjBzASmxMKGD3EgwxqQaCT1dnn9YrqKrTFRWErpbddz3nPg+Ll8YS4g0ZUGyOhsH/LYEwNKvBnw9KNrkhIiEKKbRLbDFfPs/XyCvUPOQD6F2NGaFTvbcI16dLhSVs8HcK5ZrtVTvTqXe+johLmTTbM5pNWvwTCJjhC6oRkAcZc7imtuvhu6Mhz1T4Lm7mpbQxoPdbhd11QkmyMzP21iUP1ZPWSXCGP4TSXR7wfiCCqcylpLkIvsr4nahEHq3mR/9F+1aiTm9haVK2nY7Rr9gs8lRZfbH1hkXFFRmpv0XxoRLPg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:13:27.6230
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 979f919d-59cb-44ad-e8ee-08df511db11d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH5PEPF00000031.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF1BDA8E55F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfX/aAVLy3eKQlY
 sMbuWFlCi1Q66Isd5/ouyGqg1LC13LJIOkkXyPqvRvwj+d+6udS6PwiMMpzpLMc88vRKmSMoWT7
 zXIaQfvxE5D6aiKJxgOlXSOzXbv4RXE=
X-Proofpoint-ORIG-GUID: zeTY9SFjasyM6q5usvo1lMETVQ5RHqd2
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b1132bf cx=c_pps
 a=KM6hcDErBpdSH7DPVcpu/A==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=a_U1oVfrAAAA:8
 a=rYF0AciDgzxi8-wAWokA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfX7EKApJRL1b3s
 MehJDaOQ9oJgkwpEV5QNkc+Hk+p58+MM+ZvsP92vgGKgTYvTh4vg0G8s2ypNZzYvK6AaABD9zAW
 bxWAlhvdQhMQXMUUR65kBZ1eTMnySTvI30o4yt871EXhCRJlv/XAnmoTPA75oo5uhkbs9nOCUpo
 sr9+ETh0LCHrgGiUVL+mqVTaGR47w0VPPsIcMPpmskZC+6bQWE3IvB+jZAbsthcUqQiIhp2INuv
 lwOkD/OJRBux0e1G/mj7E/1lD3ERwxBDO2BJQhjrPfe3hTGyhs7pPOaD+atP4BlP2E53ed8qE32
 FKnaBw08oUG0zmUw3wUU30mWoXUYNSmcBR5cF8bnrJA1C8BfbAO2xAoppxL1wPTr3qP3iABKYLG
 ogw2c0nDAkNG/x/sqX8e0xLKmtOIAi1N8qmmJ+bUn/QHaZirU3V8qsMkJQlkehw9wkRzX9E3rxY
 SB58QKPkeeet8/9F1bA==
X-Proofpoint-GUID: zeTY9SFjasyM6q5usvo1lMETVQ5RHqd2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 impostorscore=0 adultscore=0 clxscore=1011 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030036

On 12/3/26 1:35 PM, A. Sverdlin wrote:
> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> 
> In dual-MAC mode the ALE is VLAN-aware and the Unknown VLAN register is
> left at its reset value, so frames tagged with a VID the ALE doesn't know
> are dropped even if the interface is promiscuous. ALE_P0_UNI_FLOOD only
> helps with unknown unicast in known VLANs.

Would just the following diff also work? (given that the issue seems to be 
with dropping packets of unknown VLANs)

diff --git a/drivers/net/ethernet/ti/cpsw_new.c 
b/drivers/net/ethernet/ti/cpsw_new.c
index 9ea7b6ffc992..af38711770f7 100644
--- a/drivers/net/ethernet/ti/cpsw_new.c
+++ b/drivers/net/ethernet/ti/cpsw_new.c
@@ -79,6 +79,7 @@ static bool cpsw_is_switch_en(struct cpsw_common *cpsw)
  static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
  {
         struct cpsw_common *cpsw = ndev_to_cpsw(ndev);
+       struct cpsw_priv *priv = netdev_priv(ndev);
         bool enable_uni = false;
         int i;

@@ -100,12 +101,16 @@ static void cpsw_set_promiscious(struct net_device 
*ndev, bool enable)
         }

         if (enable) {
+               cpsw_ale_control_set(cpsw->ale, priv->emac_port,
+                                    ALE_PORT_DROP_UNKNOWN_VLAN, 0);
                 /* Enable unknown unicast, reg/unreg mcast */
                 cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
                                      ALE_P0_UNI_FLOOD, 1);

                 dev_dbg(cpsw->dev, "promiscuity enabled\n");
         } else {
+               cpsw_ale_control_set(cpsw->ale, priv->emac_port,
+                                    ALE_PORT_DROP_UNKNOWN_VLAN, 1);
                 /* Disable unknown unicast */
                 cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
                                      ALE_P0_UNI_FLOOD, 0);

Regards,
Siddharth.

> 
> This breaks DSA switches with VLAN-based tagging protocols, like LAN9303,
> which encodes the source port in the VID: DSA puts the conduit into
> promiscuous mode, but the ALE drops the frames coming from the switch.
> 
> Bypass the ALE in promiscuous mode, as the legacy cpsw driver does in
> dual_emac mode. In dual-MAC mode the ALE never forwards between external
> ports and bypass delivers all received frames to the host port only, so
> the port separation is preserved. When leaving promiscuous mode restore
> the bypass setting configured via devlink.
> 
> Switch mode changes reset ALE_BYPASS, re-apply the rx mode of the running
> ports afterwards so that the promiscuous state isn't lost.
> 
> Fixes: ed3525eda4c4 ("net: ethernet: ti: introduce cpsw switchdev based driver part 1 - dual-emac")
> Tested-by: Lukas Stockmann <lukas.stockmann@siemens.com>
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> ---
>   drivers/net/ethernet/ti/cpsw_new.c | 18 ++++++++++++------
>   1 file changed, 12 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/ethernet/ti/cpsw_new.c b/drivers/net/ethernet/ti/cpsw_new.c
> index 9ea7b6ffc992b..5f0fe96814f0c 100644
> --- a/drivers/net/ethernet/ti/cpsw_new.c
> +++ b/drivers/net/ethernet/ti/cpsw_new.c
> @@ -100,15 +100,13 @@ static void cpsw_set_promiscious(struct net_device *ndev, bool enable)
>   	}
>   
>   	if (enable) {
> -		/* Enable unknown unicast, reg/unreg mcast */
> -		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
> -				     ALE_P0_UNI_FLOOD, 1);
> +		/* Bypass also delivers frames of VLANs unknown to the ALE */
> +		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM, ALE_BYPASS, 1);
>   
>   		dev_dbg(cpsw->dev, "promiscuity enabled\n");
>   	} else {
> -		/* Disable unknown unicast */
> -		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM,
> -				     ALE_P0_UNI_FLOOD, 0);
> +		cpsw_ale_control_set(cpsw->ale, HOST_PORT_NUM, ALE_BYPASS,
> +				     cpsw->ale_bypass);
>   		dev_dbg(cpsw->dev, "promiscuity disabled\n");
>   	}
>   }
> @@ -1769,6 +1767,14 @@ static int cpsw_dl_switch_mode_set(struct devlink *dl, u32 id,
>   		cpsw_ale_control_set(cpsw->ale, 0, ALE_BYPASS, 0);
>   		cpsw->data.dual_emac = true;
>   	}
> +
> +	/* ALE_BYPASS has been reset above, re-apply promiscuity */
> +	for (i = 0; i < cpsw->data.slaves; i++) {
> +		struct net_device *sl_ndev = cpsw->slaves[i].ndev;
> +
> +		if (sl_ndev && netif_running(sl_ndev))
> +			cpsw_ndo_set_rx_mode(sl_ndev);
> +	}
>   exit:
>   	rtnl_unlock();
>   

