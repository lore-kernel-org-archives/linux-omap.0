Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796898221;
	b=L67eI6inGx2c7y9F7FEkFOQ8VAG2XnGW0isMNAxaP2pjnudVLQdSSxQfl4/GI2jHRlBT
	 Bo+Roz73H3BTcEP82M7QtDMNagKW6aHPitBsYtIWMzZRI/fLvzvTfHxIFOvSC4XL2fnVG
	 Gsnc8RjTvQnCmG6N/tyI9RIBBdk9WOzbkG8W2uov/iCnpdud18ePBsZpGuZqUAags+RIk
	 5/GS4vhERV4QhP6HywnRPwm5MVJPvjNIrCvcvNTZZvqtFOK+wqa/PEtwtDkqTtJ8GzqlO
	 6LDtVIS1EyXF4osLn+hK/WA+QrDEkflIvhx00mXKwIoFiGzQYtsXIFR48s8l2Uxb/4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898221;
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
	bh=iPMwoPn4Qc/aVPwhNUtgDvF/qeZ3M/vjqkUp0mqbiDE=;
	b=pi9i7mtpvvhJB/OEGfUKZm9p1Y9TLuj9aIkJlBtJ+0fheD/F0DlK6gilHwhFfALvAYEe
	 42k1/z3pzawJxGy02m5qBKJsAuCg52J08bVmxcQ7C9PnGMMnBo9I94ZZeo0ce1QtYPLzO
	 XZg9fsrH3s2RKN/cmH5vbF7T8NanYy7IrLKkSGNCPEGmYjIL67Z9bw13zjX59XPH7CGul
	 m5ec7A044u6VxUziFqdosNVNtpqmC/bT1zE9IJm84gzfKJWAEmOFzz3FDejCcK5VPjKrl
	 zH50ld2Y+/LHQAYKuUo7E0pXbTMQvvQCG2wyR96+fLW0IXOvY5rFM69Q4yy/mliuDQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b="qBQk/zSS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.64
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013064.outbound.protection.outlook.com [52.101.72.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B17606A31A;
	Thu, 10 Dec 2026 10:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=qBQk/zSS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m3iRLj95WSk1wHXf83bvAtvjLKGFPLyIW9hs8d2sIRMg7vsZWLN/MMQlecspVsdbDhCiGj85UIp4c/g2yjfCDnaxfy7wpIRCbKaeaGbhmMpdf2SocGlKNm/NVbaJiFzEE9FZS1i3yv7DAJ7eT6oNljXkR6WZsaW0yurynSXUtk5ode8apjfhcTFwYEKjSs1+gYXpdj7Mpfg9ogqPZLL6Cby72dCIMLvyK7bMuPXhPSvV1kSfg1/j5TRGvzIcNct6AN3bZvt50TD0ZOatW2Icu7nvjWjdGluTL351jxoYOYQKs1QT14tylrcbdK3P3/Ol6VlX+0PrbtY3A2mv+tke3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iPMwoPn4Qc/aVPwhNUtgDvF/qeZ3M/vjqkUp0mqbiDE=;
 b=CIvKAHNzgvYMcP+S84RuKdYr+S0GpGQVBYvIynVC/FP6e10pDPr729fpYgouuh5UtMh23qpBTu2GNb7pZW0yoW3et0Du00MWrtI/yct/WjlcNoHmDmxqZDJ8eup6tgQcbI0iwAyUc2YzDGWlzWS7tEN8WlER90n0EA7YfHu3wFjYMBB3tyH0bFqDi56JY3tmsqyX58lvr7wSGArXt8J1HoM/3VTGIOCN6fm9lUc36nvjxxiVgpT5OI64EPZgVOGX1crbvnng6VOjdjprXK70MXKsAuoomhNVWhZX2fyTmM40kq7whE2el0ULC1ygyuPErhdZYs35dEcMN2zLj4GG0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iPMwoPn4Qc/aVPwhNUtgDvF/qeZ3M/vjqkUp0mqbiDE=;
 b=qBQk/zSS/bzCTiM4sfRNll9iQWdIhKSaTQ74StsKwD7FNUwiAdPybZn+soSLuGqeESdIHWK290C3di5j+Kno0pI2dcZ+90T3Gome8K+pqv7pz0Fn4Gyk1diDMnMpslxWwZRqFjGoQyHFTKT0YH1aPpIew6HUzp3GM2BuPSIA1hk1mgQeiinR2vuvvoxsF+PQjTTQTrkDSLrT3xMwge1w6xYKscPmnQPMgsBduftbVGigICh/fvQ0a7obIg29iEXUHerUP0Ie0VXitlM/xio5Db7+oWwOO/sM95jml9Wz5LQNcqu+QcujHVdZEaoJH/hgBaqhGPZunXUebdT946oqFg==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by AS8PR10MB6294.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 10:23:31 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 10:23:29 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "s-vadapalli@ti.com"
	<s-vadapalli@ti.com>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"manuel.janocha@amperfied.com" <manuel.janocha@amperfied.com>,
	"davem@davemloft.net" <davem@davemloft.net>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "kuba@kernel.org" <kuba@kernel.org>, "vigneshr@ti.com"
	<vigneshr@ti.com>, "rogerq@kernel.org" <rogerq@kernel.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "kuniyu@google.com"
	<kuniyu@google.com>, "linux-omap@vger.kernel.org"
	<linux-omap@vger.kernel.org>
Subject: Re: [PATCH net v4 3/4] net: ethernet: ti: cpsw_ale: serialize control
 register updates
Thread-Topic: [PATCH net v4 3/4] net: ethernet: ti: cpsw_ale: serialize
 control register updates
Thread-Index: AQHdh7GIVr17FPy6dkWYo+u2oAQsH7dWEZmA
Date: Thu, 10 Dec 2026 10:23:29 +0000
Message-ID: <a6eb03805e274ad90e76b1948e80646538b131b9.camel@siemens.com>
References: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
	 <20261203-cpsw-ale-lock-v4-3-4ecfbc4bb042@amperfied.com>
In-Reply-To: <20261203-cpsw-ale-lock-v4-3-4ecfbc4bb042@amperfied.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|AS8PR10MB6294:EE_
x-ms-publictraffictype: Email
client-request-id: b33e3818-6a96-48ba-90cd-5e2bbbb47e24
request-id: 1a0589e7-1048-4bf8-2709-08df56a7a27b
x-ms-office365-filtering-correlation-id: 1a0589e7-1048-4bf8-2709-08df56a7a27b
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|4143699003|5023799004|11063799006|18002099003|56012099006|6133799003|38070700021|55112099003|22082099003|261026121527099003|261028144727099003|261022105027099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261026140227099003|261022075727099003;
x-microsoft-antispam-message-info:
 h3kZixIRKZtyI32fFY8HMqZ3cXe2iI8Um/JkU+iBYFyFwSA81fL/Evbdl9LPCXIUbEV/Y8T8+hkuPKDliIX0FTpe2Pmp2BY5xXQvnKKRZO9JV1qrAB7NfVGvJyxjH7dHky7SilmwEdyTfdle6S96CIUxRfqJTNn+4uw+M7h+vAOlMTTzIYMZU/gfn9rsESwn5htam2naVyYi5UXuwPpCOmtuP2XwaMKWrEy/Txn0UlebBcY7nJWLeWeeEXmDsw6Meb0MhRlr1bLLJ+xRRG3pcY4L/HcDz668+1pIMYZ2qAOkX6BcSw6m5kfWKW6HsurHKcP7gQZ1a1R4ACom1hvo93HzMlOcavO68KdHeOH7jzcoYPzhT1bWMf9Hx2QUqWFNtzvVVQFLMc7DoTMaRJWuDXe5tuPIhM8hBrgzm95nR/OZP0KVV8gFI0xCF5dJ0QK+75xIFNBFNzkCwsKY777LAc9enTq/47A0eKRUKFsy7s6ZPdYKH5TKggtUOIUCo/kck6ww518RbzoQIY8eSEJSLml5hY2BUdPjsrLNTaVRB4Wzy+9lxh8WV82hV1hj329axnvVMer41pwr6kpaCp3Mm1ftYyuel6CVm/FRsxg0NIV+Cl6pqQ1b4X9kD/sKNlKoMohTD+Wp0tEZ0ACamJ6/Ur0UOODTHjEjoz1oUoyEfbA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(4143699003)(5023799004)(11063799006)(18002099003)(56012099006)(6133799003)(38070700021)(55112099003)(22082099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026140227099003)(261022075727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eUI5dmwyTHJTbm5zcWlFV0xvZTdjaTZqbWFRSHZYRm9UUEdLMWFuNVdXU0RY?=
 =?utf-8?B?Yk5ZejdNWlpPbUlINlRiMExTdUR4YVA3Qk94bW9iQVEzVUNjUElNb1AwU2ZF?=
 =?utf-8?B?aUpSbERab3VmT1pRclhwUUt1TEo2eFBiSldDUk5qMEdsc2dPNEdXcUkwRmV6?=
 =?utf-8?B?cTcyWEIzQ0MzWjk1dE9rdWFkWG5MaysxT2lvOW1jQ1hVSHVFdG9uYWZGR0Z2?=
 =?utf-8?B?a2o3TzZoOXlzci9ZcmdGU0dZSmxDaTkvVE1FMkd5MFd2MG0rUGg3UGtiQmZn?=
 =?utf-8?B?UHlhYXR1cnBGQU5JOFJtcm4wTXc2bmc5R2pZODl3em9HbjA1MWcrbG02bHl4?=
 =?utf-8?B?MUZ3aHp1K1kzcmh5MkZOeFFwQlFyUnBVSDlFUWx0THhGaFFqeENMa3JmRnpR?=
 =?utf-8?B?QjhEYzJWU1E2MjViaGtJRXFCbk5ZRm1FbTF1d2lLSlVib29iY25qYWdyT3NU?=
 =?utf-8?B?NzBaa0Z4T1llQTdqQ0ZtWER1dUJuTFBZWHY5S3ErcVZXcVB1T3hOMStuRTBU?=
 =?utf-8?B?TFJ1Snd4SVVxUFFLd2MvNlhlSG00ZjNudG9lWGlhaWdlVzQ5YndBN3FWMGZT?=
 =?utf-8?B?RVJIY3RMNm5LRm9nMmVpald0RnJtZHVWVVpZTXN0OGhQTUs4ay9MWnV5NTZl?=
 =?utf-8?B?ZDZVWm9iYTJBYU1ndjB3enBsZjYrUkJoRUxFa3F2MzFrY0NGRmNFR0Vkdi9U?=
 =?utf-8?B?WVdTZ0RBNGVJTmVycXRlcTdPWE1CelJDVEJSSWp2d3grZW1NMytsMTlKL00z?=
 =?utf-8?B?b2ZrVXRCT3VDQmRvQmR3TkdBdlk1bWp2U0pXL2lJSjE3Y2ZHZHpIQjdWZm80?=
 =?utf-8?B?VmYvcFIrenc1SHpCSzVmUUVrZmRPQVNiWmdaeVF2N3VKaEk4S2hiTTdXN3N4?=
 =?utf-8?B?N2VVMllnNkxCUGZ4NTVLYWFvQTVUMXIyQkREc29YbWNabm9ldUFmU1h2YXN2?=
 =?utf-8?B?YlJGbWdkZk9BYlZLZG1aSTVyc1pMWXl1OWY0Y3FJbERZK1R6bmYwZzUxYUtU?=
 =?utf-8?B?TnRISjZlemxkak5YYWNhS1l1SUpBUDAzZEFPMFMyd2dxa0pZNnNxT2NNeUg1?=
 =?utf-8?B?MU02WlRWY0M1emdSV3FwRG1Ncks2QndBWWVUZU1zbmZ6WkZPeFp0TmxJY2FV?=
 =?utf-8?B?UloyTWI2ZDNPWHQ5TzlJV0ZnYmNFaHp5cUdXTnNSemZXeTVySkpKdW00aGdT?=
 =?utf-8?B?d1hwTS9xeVhJVmRCQlFCbm9XdUZtQ09HYjVmUVM3dHgxb2pERHhTditTeFJN?=
 =?utf-8?B?T1BYc3BwUkFPc3ZxcnlvTFRwUENZQ1BBU1g1aFlXbmMvL2JtKzFNYmZEMGNZ?=
 =?utf-8?B?WjNmMU16dzVwb0h2dnp6d1ZwaDVwSHUvcFg3dVY0Z1lWRVMvUjBhdG54MER2?=
 =?utf-8?B?V2N1YU94enlpNHJWVlJnWHV4ZEZhWHZueEt6Y1pNT0JQYjZFQnYyWW9UZGR6?=
 =?utf-8?B?Y1RLZFpyMDVLUS9WL0lCay9FOXM0UGhTU1BCN2JwS0hCSEZHQU9ReDlYekV3?=
 =?utf-8?B?V3FZTnpJMnYzTE0xT2Zicm9YMHVsaG53RE8zUFhkcytnS3R5T2psOEhnb3Ry?=
 =?utf-8?B?dWx2VGlaNTlpZll4REhwZnNmVWx0R3BuY3crR2o0bmZLNW93Y2FVQkhUdm1M?=
 =?utf-8?B?R0ZpbzdvWGRSeFpDQk1weEtxWU9qQ2loekJGU3g3ME1uVENqRll0T295TmZY?=
 =?utf-8?B?NGZqNE1Kd01xYU1zenp4NVdsMXRzTm5abUlzdEtXRmwyT2hqbjV0bFdlWFlm?=
 =?utf-8?B?dUVEL2pibnY3L1ZsczZEMEtaVC9uZklsdFpyeEROQjNnNXE3NFcrN1dDSUk5?=
 =?utf-8?B?R2pVNDRIMCt6SXJKaHNQanY4bnRSenRzRkpzY2plV1doa09VUzVFK0k5S090?=
 =?utf-8?B?ZUxSVmpyVTRQamZ2Z0szRndxTnVaSUlGakNYNFhTNlUzcnR0cDFpN01UZVJk?=
 =?utf-8?B?UWVFQ09WTVZTVEJQV1RqRDBmWEl4cnZZNHRBb0Z1NDdrTEZmM25uZzQxOFBQ?=
 =?utf-8?B?YjFLczQyY2Y5VlV1UEF5Y0RLWC9WUXdkNlJ1OXZDMVJtTVdpd1M3aXViQ3Yx?=
 =?utf-8?B?NmdSUmh0RUdWRmtNc1diMThXVzNQU1gwWkwyRzJ1VVNta0VqNERIVDR3NWNG?=
 =?utf-8?B?ZXVONzVaNzhhR0xuZ3ExZ01TcmdrT1owUU4wWlNpNUExNnFNbGI0ZU82UWsv?=
 =?utf-8?B?Y0FzeWN4ZEkwbDdqYzVhcHdIcCtpLzBIbmtqdU0yUFg5Ulg1OGRqelhNUmFJ?=
 =?utf-8?B?NlNaTjR6MytPdkdHMGM3MXJYL1FGaGNFdnFqUThOSjlxcGVTYnhsMjdIbjJw?=
 =?utf-8?B?NHVqdDZOblZZVnFjQkkySVk5U0ZpbzBDK1VyTUlXSEpST0dZZkM2NFFISUJs?=
 =?utf-8?Q?IrNDpSn0ciatUojg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DD32FD4A7E83114FA3AEF2645130E0E0@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a0589e7-1048-4bf8-2709-08df56a7a27b
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 10:23:29.5183
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Rt6HPJWwl/FYpsQ521cd43vKCIHVYo5oQmxts/IaN19HVG1tJTq4eXvl+AMnbeQ+ElKzYNIJ2XFTXO1AGOzA6zJ7kHodwUljr2hHINL4u+s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR10MB6294

SGkhDQoNCk9uIFRodSwgMjAyNi0xMi0wMyBhdCAxMjoxNCArMDAwMCwgTWFudWVsIEphbm9jaGEg
dmlhIEI0IFJlbGF5IHdyb3RlOg0KPiBjcHN3X2FsZV9jb250cm9sX3NldCgpIHVwZGF0ZXMgYSBj
b250cm9sIGZpZWxkIHdpdGggYW4gdW5sb2NrZWQNCj4gcmVhZC1tb2RpZnktd3JpdGUgb2YgYSBy
ZWdpc3RlciB0aGF0IGhvbGRzIG90aGVyIGZpZWxkcyBhcyB3ZWxsLiBUd28NCj4gY29uY3VycmVu
dCB1cGRhdGVzIG9mIGZpZWxkcyBpbiB0aGUgc2FtZSByZWdpc3RlciBjYW4gbG9zZSBlYWNoIG90
aGVyJ3MNCj4gY2hhbmdlLg0KPiANCj4gQUxFX1BPUlRDVEwgaG9sZHMgc2V2ZXJhbCBmaWVsZHMg
b2Ygb25lIHBvcnQgaW4gYSBzaW5nbGUgd29yZC4gVGhlDQo+IGFtNjUtY3BzdyByeF9tb2RlIHBh
dGggY2xlYXJzIEFMRV9QT1JUX01BQ09OTFlfQ0FGIGFuZCBjYW4gb3ZlcndyaXRlIGFuDQo+IEFM
RV9QT1JUX1NUQVRFIHdyaXRlIGZyb20gcGh5bGluayBtYWNfbGlua191cCgpL21hY19saW5rX2Rv
d24oKSBvciBmcm9tDQo+IFNUUCwgb3IgdGhlIG90aGVyIHdheSByb3VuZC4gSW4gdGhlIHNhbWUg
d2F5IGNwc3dfYWxlX3RpbWVyKCkgc2V0cw0KPiBBTEVfQUdFT1VUIGluIEFMRV9DT05UUk9MIGFu
ZCBjYW4gb3ZlcndyaXRlIGEgY29uY3VycmVudCB1cGRhdGUgb2YgdGhlDQo+IGJ5cGFzcyBvciBm
bG9vZCBiaXRzIGluIHRoZSBzYW1lIHJlZ2lzdGVyLg0KPiANCj4gVGhpcyBkb2VzIG5vdCBkZXBl
bmQgb24gdGhlIFJUTkwgY2hhbmdlIG5hbWVkIGluIHRoZSBwcmV2aW91cyBwYXRjaC4NCj4gVGhl
IGFnZW91dCB0aW1lciBydW5zIGluIHNvZnRpcnEgY29udGV4dCBhbmQgcGh5bGluayBtYWNfbGlu
a191cCgpIGFuZA0KPiBtYWNfbGlua19kb3duKCkgYXJlIG5vdCBjYWxsZWQgdW5kZXIgUlROTCBl
aXRoZXIsIHNvIHRoZXNlIHVwZGF0ZXMgd2VyZQ0KPiBuZXZlciBzZXJpYWxpemVkIGFnYWluc3Qg
ZWFjaCBvdGhlci4gVGhlIHByb2JsZW0gd2FzIG5vdCBvYnNlcnZlZCBvbg0KPiBoYXJkd2FyZSwg
aXQgd2FzIGZvdW5kIGJ5IHJldmlldyB3aGlsZSBhZGRpbmcgdGhlIGxvY2sgZm9yIHRoZSB0YWJs
ZQ0KPiBhY2Nlc3Nlcy4NCj4gDQo+IFRha2UgdGhlIEFMRSBsb2NrIGFyb3VuZCB0aGUgcmVhZC1t
b2RpZnktd3JpdGUgaW4NCj4gY3Bzd19hbGVfY29udHJvbF9zZXQoKS4gVGhlIGxvY2sgaXMgb25s
eSB0YWtlbiB3aXRoIHNwaW5fbG9ja19iaCgpIGFuZA0KPiBkb2VzIG5vdCBuZXN0IHdpdGggdGhl
IHRhYmxlIGZ1bmN0aW9ucywgbm9uZSBvZiB3aGljaCBjYWxscw0KPiBjcHN3X2FsZV9jb250cm9s
X3NldCgpIHdpdGggdGhlIGxvY2sgaGVsZC4gQWxsIGNhbGxlcnMgcnVuIGluIHByb2Nlc3MNCj4g
b3Igc29mdGlycSBjb250ZXh0IHdpdGggaW50ZXJydXB0cyBlbmFibGVkLiBjcHN3X2FsZV9jb250
cm9sX2dldCgpIHN0YXlzDQo+IHVubG9ja2VkLCBhcyBpdCBpcyBhIHNpbmdsZSByZWFkLiBUaGUg
cG9saWNlciBpbmRleCByZWdpc3RlcnMgYXJlDQo+IHNlcGFyYXRlIGFuZCBsZWZ0IGFsb25lLg0K
PiANCj4gVGVzdGluZzogY29tcGlsZS10ZXN0ZWQgb25seSAoYXJtNjQgYW5kIGFybSwgVz0xKS4g
VGhlIHJhY2Ugd2FzIG5vdA0KPiByZXByb2R1Y2VkLg0KPiANCj4gVG9vbGluZzogdGhpcyBwYXRj
aCBhbmQgaXRzIGNoYW5nZWxvZyB3ZXJlIHByZXBhcmVkIHdpdGggYW4gQUkgY29kaW5nDQo+IGFz
c2lzdGFudCAoQ2xhdWRlKS4NCj4gDQo+IEZpeGVzOiBkYjgyMTczZjIzYzUgKCJuZXRkZXY6IGRy
aXZlcjogZXRoZXJuZXQ6IGFkZCBjcHN3IGFkZHJlc3MgbG9va3VwIGVuZ2luZSBzdXBwb3J0IikN
Cj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcNCj4gU2lnbmVkLW9mZi1ieTogTWFudWVsIEph
bm9jaGEgPG1hbnVlbC5qYW5vY2hhQGFtcGVyZmllZC5jb20+DQoNClJldmlld2VkLWJ5OiBBbGV4
YW5kZXIgU3ZlcmRsaW4gPGFsZXhhbmRlci5zdmVyZGxpbkBzaWVtZW5zLmNvbT4NCg0KPiAtLS0N
Cj4gIGRyaXZlcnMvbmV0L2V0aGVybmV0L3RpL2Nwc3dfYWxlLmMgfCAyICsrDQo+ICBkcml2ZXJz
L25ldC9ldGhlcm5ldC90aS9jcHN3X2FsZS5oIHwgNSArKystLQ0KPiAgMiBmaWxlcyBjaGFuZ2Vk
LCA1IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9uZXQvZXRoZXJuZXQvdGkvY3Bzd19hbGUuYyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L3Rp
L2Nwc3dfYWxlLmMNCj4gaW5kZXggZGM1NTAxNDJlZDgyLi42OTg2MWQ0NTFjZTQgMTAwNjQ0DQo+
IC0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L3RpL2Nwc3dfYWxlLmMNCj4gKysrIGIvZHJpdmVy
cy9uZXQvZXRoZXJuZXQvdGkvY3Bzd19hbGUuYw0KPiBAQCAtMTIwNSw5ICsxMjA1LDExIEBAIGlu
dCBjcHN3X2FsZV9jb250cm9sX3NldChzdHJ1Y3QgY3Bzd19hbGUgKmFsZSwgaW50IHBvcnQsIGlu
dCBjb250cm9sLA0KPiAgCW9mZnNldCA9IGluZm8tPm9mZnNldCArIChwb3J0ICogaW5mby0+cG9y
dF9vZmZzZXQpOw0KPiAgCXNoaWZ0ICA9IGluZm8tPnNoaWZ0ICArIChwb3J0ICogaW5mby0+cG9y
dF9zaGlmdCk7DQo+ICANCj4gKwlzcGluX2xvY2tfYmgoJmFsZS0+bG9jayk7DQo+ICAJdG1wID0g
cmVhZGxfcmVsYXhlZChhbGUtPnBhcmFtcy5hbGVfcmVncyArIG9mZnNldCk7DQo+ICAJdG1wID0g
KHRtcCAmIH4obWFzayA8PCBzaGlmdCkpIHwgKHZhbHVlIDw8IHNoaWZ0KTsNCj4gIAl3cml0ZWxf
cmVsYXhlZCh0bXAsIGFsZS0+cGFyYW1zLmFsZV9yZWdzICsgb2Zmc2V0KTsNCj4gKwlzcGluX3Vu
bG9ja19iaCgmYWxlLT5sb2NrKTsNCj4gIA0KPiAgCXJldHVybiAwOw0KPiAgfQ0KPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvdGkvY3Bzd19hbGUuaCBiL2RyaXZlcnMvbmV0L2V0
aGVybmV0L3RpL2Nwc3dfYWxlLmgNCj4gaW5kZXggNzI3NmM0N2VkZTUyLi4yOGMxZmE4ZTM4YTMg
MTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L3RpL2Nwc3dfYWxlLmgNCj4gKysr
IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvdGkvY3Bzd19hbGUuaA0KPiBAQCAtOTcsOCArOTcsOSBA
QCBzdHJ1Y3QgY3Bzd19hbGUgew0KPiAgCXVuc2lnbmVkIGxvbmcJCSpwMF91bnRhZ192aWRfbWFz
azsNCj4gIAljb25zdCBzdHJ1Y3QgYWxlX2VudHJ5X2ZsZCAqdmxhbl9lbnRyeV90Ymw7DQo+ICAJ
Lyogc2VyaWFsaXplcyBhY2Nlc3MgdG8gdGhlIEFMRSB0YWJsZSAoaW5kZXggYW5kIGRhdGEgcmVn
aXN0ZXJzKSwNCj4gLQkgKiB0aGUgVkxBTiBtYXNrIG11eCByZWdpc3RlcnMgYW5kIHRoZSB3cml0
ZXJzIG9mIHAwX3VudGFnX3ZpZF9tYXNrDQo+IC0JICogKHRoZSBSWCBwYXRoIHJlYWRzIGl0IHdp
dGhvdXQgdGhlIGxvY2spDQo+ICsJICogdGhlIFZMQU4gbWFzayBtdXggcmVnaXN0ZXJzLCB0aGUg
d3JpdGVycyBvZiBwMF91bnRhZ192aWRfbWFzayAodGhlDQo+ICsJICogUlggcGF0aCByZWFkcyBp
dCB3aXRob3V0IHRoZSBsb2NrKSBhbmQgdGhlIGNvbnRyb2wgcmVnaXN0ZXJzDQo+ICsJICogd3Jp
dHRlbiBieSBjcHN3X2FsZV9jb250cm9sX3NldCgpDQo+ICAJICovDQo+ICAJc3BpbmxvY2tfdAkJ
bG9jazsNCj4gIH07DQoNCi0tIA0KQWxleGFuZGVyIFN2ZXJkbGluDQpTaWVtZW5zIEFHDQp3d3cu
c2llbWVucy5jb20NCg==
