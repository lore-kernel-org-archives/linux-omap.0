Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977942;
	b=L52g/jdZ+iXQF6c/QSnLNrH99IJRKeY+AmlWuAZU+C8WWrpld5L2yei+7hmOJQSwJVyy
	 oArUW4HXzCrXTJ+zO1yU3vyliQMuLUb24FEDQ03/6Mj3NPsagLhinILOdNrlmaFcW6CGh
	 lkiykk0yEY0dHG/gSFqRPJ3EVaE93/SKqoe2jng6ku8QLslylcSsjVi25gC9bVzdSBexA
	 0vVx2b1ZXPwVc8RsvepZX5IP5WtqDk/tPmstyreEY7GVgQ1d+iCoRpLyUAsksAbRN19KO
	 2QoEm2MfF9uRPhJcpUDAr24PC4bda4XIJVBiYihFwrEkWTSqzRcHjQCEuGHLkLFEACA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977942;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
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
	bh=EHSEaVsGcDKLl/lcNNUH/Nd3WdzIGaCtMHx18udi1KM=;
	b=OlEStJUNNyW55p5bq0S6BeibWHJNtqRgOBJ3GrPBfv/SGtr/Xh2BswPYXTYKDpVfIZxA
	 n5hpORCpE5Qfd2Guu49av/rH3V2t9ccAAXyzwZkHKcJRvHa/1wQSw4VEijatgeeEKIgkF
	 TtSty0PuWhVELl4laSDvA5DfhImIvqIQ2x/dfTgZxCB7Jjfw9MZLzAAneoSUWBsWTROvo
	 CsdDhjN/IVgLgUVJM53B2m9Ln2SWpcCh3itm042n24KC7WV68wwAuT3vMwVFsSKXB8btP
	 1pbX2J4+g+L4j1VoOqWl8EjY+c5AM3rCTLm1dWsxPBY5q5igyldLPvWI02EGrLikYGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amperfied.com;
	spf=pass smtp.mailfrom=amperfied.com;
	dkim=pass header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=SEmq8Q4W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.137
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023137.outbound.protection.outlook.com [52.101.83.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C572606A31D;
	Fri, 11 Dec 2026 08:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C572606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amperfied.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amperfied.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=SEmq8Q4W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cbalbkG+f0bbr5i4mXsuukaE7MV6STs49As60W7lMxA4mVzEaw1SG5kMPxbbTGCa8uSZcxe8IWu/YF38JGBXhnMcI+TzwJfmuPlyau74kO0Y+bFwkXzoNx6cL0VK5yhWeEU6GjliDNiB6fzJZSi1TZLz/abOwtquJLVDMT5XEg+bxVZxidx+l8sSdUBbzctFHhATLel22qEfcGFE1szkfFtxE6XBg95FWBdgVAQlCsSHn2qP6Vlip9Qb69McY2LOPCPrTklmq9tLuXpzekYtnKZHrbG+/0GEu264ev7H72LNjUFU6G/+hIc0AvjvKxchuiuhvLvWHYq+JIFvbB0SUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EHSEaVsGcDKLl/lcNNUH/Nd3WdzIGaCtMHx18udi1KM=;
 b=gIb1DUSAzvqXq6Ev/pchWDZYsgEgFWrW+ESQoi3Bf+jM+yl8kkYCUyTa2pKhV991nYfG4M9dEAfH+6ZZZ1ufQZod98UBRd9u0PMjyRVYTmPHrgNv0xiz/9t5YZG1Duq/vV7ROQUHBFZ2JEMNz8fzeMOfpuI8KA161xUgUIgLBFdhUojHZ4gNC3hrp1XzAqr/jm8w6f9xSaza42in/CaT1Pfh44l6tKTux8VcCUD3Y242hPZMetjmknkUskZrMj/yYplzubeNHg24Ci1WX5RXTx5p1NurBgctB1DkwAfCPHM1Yp/u42/kmmY7K4ezYA7zKlLFuZ2KjNKTz+uY3iGaqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amperfied.com; dmarc=pass action=none
 header.from=amperfied.com; dkim=pass header.d=amperfied.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=HDMnet.onmicrosoft.com; s=selector2-HDMnet-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EHSEaVsGcDKLl/lcNNUH/Nd3WdzIGaCtMHx18udi1KM=;
 b=SEmq8Q4WkS1YKCeeuCHAht/U11cKJUHEJRxkwjZDi2ncn3pyS2XC39WnLnmIHc69g8xviYUhPC8sjDlnbPwqQGu7SWL89gEjiW/b8hPvtLQLc5l4zjIi4dpwSQ4cK/na98u5NkmKjgZl/YSoTfughdtHde5P9aRocmZ/haBwTDo=
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 (2603:10a6:20b:7c2::22) by VI3PR05MB843822.eurprd05.prod.outlook.com with
 HTTP via P2P; Fri, 11 Dec 2026 08:32:16 +0000
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281]) by AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281%7]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 08:32:16 +0000
From: "Janocha, Manuel" <Manuel.Janocha@amperfied.com>
To: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>,
	"rogerq@kernel.org" <rogerq@kernel.org>, "s-vadapalli@ti.com"
	<s-vadapalli@ti.com>, "vigneshr@ti.com" <vigneshr@ti.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>
Subject: Re: [PATCH net v4 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Topic: [PATCH net v4 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Index: AQHdgx/XZs0cG2T9h0e2Zur4yA/aBrdWM4kAgAFad7A=
Date: Fri, 11 Dec 2026 08:32:16 +0000
Message-ID:
 <AMZPR05MB2265135919FBF970E3EE20C1DA80532@AMZPR05MB226513.eurprd05.prod.outlook.com>
References: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
	 <20261203-cpsw-ale-lock-v4-4-4ecfbc4bb042@amperfied.com>
 <7f95f110c49b876d8cabf94e663b096ae03a5615.camel@siemens.com>
In-Reply-To: <7f95f110c49b876d8cabf94e663b096ae03a5615.camel@siemens.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amperfied.com;
x-ms-traffictypediagnostic: AMZPR05MB226513:EE_|VI3PR05MB843822:EE_
x-ms-publictraffictype: Email
client-request-id: 05001cbd-a2f8-4d06-aae3-b5d99a15602e
request-id: f4fdbb51-6b88-4ad8-04ab-08df576143a2
x-ms-office365-filtering-correlation-id: f4fdbb51-6b88-4ad8-04ab-08df576143a2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|6133799003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 096WEqYXiaoQ6j+dq2RNLRHBVAIzxSTa7cUjAbOHKmjn4gYHpooRtMj4qsuvE6N91MKGDBU+2iF1sEzJ7hrDuAYjOJAeCovqLxzgS8Vhbud6CAxg0K0rCk7yVbirmURpWFDkZ2o6YBKdZw+zVnp0KEJI+TuloOL7bpT1Bd/3hkdJq5CP7LIJFPyMGUkVmdRH/vC+8UmwzvjJpQ3bkcJiXKNfqlV2oQh40TUPkeBp6sRqPpyYd0x5qTHLYTzNoiFbXblwHP5zupOpcPDcZyu1BmCC1Y9qhEFu9w5OEUPGisew3GNDwU7dIUN8/J85FXq4km/vK/nOxmomkB79g0QzwdjNX8iFbbqP3OtMid0MLO42wGCM0d1BwtX5LLAU4dV0EZWo3eG1xYUyXDzZjdR4waJDnH/wG0f9TxuHNDXprV8a6byyM4od7Pd5WKiLf3hr+F3/T/gg9mE6PPpK3gqxBixLh0YF8YAJL1kLsS6VOL9yjRadkk2ppaP26eUfu7yG2qY9d+wC/VjeoomEPeS8iB5clg8ebzFYwsUqE2qK+A8kRVkSYa23WaQcpJ325VOXwNikPDAd9W6AqzY2ilardL+JV/YzzXyrwZ9VLucYhHuLqW+j9fzYrVeW4K5XoZlfCgb0qHdLG4s/cn1P7DtQ0mfCdnX8zv+FnqQYGwYgfIk54rrLU9c4faHvEic/m4p+7OvgIMj7Xg9W29eY3EMbuZM38jd9NDZhxxZzV4rIOG8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?keDXeuqNuO++9NUSLiG1FXXhuT9XqvO65eSES5zQZ8WeH1ST/W/o8/GMrnDb?=
 =?us-ascii?Q?srujX7LFOTluL3VwgVUfG+gd9NnyP4oifMNtKwcLLvqDZQXqQUYWujjCzsJF?=
 =?us-ascii?Q?sFy3lTRWKIQNATfmVdEMM8idBwJ3SW2IhpotoimtAY7xFv3zVXYpPGQ6yUMs?=
 =?us-ascii?Q?/PN+HhZqeBq9XAhnl2qXAWWnhGfEmDSljDb61UTByhT+YRjM6ezxxvMdXwok?=
 =?us-ascii?Q?+7+sKfUFItvWKr0svkxK+qmNMJ8vUpS1l+NQDuBhJ4Hirp2o8SAt1hLMG4yg?=
 =?us-ascii?Q?SZDtsIxGsKVbhpkWqYbvn1qnqyO5qoJmNMLPo9gKEAkHPQYKp3tIzALR/DVM?=
 =?us-ascii?Q?W+xaPm4wf8DSjWxae5zFEjx1HexOTpJSKThqsXa5c8CnKdOYVjjdAS7YMEw6?=
 =?us-ascii?Q?n+mtplN4fAHva3Cn5HHw66del/4lenD2gywQXTGyMqcj3O5lpxzgCSn57YKa?=
 =?us-ascii?Q?aA/mRFJYBhwu6faDCdfXhVBS0lJm8+0wSpuw9ESVtzjrJhtoRNObbtzms9kJ?=
 =?us-ascii?Q?WICB1oANZfQovye5vRdkgVR0NBv2vahuXsbkQuXEHSAADR9wI79DJiGzov+n?=
 =?us-ascii?Q?wDhPCrP2YcvYkkhB/aGhbFDwKxbl6rd6hwoZ5I9BfG/l7Ar8k+6/C3IqsMzc?=
 =?us-ascii?Q?z6xrMBRqrXd7fw31GpFqYhvhj5C+gVwjscCiv06D2gBk3L89dWvISFQDaf5N?=
 =?us-ascii?Q?96urhQ/NwPeYeTVzHJTLveudWGsjfJCvmZ6Wt24j4sA/XPlqcwd41CjjqyUu?=
 =?us-ascii?Q?3ydfVF0Yy/gT3cHeRd9gh+PO1WDLyycKfCqW1tzpicw/G8rhb2gFflv3PUsE?=
 =?us-ascii?Q?Xdudeb5PcanEA/WVFgQnaoBW5bDZyPG+HogbfIU1BCtZ7S3OYHJJfdB98Fxl?=
 =?us-ascii?Q?LsP4ntXUs9Qkxvwojwymdl4MLrTXrx4OMaMQ8mJx06JqNjA6e9ypkZe1aW97?=
 =?us-ascii?Q?qW3Thg4Sb+HsXFuCGXG2ZvG++LGPJX/NYxSRxiWd1K0ngM77MYVEdU9BfhKr?=
 =?us-ascii?Q?vzVnlCkMDQ+9Qru+/4WOLnX0gYa4SdhKSXY3WC51X4mikl5PQI1AGlyUl2vb?=
 =?us-ascii?Q?MfAApDhtFKDt5FFn/EJobaycOp9wckVPSaMEoj3K61MKFqJ1mqX31IdQgStB?=
 =?us-ascii?Q?KQwJQ/4aIDR1zyOM5xUt5wQK/w4J1DX6Z80GgiQSbLjRpiXqSNOWucJqWKKF?=
 =?us-ascii?Q?J7qr/wGapBwJL25mLdlYB19lKNInqPflgEdSg0hSZhMp5L7BssrZgSS+TBzF?=
 =?us-ascii?Q?4Mdhh7m9b032wQriAaVpHbc2k8dZnT0ryS/ZDfZoFhM0yftHo0jMvpflViTR?=
 =?us-ascii?Q?h7r6POySDEprdgDa1lPYheWh8Zb+E5OiA/gs/6irrTMFQisQ1DwOVi5ijKUv?=
 =?us-ascii?Q?VdAmtEzwooGfZcHIHdwRt923pCKj9KbXZfDqxrPuHIxAAs4nChY6KHXQIvVw?=
 =?us-ascii?Q?9RoBjitJxZbbJ5AOJzdV3Y2E6vRgNqjpoKVdcXcaI26ov3651MEmlTD+h1lU?=
 =?us-ascii?Q?RugVCAw1K/CpgxkmrB0QQYI3ldlcxp5DZAdVixiRLfXjDMWg9yah5UniDi92?=
 =?us-ascii?Q?V6bBtG6RbdPBQy05T25BNPTIaTDoNeJpX9jXav2wfrDWmRG+5JKV343Zzf4T?=
 =?us-ascii?Q?Cp3FrAzgLFrw1kIXX0zHAfpzEgSDxkDAf/3hpU967nlNsMadbN1TPHlqbKK8?=
 =?us-ascii?Q?pzzE7P4AS+DIYEi5qACrdpbLJQw44yWjS2kYnZAVlVP/xoXru3w4EZe7WVHh?=
 =?us-ascii?Q?Md8DF47ib/Ugf56jSDBwRDAj1gzubtY=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: f4fdbb51-6b88-4ad8-04ab-08df576143a2
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 08:32:16.7796
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1ecae040-8cfa-4ec7-b64e-d74102821989
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5IQfSMI9qwK/SFXq8gFPMAr65SCNqYlF7gtAhSv8pr+GcL0lYoJAz6Vk6pWkh48yIoBBMzTcAALGehHHSG+fTpbzqtak073bIPNFNHqDc/I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR05MB843822

Hi Alexander,

thank you for looking at this one in detail.

On Thu, 2026-12-10, Sverdlin, Alexander wrote:
> > TI tracks the same symptom for the J7
> > CPSW ("j721e-cpswxg") as EXT_EP-12856, unresolved, with the workaround
>                            ^^^^^^^^^^^^
> Will this number be ever available publicly or is it pointless here?

It is public in TI's issue tracker, "CPSW ALE Table Reads Return
Incorrect Values After Prolonged Operation (>20M Runs)":
https://sir.ext.ti.com/jira/browse/EXT_EP-12856
In v5 I will add it as a Link: tag instead of the bare number.

> I suppose a readl() readback of the table index ALE_TBLCTL has been
> tried (to rule out possible posted-write issues) and didn't help?
> (because it would cost significantly less than full duplicated read)

I had not, so I tested it now on the AM625 board, with the double read
still in place to detect wrong reads:

- double read only: 4 differing pairs in about 1.2e9 pairs, each one
  fixed by the first retry (three times the second read returned all
  zeros, once both reads were non-zero but different)
- readl() of ALE_TBLCTL after the index write plus double read:
  0 differing pairs in about 1.0e9 pairs

That points in the direction of a posted index write, but with a rate
of about 3 per 1e9 reads, zero in 1e9 is not proof (it happens by
chance in about 4 % of such runs). The readback alone is cheaper, but
I would rather not rely on it without a much longer run or a statement
from TI. So v5 keeps the double read; if you or the maintainers prefer
the readback, I can run it longer first.

> What about write operations? Can they fail as well?

Not in my tests. I read back every written entry (with the double read)
in the same runs: about 7.5e6 checked writes, no difference. The lost
entries this series is about were always explained by a wrong read.

> The ALE writes the table itself: HW learning, HW auto-ageing
> (CPSW_ALE_F_HW_AUTOAGING is set for am64-cpswxg), and the ucast_type
> touched/untouched bits. So two correct reads can differ?

Yes, they can. Then the loop simply reads the pair again; it only gives
up after four pairs in a row that differ, which needs the hardware to
change the same entry within each pair. In dual EMAC mode learning is
off (ALE_PORT_NOLEARN), so in my tests only ageing could do that, and
the give-up warning never appeared (0 give-ups in the 2.2e9 pairs above). I=
n switch mode with learning on,
retries will be more frequent; I have not tested switch mode. I will
mention this in the changelog.

> The above makes sense as a development step, but I'm not sure this
> has to be in the git log forever.
[...]
> All the development history belongs below "---".

Agreed. v5 keeps the symptom, the consequence, the fix and its cost in
the changelog, and moves the per-caller list, the test numbers and the
version history below "---".

> > -     WARN_ON(idx > ale->params.ale_entries);
>
> This is pre-existing issue...
[...]
> ... but it probably should be "idx >=3D ale->params.ale_entries"?

Yes, both in cpsw_ale_read() and cpsw_ale_write(). I will send that as
a separate patch.

Regards,
Manuel
