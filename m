Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299983;
	b=IZYudbrrfaqBQcGuRkPEil9+lVXztJMg8dJTKxxjzVA0+U4PqYm6QvAiuTyRA74Tn5pO
	 Ae9LclyJ9d3Nn12bCeCBGdoNNv1SNOVA0QW9FHIuFpRPdwAVY85y3YpRvf4ZWQCGh6uYm
	 g9Avehm/XWTL0StFY6+rUBiL7BktQDu3uBg5cXmWmj+KuZPytH4BcIWMucJuKRvdLFuoX
	 1fuEvqrTvrKM043t3QR3HjZV2yCIvRxiEu+KllI+bXUOkbeAisqm2coVJQmkDDaDuR1dE
	 JUG2C04XEL2CYur1fS0Df0lA4y9sN3O15ej/4fF3gP17bRqP/1ec6D4c2+fHBH5oHQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299983;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=fz9KSscSF7GLJ2zaIKpbrKNWpe4FsnbfaGKcTPZI1hI=;
	b=wyX4nSBoFS9l6e569xMwhWojmW3TNBUN7FkE84cwAJrCuy0BsXrwKR/iy6W/rwT93Iaj
	 X9+dkX8teAjRXEgnyjnz0SWkWUy8BuSBrpb2M/pBgUBCXwCkWW20Ym7b99ZesZCvZkfMu
	 H9jf0/8duy3UpJRmKu+2dYTxDdt8q1GS0QljyIpla3W2n20QCBNYnNP3vNCjymaoiVa3M
	 1Ms1c+5AySr2EvqIB20hiAZed8/GTlkahi5GrRCY/schm29yPaCqfFUj0w6yJiay03A9J
	 46tmRR00VaeNAp5wC69KvBlrtxcFvJ46Oho/vzRVhnSil+DyLoVCl9D3lrkdJeD+W7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amperfied.com;
	spf=pass smtp.mailfrom=amperfied.com;
	dkim=pass header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=TwYTzkLN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.112
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022112.outbound.protection.outlook.com [52.101.66.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D885F606A6BC;
	Thu,  3 Dec 2026 12:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D885F606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amperfied.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amperfied.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=TwYTzkLN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DqPNeElQ+Y6ENSLQsGl+rYWshlK93RgxG5IV23fiLlXNZfIkysHxvX4spH62wmEFzpMBiwjGcNlLtCsHXQL95BJUwIU9dEcAdwhhLYAZnvjjDmd8mHzj1TiRs0Sr0UTvmKb2GywA4+4Z2GKzc1puJrec0RP+0BnzyCi7vZ+uCK/7vEp1SEUPULvGdoTZw/P3qnmsgwpRe7T3Rmh6iSB2FAxBmBGRFcPwX1D0NWpCslHHAfEcreYM/EenmhGTcT63PGj6wjYs602EXfKvKkmO8bdTP/zRe5Lt7uXRudON3f6wAwLZzRdOixNVUQtm2Qy8v05BclwLFCfc5Fb4ghwY2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fz9KSscSF7GLJ2zaIKpbrKNWpe4FsnbfaGKcTPZI1hI=;
 b=Kx6ObnyYR/9nVLfaNmAs28Xv3Y1n4jQvo2vXiiGDyGZ5B1mUrE+RDUkYXpb/LmC34Tjkkzhswik4IOnN8L+nrZWZAt5hcoOttbwIE+YFb40M0PGKamY4+9mjTpZAYAFKhedP+CAcHxtCSN3cu2wlrx9jYIoWyNiRTCWl2YYPPhqh6ZSikr3F8CEuCPsgWrr2mug8g3bgLL8mwn/iFeuyCclJ5BwcgxqasSjY7FSUyF0WRM0K79T98kl8ZXzIemMbf9T63Qh7+3I+ZkewCbWE40+E7aCqiiKZN094PO0a1WgHmOpjDkGcfPj/alvu4S5+3AJnKdn0PpSh0WepMybU5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amperfied.com; dmarc=pass action=none
 header.from=amperfied.com; dkim=pass header.d=amperfied.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=HDMnet.onmicrosoft.com; s=selector2-HDMnet-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fz9KSscSF7GLJ2zaIKpbrKNWpe4FsnbfaGKcTPZI1hI=;
 b=TwYTzkLNulHbVKoPgh+NZV03X2aYF3UQ1+Q1W5CaMuM6SMHdCecDnGm+Nlx3YIAiPSCIosvh6IIk/u7uIXA0YQ7CYFz3q4popMQmjlm32/wGKGBG6hQuV5yt9TclM8T6R7Omj7gYZNjUNF3jEk6gWBBcZW+vmqRJwWwei42yWc8=
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 (2603:10a6:20b:7c2::22) by AM9PR05MB7699.eurprd05.prod.outlook.com
 (2603:10a6:20b:2d2::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 12:12:54 +0000
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281]) by AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281%7]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 12:12:53 +0000
From: "Janocha, Manuel" <Manuel.Janocha@amperfied.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "s-vadapalli@ti.com" <s-vadapalli@ti.com>, "rogerq@kernel.org"
	<rogerq@kernel.org>, "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "vigneshr@ti.com" <vigneshr@ti.com>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "kuniyu@google.com"
	<kuniyu@google.com>
Subject: Re: [PATCH net v3 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Topic: [PATCH net v3 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Index: AQHdgkgQA8YgZFnqYE2hqUaVoD1KzrdLJZAAgAAVHSA=
Date: Thu, 3 Dec 2026 12:12:53 +0000
Message-ID:
 <AMZPR05MB226513279C8DC17AC3D494222B804B2@AMZPR05MB226513.eurprd05.prod.outlook.com>
References: <20261202-cpsw-ale-lock-v3-4-b40dc361d6b9@amperfied.com>
 <179629543898.3146.12845633090160671237@kernel.org>
In-Reply-To: <179629543898.3146.12845633090160671237@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amperfied.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AMZPR05MB226513:EE_|AM9PR05MB7699:EE_
x-ms-office365-filtering-correlation-id: 059ac5b0-0dca-4817-42a2-08df5136c227
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|5023799004|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261022113327099003|261022115727099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261021135927099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 ZxTVNBNz5FdL5L7rsFdvLtPB1KnVXVJWBqQqadE34OGjbdLJCohi3sqq8NwmemCT8F2GPHkuK3bbwORMhVjtiOqsxNdfxRFbLmvpcld4M9/0wbPusVtEV33a6deUUP76AApFCBy7b58zoLKF8pkgyDkbCOzraMvoMobhL8+3DpUDFuAPFIBl75pmbvLShkTixQWBldx6qXAwH0cMtTUV7d2eM9daTAm5uE90EfOtb+6y3Jy+LPD4IBKBtw5p9Jalr/JBM+jnht7qFRD5IjJgN+3tuyVGukJo/vfQ+e6VTsxpp9DWxGXhGRO5CQqGE3h238vW7/kD8udr4ZSvgk8NAiB2l+Teq06jctCdn2biccasbM2oldA7ag5fkhTj/4+3QSv3uPLBp751775FxFm+FtTxfsBkksyNszVviFO3G15kvUvuqIY+s1+IgymN2RaUhFVVKUFqvyUoc7xIQiZOZy5YLig6CgCgCgavFOC/jsnmWv8qFGiNH5b/Yfd7LapMjTuxJrsOgoSpRCrVq/X8rYT7haegIkr1ykslsMCtwtPVkP2YVmhUXBbIgAcenm4jxxGuF+MgMGNzTJbP5Yh+PO+XUnfIJAg9nAZ2CXlEuTjplSQs+OzJiaXbg/PxZrqGXvucKRkbmUTpZjAXvCvGCoCRZ3CjgcVePIVBg4fOv5P9oI0OYD8k16vOnSDkwg+TgNOAA/JfF97bxgoIEvYV9Lfp28cwActMW2pePwgya4k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMZPR05MB226513.eurprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(5023799004)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261022113327099003)(261022115727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021135927099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?J8XU+k82k1IspomaMHP3Y0GqVGkRpyyeiGjACIeS9nDng8PqSj7/+eTtZCdr?=
 =?us-ascii?Q?QFxHh/EGNPdjQXwh9GQlFg0IeLtaQnJTVLLcaapzreVORJTWGgI02/XA+wgn?=
 =?us-ascii?Q?4PkXweuoC5v4+lgU/Lap6hGZclMDqa0E726wn8NaIeS8hnEkjb5oPAX59u15?=
 =?us-ascii?Q?50lnppNtVXffDyS6kbl88w2ePqpF3VZIZzyViaArZ+mtTDpOVXKmGwDYgY3k?=
 =?us-ascii?Q?FF4Za9cZdehX7WE1Sn74Yat1HXcrUIjqv4OHSetdHwQs/kIlkHxMUxTixmrr?=
 =?us-ascii?Q?5dNiAf536j5XI4tzFcD2/gtjzZCprkZ+jvBqckRkCBmeJevzyNzgrK2fNM8W?=
 =?us-ascii?Q?cBqnzk28JMbeiSC1e143L2OW1dLoKybSnHDTHm8cEZ0OZg6S6vHoo2BHiCLS?=
 =?us-ascii?Q?8q5Ng7GH92R+rdQSN3+BW9JSN8+WykouTsBUGL2FwodTSDYP5Lme0S3QPR87?=
 =?us-ascii?Q?ymeJSUll/sdZ0UuyEo2ihBqnY+kw3faJE2Xjicy9OLQZQWgH8iaId0t0Lqev?=
 =?us-ascii?Q?Z6QrVhk15p4zfQL/ql/AF7h2TakASohSiuEGu9Acoy/TbhifZI7ktM41UxFF?=
 =?us-ascii?Q?yB4imZBw5fBNJIuE2tWiEcszpREllmaux7wLnOeY/p3vgnML4U78s86T/Ob/?=
 =?us-ascii?Q?2SJGyHEz4yFWbDzaAIfNDfPLWSrbKha9ZueIomAaN2aZfNRYbsTpBZ2cOfWs?=
 =?us-ascii?Q?A41TRJu/DdHWwLLEiLxpKPxQiBjQWUMpGs4Y23pyXv6Wl02ALlm9jKye+sp6?=
 =?us-ascii?Q?d2+yoRiJFULqqm/ZQLpf/ala/csOFQTxf6+IEvrJuveVJAfdDr8enYR72oLE?=
 =?us-ascii?Q?dhHjdSj6cPgeRJoNozPL/UAtEqev+UZljyWozAnO7saziFdB665Vl0eSgP2E?=
 =?us-ascii?Q?44kxnPGiY+Q45XkneneUdux90XhScQhPHSoACxF2jZNDXcJyfbj/YcQLzgbN?=
 =?us-ascii?Q?pVfoPdTQmg1d9kRIyEs9wpOQhZ49GPEycsWhOKYIKmPwSEF5z5ymshtiSMYz?=
 =?us-ascii?Q?sBpcz3hyTj19HqHtgz3EdIC4KMnGbG6vOwiDr4Skf91u9PWlLho2jkGWbQ38?=
 =?us-ascii?Q?+Wy/atP2KvvZRXY555foYZj+ceCOsjdZsec2s7YFUSP69NvkPBUvJcI2yjYb?=
 =?us-ascii?Q?2felHZdwE67RG2SP8y49748W5/jFC6y8CTf/7ytcBKLdDL01fKZcYyZPrTvG?=
 =?us-ascii?Q?XB9uWsTHTKLjxsoypQAnRV+KSfaqLdQOmsQ2Rjq0KeDlr6VaQmK4dMC47EuM?=
 =?us-ascii?Q?3JdVjJqjAOAKTcHV9MwBeBPnVZ4TL01YI9zKAKWjooIbkfO1vF3Eqe4h7sLm?=
 =?us-ascii?Q?1btlWFYfiCyd2dxQwfNn8YrAKm7NI1qv9iqvlLnEiS74DwQ9pO1VH8qLqR8D?=
 =?us-ascii?Q?GnUXiqB2oH4a5PfOqQL29+QArT75a8PdMFLwvoJDUSYfjMpqMfW4rhnhdHHi?=
 =?us-ascii?Q?vW9sadmQZ4FQFBxkFCWVMh1knDoMB+FhyNCzOVEzHNk3ku2fPGpTcwgVwfXt?=
 =?us-ascii?Q?Eu81YrETIEMKUic4f38m/0DvM6kCezQlse2yLc6VbvjnLTCCwfPKdEMbN7Ai?=
 =?us-ascii?Q?nnkWyCThPN+m8HR6g/8BJiD0x2CXrJK/xZXxLZSChaL97I7pf9OHNgi52sNw?=
 =?us-ascii?Q?b+I85dX06Z94M2NZ5hqr3P5WW8HP2TURt1jIDYt2l+8OJ41Q7jCbG9jrn0YO?=
 =?us-ascii?Q?q7ZOzE/86eo3Xn4xcCRdfmUG1vvQXKEyd3gbsphI07QWbvQEUnywCGuajqQH?=
 =?us-ascii?Q?K0e67hwubNnaZuy8K4oWZDwEG0MvuiM=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 059ac5b0-0dca-4817-42a2-08df5136c227
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 12:12:53.7169
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1ecae040-8cfa-4ec7-b64e-d74102821989
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZHsNzlk1GXZiUTMRWv7Jf/6GlHwUCOaLco43xRmEpdwIYtsrVG2gSsnJXzZZZOSyfhU+ViHolnNPWcC2DcbWXzoW46CtYUEbFOlUDsJQTrs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR05MB7699

> When this returns -EIO, what happens to the data left behind for
> cpsw_ale_dump()?
[...]
> Suppose the give-up path hits the index of the untagged VLAN during
> suspend. Could resume then free or replace that entry, which is the
> failure this patch is meant to prevent?

Yes. In v4 cpsw_ale_dump() returns -EIO if an entry could not be
verified, and am65_cpsw_nuss_suspend() returns that error before it
stops anything, so cpsw_ale_restore() never writes an unverified entry
back. The ethtool register dumps ignore the return value.

> Before this patch, cpsw_ale_add_ucast() could only fail with -ENOMEM,
> and cpsw_ale_del_ucast() only with -ENOENT. Are the callers ready for
> the new -EIO, which means nothing was written to hardware?

Not all of them. -EIO only comes after four read pairs that did not
match. Without this patch the same misread goes unnoticed and the add
or delete works on wrong data, which is the corruption this series
fixes. With it the hardware entry stays as it is and a ratelimited
warning names the index. I would rather not grow this fix into the am65
callers. The give-up path was not hit on hardware (about 309000
multicast joins with v3).

> Could this leave stale VLAN, unicast or multicast entries forwarding
> traffic for state the stack considers removed?

In the give-up case, yes. The alternative is to write back an entry
built from data that could not be verified, which can overwrite the
entry with the contents of another index. That is the failure seen on
hardware, so leaving the entry alone is the smaller harm.

> Is the "am64-cpswxg" ALE dev_id actually limited to AM64/AM62x?

No, thanks for catching it. am65-cpsw-nuss also uses it for J7200,
J721E, J784S4 and J722S. The v4 changelog says so. I keep the flag for
all of them: a verified read returns the same data as before and only
costs the extra register accesses. It was tested on AM625 only.

> Could the free-slot path get an extra check, since that is where a
> false FREE does damage?

The changelog names this limit. In testing the two reads of a failing
pair always differed, so v4 leaves it at that.

> After a flush or an allmulti change, can the ALE keep forwarding
> multicast to a port the stack removed, or keep withholding flooding
> the stack enabled, until the next rx_mode change?

Yes, in the give-up case, for the same reason as above.

The nits on patches 1 and 2 are addressed in v4 as well: patch 1 names
the patch that depends on it and carries its Fixes tag, and the lock
comment in patch 2 says that only the writers of p0_untag_vid_mask are
serialized.

pw-bot: cr
