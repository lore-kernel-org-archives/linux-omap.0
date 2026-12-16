Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797399108;
	b=As8nD0RfStb+b/D8UcAY97QJUTTkRfYaU9EaVCyYn6rQpmPU/o1DGjSSMFQTskm3wpEu
	 KO7n8ib3klBybHaF2EYxkeSUo9cQtHCnc0BHjWmCFH/AIJKOY5eYH2780vdkzLXJjhs+P
	 yJO6KmS5goBu+3JSdJW+PA8m9j+0i/b+8mVmZGSp0VC27fD06d0avfpHpHOAPo0rsNYBt
	 z41cOC1jZiqkqbE7x3eQ/skhEy04rYlk/jwLv22kDBGMjyYFNHZ4v8FbMXTo7zHm8XV/Z
	 452nEita2Vm0IzADxn2CiL/Z5q7Xz7uqPPArzFgUJvcZzs+3gq0Ll7Vc53d5WK/lJYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399108;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=RtnAxiWqsBO3AxO9qxvsNFBUU+yWQyO2hiM37c6jxWY=;
	b=kwJ9IOm6/1sP77XTRNS5nYagG9N4diaiLA5Ac0yF9pu5SsqS84up6WT/wgGeCtzYk44J
	 PRh0xV64f3MJfAfcWQo9lgVaYhjLC+Bgh+gfAtkOWEdkARo+z1LuAMPDsan4rogmFRP+/
	 0HG/rrL+wq84KN0c0xBxlq2ipSZ7Mr2yR7yv7zEHDmd7N7UQScqVdmkEQ3ztmj7yp6FzE
	 IQh4OhUt8qIAXt0A9A8YdVMAYbleRvstL8fTR9o0IZHPcDboO/d7lC/MSzZnnJPVpezEM
	 EpyUlDOaXLrJPIp3ak9yEnVewwYBwBgT6OYPhXMfPxO5KnyV3ovPr+ZY8amRA6ZDcdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amperfied.com;
	spf=pass smtp.mailfrom=amperfied.com;
	dkim=pass header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=WgElpSVO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.137
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023137.outbound.protection.outlook.com [52.101.83.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828C2606A31D;
	Wed, 16 Dec 2026 05:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 828C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amperfied.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amperfied.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=WgElpSVO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zOInJTw3UKbsXvACMHLYIvHDt3zNj0jyn3FMMPxcZIQmvUPeuSgmuyBnM81xhe6wOtJ2RQ802eFFBN8J0S6h6JWjH+6dRlCSPyI71grvKfNyx16deIjpLDykLug/QinNVAu9CS7jjLhFNvDgjaT/4BmQTl8bQWNrhR2G/rIiRsXtFSYAyS7dTP/fsBiTSsKGcJ4w2TKiNfEAfLMwxCL0c4Le3hjobHxiPwzxaOJhd6b7FWKvABN2RVhluqmbDnRWZtJKOvAxSdNe2M6pF2pKsBDG9u+aDMxEdNhUO1+e4pMDu8iqbw0bbXGkjrAFnq5yM4Ay/7xJRAHS+ElUtRuxBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RtnAxiWqsBO3AxO9qxvsNFBUU+yWQyO2hiM37c6jxWY=;
 b=lWq1ZTfPoAbxXd+qFd6KX/mGlesLoNkQRsH39XEiojdZGpbcpkK/VY3mS9YN4mfIs9EGwJJqdhgHur3X12GqgbmGrngvs8Z2ojsqH0sUgizrIBxJjGZCfuC6RPOPTlPy+8uUdC8je8I31xs6dhEkDNox6qgCttaAPDla0dG98PeCtSRw2ZmC5q2q6SGyR4HZt6HwT8LAuQRdDinY37FXcoU6O8gD0IXML6nYbiNLHm8wGFeHtAZ6lukAqaRfjuCc/Rz+tML+RDsXUJ0BpMhec16JUzEqS0QkRhJJXRnkqHvNefFL8jWa9cdjUokXimOEHuCRokuz/MIjq/G5H+If9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amperfied.com; dmarc=pass action=none
 header.from=amperfied.com; dkim=pass header.d=amperfied.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=HDMnet.onmicrosoft.com; s=selector2-HDMnet-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RtnAxiWqsBO3AxO9qxvsNFBUU+yWQyO2hiM37c6jxWY=;
 b=WgElpSVO0v88zyfPd4s64KjSpg099KMTy+nx9QboLf1ltACDxI+f7yBofZdnVlCuODVGJaqBMkL2SskSH7bAq13Z4EoDN07cvkauAqK/p78Eionc1MvUrbh4XAhoQkzT98zJLYZciRasurqj2nZUY0ixzUjTLy/fFyb+FZYV5dM=
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 (2603:10a6:20b:7c2::22) by PAXPR05MB9459.eurprd05.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 05:31:43 +0000
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281]) by AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281%7]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 05:31:43 +0000
From: "Janocha, Manuel" <Manuel.Janocha@amperfied.com>
To: "Vadapalli, Siddharth" <s-vadapalli@ti.com>, "Sverdlin, Alexander"
	<alexander.sverdlin@siemens.com>, "rogerq@kernel.org" <rogerq@kernel.org>,
	"Raghavendra, Vignesh" <vigneshr@ti.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>
Subject: Re: [PATCH net v4 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Topic: [PATCH net v4 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Index: AQHdgx/XZs0cG2T9h0e2Zur4yA/aBrdWM4kAgAFad7CAAHN8gIACvbYAgAR4BCA=
Date: Wed, 16 Dec 2026 05:31:43 +0000
Message-ID:
 <AMZPR05MB2265133CC50E05A15563945D85805E2@AMZPR05MB226513.eurprd05.prod.outlook.com>
References: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
		 <20261203-cpsw-ale-lock-v4-4-4ecfbc4bb042@amperfied.com>
	 <7f95f110c49b876d8cabf94e663b096ae03a5615.camel@siemens.com>
	 <AMZPR05MB2265135919FBF970E3EE20C1DA80532@AMZPR05MB226513.eurprd05.prod.outlook.com>
 <f8f5e30992af6fca9b6e9cab30b6b1385ab461dc.camel@siemens.com>
 <BN8PR10MB3331E56D1B6163300840CD529C512@BN8PR10MB3331.namprd10.prod.outlook.com>
In-Reply-To:
 <BN8PR10MB3331E56D1B6163300840CD529C512@BN8PR10MB3331.namprd10.prod.outlook.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amperfied.com;
x-ms-traffictypediagnostic: AMZPR05MB226513:EE_|PAXPR05MB9459:EE_
x-ms-publictraffictype: Email
client-request-id: da883322-1a84-42fd-bc8b-ac3ed7a64ada
request-id: 17a91a41-5cd6-428a-5249-08df5b35de73
x-ms-office365-filtering-correlation-id: 17a91a41-5cd6-428a-5249-08df5b35de73
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|38070700021|10067099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info:
 rtIzYA3TGspptJrkBf2vy77Bjx7jAvUU0bxHT04qL4UFeK9KLi4oKoHvN18+6gYnFsZNEOL6oT0DrAsggjuL1ga9U8hR2YMHD/o+D1umnTO0ymxHzAsQV0xdfDXRrFJy4QgJDlUvPId0d6Q+w0fC6XFmrBFjp92uHnARBvLFD8aWMLo/sgvsc78LifdPBHesl+cQX1L7Nh2xl8S1x1NFefoLOpJTtetMGeF7koJ+nD2qeVcUz2DhVDkzRz93JPMAW0a554Uh+VxFMuHlL9F+W2hLFNcd8+Uy2bEWJ0BjhgfYOF6SZbDvB7+nxD6acwcevlThlw1tJLGXzLr+GUFIRD63ySakKQdbbwmy+2k90xeODqINLT3MBIYNXbmdgyQPMURMnOllE1ClaFKN50JZAH3tI2Q6A6mBxwyRnVygqORP1cjnVZnpFvfSaCL1eN7B944Yj4KJDQ3raO8x97wVljNt0hfHNIIs35wg4fTsBfbOfJwBFRJV187CWT/TeBa173m1CC9CYaRMA0CnvkVwVphiu0RxS23/O3SeKblGWIYDZy3qK0tsCHBMsMMd01I40XDv+B9Mrn6JyNe9s2lqc1qL+NH/7tsNslo5an44S/CtUYxxzEsnyZO/yIGwmko9DyZRTeuxkXhbnHjkwlsr2u/T8cZtXvgGAwLa634Oa6allV3aR2vE7+KpvbPNyDNqWhYTLPQZcdb8NTp4HYjFDaS/FTxvp0bpvPzp9XrZozE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(38070700021)(10067099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?TITCOio6u5f9DIaWxS2OIniHrXIJFBqp0QC5IweGnF4G71hLJgRJhEoxC201?=
 =?us-ascii?Q?gx8t2CbfV/HxKpv//5Rlrik+75os1695vFS9286j2iRtSjGyTwDW7Ze+mBqa?=
 =?us-ascii?Q?fCWqaW0ZD/tEmmcD2bZs+XBgUEyAnPiJZTkWnXpzjOwLlNabnjPiR46ngszn?=
 =?us-ascii?Q?IW2sXKu8fuT+97g5FTnqzMtSKcpApUGwWpxRPqZ79j/A5AJZrrFVvHXsx0+e?=
 =?us-ascii?Q?PufzKHOwvxDJvEvlJdLRpeEKqekzsncgmf5krqCbb5QgLvZcYKRl0hk1OdIC?=
 =?us-ascii?Q?JcVfD14zwZVQnnPnGR9hHA0g3p90uOtAz9TPQyhSZORbIB4qwchUUrHeQBPD?=
 =?us-ascii?Q?C7N1Oatx1bsTV8Ohvbj5zzMZFZVmdJ8myMOdtKOPo8jBLaiVq11uVZux3zVx?=
 =?us-ascii?Q?LNvL7XVzyt1kbo1tzdsVKVoTHH4HcSa3eY4hyJ+skk0mLUuwsFECWT5BpV5v?=
 =?us-ascii?Q?/vjkK3pzaWXyQP+4dAhirezuSAFZqYOCL5ZeTcqa0W2qNdZ4CTByEnnHSTKB?=
 =?us-ascii?Q?8mlLjsnJaV92TSzUznl0mt1ATdb0BjrWcmfA/fRMZD435FUXgIbYdYntG/W5?=
 =?us-ascii?Q?MVu2lIjFUO4URw3glo8fQf3PoNjAuBNOuBUh4PvvbPoGOn+EBzokQjvhjVmo?=
 =?us-ascii?Q?8GW7YHpEhoCn8zx/V3Gwjil6xsdxrjOiqvrqmkq/BnAIb8zMb4ubbhEBK98Q?=
 =?us-ascii?Q?iv415B+8EkNSUsehGp0uPYRslOm32TJij81yc7D7uiPYQyqbxv98PtyuSTop?=
 =?us-ascii?Q?ezYxrn4AAK+aeKtxhtfhGWP5ovbfkDiJr4EqaKQBhW5qD/6InDosfm3pFhAq?=
 =?us-ascii?Q?2VIh/NhmKGKeh7cmkh3ZQYyw1mYb1EZuvxAWmBqT59/RWjZ2kJoebeL5m74Y?=
 =?us-ascii?Q?07uRyeQnSmujOd9CkVFagv/kv1bBZVlP8NxdmJLfHOP4tZN795sNimXGt13O?=
 =?us-ascii?Q?pTBWGQzLL60d9DFJpshN6u6ZL2yEoFT4mP1V25FJSe9KanLghARt6PClvR8i?=
 =?us-ascii?Q?/N2iXNZD5SDGkpJswY4Mlm5zEA1gSyKhIIkEeYbjSxvpHgkQtXwLN+3FkXH0?=
 =?us-ascii?Q?4qhCFryIu4yB4GySFyoCqcKX6F8RZdo/WL3mv3x/zQ0TnwdxR6aPCQiUR1Bq?=
 =?us-ascii?Q?2mFwjahl600V/dRurSkVq+3xQ3CSjOIVVqBsXmE5XBkJwNbhC/ld4UHidkvh?=
 =?us-ascii?Q?uvEhoY1o5ePYA80sNm1eu8TWHvMe2XgOZcqJSRhYzAenHGgqgw2w9yrqZj0g?=
 =?us-ascii?Q?hu2LH0vMscKsI5KwZnE44P9x8oXKoHXuyDgEf/egrfym5z5edAjnZaLstaus?=
 =?us-ascii?Q?CBzV6drTDnOvtUdMNjLBTktrahi/paYllEWudbRNwP1M9oAMRpFetl4RDc04?=
 =?us-ascii?Q?anxUwYQcRQcYFkC7w9csnyCiEDdhduqNjCQ27gbfXShnlgF3jE3gFLgCszAn?=
 =?us-ascii?Q?HYVAwzzE0V18UfAmrDvCg4qA5NHsm2H6CcGi2P3VjoJTF7C7JhSSTmj9BRFG?=
 =?us-ascii?Q?gWGWvXoi00PbERluuGDioZl0nZzkE+Jg/pzutOjz8W9Fvgsh6zIe5FJeEAJ3?=
 =?us-ascii?Q?UNxe1dadliDL62/FvfPtpVMEFrnqDRiouC9oOaNaeHStx2yWOkLhTWDyPHHF?=
 =?us-ascii?Q?xqpFnl7WtxIZ0MWX4L/0IpZrRuyFB+q9tF4sXdhDVAfMSynW2xllT9fjXrg1?=
 =?us-ascii?Q?fUg/pURIE34bdGUjNSjfzF8yfAJVnzPFeFvpkky9ly4EmOUYa1/uhhBTjHj1?=
 =?us-ascii?Q?eVf4oxPtHg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: amperfied.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AMZPR05MB226513.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 17a91a41-5cd6-428a-5249-08df5b35de73
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 05:31:43.2894
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1ecae040-8cfa-4ec7-b64e-d74102821989
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LbjITOdw6/X57mjpIiKXiCDcJ1jpvqIraUiXjMp3ee9iK7jzAH689Izzp+80lNGq8FMKN5z3mEt04Kz87SCXpMiwX5EO00JQ3XMgrKo+DCg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR05MB9459

Hi Siddharth,

On Sun, 13 Dec 2026, Vadapalli, Siddharth wrote:
> Could you please check if writing twice to the ALE_TBLCTL register
> (issue two writes one after the other) with the same table index value
> associated with the entry of interest, fixes the issue?
>
> Multiple reads may not be required with this approach. However, for
> the purpose of testing, please read the value multiple times as done
> earlier.

I ran it on the AM625 board (am64-cpswxg ALE, dual EMAC, multicast and
VLAN churn) in alternating 120 s runs, so that both variants see the
same conditions: 5 h during the day and 11 h overnight. Every read is
still done twice and compared:

                                  read pairs   differing   give-ups
  index written once              12.8e9       12          0
  index written twice (writel x2) 10.1e9       0           0

The differing pairs in the first row were 6 times a second read of all
zeros and 6 times two different non-zero reads; each was fixed by the
first retry, which writes the index again. With the index written
twice no pair differed at all, also none of the non-zero kind, so
those were most likely not hardware ageing either.

Together with the run from last week (index written once: 4 in 1.2e9;
writel + readl of ALE_TBLCTL: 0 in 1.0e9), reads after a single index
write differed 16 times in 14.0e9 pairs, reads after a repeated or
read-back index write 0 times in 11.1e9 pairs. If both had the same
rate, all 16 would fall on the single write side in about 1 of 10000
such runs. So the double index write fixes it on this board.

For v5 I would replace the double read in 4/4 by the double index
write, which is cheaper: from the numbers above I estimate about +30 %
lock hold time over the plain single read instead of +100 % (not
measured as such yet, I will measure it for v5). A statement from TI on
the root cause would help for the changelog, and on whether the same
applies to the other SoCs that use this ALE (J7200, J721E, J784S4,
J722S).

Regards,
Manuel
