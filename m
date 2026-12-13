Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797153455;
	b=B8SipwZmN1CBuO9gN4VjFV1O4fnH4/JEpb4ofOU5uVgKHBfj1VrPZqPuqWObjWsuSqnb
	 n+1EkEKB1X+4OcfdrZhOT99nM9ZmwRFMntT3E78B/o8PbUByv0T/DDWoh1rrqlhZWtw9S
	 73J4noM4qMwTqe5EbzF8NIMDHeBURyHxZkoVZH4BWio/YtqpJ4QIwzwPS1tjSm2MdjSuV
	 7AbHxQurhujxIU2o+YfhYrgg0IDG/cvvAY0tlwPkTtgFUoIE5XAuBeh+w4h5V5nv0/B/L
	 rXRurm/VmTc9EDoX8QoZ3U+DTY9FN8+X1PSceMLlmL3QEnQbJuFnYuJNjEPLXTRqCvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153455;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Rb4Hy30hA46RjbQeFwG+LXygwEEqt79HOf2ZlFioNyc=;
	b=cnP7fH6dr/CcnDsFIJZru/hp1HotsYnb3mNNN6t9MdUuVCgs26Om07Ya6x7HooTZhLc8
	 c0vM3TJBgMeHlrMCNb4wymf6FCJzwmPIT00TtlhCkb1VXBDzvWJvetdxPMNpPgamVYOzL
	 bHpODwxo6rkQame2N0CxfuN/hK8o12Jmm+MbRWZUtFpTEgAcHtys/955tE8sHgrciRkZ4
	 UQlOCAPDIgusLgIMbJzQFrLJxhswhINPkCF9QxANnDnLT6f+ipF8f7NO3gwHYqeiP2PaC
	 e7inr6hUsQ3u9fhNh7KlUExx+vSsCmF80yewekjO7lyFDKkq9vLCbUMM6lmkjEctiiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MmfX0FyV;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=a7WxhblN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEE1606A31D;
	Sun, 13 Dec 2026 09:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEE1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MmfX0FyV;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=a7WxhblN
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD6tcCH3736063;
	Sun, 13 Dec 2026 03:17:10 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Rb4Hy30hA46RjbQeFwG+LXygwEEqt79HOf2ZlFioN
	yc=; b=MmfX0FyVX1B8m0uELw2zs5hNAfT1pO6bzPsNVQdpZeeMxeVZbNJSVin3u
	2eyMr2TXkhqBvMfNZ4rjb9V6pME4ptiXpAV1XjgCYIdve0vZjt4c9yeMJ2QsnHGm
	GIb8JcSorCNtIxMTY1Wid8WdOuazO3uvH91fdzbbUu/9+7d7ou8U9EkDQMl5jMVI
	UGRuR/35pQzTC25o5sKlAZJIaA2jl5mfyO6XE4rZnNDhzDC8uRvxrJONorwNX+hS
	rKjRLY0xf679WstITh3R6p4V6gJd+6nxMVjrPAWONxp0c+EuC7cVcUwQazVgTLYC
	hB1p7WNDH86LOb/sY3ReJuRgnV/rA==
Received: from sj2pr03cu001.outbound.protection.outlook.com (mail-westusazon11012021.outbound.protection.outlook.com [52.101.43.21])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jhph9g8ee-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 03:17:10 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MI+oFqm5yCcSfy8gXbWYXp7m6k5CZWDCqBSlYdq19Brh0yLI1j9nAT2PJbMPT/bnKkGGfTxD3L36TSn8dsQ+4erA5H9NsTDw2ddBSXNEVJanb5wnh88vNjyOBUDcpytn2HYv9AGdIou+7xGmz2Kk+3Kwb8Sy2yKdaYinhwLzo7GFxzmOYPRlnWbJ1nv7UdoFt8vHIyIHTglkfJIZoH5k5ep+PQair3OT5l4vDWuw9PgFm9Ht8NJWkDQi+oJQpBQicXK1TScwHJQDKnQiJ4IWksaAlNm1RP6ldFFd0GhuD0rlM8q68RFDNVCJpP8J3/8tUs5T77Ul1HwNV5X1a4krxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rb4Hy30hA46RjbQeFwG+LXygwEEqt79HOf2ZlFioNyc=;
 b=hxhwdYSoMQdm6b99YPiHjtfqlXIp6n6rAD5ijFChjbTF/uqS/WLOE2uq9kuljJqN21ApUoNoPRyCyZitZxrsI6U5SaCbkWJipLPwpDoarIWD43KyidPzhHExpnuiqqS9MHU65TGZQbW1JI7/DqQk3VtnofidwqrM1hoGi3UZHu0YHb2t2jdVFWUcQbOUveO+QtQC2BZ9vQEJ1W94rTJLMbXNwgjF1uLANFAIyqZaSLBiXMk3whryM6JSaLbLUvzdA8NV3/I6p3oKkRxCfSj+91ekL7Rt34cndBkTXArBvMp7yRfBts6zY5ly0Gmk/upgd1jlWs4224UZbSFnEndc/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rb4Hy30hA46RjbQeFwG+LXygwEEqt79HOf2ZlFioNyc=;
 b=a7WxhblNNUvmlSpyhoSb394UuxO4vtSGXwp7nPKFh692G/H/o/0Bsk1pjwEhDpZPApPoo2WrKMSUN/ceYq//q7CoqQWxHqmFQKZ9Ha5tztf1FlthH/YKjHDbA4+uWObc/cavv7KlrUeX3zyyx5PcLncdDgWfTOgxqxXzsgWOtZY=
Received: from BN8PR10MB3331.namprd10.prod.outlook.com (2603:10b6:408:ce::17)
 by CY8PR10MB6658.namprd10.prod.outlook.com (2603:10b6:930:54::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 09:17:07 +0000
Received: from BN8PR10MB3331.namprd10.prod.outlook.com
 ([fe80::3446:8d31:524d:be5]) by BN8PR10MB3331.namprd10.prod.outlook.com
 ([fe80::3446:8d31:524d:be5%3]) with mapi id 15.21.0709.005; Sun, 13 Dec 2026
 09:17:07 +0000
From: "Vadapalli, Siddharth" <s-vadapalli@ti.com>
To: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>,
        "rogerq@kernel.org" <rogerq@kernel.org>,
        "Manuel.Janocha@amperfied.com"
	<Manuel.Janocha@amperfied.com>,
        "Raghavendra, Vignesh" <vigneshr@ti.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>,
        "Vadapalli,
 Siddharth" <s-vadapalli@ti.com>
Subject: Re: [PATCH net v4 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Topic: [PATCH net v4 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Index: AQHdgx/WIwbpjAYVHEunlnDELtbr+7dWM4kAgAFaeACAAHN7gIACus7i
Date: Sun, 13 Dec 2026 09:17:06 +0000
Message-ID:
 <BN8PR10MB3331E56D1B6163300840CD529C512@BN8PR10MB3331.namprd10.prod.outlook.com>
References: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
		 <20261203-cpsw-ale-lock-v4-4-4ecfbc4bb042@amperfied.com>
	 <7f95f110c49b876d8cabf94e663b096ae03a5615.camel@siemens.com>
	 <AMZPR05MB2265135919FBF970E3EE20C1DA80532@AMZPR05MB226513.eurprd05.prod.outlook.com>
 <f8f5e30992af6fca9b6e9cab30b6b1385ab461dc.camel@siemens.com>
In-Reply-To: <f8f5e30992af6fca9b6e9cab30b6b1385ab461dc.camel@siemens.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN8PR10MB3331:EE_|CY8PR10MB6658:EE_
x-ms-office365-filtering-correlation-id: 7f5825ba-468a-408a-111e-08df58f9dbf2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261026140227099003|6133799003|4143699003;
x-microsoft-antispam-message-info:
 s8zrFHTbGnVxCMefBbF5MZgjPCiyibsoapzs6SUZHUN0ooCrnYxfh9RHwFFUr40tJhXiCBKxGGRXBL49aqY12lR0MzwjQuisPg+sQ+OSY+VOm4jPnFLQxyO7M0eLPGYnuFxKwYjhG1WQAl8GvUbq6Y7aTvB0ZPBu/ViK7ZEvsYFoDn4SjoqixvTPjb6tnhHCFsAeXPNdZJozmFRQndrzGIJ0LJapBooztny716t3We/G/pcRjfTEQeAfWFtIfi5buWpNbERdcRLihjsYWzMmv1szfQpdbyVuELrmV8GiUtLk8fCHxwD4FrVF0qV7QCcOO6tUVfzh8k/AREwEqa53Rx8ng7J9sNBSI7xORdOFxY5mgvgEjfH+DeJ7f0NVIOLyr0g//3KuLmGcOhpP4HQ0iHH8363Wj9eCFytybTbDMiDBzd+1Z7k/pfgR24g/+WzBG0n1BQA4iOpfwpboFXb3IK+ZorNoG5eSoFPT0YPIYkBoytS5BSl1Pz9nmWzHhXrGXkSGbkeTtU7netGeE1MgL8Q8L1hfotMQCEvps5QFhRXOR3a17LmWNXtZE2ny7OOX3q7uEDKiZJz2KMsHkhwR8Xu7+TswAMExYDvNhE6C6rcnJ/HBODvu/XfF/1fPTv0vhoZMnqyk8iFvws64sw2gin+1go35XM2LdVpGJqkFBWro6uGyky/q7rhXzbzGi2I0MWxEcd26A/MS/pcsaH/rBVringzksPbYXLoSAyJExMY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN8PR10MB3331.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(6133799003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?VAEGmf3mtVwba1RUKVQ3GPDogFTNg1+MT6Si/lwa+MHNn0i+oJTR3V4M5L?=
 =?iso-8859-1?Q?DF+ZOTmS2nnB+bk9xDM1Ch85Au7Cc51xehAr0IQJI42KUBFQP0Bisb6Z9/?=
 =?iso-8859-1?Q?meSsxTbenCpmAWty64ft/DmQ+ucKWUV/J1V/4+H3iWEm6yTsaF1+8EPUrD?=
 =?iso-8859-1?Q?0JVDluNNDLZGLtokyLnYedUeKpmUb7Knu6YwQV1S6qNzk2PV98xDiWbC/2?=
 =?iso-8859-1?Q?rIHYvFceXZfUduM4FsluJeIaQlb/0ltM3btQr9IhYCTYmVqQcnipS7lXGd?=
 =?iso-8859-1?Q?zZUoBd4fsNb4lG/9eO/OLjwxjfkp2bsEXiKo0zXSfZazs3MMWqjW/7XxVf?=
 =?iso-8859-1?Q?FD7ggmPHl3Sh+HwMg53uSG3lAQUIwCinXl6I+J4bq4FzHKg2+J1G0N9zRw?=
 =?iso-8859-1?Q?/ddwsUCO7dYKUfwBOiIZlkbHRYRiNIsGTJH9XdQszHJ/O9GFw4Pbj0XtDo?=
 =?iso-8859-1?Q?9Z3Z1nJzgG8MCRQFhno0C7QHTQUumnEqznSdQoBuYrmQ50UMektSy59N5P?=
 =?iso-8859-1?Q?5c9ORVoS/LDBF6axzuir29ycBNgs6pgrQeByNDniU8IJV5uY25pNCMhNlH?=
 =?iso-8859-1?Q?Sqvv3fZGkxwS3PRd7gGCZmGjD73JxU8+g/cJJP5nNBkKCh6ra42V9d3GKa?=
 =?iso-8859-1?Q?JVcK9lvSRIuvwKlxLJYM/rk/i+npVgvebEVqp6Tk3t7irEFQg1t4xePXpy?=
 =?iso-8859-1?Q?zXaR0f/jHUR4AcjRPoa9v49gQlj/cK4L9a4tVkeSsNCnyfB2VsNQX572hq?=
 =?iso-8859-1?Q?SrOIkUOk4YBPQwjiBynWrSXEOn3B4j8V5Ax7F0/+XEi3ZiMuSNXdEPFooN?=
 =?iso-8859-1?Q?yNT5h3XW7TxRBP6jPkKo/bf9Hjlld6bdA2IRNrdv9LdaXjMoMEMiU/wNO7?=
 =?iso-8859-1?Q?tz3vTGnFrcagoQQjwyoqmel9bzd7X03i8FnWXuNhgkEEWpoddBBAuKq4Rl?=
 =?iso-8859-1?Q?0kFn60jXG7KFqsl50fgeBq1WJVtfjGDaa1hkqg+WcP5DpmXMGIs0fCU9iz?=
 =?iso-8859-1?Q?MkXGoDNRtTAv0AkDqdTBj3x5kz8/q4mvBTsiXa497iPQzYpHtk1KXvFvF3?=
 =?iso-8859-1?Q?JPZWkN92AdjTsluMu0Kf9paCYglo5qB1Q8GQXbIooJM8agDiHbY4Sr+cHj?=
 =?iso-8859-1?Q?UsvI6kgtmF3SHvBb9cD7Gw9vUAq1KPqmorsrqhMUwsqO732pyTWbQkhf65?=
 =?iso-8859-1?Q?0/gE3hPoRi/aXrxE690A65oem9BgR/OqR7Ak/D1sumBCS38axUKds+pI23?=
 =?iso-8859-1?Q?TE2+XCjyreFBFU/EiZPemApt1p8oor8mQ3KdA+4nfKiPhdGvyHHPsCKYUM?=
 =?iso-8859-1?Q?DxA5oiZkOw4HpuzX34CEp6KsWUmM13EgU0YHAUPHVMII9/UupmnqBVwP9C?=
 =?iso-8859-1?Q?Z+hhZmP9HP1+IH/AOPF2gICh8yl4tk+8jR3vZIqk1TTdx0yx00s7LAhCya?=
 =?iso-8859-1?Q?Uw94gqnLvpUnxZOPrWr/e2cxVnhgSLT72AK1WQBpksIH2q2AN+aci5mPPe?=
 =?iso-8859-1?Q?OQDCadtPdEcR8RJdJj8OZt2lhkiXfCR6ZdsTjK+zfEDpIY8rfuLMcOSL1Y?=
 =?iso-8859-1?Q?Gcom1zLpmrUpn4HmaWDO4eOdVM06rsYB0J1zh/edwQ3H86FAU0q/m8s/KY?=
 =?iso-8859-1?Q?5xevNDd1orj3HeaUojeibd9FFpcjkgr3AcFtVZYG1OrwX8e0Tvvg5Xoexo?=
 =?iso-8859-1?Q?Gn/4SgF7odMNWao09iKEx4ABM95O234SyyoZlRdhqy/on7TiMsHXZt/zbX?=
 =?iso-8859-1?Q?qVH/CTMmgkXI13+QQnPGBraeo0DzXcmp+J8NEKWj+kbHzU?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	frymOXDsT1U9SG8MAb2ZtR/HI8GdNVdCwnXWEf6qHVlNTF4zTtOCWqRYghvWPaf4OZecOypULz8RJ77YAoordoYte4oBLayRtf7Zp5SiF1VmDT7bXys2sS0Ws8StqnwdU9puTTWMjOVwBQcvI08yJA4zUQUe5jVjlOGE/PcwfSVlAxtXxNQQIDLd7A7bW9SPsK0q7ZBKWAGs8rk1K+NVDeot7/tHRcPDSUax4t6sMRQ4BqofWsadDETWlEC2sEbE5q/iE/BhEvmRc5NRLF0t1q9Oi27e195J6rS6xBgw7n94XjFkmOMozWIA4+bea7o+UakidNETNx+ESvVUsJ6JVA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN8PR10MB3331.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f5825ba-468a-408a-111e-08df58f9dbf2
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 09:17:06.9472
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: T35FavdtTiz8WTQ+PLM0tDbEpVhXbLZv1zWMS9ZU4QzXkte7a5pQiE0wM4J4bdRTxKfK70dDHR5298b3+dKeFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6658
X-Authority-Analysis: v=2.4 cv=Vdhir1p9 c=1 sm=1 tr=0 ts=6b1e6296 cx=c_pps
 a=utCgUvwJB6m4OHweciQmMQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=TgG7FVvL2NgoaXFlLb8A:9
 a=wPNLvfGTeEIA:10
X-Proofpoint-GUID: 2FkLy2PCQM7vqrg_D-pXR5LdMujG9YsJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzNiBTYWx0ZWRfX39tSWx/dGwEL
 e2P5KcKa9/F2KPWl07YMTBOpLVNV9KlC6lOlidWYCLZghPA0vRbMNiapEoCG5K13ZqnEu577BU3
 InAjqYAqWqYvm7lLH+HF4LSKqve1VNM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzNiBTYWx0ZWRfX2XKzUG1vwuMy
 yTutkccJ4FkW9KZgpTgZETpYp9zY1KzJvn2ql2ALbG0EEMdgK1p9q/jotmQ65TIsOc0iBvro36Y
 9E6DiyAdoCMvohE3MrNtNzBCKVe47QHwU6e7vLOLwJIHbT3skVw9LjgustFPxu0lmelTIYcd/OK
 qT3L0Wkk5xdG86CuDJhglcuus3y53/F5FDcHsfVZCg4lf8kEyQeCbCNrZsELvg5/OT8/HJ4BTKN
 x1s92KJOts7MTCCkmp4lyY9qQAq344SVAdjUoXRPU7EN/T+jvAGewpxsDLcNn7vdfBjnDN+vnsl
 +2MIfVLbRO+2Xp2chWYIo3PD3J3Ozl7XMCg4eSUXvNYddTRV7+C9YUqOyzP6PKkdywmfNhwhwU6
 qtf1roy3gHX5aAHMPBaz7Z4su5tgcOv65IuUVk/0RdITPIO/fwhZpkVZ2FYiFKGO6+CEOoog1/4
 W7FnMaV+8xv4Z5kbV+w==
X-Proofpoint-ORIG-GUID: 2FkLy2PCQM7vqrg_D-pXR5LdMujG9YsJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 phishscore=0 clxscore=1011 malwarescore=0
 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130036

On Fri, 11 Dec 2026 15:25:35 +0000, Sverdlin, Alexander wrote:=0A=
> Hi Manuel,=0A=
> =0A=
> On Fri, 2026-12-11 at 08:32 +0000, Janocha, Manuel wrote:=0A=
> > > I suppose a readl() readback of the table index ALE_TBLCTL has been=
=0A=
> > > tried (to rule out possible posted-write issues) and didn't help?=0A=
> > > (because it would cost significantly less than full duplicated read)=
=0A=
> >=0A=
> > I had not, so I tested it now on the AM625 board, with the double read=
=0A=
> > still in place to detect wrong reads:=0A=
> >=0A=
> > - double read only: 4 differing pairs in about 1.2e9 pairs, each one=0A=
> >   fixed by the first retry (three times the second read returned all=0A=
> >   zeros, once both reads were non-zero but different)=0A=
> > - readl() of ALE_TBLCTL after the index write plus double read:=0A=
> >   0 differing pairs in about 1.0e9 pairs=0A=
> >=0A=
> > That points in the direction of a posted index write, but with a rate=
=0A=
> > of about 3 per 1e9 reads, zero in 1e9 is not proof (it happens by=0A=
> > chance in about 4 % of such runs). The readback alone is cheaper, but=
=0A=
> > I would rather not rely on it without a much longer run or a statement=
=0A=
> > from TI. So v5 keeps the double read; if you or the maintainers prefer=
=0A=
> > the readback, I can run it longer first.=0A=
> =0A=
> Maybe this hint can trigger a faster statement from TI regarding the=0A=
> root cause and proper workaround...=0A=
=0A=
Could you please check if writing twice to the ALE_TBLCTL register (issue=
=0A=
two writes one after the other) with the same table index value associated=
=0A=
with the entry of interest, fixes the issue?=0A=
=0A=
Multiple reads may not be required with this approach. However, for the=0A=
purpose of testing, please read the value multiple times as done earlier.=
=0A=
This is to confirm that it remains the same in the proposed approach of=0A=
writing twice to the ALE_TBLCTL register before reading any entry from=0A=
the ALE_TBLWx registers as a workaround.=0A=
=0A=
Regards,=0A=
Siddharth.=
