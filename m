Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797412876;
	b=KF3SlonstfMAxgXX8mAfF3FOPZcW0ORJSYcoeaAcHBH52cEk+7LmPrgMCQevXMKYllzE
	 RtSeAhgZLkdlI/5f/NfNY3zJ/08Xt6863tFaEoSupYBTipBmVmh28uQpws/wH/PhQwVIA
	 UfxZDFtYINs1jBhKrbcrye65gSjXv60DSws9mmmclbqKzwyoCrXy13+mKGJxphMeIk9Ev
	 9deFsSmjqyHAEGHHmCEh36UR/zzw6UDg51zFl0IVi6uTdCRmZNCJL2rdaGhbpdo7D6dR7
	 qmdD09ek6KZz+OJY0awj7+DxT4QJr6vOUWALHsaxE8K5edBzFkfO8Sams46EhOvpSLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412876;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Wfgy2sEinpWsdbNPaDwjHPaZHDgv9dES3/QEDKMqumo=;
	b=UgHndkc/Xijua8lKkzPF92cQDkND+C5qiZo28Kts5ffRBDhqyQ1V7eX0OrbX2Narn0Nl
	 WxwiHaybGr2VEThDoBKeA1Cs8rda31B8yJvGxZ2rlByegXkzULQQFPEg2W8Qp/nfhXrUV
	 HsD2qC0CK7XiXqYPBol8ppsJF67A1fXWjw6JqxQfSa2DjLXiMfoKJOkZt0ZCNYMw6gmJb
	 m2XimgNZrs6sIJBKRX7fzd/gaFzDDNBi2yCh3g/jnc4E2GOo1DWQNYzSaANeftp55R2af
	 ZkouT/l2K5IQlyftEb8WVhrhBd/jcLvELMR3WVDybT8JT2yNGiInojVIOintNhDNfKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="oXvviFH/";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="aN6/ED+V";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61BDD606A320;
	Wed, 16 Dec 2026 09:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61BDD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=oXvviFH/;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=aN6/ED+V
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BG8AGE71835143;
	Wed, 16 Dec 2026 03:20:58 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Wfgy2sEinpWsdbNPaDwjHPaZHDgv9dES3/QEDKMqu
	mo=; b=oXvviFH/UVvvh6FFM2Q0RACYe5aL2l5gC0y6lgSbow964pS2TPOAaQrDq
	8hinqWLsnGYu33ZoCwNjMprI72bOlm8zc5tk9FVe5HBr4zfLawpScFVD9PKyCkm3
	w+XWf9tAKlj9yaf6K7S63TD7ZRFfX9FMgiNlliJeD4gtEI5MY7qAmwtR223CZch/
	IuQXZ3eb5HAFqgzFfFHua7iI9P5poNYak+pM7Pv6QRYcUyYplbZn794nUkvCbUV+
	uPtTlRlbQv4QSiQa97S5uy8q7uF2d1klzNoAgCPx1qj6rOMQ6G28Owt5IqdepBv+
	6uXitIIv/eyv0w8VhT0j8P3iMznpw==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012057.outbound.protection.outlook.com [40.93.195.57])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jkgq3ac6u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 03:20:57 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Re2YjODmH60psLgKkuvMhFbPgYwWCPBRM9U/WWRx+4ld/CKrJYPcKNAHiNXJ45U15+thqMQ+WfMGG+RB38xCx/EuzfG7bBGhnEb5ng/wdzS1Jph/dNrlToSHSv8FlmF2iSNC9p9YIpvKimjp8bOKLHwapTM7fV6mrDcZNlxRfbO3FOaoUH0kG8APz3j9V5AtQSQY0SKEdx6yEzhQieiSB67IxWRcggAKSAnDVV+20qIXg76TjBw5Ade8xuKA2Rnu4a3YGnkpOeM+QrWu3mvjPpQ3Eawbb1Yf/42stoMGpbiK6W4mAlPbOz6SsX4gXpwP7ztoBtNLxAE7RjgsJYHesQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wfgy2sEinpWsdbNPaDwjHPaZHDgv9dES3/QEDKMqumo=;
 b=sVV8NgSVCayxgGKA1k+1BnYEPCiQh1/8KSuItp+5WaULSeRJlhZ8scr8csOuUtvDcfwpbjuYBd9P7uMlAYjvdQlSZoVLLfADL9xAEmGYl5I3dMSLB8eTyK8P6Kl86uQiQHiiZ7Rai8hrqUPSUONvmccpv+VBRFpajQEZkf1cvxVlDvwRz8B0nIygMi2l+0JmTzjH2rf1k+tzR6RsGwauv1qqH2MF2Idgx92qjEfwq70NYGZD1PWhlm/XZj6AITgzWMbSki+RV5BleVZNCaIeyPptuOOu5uu4YPmAy+MUzFgWpATFJjv0nYNC/RaKXj8/Ite1flhrLiWzY3TRJxs2+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wfgy2sEinpWsdbNPaDwjHPaZHDgv9dES3/QEDKMqumo=;
 b=aN6/ED+VAGZMqcwxJFfxQHr8qStukzM/I2j2hxrm3n1IObQJny8nU+hbyNLrmYlBVXbsP9XDHm/3R8nAe5320pcUQRgLCaLdEOoTG4vILtDUqDPifE52JMcS2yrT3DakMLcV8/BvdByDL3A5NFMxRE+seeOTE758z88pSevd7fU=
Received: from BN8PR10MB3331.namprd10.prod.outlook.com (2603:10b6:408:ce::17)
 by DS0PR10MB7933.namprd10.prod.outlook.com (2603:10b6:8:1b8::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 09:20:55 +0000
Received: from BN8PR10MB3331.namprd10.prod.outlook.com
 ([fe80::3446:8d31:524d:be5]) by BN8PR10MB3331.namprd10.prod.outlook.com
 ([fe80::3446:8d31:524d:be5%3]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 09:20:55 +0000
From: "Vadapalli, Siddharth" <s-vadapalli@ti.com>
To: "Janocha, Manuel" <Manuel.Janocha@amperfied.com>,
        "Sverdlin, Alexander"
	<alexander.sverdlin@siemens.com>,
        "rogerq@kernel.org" <rogerq@kernel.org>,
        "Raghavendra, Vignesh" <vigneshr@ti.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>,
        "Vadapalli,
 Siddharth" <s-vadapalli@ti.com>
Subject: Re: [PATCH net v4 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Topic: [PATCH net v4 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Index:
 AQHdgx/WIwbpjAYVHEunlnDELtbr+7dWM4kAgAFaeACAAHN7gIACus7igAR67YCAAD0hMw==
Date: Wed, 16 Dec 2026 09:20:54 +0000
Message-ID:
 <BN8PR10MB3331021151C26959C16FF1059C5E2@BN8PR10MB3331.namprd10.prod.outlook.com>
References: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
		 <20261203-cpsw-ale-lock-v4-4-4ecfbc4bb042@amperfied.com>
	 <7f95f110c49b876d8cabf94e663b096ae03a5615.camel@siemens.com>
	 <AMZPR05MB2265135919FBF970E3EE20C1DA80532@AMZPR05MB226513.eurprd05.prod.outlook.com>
 <f8f5e30992af6fca9b6e9cab30b6b1385ab461dc.camel@siemens.com>
 <BN8PR10MB3331E56D1B6163300840CD529C512@BN8PR10MB3331.namprd10.prod.outlook.com>
 <AMZPR05MB2265133CC50E05A15563945D85805E2@AMZPR05MB226513.eurprd05.prod.outlook.com>
In-Reply-To:
 <AMZPR05MB2265133CC50E05A15563945D85805E2@AMZPR05MB226513.eurprd05.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN8PR10MB3331:EE_|DS0PR10MB7933:EE_
x-ms-office365-filtering-correlation-id: 2cff4b59-e29b-4f8f-9be1-08df5b55e311
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|38070700021|22082099003|10067099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 WASRevzQh4KVYUclZR/Kj9ao/moxRM+ROa9HxdM2VH9jVsAUO8Y0BXctNJmsg8Znm8Lr70UokrBbhhtnRQdGW568i/3jqBK9Yf5Sagmu1g7vry34JHPmaKF3A49FW4rT296UBXwXTkU4sU8CqCi9luXKpGPoeAIrDKqOeTm1LQChvqjkDqVa63zKNmaPZ6o29Sfnbt1GHFURk+QiUxIMkrX46M0zd/egxJcACSbKrG4NyK45v8SAh/nAJuhBUtbhWZ/8dgmop1aQpVQ0WFpfL6WzYUYFoJhLkgep8brrdGD+scZkQgzmOds9pzUsyxbFQbqnyRY3SjMxb0ik5qblGH+cxnbZ97/JPMg4KVr3Ije+dQcQ5pTla0qgLxu8XPeSY/MeAVuWKUiGKZSbCTCKJoFyy9QyvLEv/aAG1S2OYOJsdMB0JbwA/ony0zmX7vDxS39u36wKzm6NQdm6OEkQXMk8ZXnxkHEhnEjUH6wlvRjmo29JrAnDsl3wOc0RRwumS099TB78gdUi0MBTi7hFs2qKMxpPnQZ4+lXnAe3GElfjf5mH8FMn5P+5lC/gDN55b+PDYoWQkkv3NLARbNSUQzvIWWerKkZmKDIQ1jSWfE9KPopbFEuho8XOXbd9NwilXx0PRK94Xm/TK1Lv1X5/FATCFg2QB/BSd/nGlJ09hD+5KCQGazhruNi3Y9EgI3vfKLMdGJVTcknGcz0nesxHfMIyvLsm0abT+KnH8B66nEA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN8PR10MB3331.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(38070700021)(22082099003)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?5rJ65TOJDLWU3uqCqcQB24+HFGbla3rpnmGH9h6AZwkBAes1Zsalj2Mkta?=
 =?iso-8859-1?Q?q503V/5e4QWmyCPIs0nSaUYwVZyuIWtp0ehVQtb6L9zr1pZH3gAJRDRjJY?=
 =?iso-8859-1?Q?Xw62wsoMWnC86OJUooE7HOZeomihCQgaDMZ1M7P6I1997W+EEnipclskHN?=
 =?iso-8859-1?Q?GNatDhSpXDRr+IJgP1U5WzbfJsPLaJIBEQRlkUAqs3QIwgtIM0mUpx1Ddz?=
 =?iso-8859-1?Q?tA+tK1nrAq3YXRhT9xOWm4eWCyYX8fG3j2iMs7qoxuCs+X7XFnEAwwx+ts?=
 =?iso-8859-1?Q?yl3G8iz6pGIj69i/N7zIHcYxhcavHlIyCRNfIlah46Z0uuSeLYfQSBiFGH?=
 =?iso-8859-1?Q?3qhUP0680AzFemPfI2qVwFw5beO5SpBSwpA9TGIsDR3CbVG47woyxvVq8z?=
 =?iso-8859-1?Q?aVlWQvOkqT5UfmkWdS2yZUbBemFvnAZR2o7hy4/YBGE+Zc9M/lhEO5be9M?=
 =?iso-8859-1?Q?jXCGpB2O0QW7+RKLStxQUAFXVe1d9+gLWVKE7cVRHzu5SDP5pAf60mqmM7?=
 =?iso-8859-1?Q?cFVMAnuxTciiJEXRIII95jvsUvwnJf30kt0VBfdcRQOTFeo3oBSW+axnsl?=
 =?iso-8859-1?Q?+VfQIE+yVQOVpLo11LtLyJSzVcHrmGE+HG2C4j9hStQTLEY7WTv/cbJsev?=
 =?iso-8859-1?Q?4NUzF5x6GqER4LW2tDVF9Mg4RFo04a04N5/K1gtRljsu07cc7WewYRv2Sv?=
 =?iso-8859-1?Q?FRv9+F8pN9P+WrBgew02bSBnWUCuRH4MCURfRA4BrXFZAEshi6A0/jAEBd?=
 =?iso-8859-1?Q?WU2+XURcK7wiKBW53D1AZ4Zd3IQtShcdCOU+eD6WDIhfpOB7/RrHxmQ5yW?=
 =?iso-8859-1?Q?m9JqNuarEBJRFKYqAWzD49PKNEoKaOeDc9+9qwqS2kWrBVgu7WdrNRxcxa?=
 =?iso-8859-1?Q?33q+V0HTpATyAdLhrjdMi6kl/+tJVlyh7iT2ePjif4RXFci66YVGImVmFf?=
 =?iso-8859-1?Q?E5PMKu1loyxlsMsyEbPZ8lgpCMSl9xQpFZ3IT+xi1miz3tStt77t8BcMbp?=
 =?iso-8859-1?Q?6TtV0IwIS7XjUDT+9cFGpu9Kai8v7ra/oR9pSMXFvPGwERwxe0woFNROvg?=
 =?iso-8859-1?Q?AO/ToA6OISaSqbwqUtOWZsDs8DwzQzPwP/QehfKVJNUo5IJMgvqptomQTq?=
 =?iso-8859-1?Q?BhhVqp2qw8JPu4encP9vlzMb4/qd+OxJeA3APsoHnURpemTqdXu0bZoZrG?=
 =?iso-8859-1?Q?9XatnTWRnOC5nKJQMIVIm4vpttH/BZ29CX4Yq5l0wGcK7eSfTIqhf7OZxi?=
 =?iso-8859-1?Q?/fXVcIKjXqxUR8XpUnDdxLsSnEdmvHdk7aLSDo9du6lSgKxM5AVFuODHK3?=
 =?iso-8859-1?Q?WaSboM4AhM3BEUT5z8gxYyANx0ZYHnMuIeoZxLYZNIqG2f2yIQvRimO4qo?=
 =?iso-8859-1?Q?JnXX5riUIBYN+7g8U0UtH4qg+Fpw+CDHMnE3Vj/gsjlS5dX5uA3uBmIi3y?=
 =?iso-8859-1?Q?8h5XX0Gs1b9nir5UBbcQqzkawgblLJJ5wHwYhpURzg9j0qASs9rGpK18Ho?=
 =?iso-8859-1?Q?7kOR4i/zTnxHN89FB+xMapnqeOGXFpJfUDtWCVxEi1i5/0HLg6ES+QX855?=
 =?iso-8859-1?Q?iSI9F9DGfOB0tb/vT6Mz66x8FBSPzc3M9Yb6AulHWcdj/WXmThH9cGbL84?=
 =?iso-8859-1?Q?6zFZvUB3lxJhN8zsPQKSVZAlZybjR0qB8NBLEklQpNRkZoAdw4VtkcaLD+?=
 =?iso-8859-1?Q?C+6djWYPigXqdOKAz0mmRIotbnOngN2SOGtAOaKgrDRXzE+RKq8MtDZdn3?=
 =?iso-8859-1?Q?XHsvmz6IPiaAnemTRj2okY6Wnkc7SOs04eq6j3KORWIwaM?=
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
	ixgcqor71/OmbjPhrJRpI3eypoGkWB17Ex4iJ2oHucqlzwftqDKQEnVkScrJemg5aipmmbpxPIwU3vKWcXWkX+F++hVNn8kx1f/i9vLUYnxWyVGYI1mnnbqM1tBqoLd8BQTIBFBV1ostlJZs5zm396oKEChMVQNQzpJMcBGg4qnGjFBFNVacK9KXzyDgI7ccfkvK5oX2pIprXBDFz/uhJCqwAWqzgs98Pnrh/oTLHJq/G8esPjVRIr+/cZjuSX6JUxi2tFmQ4fqTP1C7I+dHoH8RZKWIzHUM9+WHB7c5XILea62i+JTptKUw7/7LE5/M+7FKeRvkWmMH2gviJxKQwQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN8PR10MB3331.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2cff4b59-e29b-4f8f-9be1-08df5b55e311
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 09:20:54.9500
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4BLWi1GTQQYOWrJ4GQT3DgwUCuoyEskqQ3kOnDLUlu2TvurwXx9yflxy/lCvF6Vxy4tLeIYKPjf99jNDCB26mQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB7933
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX6qNMKUOER2Xe
 T0VV7WSdpVcYiSxlxfQ1PltlMGeNkQHYPavw0G3Nwxiggs6VbOuntlSavtTxo9XF31lgHWJS9f4
 qecEQrn470GC+PcFIebQUhFIP5P2eOU9T5uhDtjMA4p4G7GvIvndfkvwmCKcdCvpmUK2DeO+SN8
 C9jq5PrESQxxBuxDlgIXvcmwk6+L4bjgHVq/YMm3IGPYC5286QfzE/VOOVDXtH5awZdHkFnOcLL
 Vynuy3Qbg68qOHfVTkBORn40N6jJKqpWTZ17dxK7GarJGGoqQ382mcRv24I2HB6EiuqqaFnWgdd
 A1TCwx9ILeDa9xFg2cEDQoxLkC+UVEpYU2TILBKuvjWNooI1lFYFxGdgy+ZJsu8T6GRCu1KsFYS
 yjPBnHJ/W/ibNm27AC+6BLyHxsIB0oXJLs8D3RFB6sz9c8ND4hAqpI8KbhyYvRO8kpdWvPqD32E
 K3bsRxCrqnJvmTHXICw==
X-Proofpoint-ORIG-GUID: FF5dXppO4Frj2zhtB_Gw1v421ZmGFcJb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX8ozNN4aLY7AC
 o2bBPcG1/zLOig5d7Zt6HxXP4w2pP5KsNyxl8fftRSUayc1citjXo5JXetuPMC/YWBwtxTeWG4V
 lIs2XassjxqnB5X/j3rMBPnaDXskWW8=
X-Authority-Analysis: v=2.4 cv=eLaGH3p1 c=1 sm=1 tr=0 ts=6b2257f9 cx=c_pps
 a=8TTB3MyXo5LrYHl2kKBanA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=DjNhuA2wre3IPupdGe0A:9
 a=wPNLvfGTeEIA:10
X-Proofpoint-GUID: FF5dXppO4Frj2zhtB_Gw1v421ZmGFcJb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 clxscore=1015
 impostorscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160037

On Wed, 16 Dec 2026 05:31:43 +0000, Janocha, Manuel wrote:=0A=
> Hi Siddharth,=0A=
> =0A=
> On Sun, 13 Dec 2026, Vadapalli, Siddharth wrote:=0A=
> > Could you please check if writing twice to the ALE_TBLCTL register=0A=
> > (issue two writes one after the other) with the same table index value=
=0A=
> > associated with the entry of interest, fixes the issue?=0A=
> >=0A=
> > Multiple reads may not be required with this approach. However, for=0A=
> > the purpose of testing, please read the value multiple times as done=0A=
> > earlier.=0A=
> =0A=
> I ran it on the AM625 board (am64-cpswxg ALE, dual EMAC, multicast and=0A=
> VLAN churn) in alternating 120 s runs, so that both variants see the=0A=
> same conditions: 5 h during the day and 11 h overnight. Every read is=0A=
> still done twice and compared:=0A=
> =0A=
>                                   read pairs   differing   give-ups=0A=
>   index written once              12.8e9       12          0=0A=
>   index written twice (writel x2) 10.1e9       0           0=0A=
> =0A=
> The differing pairs in the first row were 6 times a second read of all=0A=
> zeros and 6 times two different non-zero reads; each was fixed by the=0A=
> first retry, which writes the index again. With the index written=0A=
> twice no pair differed at all, also none of the non-zero kind, so=0A=
> those were most likely not hardware ageing either.=0A=
> =0A=
> Together with the run from last week (index written once: 4 in 1.2e9;=0A=
> writel + readl of ALE_TBLCTL: 0 in 1.0e9), reads after a single index=0A=
> write differed 16 times in 14.0e9 pairs, reads after a repeated or=0A=
> read-back index write 0 times in 11.1e9 pairs. If both had the same=0A=
> rate, all 16 would fall on the single write side in about 1 of 10000=0A=
> such runs. So the double index write fixes it on this board.=0A=
> =0A=
> For v5 I would replace the double read in 4/4 by the double index=0A=
> write, which is cheaper: from the numbers above I estimate about +30 %=0A=
> lock hold time over the plain single read instead of +100 % (not=0A=
> measured as such yet, I will measure it for v5). A statement from TI on=
=0A=
> the root cause would help for the changelog, and on whether the same=0A=
> applies to the other SoCs that use this ALE (J7200, J721E, J784S4,=0A=
> J722S).=0A=
=0A=
Thank you very much for testing the double-write approach and sharing the=
=0A=
results. I agree that for v5 the double read should be replaced by a=0A=
double write and this could actually be done with a simpler change wherein=
=0A=
we simply perform a second write via the same compile-time flag that you=0A=
proposed in the patch, but within cpsw_ale_read() itself. We don't need=0A=
to verify the entries by re-reading them. Double-writes should guarantee=0A=
correctness.=0A=
=0A=
The following is the updated function for the double-write approach:=0A=
static int cpsw_ale_read(struct cpsw_ale *ale, int idx, u32 *ale_entry)=0A=
{=0A=
	int i;=0A=
 =0A=
	WARN_ON(idx > ale->params.ale_entries);=0A=
=0A=
	writel_relaxed(idx, ale->params.ale_regs + ALE_TABLE_CONTROL);=0A=
=0A=
	if (ale->features & CPSW_ALE_F_TBL_DOUBLE_WRITE)=0A=
		writel_relaxed(idx, ale->params.ale_regs +=0A=
				    ALE_TABLE_CONTROL);=0A=
 =0A=
	for (i =3D 0; i < ALE_ENTRY_WORDS; i++)=0A=
 		ale_entry[i] =3D readl_relaxed(ale->params.ale_regs +=0A=
 					     ALE_TABLE + 4 * i);=0A=
 =0A=
	return idx;=0A=
}=0A=
=0A=
Regarding the official statement from TI, the double-write approach was=0A=
proposed based on internal discussion. The intent was to have this=0A=
published before the patch for it was posted by someone from TI. However,=
=0A=
since you have already posted a patch for it, I can confirm that the=0A=
double-write approach is the TI-proposed official approach which will be=0A=
documented publicly in the near future.=0A=
=0A=
Regards,=0A=
Siddharth.=
