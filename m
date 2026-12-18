Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606400;
	b=1f3jCf9l8v9E41FyKMl79kmvQ2K9vomidE9LDxcHionDk1HeXBj1YHaGXKHdOpFwcbkp
	 DsqGCrKIzpp14glkzCyrXfG5EssMCmMl3Tay0s5LfOnQfUj6sgVopONkaurkuFBzn57KK
	 mDpIaVGg2tSSQol5bIHPzwOvloF6ZZ/yyCApB78Xl6OT6Zibzos1MhL3w9Xa5cijsEwHQ
	 B7Ommt9hmtI1YBNRTK/08+0I52N6lvJ61egOluuMEg+ILR5G7rrCGc6KZtipCFnW/0iUK
	 s9C8UNgsNTLFwet0G0YisESGk1blYnhZSXV/vHLxT56ls7YqJ6qwdMIa8rWzCfzGTNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606400;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mgB5OX8r3cIUqNICnhWJqe2iHBAnV9vXfr0Y/GqEAfw=;
	b=0f8o+QC53hkLKp5sv+BQ5UwCbEQ652pishaZD1IbY2UZSdXwb1jkXbBB/7waH7BmqohP
	 LvSjX/kxjhkdy3qzYjG661RJG0PCb7XhFD7iE2T5oiwcZjA1pqxHxFmJUvN8cr7mu0vOA
	 IoXHdAEJZJkrWriIoo6iozSWVJ48sSwcQAb/UVV108VbM1LJBjjJnKbRIdH92uqIvDX9n
	 BM6LBLtu3mfplI7v38fKB54PH0Z6VSCEqMgRehXBUxeiyS8Rs+sv7it9nK4bfn04OE9Vp
	 7lUqpLEbm5APNqICY7n4vjKsWM28MrZOeReP/gKrW8IUf9XCRUUBnyNKP3O9XvRfw9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DkaPKrAG;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=AYZe1gUu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4C6606A32E;
	Fri, 18 Dec 2026 15:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C4C6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DkaPKrAG;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=AYZe1gUu
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEeVsS1035837;
	Fri, 18 Dec 2026 09:06:24 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=mgB5OX8r3cIUqNICnhWJqe2iHBAnV9vXfr0Y/GqEA
	fw=; b=DkaPKrAGQZYj58w+cvhR0ej6ljtv/ol1Quvj6qXUMb0a82hQHLqPrcHbR
	jnGJRO2HbwIOCIwqm63oKofOXSWJQrDklQPWTaX1FnyPlyOslZQb1BlBaGUridyF
	DHOTqfa700Aw2BxEHLYYQ42V57T71aQsQm7sbDZoPv1SEC0Iy9BZAYaMZLpTlolY
	HQHaAxa/QrgeEjBtP6bOr87RLAtn8VFKs358UtHXsiTEFteE5MOYGV3LZNn/uMHi
	adlBHoFgnT93I73Ji0gCRTfMNazYcbGxNZmHKCpLzemIoRMYxGdFm3W5BWc6KT1H
	aMYLwR5Aed+QbhR9PvKlx6M0IiyqA==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010015.outbound.protection.outlook.com [52.101.201.15])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jmtrpkrax-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 09:06:23 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QUnScgvlsmwG0Y1Ts44uGRu0KNS5oQlDzeogK/DV8LUvZ8HbZQ7mRaCOaYqq4h0yZ0aSJwam9E38uHtjF6zQ/MqmcHgI38pP9yGql6YArfxOuEkgYsJiX9BPpZkuIvKQMGAIAIIN//Hrw1pr+Ri9NAIQWhPtRQ8fstpKMByhi99/vgpnJUtDsmPF95Pax4JAxCfXp+JNo8XK0MZYxJhz65arxXKCh8l11wrzfVPXudUXotzUghugRfJzX+JKdbg402lCaXjbcWbFdTPYZxcHGz2+TXkrCnZo4eWKN8qL4IxyzUk46MwFWVbf/chOANxBR80oC/aCsYlpisUAmPm20w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mgB5OX8r3cIUqNICnhWJqe2iHBAnV9vXfr0Y/GqEAfw=;
 b=tzP71/u7mgF3IMA9/kOYw+5qeTZUjSuAKMQmc2u9sBk+/ZhFyHux0tB5laKUCKBuqAbOKnqWrVIle5KR1RzDZOCyKC1Ffru2hWqedwO+RHzNH7FNeTRStFlf02FyLzASRK/Zkc0+b/qMa4IWpto5a7PZA6xFV7xjDy+XVk56/W3R2b2PKPJchJrikAqU0Z8eXgroBTUNv38gAZXKKUNtO42isHtQV0LCx6wBB18mGxa/NTrO9ymRvZHuFZAcaVnWfJhm2usbYOGLVY3dmwQIHeYBFhXhUf5stU2Wv/9p8BRn4uR3bcW5mYuaLYyC521ZvzYryM0KO2RK9w84dY6HaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mgB5OX8r3cIUqNICnhWJqe2iHBAnV9vXfr0Y/GqEAfw=;
 b=AYZe1gUuwp5gGZnD5aUADG7ClzyweuoMaUQO0JtpYuMv+N/RXfeG56/yIRHrRr9f8SIYs1LX7c5nBLnHuOza6sNVz1iE38hrkid66SHepMBJBHKV72RzyemOyri9lQf5av+KECRKzVCi8HyUSs/RJEX6RMf4EQXRyO6PcdfjjCE=
Received: from PH7P220CA0094.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:32d::30)
 by CH3PR10MB7210.namprd10.prod.outlook.com (2603:10b6:610:129::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 15:06:21 +0000
Received: from CY6PEPF0000004D.namprd03.prod.outlook.com
 (2603:10b6:510:32d::4) by PH7P220CA0094.outlook.office365.com
 (2603:10b6:510:32d::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 15:06:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CY6PEPF0000004D.mail.protection.outlook.com (10.167.247.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 15:06:20 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 09:05:42 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 18 Dec
 2026 09:05:41 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 18 Dec 2026 09:05:41 -0600
Received: from [10.24.68.238] (uhda0492258.dhcp.ti.com [10.24.68.238])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BIF5avQ3740187;
	Fri, 18 Dec 2026 09:05:37 -0600
Message-ID: <61acaf4a-1156-486d-a49b-cf97f4003b86@ti.com>
Date: Fri, 18 Dec 2026 20:35:36 +0530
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
Subject: Re: [PATCH net-next 1/3] net: ethernet: ti: cpsw_new: bypass ALE in
 promiscuous mode
To: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
CC: "Stockmann, Lukas" <lukas.stockmann@siemens.com>,
        "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>,
        "lgs201920130244@gmail.com"
	<lgs201920130244@gmail.com>,
        "davem@davemloft.net" <davem@davemloft.net>,
        "edumazet@kernel.org" <edumazet@kernel.org>,
        "pabeni@redhat.com"
	<pabeni@redhat.com>,
        "kmehltretter@gmail.com" <kmehltretter@gmail.com>,
        "haokexin@gmail.com" <haokexin@gmail.com>,
        "kuba@kernel.org"
	<kuba@kernel.org>,
        "ilias.apalodimas@linaro.org"
	<ilias.apalodimas@linaro.org>,
        "m-karicheri2@ti.com" <m-karicheri2@ti.com>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>,
        "mugunthanvnm@ti.com" <mugunthanvnm@ti.com>,
        "grygorii.strashko@ti.com"
	<grygorii.strashko@ti.com>,
        "rogerq@kernel.org" <rogerq@kernel.org>,
        "linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>,
        <s-vadapalli@ti.com>
References: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
 <20261203080514.577407-2-alexander.sverdlin@siemens.com>
 <64474f41-6ac5-4286-91eb-9dd6557dd5e5@ti.com>
 <44ef746546e738eaeca26e7b1cfb3860d25261d0.camel@siemens.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <44ef746546e738eaeca26e7b1cfb3860d25261d0.camel@siemens.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004D:EE_|CH3PR10MB7210:EE_
X-MS-Office365-Filtering-Correlation-Id: 8680975c-a366-42bf-cade-08df5d187933
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|22082099003|18002099003|10067099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261021135927099003|261021123027099003|261009223027099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	XP8CycWv6u6lj7CjF+Km0kIG/xXQqdsY689EAd7Th/v1ttWeUP253ru/jJ74b2KSARnV8/AHeH+IKyum2xPZf4KNiQ04tfvBygXJqKkyeu94agAtWqoU/GVyyy5dxRF3I6jsGnmllcOfFzmoVPF41QJt2LdVs2nugfopx+aJm8zx1yOD9/p3vYjj7D81CDEhaIosmFYnmyB5/vweHczU5WTYxhFg854nzlDkGNVmFjVEA/AHz5ec+GnLj7ClHmxzDGUy9bViyRoabghGY9alR8rkzf5IX4S0p5lQYm5G6CwhiUEZutmn/2OpkX7JGE1jNhvuJUCtFyebsNCbo2RPhTZcZwSUqajsxdfYJm4olEMAQw55GUNsj5Ahp/5xAc1MbMwNuVWUQ1Av7oqLXCtmi/jkOs+IwCyDtnsru7dLzEJXS3SDOFkwho3XkKbNR7xZgJk9hXQSUzTMgLBiCGhRnXHUNFElxPsWRpvdsHkJJtZ+Me9tUDNE5qqvBNSTmQyKHjGaQYo03BvVFdJBiqznTjSy9994dG5pQ5D1tisztZxq+fqeGB7frExGbFUQ7wsXBWnNvb9XAmYQekH/dUiUqbc/TQq13410MCNccQrTFgIlXBXkQm3Gzk3n5+a8ZjVVEoYNclHy5FZEKq0X3wM5nBdvX1R4UP2goWb3mpt7KmrVJehb7dbzPSO35LBL1IPkENa27wRhPw7Oa5s9xZ0KxQ==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021135927099003)(261021123027099003)(261009223027099003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9Nwt0WaFvkrhurJFbSFHrQfVn8k5+fFyoyve+RF/nGxhbeOebInmmnAB3U5//mXhM0QFZKrUmFEz5dYjnxg3VDITzvqm4i6+FjOsO+YiMmLEsZhgO4c1Knl/DepPcN5oLlv/Sr4V8Hxl7rUpAcADZ1ujQswgwE8WAZElwYOEsh8QsmkuvvShs08t4hWV8wn+tf/KSheRer5XBYu7d1dfEZYPLhnSxbrQVaRr7PB+nYsRp4SNmzV+mQya+Fh3CCDwtRmpaArnwREFDqqZNcZTPNg5FI67Y9BdkeaokEB6MY3FJh4W6lMpjbeOS/Svv/63QJmhLk5NAbwqgh9IFYbwI4mmQMwXc+lj0GAO2VtDb/WM3vaVZcVra99Wx5yS2k2aK0SH+WZdwLGaNuV/leXecd4dyb1/Cq5GccazaQC3N5dSR5NeDMokRqWW70e4gUI+
X-Exchange-RoutingPolicyChecked:
	Zo3Wksy9TylywQ0eMKwWfZn5vOCoSqkAgUzAzyLYWl6UXXotuul2LrdmnPzVlWhjh2k51iyaEz9L4B61PRCKtirTbSEZu+RTTpNOfipA6n5OZ140S1pNgC1LxXx3XAycVbuirXu6roIxKlnL9P4tV1NKkmpwKVZpKR1oWM8yKycKEQjWgYvjhLbWBcuS7Rs+ZHpn37agMymf6DCpFiWMVR3bpe3swLyqYZ2pDW+UgFH9YWr2lRyEnOGnebIpqnFwi3y9dovHVf7Ge/lztYWDnw417zEYOw7yI0JcmWL7vonRIWrLypK/xz7XuuGy48YxiQVCof2RMhxu9gHY88ULEA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:06:20.3115
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8680975c-a366-42bf-cade-08df5d187933
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7210
X-Authority-Analysis: v=2.4 cv=JNuuIMKb c=1 sm=1 tr=0 ts=6b254bef cx=c_pps
 a=as7enBq54CXVX8P5rkIU3g==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=a_U1oVfrAAAA:8
 a=PXKlXFbatZ5zGpLkesAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX0fMYm95zqdPE
 ZJkGUOlVXV5Hg+yOX4dqosehJyBtK3Jsn44Pi5nsDcO4KjMxI7cHYyJTorU5pFxIwmRnmLYw2x/
 bidaXLZZIr4xT4t00CWouUWJdb9R1m4=
X-Proofpoint-ORIG-GUID: iEbWFwiW1a3ItAXoOxiYforajpWjTThL
X-Proofpoint-GUID: iEbWFwiW1a3ItAXoOxiYforajpWjTThL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX1Y8gIlmzg42Z
 LZXfCEYl3d8NM+SOpwCIWfwhYnO2POBoDLQtbWagG3RLIjCglcT1ewiGzzXZ2bGnOhRhq94sYmK
 dslnDf+RKOEjEjRFvkm+Jg6y08uH2AQMxbIBQXxMSx0Kvh3V5JdaTeQPYImH0TyndM7STqEj3E3
 TqhY5xwpxHm6rUI7WTIwVwTWrJjV2p+4dEjGNm+SRnyola9pNk0n48AHaPECXuFpguoTCJdFztE
 XFTx5zh06m7qiFS+5XCfxH85xFhugyxBPgAGtu+CMU4Ag9t4PQRm7Q9ZqiW9qVp1J+7px9yar/7
 sgiaGWgq7KG89r2dXCnYgU2fB4Jhnv5mS1OSYSdxEkOalEOUZFMsbRc/IVZfIU9vyc3cUDDPrS7
 0mQPiVBseodt6RbaWHhhBxCB5NNUZogg+OB2gaekm4wV2NdRzKpGkm5/CFuhIsN8ytLQ6aEPLy8
 Hf2WTMepueRGNPzl29g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 adultscore=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

On 12/18/26 3:55 AM, Sverdlin, Alexander wrote:
> Hi Siddharth!
>
> Sorry for the delayed reply...
>
> On Thu, 2026-12-03 at 14:43 +0530, Siddharth Vadapalli wrote:
>> On 12/3/26 1:35 PM, A. Sverdlin wrote:
>>> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>>>
>>> In dual-MAC mode the ALE is VLAN-aware and the Unknown VLAN register is
>>> left at its reset value, so frames tagged with a VID the ALE doesn't know
>>> are dropped even if the interface is promiscuous. ALE_P0_UNI_FLOOD only
>>> helps with unknown unicast in known VLANs.
>> Would just the following diff also work? (given that the issue seems to be
>> with dropping packets of unknown VLANs)
> unfortunately no, with the below patch a ping is not possible and this
> is the whole list of additionally failed tests from
> kernel-selftest/drivers/net/dsa/local_termination.sh comparing to my patch:
>
> TEST: vlan_filtering=0 bridge: Unicast IPv4 to primary MAC address   [FAIL]
>          reception failed
> TEST: vlan_filtering=0 bridge: Multicast IPv4 to joined group       [FAIL]
>          reception failed
> TEST: vlan_filtering=0 bridge: Multicast IPv6 to joined group       [FAIL]
>          reception failed
> TEST: vlan_filtering=1 bridge: Unicast IPv4 to primary MAC address   [FAIL]
>          reception failed
> TEST: VLAN over vlan_filtering=0 bridged port: Unicast IPv4 to primary MAC address   [FAIL]
>          reception failed
> TEST: VLAN over vlan_filtering=1 bridged port: Unicast IPv4 to primary MAC address   [FAIL]
>          reception failed
> TEST: VLAN over vlan_filtering=0 bridge: Unicast IPv4 to primary MAC address   [FAIL]
>          reception failed
> TEST: VLAN over vlan_filtering=0 bridge: Multicast IPv4 to joined group   [FAIL]
>          reception failed
> TEST: VLAN over vlan_filtering=0 bridge: Multicast IPv6 to joined group   [FAIL]
>          reception failed
> TEST: VLAN over vlan_filtering=1 bridge: Unicast IPv4 to primary MAC address   [FAIL]
>          reception failed
>
> Test setup is LAN9303 connected with its CPU port to one of the cpsw_new ports,
> while the other cpsw_new port is disabled.

Thank you for the details. The usage of ALE Bypass in this patch seems to 
be the right fix.

Regards,
Siddharth.

