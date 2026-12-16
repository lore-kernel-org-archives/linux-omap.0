Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419418;
	b=4hfr+WFJEhTQ8rCXEKD2yG0wBhWsZrFMTYvu+Av4c3UPy4ZYC+JnqveZnYVp6N8kzW3q
	 ogC91qKHuKmQ4FemOw6J8T5UgWe3rmCVKGK10krdWIuYjguodVOzfTCrXEwoDCAr+SHGF
	 xforViBfd6Y3SBvIgedbw4srzZRiovNYS5BNs202bvHiUv+KPQA1l1L66oWEIXFZDHGmb
	 JrkuhbVUyH5qO1Sp5mnzqglnSzY9ncGMPVg8o0sLcQK0gmQZ9M8hhFePkx4yv9qazHxX3
	 NADwDH4yc3+HGmpf8FMt7Q+HIVO0YVzQlhQ5ArH/j60jTs/zumIaeNxF1xXQuVZgiEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419418;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:CC:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+Y4uPhk6XV69pSJoaOKAbd0949ZZFgWTle6ZIk8JQaQ=;
	b=NYY60FknMTKOkXBCwFyBqI5QAOFRLX3nBYBITCIbvAQfAh3pA0Fv0eMAwLhdGLnIpTCX
	 KSf8eGn2/EIzy+4UIimgcM4jNzQvM9K8FOT2ECi9Jj9juCKn4JGUuFcGJrYxBZP5sjJqk
	 WFyhNQg67DPRPtvXiEOBnU2y59awPVwOkrpGDsWxpkbbS1diCgu+ZlC+8pZL/HkCwZXjR
	 CYU1otzE41wtBE7qMyuQ9G8yCHC1Qvx5rth0nk9NxDynK14bOAwHhD5RYVqeM+aBKiPCW
	 O/9UJ8yd+xNMaLgzjVQUseGSErvnIlSVnBLk0ImjP0hOBGe/UT7u4SEO+4WiM4tfWmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LGAdKQjG;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=OuMiYBb0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CB1606A31F;
	Wed, 16 Dec 2026 11:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=LGAdKQjG;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=OuMiYBb0
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AQY03789781;
	Wed, 16 Dec 2026 05:10:10 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=+Y4uPhk6XV69pSJoaOKAbd0949ZZFgWTle6ZIk8JQ
	aQ=; b=LGAdKQjGFf0XDzaMec6byKaWvdy/ps59DzZjAnYkA6TTQqvBN5RySX1A9
	5ZQmIaARPqEGO9W1pK75j0YrrT8wz4rGrK5uFay0KUc9b4USrI6J9H2V38bzB8ah
	sfIMwtxBwJnKOVQcj2tYhiYN83il/n5Cns8ugy92qkWZIE/2N9PGZd99wXiB6ThP
	Nlrb1ZetQNN2eusWR4Y0G0GwmuAPIzUlkCmgAD8oZYs6haqfZCr1aLNnCqYbWotC
	ju6BRBZgUji662qXn7wfb1ANiAPbyF62eAdTtOHmND+llq8fAHOLY56rBDlRMW15
	w6EdzgPWMQ918rMFbmKC7M6Nv9+BQ==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013030.outbound.protection.outlook.com [40.107.201.30])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkgquty1v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 05:10:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yxr6vVlavOPk6t1kjJx+ogIkeqMheFHMNKPIvFucCR3Afmega4viZdAkpN7jZ3XJLBeKF6rbhBNqeruJ2kwVcTD2ayvcio8gJ8uVch+uM0jBjSOcFPJQw7rRXf6PsCXRD6WcDQ21wcd3LGG159jOybQIBPrOAo1xlu/VBQvRzqcuFaavHqAy2oDneELF7Xjm24Wvz6l3xFTjmq88z0IuhJry0zSYjV+A9uuCct+kNPvGbEr9FVGiP3j8WMhWp+mH2GoRyLWyy5sLxEQhgsqKeXLPlBM9KGSppdhTCCV62TL1mvfbV1F6hUmx/L3zsO+DAdWf+l7c9xeDp/Pno88Jqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+Y4uPhk6XV69pSJoaOKAbd0949ZZFgWTle6ZIk8JQaQ=;
 b=W3wYmM5mQbv5Da/12YIenfjy+tM2FedR/Qv5oEwERDL6qxuhzJZ81GiNF/am2ihNqAFwcr+hmgaKStAgRqt/7kAjyAsiFi/L8RwCbD557MovvrEx+qloMdIyxS2Fg94mtfogYq1yOwoWqwIpf7jZxj5xxYP3znPTvUWxluwh4LJgjtNIa9e/qUWRbjAnvkBuXuQVRZmUy6KORKVH6ef4A1SPzt4px0ox0S2aTkZ4T7HiyrQKBZA1iGvoiS3RP0qZCAObvM4rOdsNIhjJ+6DkgL0Cw/5fgvedqxn7qZztB9OiFnNEiycNTXrTCN6tkXuaHNM37b+UaP2mIwebhA1sig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+Y4uPhk6XV69pSJoaOKAbd0949ZZFgWTle6ZIk8JQaQ=;
 b=OuMiYBb0QOza0NCyYRp2cP9TXsbQ1K6fEiaPj4SKVIHIxEQjhyAUUe2cDO0EopAHqTz9Ovk4RnBkDgMQGwR04qK3CCQQfRZ68sDTIcesFnhcegSMp5sxG6tMYfLS8qAQeIeOU3+9/K92cMnWUWOdMmAkQoSZfGgfIkk5+rhtNxk=
Received: from BN0PR02CA0028.namprd02.prod.outlook.com (2603:10b6:408:e4::33)
 by IA3PR10MB311380.namprd10.prod.outlook.com (2603:10b6:208:60f::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 11:10:08 +0000
Received: from BN3PEPF00022BCB.namprd03.prod.outlook.com
 (2603:10b6:408:e4:cafe::25) by BN0PR02CA0028.outlook.office365.com
 (2603:10b6:408:e4::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 11:10:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN3PEPF00022BCB.mail.protection.outlook.com (10.167.248.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 11:10:07 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 05:09:28 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 05:09:28 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 05:09:28 -0600
Received: from [10.24.68.129] (a0507033-hp.dhcp.ti.com [10.24.68.129])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BGB9NcJ3443334;
	Wed, 16 Dec 2026 05:09:24 -0600
Message-ID: <cbe855db-36bf-41d6-8b08-e5dae58da6b9@ti.com>
Date: Wed, 16 Dec 2026 16:39:23 +0530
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
From: Aksh Garg <a-garg7@ti.com>
Subject: Re: [PATCH] PCI: j721e: Check IS_ERR() on optional acspcie syscon
 lookup
To: Elkin Cruz <elkin@google.com>, Vignesh Raghavendra <vigneshr@ti.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        "Manivannan
 Sadhasivam" <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>
CC: Siddharth Vadapalli <s-vadapalli@ti.com>, Rob Herring <robh@kernel.org>,
        <linux-omap@vger.kernel.org>, <linux-pci@vger.kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <llvm@lists.linux.dev>,
        <irogers@google.com>, <linux-kernel@vger.kernel.org>,
        <stable@vger.kernel.org>
References: <20261214222953.2480329-1-elkin@google.com>
Content-Language: en-GB
In-Reply-To: <20261214222953.2480329-1-elkin@google.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCB:EE_|IA3PR10MB311380:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a1f84e8-d456-4c1f-6923-08df5b6524a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003|261009223327099003|261009221727099003|261102123227099003|261009221227099003|261009220027099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info:
	wgOn3/a6SbV9drgrjqn6lPDdHJhpaw4Y+ew8sFliOQ3vn8cPbPQ9shoEGD3mc6IFDWW2y5vV9qWi77ZkiISJI/2dhvt2LAEaq6BaECgqIjDVvbTuDf0Qgc1Be+0BVcsDocQ1BavCmnz8eo8XnI6y/UzIorT2K7hO0ODyv5dNfaofeysU9BCjdMgPnWbE38nbgz1gi1JC8Kt17CqoyBsKIB98BMjB+jrwThxRbMDdC3BhVLbgw+z71w8ZxKQtnnKf/DMlCPRJaGUy4s8aPfWsRQkACNOldo7Lf8xk8zeLpEEq3aKxpx+ZFIqro/FdJh++AGUKtIUfU083XrqImzGAKu+W2JYFTZkimPv5ziDIJmyiEUYY508kQIcfPFdaAWBDI5bmzlePzgKpYAnSDYCok2LrbdxNP1gWkLMUCZ0JMLswjnfcZOiIKJkxWRKdTQwIOW7dQhI5T8J9yamFFjAhM9ru0psAGlI8N0z6Pf0pPNIjrDPJmTIscwoj8l6TQCUsG/ft8K0eK24OYws2IMRJE6/EanhJKDaM0pWWncmJ2mULAECC8zAjMtyQbvWGwL/UbtiaUUu9AgG8SeeS3sR0njJO9po1gnn20ClAgFhJvLELb0vJtLSA+L46bHc6IrEnZNL3GVXCoFgtzsHRrJ9baN6/bTzoyVXmIyrXOMXKcy0=
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003)(261009223327099003)(261009221727099003)(261102123227099003)(261009221227099003)(261009220027099003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ociRxArqEChyqkjhao9aaXT16U+Ix9J+AjoSUNSol4eA4FNdLSZnk/nnd8zOc4Bjpq/m6YOEYCzEEQUA6pNBjhh9pH2KVWaa3u0W9NeHE3x1PAtrYoFeD7bRtsp/oqqV0QiSCR2ZATag+l9rLO/rmgeika8gEb0y9ufgnOzR5SbrxgfpU2A7tHPsLJ5rYzsvaNpw4Sm4qIjgEsAmEDIFSs0wVwOIx18RHwkHj+jyJWyBvpGwUYW3KMtC5MA1YWtfrSPGnWM+LpDE5tCkgF+bHSZSa5EVfli78VjTY3QzG2dx1N34Bd2dhsQ4VkX2Acd5CjUJwk6Z25cDxXim2N5X7OvEzUP/nGhoni6Zt9VbVgVx5llwoVfY/KkOQDXUWFTt6gbeklxUVG4bac2HWYLCMdGIeMl1ndspCPWC9bov+4UUNsS66tEgRaE9pcFpimLY
X-Exchange-RoutingPolicyChecked:
	iCklUXp49DNGEHWfmk3OG3BL12SHdMTbGLPMYfjeqq9nL7WOIxnox7YFC69xzlK1g8UaMbmGzf0YIj2S5LPgBY6YkAzO5gPsAZwtkQx9dteZyeEyKBb1YjAnkWRI9w7xSGcjtPX1CYwxH7BD9iQl4hbxWduwNB4ax6DT3NmdtkNgdnVpmNYtINWOmBZPRBa+naltg65Pxzm6TQNK+1APGAgEilpnjT4QRQmgNKM5cD8G2Lj6zRNzhDT/ESoQmUkwfckV9eZgnVfQvH1ma8pBo1JiWdOQUyXQGeEFfAVxUJ4kQqkrJwTdolrD5PADGPUpb6IoofSfGpgGxlOUmI9Zow==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:10:07.3201
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a1f84e8-d456-4c1f-6923-08df5b6524a2
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BCB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB311380
X-Proofpoint-GUID: PJtSDNGgiyBrcHyIG1So_olA5KuGGqDx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX4cOw6GVlCC60
 3wjy7mhpm8xWt7jDPyB/wYCniq1rKz+kH0BzuWSwL15SwHOzcQCNGUPioPG64BLANlEa/CJOTV9
 U4QOdboTaMz1fDf+bB0xnI/nZvUX4eQ=
X-Proofpoint-ORIG-GUID: PJtSDNGgiyBrcHyIG1So_olA5KuGGqDx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX1B8CGTgEr6Cj
 2fEhI+2t5TUUsbNhP1XOhrT0IQo0qCbGBf1y5jQgXvZa4dtkar6OwdM66afZOnVyWsmsLVUYT8O
 fJYZzLnuwVnrXWMRwZJxp2ytyB6r4C+nK7Dyu8jNl8xhJvPFy6q7nbdtEg6hzc+3OX9j/8mSyKk
 C1EksRSuIMXgmD/Cvt499GOEOWPRczf8qVjFz/XPxF69xluG/4oTUown1ZrtUpLO617crpV5bVg
 B57FYuBqb68dyei+PVs+pjd6S2YbSQEfDQrEpHGUUaF0y5VoIYmTVSK4BlM7jaf6g/ZHctXpTxQ
 wx5DnenlKWbP9WjJ+hC+CnhFU//gTb1pk/CHYad/X53nwgDfoHtx7eye++YY4H/yJ4HPvnthoSZ
 J5A4fovlFtupB0oDYWDpOWPB47FM5wi7/jwIyt6dJ9UdcNp7i/rrcsBUjqG7shKDeNueikJfE/X
 Pw7jRIEqBhRPc27jkTw==
X-Authority-Analysis: v=2.4 cv=Y5ltIReN c=1 sm=1 tr=0 ts=6b227192 cx=c_pps
 a=8mz6MTC2HIKUG4doMpATJQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=1XWaLZrsAAAA:8
 a=GoE7aJhGNZcSd1BDYLIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 clxscore=1011 impostorscore=0
 adultscore=0 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160044



On 15/12/26 03:59, Elkin Cruz wrote:
> syscon_regmap_lookup_by_phandle_optional() returns NULL only when the
> optional property is absent (-ENODEV), and returns an ERR_PTR on other
> lookup failures (such as -EPROBE_DEFER, -EINVAL, or -ENOMEM).
> j721e_pcie_ctrl_init() only checks if (!syscon), passing an ERR_PTR into
> j721e_enable_acspcie_refclk() and regmap_update_bits().
> 
> Check IS_ERR(syscon) and return PTR_ERR(syscon) to avoid passing an
> error pointer to regmap operations.
> 
> Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin

Hi Elkin,

This fix has already been posted: 
https://lore.kernel.org/all/20261214093849.3877-1-a.s.protopopov@gmail.com/

Regards,
Aksh Garg

> 
>   drivers/pci/controller/cadence/pci-j721e.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
> index ae29ab4194d4..961674ba3231 100644
> --- a/drivers/pci/controller/cadence/pci-j721e.c
> +++ b/drivers/pci/controller/cadence/pci-j721e.c
> @@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
>   						"ti,syscon-acspcie-proxy-ctrl");
>   	if (!syscon)
>   		return 0;
> +	if (IS_ERR(syscon))
> +		return PTR_ERR(syscon);
>   
>   	return j721e_enable_acspcie_refclk(pcie, syscon);
>   }

