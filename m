Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540504;
	b=VX34aSXzWs6pnpSGNdGbM2pSy07P4kHMoDLtd1j9uuOsfP+DsOEbFUOE1v1+spo4wtcc
	 ZLtQHQXhkRIu8IpdsdFPTvIoroKmNhS7icnj6jgI/JgBo8BZpmoyDh3MAOLJBLtLb67SR
	 XOl84y/wUgPVUGmcs0m6hXBvDIYd60hia8L1EbQ4Gmb+fj7sxWcqURMl+MgY6TBPjBCA1
	 2LRjkHiMKgqZEFSzdBfTm07JV0V1E4QdtAgz7QrjJCVKyPic5bIKom8B2f15Zd1FXTNnM
	 V8lEli6fUY77RDU8X6AvG1qqCeLWGt9nNN1I7sjr8JyVkc9ixptv8e2bYw0NBxiWE6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Date:From:To:CC:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3ExqnPKnDXAtkbGZ6R6rdXWjgvrLPpcJwqQvhGBYWOI=;
	b=xLYWg+Q0kJju9obcvWI4D6xkhEJ/gXJ7qXnDAkEF3vgVPFHCg0Do24ivX/wfS/J3bjIo
	 MIqNIlSURMUEPRV5Hrq3ny3rCe05uChc01VhJulniM4Pd0W9gmuQqESF4Vgb8Ykv9bp+s
	 lbnfpAvp/9yVAT/iWkusAcKyzLOk4R/8msgsRkncaf2GqmcBudYajMvpqlGEP6PhrVNT5
	 sVwd5Stwh5LMbJcnCH8ApeFxxONYGP8g8WvJtX6TWoxLLz/4Rgb1asfI+/Yl4k9NxL4Ic
	 o/NZP6I0Olm+1hCRTL43+itJXbqLvmp7EvbrTd0V5raLnqS4TmMiF7CNZdWcoHVqHOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="XT/Ty4Mj";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=W9M2t1Gk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87711606A31D;
	Thu, 17 Dec 2026 20:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87711606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=XT/Ty4Mj;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=W9M2t1Gk
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BHKWNq13480718;
	Thu, 17 Dec 2026 14:48:10 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=proofpoint-05-2026; bh=3ExqnPKnDXAtkbG
	Z6R6rdXWjgvrLPpcJwqQvhGBYWOI=; b=XT/Ty4MjTUp38xu3hDVGPmkbvcX6qK/
	3MiQ+1pFiMqzHGW+ua0DgZVIe0/OPbxOUC4ZrsLMvmo67T8+4auPTZ6+MDrISXE6
	p1VijlTjjtf/tG3G6ymU+o4OVx5wjC9mc0+iHpmsSoAxIE2yPsq40aHPoXf7SdqS
	7kGF20u9vL+7ldocQYR1zB+gF8ZgWrh2WnkDaH92IJGgfNdomUyL14V7wHd+j3jJ
	idFiCY/x4jIWrtCsktAHMqR45gLFL/bmp8FN/67vvtHm41SMC0If/OhVFgeYnGfr
	IKwWcpnZLE14LgUndteKZyYZHbBf0sGXdbjuvGXXGb7BG1f11qMw5Mg==
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010037.outbound.protection.outlook.com [40.93.198.37])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jmpuw02bk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 14:48:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NeAEx6kBQOipuazE6INz7mkgqG3uVO8+jA9OqlYCmpUK8ra7BJaVaixnBx53OpX0UUhphFR5C25nwBUtDl4wmQHrHrjK1lLPXMR6uWXLQW1/ihxn9KK8KWWbN4eZdAUGgJXolzQIf3RDDcHFSKqBkJXE2C9FoMLa2lQ+A4SzWurbGHyzzGDpTQ6xwrgvVuCF8ShUbxgiYWXc4XU8IqUDN+izCaTAhd1bDDjgbMiDSabZDKgqABZ+cH+r50vsdpR2gF/UdzXRUPRb1qAOgR9QeqXj0QbMR1QnCOYgFfz3kB9n+bcJOf2WIEDZ5+3MJiCX6N0T79F+S16kNUvz/OVHuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ExqnPKnDXAtkbGZ6R6rdXWjgvrLPpcJwqQvhGBYWOI=;
 b=pHx5RJ9idaIefnW02TqJm2cqKuot1Oob4xBXPlA8M5KO1dVhUiv1Zj1Ae9xZmID+8A8JmXep8WV8ICdp05CF1Jh16R2trbgQVKyCrg476j6dOqSP77ifm+kF/Oq9wJVqfCu0vSrxu8qlwQh4djnPt3wYnRe0Wz70IyGo1lufxtdXZWKVQ7EYYaYKLLmUMTLUye2dlqfo9nKpfdFpVIJj9nI4YyyXobS97DPBMxCq6BipQ1wzRstDCDsscrfefc23Av2bxiTxvRq3pQc+vfPmdS1wevlE09ahmpLcwX3escvKmzeW6kjPhllRhHiqM9jCMp3GUd9ZUeNeWICqun/I5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3ExqnPKnDXAtkbGZ6R6rdXWjgvrLPpcJwqQvhGBYWOI=;
 b=W9M2t1Gkfgg7G7N7wmyGscMG/Ifp4eRgsqsbqPDr3pK4+jJl42CDqu6AVUHsANLWhIE+Z+O8H5jEQnfv9fSqa2/6lG9tN5s/MTl/KmjfOrUDAHxJwHL1uaEnAcWS9GKDmTqNvbVY9chiBFNDYkuWSba8UhQ0rXx5Q9PvpaMBi2o=
Received: from BYAPR01CA0043.prod.exchangelabs.com (2603:10b6:a03:94::19) by
 IA4PR10MB8422.namprd10.prod.outlook.com (2603:10b6:208:561::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Thu, 17 Dec
 2026 20:48:07 +0000
Received: from SJ1PEPF000037AB.namprd03.prod.outlook.com
 (2603:10b6:a03:94:cafe::47) by BYAPR01CA0043.outlook.office365.com
 (2603:10b6:a03:94::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 20:48:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 SJ1PEPF000037AB.mail.protection.outlook.com (10.167.244.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 20:48:06 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 14:47:31 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 17 Dec
 2026 14:47:30 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 17 Dec 2026 14:47:31 -0600
Received: from localhost (uda0133052.dhcp.ti.com [128.247.81.232])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BHKlUPl3121692;
	Thu, 17 Dec 2026 14:47:30 -0600
Date: Thu, 17 Dec 2026 14:47:30 -0600
From: Nishanth Menon <nm@ti.com>
To: Kevin Hilman <khilman@baylibre.com>
CC: Yige Jiang <yigejiang86@gmail.com>,
        Santosh Shilimkar
	<ssantosh@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <linux-omap@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH] soc: ti: pm33xx: Fix nvmem reference leak on every
 suspend
Message-ID: <20261217204730.iw4clkc47tqdfdox@unsent>
References: <rc-300c-20261202-vc-291-a46a1ec08f4f@gmail.com>
 <7h1p7flut4.fsf@baylibre.com>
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
In-Reply-To: <7h1p7flut4.fsf@baylibre.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AB:EE_|IA4PR10MB8422:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e0a7f74-b072-436a-64c6-08df5c7f0d8f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|56012099006|4143699003|5023799004|13003099007|18002099003|261028144727099003|22082099003|261022075727099003|261102123227099003|261026121527099003|261021123027099003|261022105027099003|261009223027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6AtoiSTPcjzBvf15wXkUCdxCxR6cJPnBqy3gl65NpcR+D0kpTaA1dR126AFVXbNasvhjL9WwPvxeJMlSa7NZcL5nCWYHAztOiicns0ftDWbu5UYb0qDopLGu3HM8KgVDj7TkSR8mdzseJCm9n0gtRqoo3pnBgYH5N/vZOjZIRLnRvtQcO2a/K6QcdCfJZEKof0iMhf4u3jR2TjtEPvlwUpnaBnEY49wuKkCnC+SbmLArEVwMUVK8v9MDdegSx+Xl9q3tRbb9M6COwslPKtMblxfc56gFQFzqYiuiVENis/5QvSS5ciQkzaQQStImyKmz1lGVO1nI9J3nuQEjCvS1lUgok75odFZpbadqOl96VEAJXsWB77YCbxOzgkiogVB6/1V3ckHVsD3Q2yTdffC73+doAL+usaefFdVIpTJ3aF0dN4XR4CRfg40qIcrrTkywRbNLD5dqsN4icbuj2BmZkh94iD5ZsUeSABvpirs5ftCnHYbys3RvryHGc5UdGVb9moUGmbHSDkuYQX0SJkCnhdF7xXVboKdK9ROzXTpJtkfe+ahojvv+Ldz3Hy2e2lTT1r7yKWyGeXrdEcSQ787p0HiqMufhEP44jjWJKV0tggOiXV83q+z2grJwd54ZIn6fgkOMn79ogmaWDF3sesNlU/6OkAOw2P46DIbN4J6TNfiEwMhz/37cEv3M/4yWSqRFuB6wRDtVhnROW+T+EjBuqg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(56012099006)(4143699003)(5023799004)(13003099007)(18002099003)(261028144727099003)(22082099003)(261022075727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022105027099003)(261009223027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bgyxF5Oa/3hT1uiznYPIxkUqZjpYBfrRFcWY6BLrb5U3Rymnb0UPmiMGwvqXfMrBQp4JM/CVPTYP84XATrYWIf6yZJdaCQ81TeCQsopTgJcHWe0NUTljy+yAqp6BM5ozorjJb/LJrgj37u4ueIMYNtt6+tCW96ZUKc0226Vd1EwlRdcpSWWCIf2ARxbvI7ZRpIU+0Q2QfzxkDLKcQYk2iS0XDCmA3tB/1iPtsyZpfmL/1yu/eWWB29mpwi7Vmn5Jg3X+IP3McMww0BBLn4ykQX6z02WptVkuxsHLYcZMFvPIRUkbGV96vwasDqNw2rBR6KSsxloaqvHRwpvWeoR9hsMWzghpnEIKAbbGK51yVoXnsOjQpCJpE/JIfsG3ueCJ+Oa9oWgY96XVAMtupIpUh1V3J7MNjZalxGH1bBOUxkLXEDdz2li1Aya3sI6gv1pb
X-Exchange-RoutingPolicyChecked:
	SxE6vsxVLKbswawQT5iQpsOH0jDNzYaODa7JXox+p2ezeTjuWGrM/lMC3xwSWF5iBDjYSQa1OqFNXJYXybO2BewyGfWQNoLzt/UYsMr2S2vCo7D5ZAxK7vYTaOgFjbrVGheznKBWv3KyyjboZ4JG+fJ6TQl8GaLJJh4zn14cYzWlfG0wesGwV6bvPs1IMfXHe8S0RdJAMvNjLLlunXsMfIqFa6Q2Go+0IEADxyD5wICqlFuB6oV+vwAB8DItvr9g61sg4aKpKWl8KkbavWpNoCMeeh6JVDdzHwoiGYjboFtUMy+y0vWIj/jSp7v3pEN5/lXzq5ltH8bJvgSCzAW10w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:48:06.6716
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e0a7f74-b072-436a-64c6-08df5c7f0d8f
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037AB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR10MB8422
X-Authority-Analysis: v=2.4 cv=XeccX455 c=1 sm=1 tr=0 ts=6b244a8a cx=c_pps
 a=HozCXiP24e1PxqS5ATOdRg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8
 a=pGLkceISAAAA:8 a=IpJZQVW2AAAA:8 a=apt2EJ2BS4rziSdAIdkA:9 a=CjuIK1q_8ugA:10
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: w0EMnCAB7hA0ToOQxkL4sui3I3-fb8G8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfXzmgXTIsnCWy9
 j/1fbLtEGpCx1Jf8hAXZKenWRUFMaO7t4k8hoPefG2HETrCAhp6kmZhpXmXzHoFv8ttB9Uoto85
 raSUfu1iq1ds3XI3SX/pGejNpiK56KQ=
X-Proofpoint-GUID: w0EMnCAB7hA0ToOQxkL4sui3I3-fb8G8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX/FMW+lX5Ko3y
 fqc+Dp4N8epz1BuJIt82Yc5cUfkz0zrpz21LWqisbsYtl08n5GL+KAUk2HTGl3ab7PnA12HaEnV
 dGs7hWPIgrJMGU43aIq2KURz1tTLBj2EkBnEV1twJIOU0OueqSc3dr4R7UIwic4Q94/cNJv1NfR
 YF342G6u9kD48on+7XNw259KHZNZ6uq1hyuC1SlNPm3SDW2fND8lH8icFqkXLa1T91JAgon05ie
 1OKKjG2/4wxghtF5tsfw31XIpzT/CZMzylyE1WIu8SLAhGnD+AIIACzbCqXo6S1955TuhX7G/q7
 /Uus/xjWqPU4fxFWeBcmkyjtGwgxPB2zlgBRxAztgdd8nTDYx7z+h2EzNiZ2FSf7kTgG9+i8fCe
 1FewulRd/BdS5arwqiVMgqX5ck2VAWFrMKXyH9vYLmu3tSZgoapDL+pkC9a52FWIR4Rqbu61iuP
 i3WdAEADP3i09m25l2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 adultscore=0 bulkscore=0 lowpriorityscore=0
 impostorscore=0 phishscore=0 malwarescore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170082

On 08:45-20261217, Kevin Hilman wrote:
> On Wed, 16 Dec 2026, Yige Jiang <yigejiang86@gmail.com> wrote:
> > am33xx_pm_end() calls devm_nvmem_device_get() on the RTC class device
> > (&omap_rtc->dev) on every suspend attempt, am33xx_pm_begin() does the
> > same for suspend-to-RAM with off-mode enabled, and am33xx_pm_rtc_setup()
> > does it once per probe. Each call takes a reference on the nvmem device
> > and on the rtc-omap module and adds a devres entry to the RTC device,
> > which pm33xx does not own, and nothing in pm33xx puts them. They are
> > only dropped when the RTC device is deleted, so every system suspend,
> > which root or a user allowed to suspend can repeat, adds one more set
> > until rtc-omap is unbound.
> >
> > Use nvmem_device_get() instead and put the nvmem device after the last
> > access to the scratch registers in each function. A failed lookup takes
> > no reference, so the error paths are unchanged.
> 
> Reviewed-by: Kevin Hilman (TI) <khilman@baylibre.com>
> 
> Tested on top of omap/for-next (v7.4-rc1-34-g7f8780639fd8) on an AM437x
> GP EVM and an AM335x ICEv2 (omap2plus_defconfig, wkup_m3 firmware
> 0x192).  Over five rtcwake suspend/resume cycles,
> /sys/module/rtc_omap/refcnt goes up by one per suspend without this
> patch, and stays put with it, on both boards.
> 
> Tested-by: Kevin Hilman (TI) <khilman@baylibre.com>
> 
> @Nishanth.  This file touches pm33xx.c which is under drivers/soc and
> maintained by you, but is really about the legacy devices.  Should I
> update MAINTAINERS to add this file (and wkup_m3) in this dir to be
> under the OMAP2+ entry?

Kevin,

that will be a good idea.

-- 
Regards,
Nishanth Menon
Key (0xDDB5849D1736249D) / Fingerprint: F8A2 8693 54EB 8232 17A3  1A34 DDB5 849D 1736 249D
https://ti.com/opensource
