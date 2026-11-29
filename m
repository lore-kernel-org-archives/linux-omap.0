Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795930487;
	b=UXPx3+XJGElk87g9/W3LvkMlg+KGGd0y9PIP/7tbbKsavQCK7KTSlnFqFKkhDPFEp3wK
	 A16ZOnSbYOu7A4c4o6Paqab7ZmqSIwglHPMzENpUPRC/eKll/MmdYfvKlvNGewwCDppxK
	 KToDFGMYoWD7piRICZtt9OqnC+w9nS2V6+lMgFubteZ7fiLGujVuBtQued/9QtssAtcsL
	 DHrHhHDEF7Ci7yUAgJmWO01HPqxQYqrrecs6D1Qr32ndY3E2cTrMLCSIfSJktX2LrWJzE
	 d4U6BP4uFp/MFZavF39ornP7OOUVvnjHf+6krvNPF9tqZZQf56R1AJrkga//cWId2FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930487;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zhmsLx3ELl1jXdwQrUgW8IhLQUJ7F0Ifm3K7uvCWWDo=;
	b=GozMy5m7cjWFzGbxm4fX9ljon6d3iR7vrLF9/6PF53cApGDtbhd7IPxArl2JUendLAQx
	 4H+qlIRrOn2Mq0T4vnu+/agSdiLo4SnKswnGYgpM4Kyk0+U1y0JI+ieVCJIiym4sfhwpL
	 /QKkOTL/Ac3HNYWGBdACXerFhWIgXXPsTQZKDXNEwTRqDVmt/lrsmZL/bI+IsJMEwHMsx
	 RekLRGrTZYhVs0ZQEDHmmy5U04fx5xDE6OeodMHIDw+Pr7WF2W1WxKOS/6LzM+Nzzfk8k
	 y3SpHPYAz1i9pRT37j5p1mdmFMAdKJYEds5c38cr7PxbmO47Y0n4WlOtdF2v1mYu6ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=OGMmI2cG;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=eST1PmVI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAA4606A323;
	Sun, 29 Nov 2026 05:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAA4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=OGMmI2cG;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=eST1PmVI
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AT4KHT42057448;
	Sat, 28 Nov 2026 23:34:06 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=zhmsLx3ELl1jXdwQrUgW8IhLQUJ7F0Ifm3K7uvCWW
	Do=; b=OGMmI2cG1fk0AVUfU4ILbFJd9mO89uwRP31TDorMAkxjNRyUfeymNd9g7
	JOgm1nwPdGfS1K3uk4cTgErxyWN7NJgJOlKD6MtbDEoGlQENpzUrxoGSHUXZLdCC
	I+Q2/nzYWFE2lAS2YLpseDmgIOl2c9uhHL0E26MFGrzQ6e0Xd90mMtliDnUbUNO6
	vrsQm8E84gCzctYAdte9pgkEkad3kfDePMWD0W115vILqznavdA/2wpotkhlAbho
	jJti7YJQ2bNtIBx6kaR1t/H6k7MpDl7CAGScc6PDaGz2PMygl8OINxAlhNlflSkv
	9Qf8ixJoqXYz/l/73/GOjcEQni5kg==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011025.outbound.protection.outlook.com [40.93.194.25])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j7rrhbb05-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 28 Nov 2026 23:34:06 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b9NB0Mx4qoPflXqpXrEucInwZMkh14Aon5p7ZJ8ROdGNa9qvhOxJFK+VqhstV5hN1jTF79GV9HltjtPHEjCk1F3E4s0jgnZD4JEHlrplUBBj0lxzIuCHtLGBjV/s9E8y0nAVcSuFBR60uj4p52//sbzPM54iXfYMeCfbvtiR+sMMVf0amKrpQT8g/vBcN1UxjILXrr8JhRjcwcXgJgw35m/A6tF5lW/507sm9pqNeLS0Muw2EULD3czjNDuGvpcVIxk+1ymMLwcHUcdIq1NchhElDCiFgiy+iyAT1W+p8hn2Ix8GLW7RaEa2WH6sohQCi7c5enimjbHtNbIbITLQlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zhmsLx3ELl1jXdwQrUgW8IhLQUJ7F0Ifm3K7uvCWWDo=;
 b=VVYoaViLqKsEOn/YVqwqdqRvunACrBkxdUzlrnCfd6wS04o86Io79LMlNSUlryuRRPD0DVI5z5Kch8HpIHAcJcK4HSBQR6aNOlgKbDCpvyzmJbL7MJ3wLZ1W5/05kU/sC81Hmmpori5iVb36cR8BSB6p4ByV9+FLOtj0y3vbNweOUiCB0SyzmnXR0Lv8sNXHa0tzq/bXlQSJ/Xv2mMnBvduaWiMgg3TmgRoToe0Dg1Qqm40n+CqYwuSPD0KRxbCTOUKTMTJe9v6k7OUO6BDfqc1Y7o95DhuicYBaeIJGPbeRp2nb73srcIwacygA4R466jD9rdpfwQMHTaCpz8FFtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=se.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zhmsLx3ELl1jXdwQrUgW8IhLQUJ7F0Ifm3K7uvCWWDo=;
 b=eST1PmVICVVH1Crfp9aOZTsqIYbXSE16SlTgmREDokilbc1lQ2YyIpgps0Dg0HYZCyaoYIWCoyTHJj45qWYrdzudAdWpLqnLXzetRDhQQWkPQjofRjt+dPce3NUfNqvJLTtSmpHlFCqHPjWgCfrs0OzC/4VOGDwARWHtkg0+v+I=
Received: from SJ0P220CA0014.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:41b::22)
 by AT6PR10MB567615.namprd10.prod.outlook.com (2603:10b6:170:115::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 05:34:04 +0000
Received: from MWH0EPF000D894C.namprd05.prod.outlook.com
 (2603:10b6:a03:41b:cafe::9b) by SJ0P220CA0014.outlook.office365.com
 (2603:10b6:a03:41b::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 05:34:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 MWH0EPF000D894C.mail.protection.outlook.com (10.167.249.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 05:34:01 +0000
Received: from DFLE207.ent.ti.com (10.64.6.65) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 28 Nov
 2026 23:33:20 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 28 Nov
 2026 23:33:20 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sat, 28 Nov 2026 23:33:20 -0600
Received: from [10.249.128.25] ([10.249.128.25])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AT5XEEa2728849;
	Sat, 28 Nov 2026 23:33:15 -0600
Message-ID: <9310fca5-5153-4edb-afd9-aef25577861b@ti.com>
Date: Sun, 29 Nov 2026 11:03:13 +0530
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
Subject: Re: [PATCH net-next] net: ethernet: ti: davinci_mdio: enable MDIO
 manual mode for AM62PX
To: Bo Mellberg <bo.mellberg@se.com>, paul.louvel <paul.louvel@bootlin.com>
CC: Roger Quadros <rogerq@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        "Ravi
 Gunasekaran" <r-gunasekaran@ti.com>,
        Thomas Petazzoni
	<thomas.petazzoni@bootlin.com>,
        "linux-omap@vger.kernel.org"
	<linux-omap@vger.kernel.org>,
        "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>,
        Pascal EBERHARD <pascal.eberhard@se.com>, "srk@ti.com" <srk@ti.com>,
        Vignesh Raghavendra <vigneshr@ti.com>, <s-vadapalli@ti.com>
References: <20261125-am62p-mdio-bitbang-v1-1-aebf1f5fa3fc@bootlin.com>
 <DN57K7KTZK8P.1M20MF8V8E3U7@bootlin.com>
 <8efc9453-bb4f-46f7-94c5-a3215b287f84@ti.com>
 <DN5VDKIB939X.2SRX526HPDGH1@bootlin.com>
 <GVXPR04MB109957D2343DA52563D3EDF269A412@GVXPR04MB10995.eurprd04.prod.outlook.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <GVXPR04MB109957D2343DA52563D3EDF269A412@GVXPR04MB10995.eurprd04.prod.outlook.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000D894C:EE_|AT6PR10MB567615:EE_
X-MS-Office365-Filtering-Correlation-Id: 52ed3a44-c462-43b3-2c6f-08df4dda5ff4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|1800799024|23010399003|4143699003|6133799003|261009223027099003|18002099003|22082099003|13003099007|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	yMu5ufvkDdkHTDsaTHroyJKf4vA8IpeHhpgml/B2KS4hxygCzGjRuZbTWQLIaZKehmJ4DXdH19TAYK7KrwePW8nKjkHXU9AH4uwO4s5KXjJ/de9cG3NyyGyKbidYrGJNC+FCDZt/yAmJAY/+8hHFQ3ZU44+0KoR/yfbk5uci0r+ZyOk4Gs19gVNC/RxRQl2GDNragPiP1ZGtQt3NVbq/XPi+GiAplfOLhOlAi9qUEUTLIx7NkiZ0UNs0tgj8HC6AWy16Vz+P9IhY5dcuxD2ngoZmbj3j2Bc3rITt7SCUA8P840HkzzyaDvL6xZtFLKX/y2yRm0xT8/fCF9BdYWf0gedNpdzcBTITiUfJVKOfiDz6Deab5zPy3yrK/Ho/LC+4gMwpNnoKkZlk7HCrY2MmaYB8LJlCDoiqPrrspmmYRyV+44VXapwFQbJa+0mcwKc94oOZZLIyL7K0qWqzZL5Yl04Gx7y7ZVITpb1JnH4H82OGOc8aXXob5I0GaqU0Aw002xb/3snS347Q1Us2rPUSfQCPpDbkzYUtN8s5RqCG1HWXWtnjSASWCQtaP5xrhl7v6mPo0iay91shxx0WkZszPtIoEEstUYF/DVje/BHdHpbS7kgdKeoMN0p5JI+Vpa/FmxIRiateziRRIW9/+HYzQ2qhesLpsPVd4/tkmfUMXFk=
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(1800799024)(23010399003)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(13003099007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JE0L0eUNfyr2wybjRE56nrRD8t8rS5eQWd3iosB4BuVfO7Pacih3CXmoaTlRkFEAYpcp2+24NH4LN3l8mIdCu6pDPJ7FnZBA0gkThTejdQ1zC2ZpX92XC9z0sCTN1K+70OuRybHjAGIMTSciw3YoM6B/pdjKTiSo5mTm1su92lIGsv6CHgXTJOiZicNRdt9nQTK5VEp9L8pp0xhQeA0czJ4YRrF1C8NZMToGlHujbltVCA/AyREnOSIJz6+qrGOkj9WiBPkLt4tCCOVLrbFtloNvNC+H6xqbp3PXFWUzLktNhEMEQHPPg8po/dbEF1uFkOygPFOIE24iX56PLDK0eeoqpiTdCnCdIMKgzA2DGOCvh9ckAWr96dtnEqJqujadAms9R6C4VTAKVDPTyhV2I4vABHSotV6KcA7bMB35aHmZG8HAJXURakyc0GFctIHR
X-Exchange-RoutingPolicyChecked:
	nQvoGw0tNJf7GFbDSdkwGy/leRQEZCJ00o20DvYXMmo1hLUpq4XKGAlsUmB6OHO7bkUgp3Y5ktSuuYh2b1BtQBmkcL/hkkUaNqIjY/+MP9cY8pEXFOruuOsJKXeiSzIigD8SxGpsMwVBB142NMop45jvausfxPecNAi4lbcvlzlbjjkIIOmsFfIP/HoEYS/PrZOfKVtbu5+NJCMHhFx73Fe2ZOUUBx1WadpYEjrNX1OGn0afDQMbknSb7BOW8WLUshWqGfAqlYGeY0WOhn+fAZTuCGzKqGJe2CixgV1CnmE+1peQvWLrhtZUUWRO4FYSYcFawNNyDKnE+2vuU9BGMw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 05:34:01.6655
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 52ed3a44-c462-43b3-2c6f-08df4dda5ff4
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D894C.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR10MB567615
X-Authority-Analysis: v=2.4 cv=Y+ZtIReN c=1 sm=1 tr=0 ts=6b0bb94e cx=c_pps
 a=YlG5uxA/pALHGIum7WOvew==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=g4MVd-c6qssaj8SSsDwA:9
 a=lqcHg5cX4UMA:10 a=QEXdDO2ut3YA:10 a=z2U-W3hJrleVIN9YIjzO:22
X-Proofpoint-GUID: xjlnN-URNSairIDEmpfFv3R10F6PHb19
X-Proofpoint-ORIG-GUID: xjlnN-URNSairIDEmpfFv3R10F6PHb19
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAyMSBTYWx0ZWRfXybLa4+E8wNDf
 L3o4FXvrtgDhoSpNOfL9nEdfEBSX81I1A4/1PWXqZiVtW6jcnAFS7jk9wAvzkVFZYpgIboRsfdl
 4YrIxxX5JKhcFFbd8Ro30lyfAvYaVOLE7qsYbtEbDJcQC0XFj1FjPUIlcfJAIfHKww51HiNx8tv
 4uhvwt7mNBz9LMGxP6Ye4pwW0FbO4BAS5rOayu1r2KBr5M8yvPi8mj9X++Wl69E/R5Hi1eTVYEL
 PdPncpJFtj67j9lXO0DMrksoSRv79C1TJO7AohcTjFtJPuKShSYoa5h+RBIidB4YZ5+i1wAQokn
 lpkaWjUAF3p66p01wQIHIL33g7Ftgl+wFQpodo15MLCEkEOrWpYZpG4lP7Z0qQXz+ou8277foj/
 0sH2hxR4Vq8gCXndzFUO7wCuGYke9V6on+2tr29fLsaSWR7mL3GfRK7V5s0R0ES5FPMzbJ/aD58
 HGSsWUkzL34O68WcPEQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAyMSBTYWx0ZWRfXyPfxMPn9/YbF
 p+9E47/L3VPQxDtGLX+IjgWLTCRkT/20dycr+pZVUxwWvvSDR7hs0BDA9ul5jCRWH5fNMV9ZYOk
 ydTXIjMU3lIpGHiqCftKueHeH1ksFQ4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 impostorscore=0 spamscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 phishscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290021

On 27/11/26 2:56 PM, Bo Mellberg wrote:
> Hi Siddharth,
> 
> If I may, as one of your customers: how do you propose we move forward
> without this patch? Even if your possible explanation below turns out to
> be true, you have not provided another workaround for the mdio-bus on
> the AM62PX.

Since it was concluded as 'the fix' on the E2E without providing any 
details to allow TI to debug the issue, I find it wrong that you claim:
"... you have not provided another workaround ... "

To provide a workaround, the issue needs to be root-caused and this 
wasn't done at all. A guess that the MDIO Errata somehow affects AM62Px 
SoC seems to have coincidentally addressed the issue, due to which no 
details were provided and there was no scope for further discussion on 
the E2E.

> 
> I would gladly remove the Manual mode that we have to run now, but
> then you have to provide another workaround.

Since Manual mode fixed the issue, kindly carry it in your Linux tree. 
We at TI will certainly help you root-cause the issue and provide the 
proper fix for it. However, it is incorrect to push for this Manual mode 
change to be upstreamed just because it fixed your issue, given that the 
Errata does NOT affect AM62Px SoC.

> 
> I suggest to keep the patch, for all the other customers out there, with
> a comment that it is temporary until a better workaround exists.

Such patches should NOT be upstreamed because you are claiming something 
which isn't true (AM62Px SoC being affected by the MDIO Errata). It can 
only be present in your Linux tree or documented on the E2E until the 
issue is root-caused and the fix is identified. For this, we request 
your cooperation on the E2E where you help us recreate the issue and 
share the boot logs and other debug information.

Also, please do not top-post on the Linux mailing lists. Kindly reply 
inline and we can discuss further on the E2E. I look forward to your 
cooperation on this matter and thank you for your patience until the 
issue is root-caused and the proper fix is identified.

Regards,
Siddharth.

> 
>>Hi Siddharth,
>>
> 
> General
> 
>  >On Fri Nov 27, 2026 at 2:24 AM CET, Siddharth Vadapalli wrote:
>  >>> On Wed Nov 25, 2026 at 4:08 PM CET, Paul Louvel (Schneider 
> Electric) wrote:
>  >>>> The problem described in Errata i2329 also affect the TI AM62PX SoC,
>  >>>> despite not being listed in the following document:
>  >>>>
>  >>>> https://www.ti.com/lit/er/sprz574b/sprz574b.pdf <https:// 
> www.ti.com/lit/er/sprz574b/sprz574b.pdf>
>>>>>
>>>>> Add it to the structure that enables MDIO manual mode.
>>>
>>> Internal documentation clarifies that AM62PX SoC is NOT affected by 
>>> i2329. Therefore, AM62PX is not listed in the documented on purpose (it 
>>> is not a documentation gap).
>>>
>>
>>Ok.
>>
>>>
>>> While switching to manual mode seems to fix the issue as described on 
>>> the E2E, the underlying cause is different (possibly a PHY issue that is 
>>> exposed when using the Hardware-State-Machine, but is masked when using 
>>> the Manual Mode with Software).
>>>
>>> I believe it is incorrect to add AM62PX as an affected platform given 
>>> that the Errata doesn't affect AM62PX and also given the Software 
>>> overhead with MDIO Manual Mode.
>  >>
>  >> Regards,
>  >> Siddharth.
>  >>
>  >
> 
> Best regards,
> 
> Bo
> 

