Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796648419;
	b=EdrmyZN+KNzbUJ1brZ47kH5cYPB7atTutcI2GovVsejIrts4wtLZIyBtCMUZozLWBr+4
	 f+ro2Til8s47/M54sgXGfvgoTl70PaTVYcL/d7FnGS1qQIn9ahMj5RGkYEttuSBS2wnnU
	 r5b4D+agY8h14neLocvep2fzFUNKSwYjQ2kxZ7ZMpPLTDpWszW4DoDVranJKcZa4ufEy8
	 ukjey2LBSQP2dof45S6ysM7oCt822AkHQlr0Pu4xXmmQj/LIta92w6+vjqE3ESLbYBr8U
	 CsHqxwzY1KdpxPnTdKUhA1DleUnstIs+e07Wjb7pRaNuR40Io092/vdnIWPvx0cZI1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648419;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=68wW0R329jtYsPRxXbY+XcsjDr6A+d44x7tYMtlEMfU=;
	b=4xH/YIDI5N7qcVYAcvf9zkRpSfBrH7vl1G8tsFmFR0A3xqkpdyH+87SAYMWmwvyU6Wbv
	 5ih2klVf9KnDeWlR1wXiNRp5zQieqhBirTElUEhS9GHHgEf34k0UK5dJm0j0siq2qOP32
	 L3Jrqe49mywzk9nT5pypoS0djKw/m+tUTRchDMwbq1IyrL3We6hXc6Qc0sm1e4ComMXpj
	 QDL2DcvtGMjUYc0ZddQiXBAQ+zRdCvgfvpvgz+fRpPgcY7IvXW75JH5GDPiiP30Lqtkzw
	 JXMc8fciuD+joXPXVgtV/G5oQ/5b7RR159r6pKPYdeK1IDcl/faKZ3OPPaHrSLVBcWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=goDpUDHo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.63
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010063.outbound.protection.outlook.com [52.101.84.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58029606A324;
	Mon,  7 Dec 2026 13:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58029606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=goDpUDHo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XZdhrcAmTNiBHYXiAgjqlhLzHcXJ90pBwD/4mRHQdsS4oihlAOptXU3rJbEXUNlma0nEH0yPUzwv2k89kXxnGPtJlmm/2wYi/R0/npqQkW+4lJ+Va3jM1rnIs/6PNZ8pyHge+A20MrCAEly6LXHNm1Z3LEibCAG1/u5lpFH8NMtcnMXUKsVT2J6yEpyiQeLxKaVfoQDC+x5wuaxVxdURGrfMxQPiVRo/taLPdfO+HI65fYFEgPGwAZFcX6rCoJf11EewY6rpmSl91e6S970GNw19IFbeoCgGGQCrRfFdTt1yDMEC//sYpp7RrOku+BIpYDLndha296a9sReeMHXUIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=68wW0R329jtYsPRxXbY+XcsjDr6A+d44x7tYMtlEMfU=;
 b=oMxi+2Q7rt6tbGg9ngUWnU+GTyCZhRDW2c/tFCKQz9lWT6nkAq2ak09LZlbrqN4NQLFBzq4cImeOqdq0xCDrBGry8RBm8QFJcnXG/v3ieMYXfyGBREnSe5zXY6qL3IwdCFJ4jsA4vHfS8JfCcujk4U7JxUOE2OOM4DoQXXBrpV3Iy/iEOhDMFIvvhZFEoJsr+lPfDIZpXPzpgYlAcdM0ajRXhqcuMN+VEwIOw/bFyeIMjat3DNZPsfkjv4MsfSIC+safOEAnE9jxkHu5ZSalZKoIAXCaI2+/oI6vWc95eJY7I4vibhfePot3hidy8jB0AthM1Kgu5MbMbf9ckPaHMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=68wW0R329jtYsPRxXbY+XcsjDr6A+d44x7tYMtlEMfU=;
 b=goDpUDHobbHGOxiOboopx4UdjI9s0NexIigj40+5b8bwR9XUsWRtjzFxGnWfLarGPYEKLe57M4w9Sk/nATs0D6vAzK4ezu55SEl6kJzLdAxGDA7QJLdsky+EJ1QXPj28x5YEQQWeLxEisfxlwTUe6mL00WSBdyv596mU0otSJv6Fr/zxJ54ru+oV7Ylf6mJPqiBEAH2kTGX/7garGBPJRbtgLZJTFc0y6xhjZAaOuxUvrGGrXnIhHNz8WKaACl9H5WrWCmHLsZ+pRY+ewrJDR8S3TxZqFUDO9k36+y+bQAqpcP0AsdkJaB6O32U7QNDXGHedYb9b17hb+yrtA1WZxQ==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by GV1PR10MB8568.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 13:00:14 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0709.005; Mon, 7 Dec 2026
 13:00:14 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "diogo.ivo@bootlin.com" <diogo.ivo@bootlin.com>, "linux@roeck-us.net"
	<linux@roeck-us.net>, "wim@linux-watchdog.org" <wim@linux-watchdog.org>,
	"andreas@kemnade.info" <andreas@kemnade.info>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "tony@atomide.com" <tony@atomide.com>,
	"robh@kernel.org" <robh@kernel.org>, "krzk+dt@kernel.org"
	<krzk+dt@kernel.org>, "aaro.koskinen@iki.fi" <aaro.koskinen@iki.fi>,
	"rogerq@kernel.org" <rogerq@kernel.org>, "khilman@baylibre.com"
	<khilman@baylibre.com>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"thomas.petazzoni@bootlin.com" <thomas.petazzoni@bootlin.com>,
	"linux-watchdog@vger.kernel.org" <linux-watchdog@vger.kernel.org>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>
Subject: Re: [PATCH 2/3] watchdog: omap: Add support for reading boot status
Thread-Topic: [PATCH 2/3] watchdog: omap: Add support for reading boot status
Thread-Index: AQHdhkrmUUP1Jpmf7kaFOtz6J66lXQ==
Date: Mon, 7 Dec 2026 13:00:13 +0000
Message-ID: <99decf6facd495b9fb9af7f08fbfdd58440d1e99.camel@siemens.com>
References: <20260911-omap4-wdt_boot-v1-0-637d778a4a1e@bootlin.com>
	 <20260911-omap4-wdt_boot-v1-2-637d778a4a1e@bootlin.com>
In-Reply-To: <20260911-omap4-wdt_boot-v1-2-637d778a4a1e@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|GV1PR10MB8568:EE_
x-ms-publictraffictype: Email
client-request-id: ad71cda1-846b-43dd-9173-0515777c1eaa
request-id: f39a027a-ae77-4937-73cc-08df546208c3
x-ms-office365-filtering-correlation-id: f39a027a-ae77-4937-73cc-08df546208c3
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|55112099003|921020|10067099003|38070700021|56012099006|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261026121527099003|261102123227099003|18002099003|22082099003|4143699003|11063799006|5023799004;
x-microsoft-antispam-message-info:
 KSOciNccgCc8B9BxxFUhxKQLTvT4a1bVKnAoBRc4Z75Xbitws2VwlkCS0Q2ruk5rCzqEsJcB5RnwEuTndLJOdceBfxqHcnC8s/Vz6QU+cJTURn0+Mt118JkI3+t3vzIFFI1qc0WhDUpCBhGJf13Co4OjRWIBXO3zfH8TtKdUJKpzPo7IC3smToYIuPOUsFOl4I4cuHvetWQtFaPESKcBMF9G0XEWls/2PhMh9cK0oY+pjEZNthXSsdEJ2gJrfyHdyQrBXqG3ck3PmXQgI9C+lXpmmBQJbVdI4jn75mlZBTIIXOr8TeBZggGyoukwJU4fPzb35e7hXm4Kq6+11T1SoonBrcCV7QKfbRPxjG4wTE4PEhV4Ki7FmaA+Uh+qTO3DBEURdx5f2HHmhmOFro4b1ih721xSzsU4KQlhK8NH+vrRjnPn4H5pF1wtXqGPhCptW2u93FlUMpkc76vbAS3G/7PMO7qknJQbE1X+Kp/nmWnZ0j2UfGwYAZdoutKKwO+UWKhAjGQq9j3a0+AqgskLnbJwfnQwiFraOShYnoOD1aK9beY01wZRZgndC6TDTtD9DSYxCd0TuihGGemCfE4SpBUVphQwuWxZcDI7pbKBd8ZCMOChiyRD71+FTBqT1iB38y9jsbXv1JdvPOHZVtlnZH/u3OyER+iIURCNH05lAY21ZWM4h6muVLK1UsHBhlBi
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(55112099003)(921020)(10067099003)(38070700021)(56012099006)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261026121527099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?akQvYWZnOS9WejdMSmt2SkQwYndmSnRJUDB1b1laMGg4emcvRFB0YzZidFRT?=
 =?utf-8?B?Z1k2a0VGeGh6Vks1T2JXNGV2emVYOWQwbzBJVTlmTk5oQnVHMW12ZExmUHBo?=
 =?utf-8?B?eGVIQXBWcVE4SnQ5VXczYzVhUWpab1BYS2RFd2tmYlZsMzIxSWZBMnlKb1NM?=
 =?utf-8?B?Q05EeG1nc1UzZDN6cE9JdkFkeUNiUHM2ejg2cUlEem1mZ0prZ05hS3RWN0pZ?=
 =?utf-8?B?VDkvY1J4czVNcEVqenRDdWlMTjNwNU1wOWE0MzRhSk1YME9Qck9IUzAzK0Zm?=
 =?utf-8?B?U1R0TktKRmN1a1BWS2QzQUJ6d0M1enJMMWIxTjZvZi9PdFRReUdQWHhWYy9O?=
 =?utf-8?B?WEtPSGZIMzlBSkNpRnRGSWdpSE5DVUF3Q2NSdEZPM24ydndrdnRYbWpxS1dD?=
 =?utf-8?B?ZjVPYnU5TTV3MStZNWlwTjdLU09GNHpOY0Z2MHp5aUhZbTNFUy91MWJ0L1dT?=
 =?utf-8?B?RWFCcTdQOFloTzNvUUM5RURxZ2o2RDdaWVZjWEljMlRiNXFoTG1VQ0d0NWpz?=
 =?utf-8?B?NEtyS3hjK3M0M0RQV21FcHREZDZxZ3RMcko1WWZ1OThWdHl3aWY4b1ZDZlJ3?=
 =?utf-8?B?NXdJQU8yWHdXa0FOUHo2YnI5U3V2TjFSSFdHV0FTWmRkQktsQlRlZXhYclQ3?=
 =?utf-8?B?VDVPbkN4UmRkeUxpOVQzWmRLQm9RTWlmNjd1VmpZWjU3VFQzWlJPeStyV0lh?=
 =?utf-8?B?a0dBY1FuV201VGZBOEZGMWRFcWFOSTI5cm85N3JMTVZyZWFwRXpRdGsvUnBy?=
 =?utf-8?B?M3B3UExCV1VUMWRqaG11ZTdmRmU2a21XdlRuRFZ6eWJQdnhFQTBheVhaL2RI?=
 =?utf-8?B?dWp4cTFJQU0xMDIrNWwxUFY1TDdaZ3lFSWI3MUNlb3cxcU5MNGRHcEZ0WTAz?=
 =?utf-8?B?MjhQSTluR3N1MzRndkpVcjdTVXh0UElsM3gyN3FtSVQ4RkhvaUlseVRzRFZZ?=
 =?utf-8?B?OGx0Q0w5VWRyM0pPZW01WFdGV0dRdDZSb0dMbXFPZGtPeDdXQzBtVjhQcU8w?=
 =?utf-8?B?aURscTJpTitKYzZNMGtiMW5HbHEyYUlaa2VpTEM2aGVjdlFtNDQ3SDhTZDdh?=
 =?utf-8?B?K1NvQ2F4czJrdXV0SE0rcXRqTG1QNCtWYjI3a2kzcWdMUTl1bE9aL01US3hM?=
 =?utf-8?B?Y0lIcjliekI1eDVrb2V2RlV2dkJ3T2VNM1JTTCs1SWpOUXJ2TWxwaWVRM1ZE?=
 =?utf-8?B?M1k0a0RIUkFHekdJU2ZJKzNKS0M5aUVNT1l2Um9wTVJid0xHSFhJalJseXBS?=
 =?utf-8?B?VDZpTzVIWmdtY0FNRm5IbE9FanZkampKSk1ESXNrWjdsNFJzbUFYY2Z5UlBX?=
 =?utf-8?B?R2o2OFhFU0pzNmg2TlpKZmVZZWJiTnVEQzQ2MlpmVTd3WFlEM3laVkpSZUZn?=
 =?utf-8?B?V1dIcjVGOUozcVNEMDdmanY0L3hPUFM0R1g0aEF6ZmhYZUhScFlWT1N0bFhM?=
 =?utf-8?B?M0dWaUp1cDVhSmY5OTU2QXc1amQvbWN6MEJPZzNHRUkrdEZ4bkI4RWNhRHg2?=
 =?utf-8?B?SWt3NGNycUhUQmNDc1Fsc3VUVXM3TEdLU2VKS2FIVXZnWWx0ano3ekRydFBB?=
 =?utf-8?B?M1lGTXV5WFZOaEZQcUVQU0ZCZGtabmRsSVVQMktGQUlrNGw2V2ZweUNLTHhv?=
 =?utf-8?B?Qm1RT3I3MlpQckk5Y2tNWW9mYWJLQUpoYi9ROEh4bWNyeldPMmtNamx2RjJV?=
 =?utf-8?B?MlVyN3R6M3J3TEJ2a0hNT2RLaTFKSXB3QjI0aWpZdkFOV3VkSmVRUDFtRW9I?=
 =?utf-8?B?VWowTzU0eEd5QjV2blpBM0pFS3VKYitJYTJTb3NrYitxaFZ2akRkUGJjb3ln?=
 =?utf-8?B?ekswNmI5Sno3ZHhRSjNxTE5zazZ6eXlOaTk4VGZoeGpMUUFiNm8wc3BDT1px?=
 =?utf-8?B?Tk1DeWd5MGJGSWh6ZzQ4bGF1MEFsZGxQSkVwbDFYcjUvcE10SHJzaU1kVTl6?=
 =?utf-8?B?VDJZVk9YQXVVYk5MNVlLVys2RGtLdTVhRFg4dUhpUVhONHVobGlPckVtQ2hz?=
 =?utf-8?B?bWwyaFphM1lyR3BmMHlWWnIvSGw0QUNVTENaQTFqY1VCRVpmanJGSUVJd0Nt?=
 =?utf-8?B?ZmlrRHVaZnAvS2Rhc3JyWFF0VHM5Ty9RckVTM3VYbURWTXZuUkJEYXRkeFRL?=
 =?utf-8?B?eFpFLzBpQi8zdE5pQnJGQlZQekN2OFhCeCtjVzJpWlJRdVdxT3Y1YkJDZnk1?=
 =?utf-8?B?aFRlcWhQMFlLRUNMV09LUnlrMHV6SG9wa3R2OXRkTnJGTGFWa2M5d0h4OTVF?=
 =?utf-8?B?KzRjejNOT3I0eU84V1lOUDdiZVpBWjZiMGI5a3NBdG1RZmJhSnE0ajNJOEhu?=
 =?utf-8?B?d3QwNkE0WFU3L2diSGFnUC9pdXJ3cDVQdzhjazJDT3Jxbnp0WktBZytsbldt?=
 =?utf-8?Q?2IS6iaDKcQEndd9A=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <09F095272C36F74295FF44A12D1D1A49@EURPRD10.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: f39a027a-ae77-4937-73cc-08df546208c3
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 13:00:13.9888
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: W3jWVmQmmb2RvW2cTV3UAePuMcxIQXVpVPa0sbkvIRtZFaomwVkpeSV21d351xH+axjSspDB7WIG9RJl06BMMG2tUJO3Y/St4s4Hp9KZqwY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8568

SGkgRGlvZ28hDQoNCkl0IGNvdWxkIGJlIHRoYXQgdGhlIHN1YmplY3QgaXMgYSBiaXQgbWlzbGVh
ZGluZyBpbiBsaWdodCBvZiBleGlzdGluZw0Kd2RkLT5ib290c3RhdHVzL1dESU9GX0NBUkRSRVNF
VC4NCg0KVGhlIGNvcnJlc3BvbmRpbmcgY29tbWl0IGZvciBUSSBLMyB3YXMgdGl0bGVkDQoid2F0
Y2hkb2c6IHJ0aS13ZHQ6IGF0dGFjaCB0byBydW5uaW5nIHdhdGNoZG9nIGR1cmluZyBwcm9iZSIs
IGZvciBpbnN0YW5jZS4NCg0KT24gRnJpLCAyMDI2LTA5LTExIGF0IDExOjE3ICswMjAwLCBEaW9n
byBJdm8gd3JvdGU6DQo+IEFkZCBzdXBwb3J0IGZvciBkZXRlcm1pbmluZyB0aGUgYm9vdCBzdGF0
dXMgb2YgdGhlIHdhdGNoZG9nLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogRGlvZ28gSXZvIDxkaW9n
by5pdm9AYm9vdGxpbi5jb20+DQo+IC0tLQ0KPiBPbmUgY2FzZSB3b3J0aCBtZW50aW9uaW5nIGV4
cGxpY2l0bHkgaGVyZSBpbiB0ZXJtcyBvZiByZWdyZXNzaW9uczoNCj4gDQo+IENvbnNpZGVyIGEg
bWFjaGluZSB3aGVyZToNCj4gIC0gdGhlIGJvb3Rsb2FkZXIgdHVybnMgb24gdGhlIHdkDQo+ICAt
IGVhcmx5X2luaXQgPSAwDQo+ICAtIG9tYXBfd2R0IGlzIGNvbXBpbGVkIGludG8gdGhlIGtlcm5l
bA0KPiAgLSBDT05GSUdfV0FUQ0hET0dfSEFORExFX0JPT1RfRU5BQkxFRD1uDQo+ICAtIHVzZXJz
cGFjZSBkb2VzIG5vdCBzZXJ2aWNlIHRoZSB3YXRjaGRvZw0KPiANCj4gVGhlIGJlaGF2aW91ciBv
ZiBzdWNoIGEgbWFjaGluZSB1cCB1bnRpbCB0aGlzIHBhdGNoIHdhcyB0aGF0IHRoZQ0KPiB0aGUg
c3lzdGVtIHdvdWxkIG5vdCByZWJvb3QgYXMgdGhlIHdhdGNoZG9nIHdvdWxkIGJlIHVuY29uZGl0
aW9uYWxseQ0KPiBzdG9wcGVkLiBIb3dldmVyLCBhZnRlciB0aGlzIHBhdGNoIHN1Y2ggc3lzdGVt
cyBfd2lsbF8gcmVib290IHNpbmNlIHRoZQ0KPiB3YXRjaGRvZyB3aWxsIGJlIGtlcHQgb24gYW5k
IG5vdGhpbmcgd2lsbCBzZXJ2aWNlIGl0LiBJbiBwcmFjdGljZSwgd2l0aA0KPiBqdXN0IHRoaXMg
cGF0Y2ggdGhpcyB3aWxsIG5vdCBoYXBwZW4gc2luY2UgdGhlIHRpLXN5c2MuYyBkcml2ZXIgKHRo
YXQNCj4gcHJvYmVzIHByaW9yIHRvIHRoZSB3YXRjaGRvZyBkcml2ZXIpIHdpbGwgYW55d2F5IHN0
b3AgdGhlIHdhdGNoZG9nLCBidXQNCj4gd2hlbiBhZGRpbmcgdGhlIG5leHQgcGF0Y2ggaW4gdGhp
cyBzZXJpZXMgdG8gc3RvcCB0aGF0IGJlaGF2aW91ciB0aGlzDQo+IHJlZ3Jlc3Npb24gYmVjb21l
cyBhIHJlYWwgc2NlbmFyaW8uDQoNClNvIHRoZSBjb21taXQgbWVzc2FnZSBib2R5IHJlYWxseSBk
ZXNlcnZlcyBtb3JlIGV4cGxhbmF0aW9uLCBpbmNsdWRpbmcNCnRoZSBpbnRlbnRpb24gYW5kIGEg
dmVyc2lvbiBvZiB0aGUgYWJvdmUgaW5mby4NCg0KPiAtLS0NCj4gIGRyaXZlcnMvd2F0Y2hkb2cv
b21hcF93ZHQuYyB8IDE5ICsrKysrKysrKysrKysrKysrKy0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAx
OCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy93YXRjaGRvZy9vbWFwX3dkdC5jIGIvZHJpdmVycy93YXRjaGRvZy9vbWFwX3dkdC5jDQo+IGlu
ZGV4IGU2ZDg2OWUzNmM0My4uNzYyN2QzYzYyNmMyIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL3dh
dGNoZG9nL29tYXBfd2R0LmMNCj4gKysrIGIvZHJpdmVycy93YXRjaGRvZy9vbWFwX3dkdC5jDQo+
IEBAIC0yNiw2ICsyNiw3IEBADQo+ICANCj4gICNkZWZpbmUgcHJfZm10KGZtdCkgS0JVSUxEX01P
RE5BTUUgIjogIiBmbXQNCj4gIA0KPiArI2luY2x1ZGUgPGxpbnV4L2RlbGF5Lmg+DQo+ICAjaW5j
bHVkZSA8bGludXgvbW9kdWxlLmg+DQo+ICAjaW5jbHVkZSA8bGludXgvdHlwZXMuaD4NCj4gICNp
bmNsdWRlIDxsaW51eC9rZXJuZWwuaD4NCj4gQEAgLTQyLDYgKzQzLDggQEANCj4gIA0KPiAgI2lu
Y2x1ZGUgIm9tYXBfd2R0LmgiDQo+ICANCj4gKyNkZWZpbmUgUkFURV8zMksgMzI3NjgNCj4gKw0K
PiAgc3RhdGljIGJvb2wgbm93YXlvdXQgPSBXQVRDSERPR19OT1dBWU9VVDsNCj4gIG1vZHVsZV9w
YXJhbShub3dheW91dCwgYm9vbCwgMCk7DQo+ICBNT0RVTEVfUEFSTV9ERVNDKG5vd2F5b3V0LCAi
V2F0Y2hkb2cgY2Fubm90IGJlIHN0b3BwZWQgb25jZSBzdGFydGVkICINCj4gQEAgLTIyNSw2ICsy
MjgsMjAgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCB3YXRjaGRvZ19vcHMgb21hcF93ZHRfb3BzID0g
ew0KPiAgCS5nZXRfdGltZWxlZnQJPSBvbWFwX3dkdF9nZXRfdGltZWxlZnQsDQo+ICB9Ow0KPiAg
DQo+ICtzdGF0aWMgYm9vbCBvbWFwX3dkdF9pc19ydW5uaW5nKHN0cnVjdCBvbWFwX3dkdF9kZXYg
KndkZXYpDQo+ICt7DQo+ICsJdW5zaWduZWQgbG9uZyBwZXJpb2RfdXMgPSBVU0VDX1BFUl9TRUMg
LyBSQVRFXzMySzsNCj4gKwl2b2lkIF9faW9tZW0gKmJhc2UgPSB3ZGV2LT5iYXNlOw0KPiArCXUz
MiB2YWx1ZTsNCj4gKw0KPiArCXZhbHVlID0gcmVhZGxfcmVsYXhlZChiYXNlICsgT01BUF9XQVRD
SERPR19DUlIpOw0KPiArDQo+ICsJLyogR2l2ZSB0aGUgd2F0Y2hkb2cgc29tZSB0aW1lIHRvIGNv
dW50IGlmIGl0J3Mgb24gKi8NCj4gKwl1c2xlZXBfcmFuZ2UocGVyaW9kX3VzICogMTAsIHBlcmlv
ZF91cyAqIDExKTsNCj4gKw0KPiArCXJldHVybiByZWFkbF9yZWxheGVkKGJhc2UgKyBPTUFQX1dB
VENIRE9HX0NSUikgIT0gdmFsdWU7DQoNCldoaWxlIHRoZSBhYm92ZSB3b3JrcyB0b2RheSwgaXQg
bG9va3MgYSBiaXQgZnJhZ2lsZSB0byBtZQ0KYmVjYXVzZSBpdCByZWxpZXMgb24gdGhlIFdEVCBi
ZWluZyBjbG9ja2VkIGJ5IHVuZGl2aWRlZCAzMmtIeiwNCndoaWNoIHN5c3RlbSBkZXNpZ25lcnMg
bWlnaHQgd2FudCB0byBjaGFuZ2UuDQoNCkEgY29kZSBzaW1pbGFyIHRvOg0KDQogICAgd2hpbGUg
KHJlYWRsX3JlbGF4ZWQoYmFzZSArIE9NQVBfV0FUQ0hET0dfV1BTKSAmIEJJVCg0KSkJLyogV19Q
RU5EX1dTUFIgKi8NCiAgICAgICAgY3B1X3JlbGF4KCk7DQogICAgcmV0dXJuIHJlYWRsX3JlbGF4
ZWQoYmFzZSArIE9NQVBfV0FUQ0hET0dfU1BSKSAhPSAweDU1NTU7DQoNCi4uLiBtaWdodCBiZSBi
b3QgaW5kZXBlbmRlbnQgZnJvbSB0aGUgY2xvY2sgYW5kIHJlZHVjZSB0aGUNCmRlbGF5IGluIGJv
b3QgdG8gbWluaW11bS4NCg0KKCIhPSAweDU1NTUiIHJhdGhlciB0aGFuICI9PSAweDQ0NDQiIGNv
dmVycyB0aGUgb3V0LW9mLXJlc2V0IHN0YXRlOg0KV1NQUiByZWFkcyAwIHRoZXJlIHdoaWxlIHRo
ZSBjb3VudGVyIHJ1bnMpDQoNCj4gK30NCj4gKw0KPiAgc3RhdGljIGludCBvbWFwX3dkdF9wcm9i
ZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0KPiAgew0KPiAgCXN0cnVjdCBvbWFwX3dk
X3RpbWVyX3BsYXRmb3JtX2RhdGEgKnBkYXRhID0gZGV2X2dldF9wbGF0ZGF0YSgmcGRldi0+ZGV2
KTsNCj4gQEAgLTI2Nyw3ICsyODQsNyBAQCBzdGF0aWMgaW50IG9tYXBfd2R0X3Byb2JlKHN0cnVj
dCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpDQo+ICAJCQl3ZGV2LT53ZG9nLmJvb3RzdGF0dXMgPSBX
RElPRl9DQVJEUkVTRVQ7DQo+ICAJfQ0KPiAgDQo+IC0JaWYgKGVhcmx5X2VuYWJsZSkgew0KPiAr
CWlmIChvbWFwX3dkdF9pc19ydW5uaW5nKHdkZXYpIHx8IGVhcmx5X2VuYWJsZSkgew0KPiAgCQlv
bWFwX3dkdF9zdGFydCgmd2Rldi0+d2RvZyk7DQoNClRha2VvdmVyIHJlcHJvZ3JhbXMgdGhlIHdh
dGNoZG9nLiBvbWFwX3dkdF9zdGFydCgpIGRpc2FibGVzIGl0LA0KcmV3cml0ZXMgV0NMUiBhbmQg
V0xEUiB3aXRoIHRoZSBrZXJuZWwncyB0aW1lb3V0LCByZWxvYWRzIGFuZA0KcmUtZW5hYmxlcyBp
dC4gVGhlIGJvb3Rsb2FkZXIncyB0aW1lb3V0IGlzIHRoZXJlZm9yZSByZXBsYWNlZA0KYnkgd2Rv
Zy0+dGltZW91dC4gVGhhdCdzIGFyZ3VhYmx5IGNvcnJlY3QsIGJlY2F1c2UgdGhlIGNvcmUncw0K
V0RPR19IV19SVU5OSU5HIGtlZXBhbGl2ZSB1c2VzIHdkb2ctPnRpbWVvdXQsIGJ1dCBpdCBzaG91
bGQgYmUNCnN0YXRlZC4gVGhlIGFsdGVybmF0aXZlIGlzIHdoYXQgcnRpX3dkdCBkb2VzIGluIDU1
Mjc0ODNmOGY3Yw0KKCJ3YXRjaGRvZzogcnRpLXdkdDogYXR0YWNoIHRvIHJ1bm5pbmcgd2F0Y2hk
b2cgZHVyaW5nIHByb2JlIik6DQpkZXJpdmUgdGhlIHRpbWVvdXQgZnJvbSBXTERSL1dDTFIgaW5z
dGVhZCBvZiByZXN0YXJ0aW5nLg0KDQoNCj4gIAkJc2V0X2JpdChXRE9HX0hXX1JVTk5JTkcsICZ3
ZGV2LT53ZG9nLnN0YXR1cyk7DQo+ICAJfSBlbHNlIHsNCg0KLS0gDQpBbGV4YW5kZXIgU3ZlcmRs
aW4NClNpZW1lbnMgQUcNCnd3dy5zaWVtZW5zLmNvbQ0K
