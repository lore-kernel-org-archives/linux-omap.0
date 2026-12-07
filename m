Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796673061;
	b=35V5vx8vYLm4swdcUkkIzs4SQuhp6RRW7W3cfkEuCNu97WNsVnhccPSDOgvXWxs/M4Wi
	 FU+orOU4KukBA4Zgy7wWciMtZjEDR//1Ph/vYjI/GpQyFGPxbqtsAzKLO+gK8GHRzLmjo
	 ao+2txNks7rv2/DhaChZlazs4hPDGHiTQ5UHFxsIYx8+uypQibkpGNEF+wuVPwMy8Bohg
	 IhHC0YijCsW3OicwevXPbMtwncYaaDu7+NZHuFVb5rIU8rwvmuMHzunE43A7bYD8tC+tF
	 1oGRv8uDG/EGeTFHaJVmGjHbbNb/zIWwGDVwzc4jshHMLifga7huZeoaB993afOcbhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673061;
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
	bh=E0G3/xxSioWg8XfRFOHnL4vELRJ1pxO2qYjPd6eA5ks=;
	b=ooBd20FNXSBiZ4IjMaUI3SpTb0b5cupn4hsIYwuq+ZO2z7le8/bsk9zNJ5nqBMc1voM7
	 ts8ztmVjcUyATaC6UaVcDilMwMzPMxjiC4vYMjvynHvQ8CFU04c+k1CuV34Ib5x1NWFWG
	 +EjMTlicjCq6tBluawUjFlfgPtzwFu8d6Eg+z1itiY7ZaQFudYkCEDl5PCCNuovs/K6Vs
	 Wa/Be5iMdFAJ+nCn90w5zTAxDm4HucS+/Me93ktNn+vvoqwFDJozI7wD6Pqd73/S7nqpf
	 qa4bOQtAiiy5wTkvDNAjbQiRQwgEYWoYK86uRrbhps9uT9sxgent/K20H3cJdfXAifA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=L2aIJSVW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.35
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013035.outbound.protection.outlook.com [40.107.162.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA29606A31C;
	Mon,  7 Dec 2026 19:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA29606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=L2aIJSVW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hlfdH4oO+cLBU0pZunYPa6YaATmRckOsAUhTkUCchgRNyQ9sfs8W04/jk4EWPkpv9CHL2WihcNeGUqQk0rkFroJV1fUBKEVUgB1fq9rcObnO5grMKl2Ybp3yBg0hWfeNFPU+UXtEXm7ecVuF0UUq+7U2eVltlliDGfV8lfLBNckZoBiK4J2pjAkG6lTQaAwjYTLIGGS6ouG/lG+HqhnSow+DRTqh5XTWr8WmZwCCwrg4RcoVujMCnaqWhA9rX8IoWanD63nVQ7iT3OH/QVGqUpgB/xggTusegCG5fXJHivQ+YORvFR5Vp29pT6N1g8fq9h03r49oBJ8FWU7XWrN8Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E0G3/xxSioWg8XfRFOHnL4vELRJ1pxO2qYjPd6eA5ks=;
 b=HyveueZu84SkbptGgLwOR7L7Egg8d+0b4IJt8qdny0oRHK/B+QwyktZE/LSkur7LqcYHP6yzeju7CKvvD5nyQi9wptNx8b/k4h7N+Or/10XQsjWBGQj2n7LrQoLTaypO+oacluduIkPAhr+VkzlCe2jevmI5QVJtnz5DVrM17i4f0Gg9hCQRI1zzgdj+do36pp/6lUiww2nuWFi8RF3Je97CBOJ9cLL/apUELcocDOUCZRqRIoyLHf9Z+cHa/qSMUG2rdExK7vhTj+wgk+wOCvOuBTNi2FZISpEiA88p6TkFIGJ2LNKb+/hqtHYLgzoAOIihEtntU+2m7zwxH7pa8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E0G3/xxSioWg8XfRFOHnL4vELRJ1pxO2qYjPd6eA5ks=;
 b=L2aIJSVWdyrtwu2OsE6VaPayt7GuPCEeKS20CDky56gOSWhSTafUAur8HY3TtOM321byASg5m6KJbKZzKLmcys/K/i4OUk0kSUptWJy5Kp1IIzl68Y/JeW44gzos46cI03gO905SyeRELIV1pm7KTxLU6IvW1R1tFOz3qXwxUGQ7tqkps93Wi4EL4Q+ffRemLxgsgHXPUmDcpLpbOTnk9C50AU7MYbIhfn5e0IUYZRlCdPl6fbiTZAltzJSIUHEUA0+A0JzQL1viS1vvICxRsMIfhYP4WZ0KjZRdBJGuKmincIGP1+A0mMXPytkjm5NJBE734D5B7fHubQi+EuN/uA==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by GVXPR10MB9511.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 19:50:57 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0709.005; Mon, 7 Dec 2026
 19:50:56 +0000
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
Thread-Index: AQHdhkrmUUP1Jpmf7kaFOtz6J66lXbdR+/YA
Date: Mon, 7 Dec 2026 19:50:56 +0000
Message-ID: <43ec55940052d747591c5554ec4253e81eab4dd6.camel@siemens.com>
References: <20260911-omap4-wdt_boot-v1-0-637d778a4a1e@bootlin.com>
		 <20260911-omap4-wdt_boot-v1-2-637d778a4a1e@bootlin.com>
	 <99decf6facd495b9fb9af7f08fbfdd58440d1e99.camel@siemens.com>
In-Reply-To: <99decf6facd495b9fb9af7f08fbfdd58440d1e99.camel@siemens.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|GVXPR10MB9511:EE_
x-ms-publictraffictype: Email
client-request-id: 08301235-8f88-46ac-b98a-31fc52562003
request-id: 14211aea-8e2e-41ac-4e8d-08df549b6913
x-ms-office365-filtering-correlation-id: 14211aea-8e2e-41ac-4e8d-08df549b6913
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|11063799006|4143699003|921020|18002099003|22082099003|55112099003|56012099006|10067099003|261022075727099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 uuOv1Y4CogqTo/fgb5SMN2SPvbVWgAOvCKYy1Yfk6k/zx5F+1VvnIOmCMqtoZQ9ZhF5e0HV3iiE+yA7hnho01JN3Dya5fCqPLuu0j+yOtJd++8UpVGn9iLgw5efC3XGHtldkTH0S2og5zOhWmtff9maj12xCPqxtfKLMDu4Fwk+HrC1+A7hKqzGfM++vzv2eqPL2wyQg7Z61esT5UaEd2fIzVOjnOGbHUhf6zSFXo/8Z3Y5OZJH0MPPROkeO8ibBA2AwmsenHox8QbyAmsN7QV6Blj8fD0fba3Ayod6mhFlWXsF0+9cdk8pQUwQ5YHRTfzIQJlZ8IJqOfBKNgJyAFjBzUhffB7oebdzZq9Fj2WbIkLHJA0LCJP7AhMIlQ9+a0IGrUhT8to7Z3jCffizkACZvHz4PvYGcaz6V7ST5Rr9EuRKC3eysJqhZtaXqz+m3m3rOi1wx180xbyidLM1yGbqPJJa8ZHqe4JuEVT3gIOWfdqELE8zRi9rg8GXyLYojVGc8enJjnYdV4NsSA1Xdv3oKegVbLlEpjijhWQZgZIuhGEJH7lAsWp+dr6lXXXF5JgqfNwAPOsVwfZSvRqFv5w2n8R0hKQeBXVr01iVjWTkMHgoalGADcoW8i0iqd/PfrRoC65rKLu1+0ioxPrzFlJ4eW4L0HyvKWtwfuO5nlibuwVU8xIKCw1QBYbdhKVrQ
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(4143699003)(921020)(18002099003)(22082099003)(55112099003)(56012099006)(10067099003)(261022075727099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?c2lRaTNLcTBkQTZPYndka0xiL08zMFBuSGZsYlJkcGU4SXl3QmkvQldGVTlW?=
 =?utf-8?B?TUR4dEE2bWtoZnNkTGJBNnVkMmxRS05sSlE4OXJFL1Y2eXdjZEV4bzBkdzVo?=
 =?utf-8?B?V0xxQWFpT0puOFo0VkJnYXVoeHgrKzVHNllMZjhRdTIvcXdCMVliZ3pMUlJh?=
 =?utf-8?B?aGtYTVNkd2ZyQThCa0F3SUcwN0FKaFFWdk1EOVl6K3U1b1lmeTBrVm5zRlcr?=
 =?utf-8?B?dEZjME8rWGpUU1ZSS09lbjdHdFVPTHRrS1ZLUU9oQ1BsZWxDcWxHeGZNbVV3?=
 =?utf-8?B?WGZZbGF6VmNEclRsZ0h5YWlKL1pPSTZCcHpoVGZJQ1gxejdkMytTR3pLWWZG?=
 =?utf-8?B?RVdXbUYzMUI0TUVJOENCMzBPai9ManNtK1hWN3c2SjF6SjlIOXN6M3JzTXFs?=
 =?utf-8?B?emVSWm5tVHBOUWFKTFJiWVRLbXpGSnN6STFZYjZ3a3ZSYWhheE1Lb1dTSC9u?=
 =?utf-8?B?L2xsSkh1WXB3Q05FZWxoS3NjWTJ5TlZraXNsSjhhSk90bDhPVjQrUGRxK0xo?=
 =?utf-8?B?QzRCZndIcittUzhobzM3Y3cwWGgzWDhGZmswSjVqS1JRbHNVbG5wQlZqekU4?=
 =?utf-8?B?Wk9FV3RndEdqYmN2U0FDMHNveUNweWpxakh2ZkdzZjRqYlBHNmZVRnlDa2E3?=
 =?utf-8?B?Z2owWnV0SFF0Skw5TDJIMHlDYWZoZFBXSjIzWVp4cmpGbGlhNVpKMzF1UjUy?=
 =?utf-8?B?d1ZLU2V4WWhoMlJwZ2Y3Sm9za1JxTDJzYW9pdHp2dm9TWHNHakdtVDF4K1Z2?=
 =?utf-8?B?UER1MmdRT1JCZGF4SUl1VU52Yy9VWm9tNnlaSjN1aTZNTHRSb2NMOHVJMU1X?=
 =?utf-8?B?dlZMRFVCVnFSdjl1ckRpTGdkZUczTlo0Z3BiRWxiaVBPdWJTMXI0TjVnY01z?=
 =?utf-8?B?dzh6SUg3Q1hOVVRVK2J6eGRycHdZbm9BK0kxSDdUQm1EdWd3MHhMWXdzWFBs?=
 =?utf-8?B?UGJic0s2U2J2TUZGd3pEN2VqWmhtSW9Udk14UVhVK05ZYnN5K1dHc1QzQ01j?=
 =?utf-8?B?TGxMaFZIYjhiQjNiNTc3QVhRa3JjOXdoYnRMenY4YXpUcWNMdktQYXJUV2xv?=
 =?utf-8?B?aDhvWnBCWlJzR09OQTkyQXdyTE5kVGN1eDhtOFJzaDFIczJFUXdrSGRrRmU1?=
 =?utf-8?B?dVlLZHBTcFAyejRZU3dQaStFRU9CT1IySXpQNHhUVDJDTi8rYXg2QjVIMFo1?=
 =?utf-8?B?OWhXLzlmUzRLcHdsUFc1dVlYTy9nQ0x3YVY2a0tHb3ZmeUpkc0IzTjFQaVM3?=
 =?utf-8?B?MitFNkg0RlRKZWJaQndWSFpiUEpPUHRSK3Rqd21JK253WEc1bnBKTTNGZTRw?=
 =?utf-8?B?MHM3WE1ZQktad3BkRTR0bWJ3bUY5QTFzWGhVbXI5cUg2Lzk2bll3bWVlVDhT?=
 =?utf-8?B?NkdpV1ozOHpaZ3g4ZndveE5VL00zWWE0YVlnZGtiM09JL1pzRTZVZDFMY01G?=
 =?utf-8?B?amZkOWpHTVdmZzVjZmFXQ3NpeVJLYnJlenllanZrekQwZENGMzhvK1JQNjlT?=
 =?utf-8?B?U0Z2NE52bWtmVDhFckI3cjBBRjFxNnY0NGVwNzc5WHhVNmx6eXUyN082NGtt?=
 =?utf-8?B?UjV6aE1xZERhK2dqVzVCSlBpVDhKcWpYaUNGSVpxQXdXTUtXTHF4dVVRWTJy?=
 =?utf-8?B?djdCNGtyck4veHg2UExPdXc0M0pyelZXb0sxODExR3BtU3pmNjRBcFoxTVRU?=
 =?utf-8?B?SEp6OWtVdFFIR1RKamRDTGpuTk96Y3dSN0NnNmM4NFEzYTRwSW8xWVdSV1Rp?=
 =?utf-8?B?RTJXSXJyZFJjUlgxR1Y3elFQNXlqbGhkcXFSUzA5SDEzOVFheE1HNjFEbnNy?=
 =?utf-8?B?bHdaVHhiSkF2cEpuSjJETnFZS3pyUFJEdVdNLzJ6cTQyd283b0x5SlU4cDBV?=
 =?utf-8?B?S09uSzhZM0ZaSlNvNzlkZzREN254emkzNWZaUUJjeG9ONjhzSGtWb1NVVTRE?=
 =?utf-8?B?b1N1dk5OMG84MzlrM3JrQU9hOFdHWThkREY4UXd3Q3phTElaZFM3clhzOTNr?=
 =?utf-8?B?RDhoWEkzemhFeFJ6REhUZThpNGI3WnNCeDlXRW50T1cySUVsMEtGTmQ2eUhO?=
 =?utf-8?B?ZVNEdnlzZ09PVnhQY0VKbnM4SzRaNXNTVDRXV3h5SUJBU0Vib3dPME42OWRP?=
 =?utf-8?B?UWhHR2xaRWFnNzNraU9idXcvSnh5bVVtTUk1ckF1TU5QdlgySk5XcFJrRXgw?=
 =?utf-8?B?cDJUeEhSVlB4K1RVSDdTZ2JPakZ4R05obUFkM0JJZmV0N1g4ZmpJcTJ6eVp4?=
 =?utf-8?B?aEdscXhHSXN3MHJCenNweG5USTh3UXRPaDdkVWxHRDZnd050WFJhSmg1OGV5?=
 =?utf-8?B?RkFkQmxDWUczZVhRdmdSaXRscS82WTVDbm51dGx5UHR1YUFCM25SbjVIVmZ2?=
 =?utf-8?Q?1/jiZQ8XdzyO3kVo=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B8E42871FF0F654EA89E9FE8179A8D7E@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 14211aea-8e2e-41ac-4e8d-08df549b6913
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 19:50:56.9381
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yB9sb7vwyWIPTg9lVzoBOGARlP7cQkJwr9H4v+2kQqYTEMUg6LduI1BE0U4280LoVPOtWWzVuZ/gcMDyEXii7hu8K4x/jpdP8g3ePoH93nA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB9511

SGkgRGlvZ28sDQoNCk9uIE1vbiwgMjAyNi0xMi0wNyBhdCAxNDowMCArMDEwMCwgQWxleGFuZGVy
IFN2ZXJkbGluIHdyb3RlOg0KPiA+IEBAIC0yNjcsNyArMjg0LDcgQEAgc3RhdGljIGludCBvbWFw
X3dkdF9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0KPiA+IMKgwqAJCQl3ZGV2
LT53ZG9nLmJvb3RzdGF0dXMgPSBXRElPRl9DQVJEUkVTRVQ7DQo+ID4gwqDCoAl9DQo+ID4gwqAg
DQo+ID4gLQlpZiAoZWFybHlfZW5hYmxlKSB7DQo+ID4gKwlpZiAob21hcF93ZHRfaXNfcnVubmlu
Zyh3ZGV2KSB8fCBlYXJseV9lbmFibGUpIHsNCj4gPiDCoMKgCQlvbWFwX3dkdF9zdGFydCgmd2Rl
di0+d2RvZyk7DQo+IA0KPiBUYWtlb3ZlciByZXByb2dyYW1zIHRoZSB3YXRjaGRvZy4gb21hcF93
ZHRfc3RhcnQoKSBkaXNhYmxlcyBpdCwNCj4gcmV3cml0ZXMgV0NMUiBhbmQgV0xEUiB3aXRoIHRo
ZSBrZXJuZWwncyB0aW1lb3V0LCByZWxvYWRzIGFuZA0KPiByZS1lbmFibGVzIGl0LiBUaGUgYm9v
dGxvYWRlcidzIHRpbWVvdXQgaXMgdGhlcmVmb3JlIHJlcGxhY2VkDQo+IGJ5IHdkb2ctPnRpbWVv
dXQuIFRoYXQncyBhcmd1YWJseSBjb3JyZWN0LCBiZWNhdXNlIHRoZSBjb3JlJ3MNCj4gV0RPR19I
V19SVU5OSU5HIGtlZXBhbGl2ZSB1c2VzIHdkb2ctPnRpbWVvdXQsIGJ1dCBpdCBzaG91bGQgYmUN
Cj4gc3RhdGVkLiBUaGUgYWx0ZXJuYXRpdmUgaXMgd2hhdCBydGlfd2R0IGRvZXMgaW4gNTUyNzQ4
M2Y4ZjdjDQo+ICgid2F0Y2hkb2c6IHJ0aS13ZHQ6IGF0dGFjaCB0byBydW5uaW5nIHdhdGNoZG9n
IGR1cmluZyBwcm9iZSIpOg0KPiBkZXJpdmUgdGhlIHRpbWVvdXQgZnJvbSBXTERSL1dDTFIgaW5z
dGVhZCBvZiByZXN0YXJ0aW5nLg0KDQpQbGVhc2UgZGlzcmVnYXJkIHRoaXMgcGFyYWdyYXBoLiBO
b3cgdGhhdCBJIHRoaW5rIGFib3V0IGl0LCBJIHJlYWxpemUNCnRoYXQgZm9yIHJ0aS13ZHQgaXQg
d2FzIHRoZSBvbmx5IG9wdGlvbiwgYmVjYXVzZSB0aGUgcGVyaW9kIGNhbm5vdA0KYmUgcmVjb25m
aWd1cmVkIG9uY2UgdGhlIFdEVCBoYXMgYmVlbiBlbmFibGVkIChIVyBsaW1pdGF0aW9uKS4gT01B
UA0KV0RUIGhhcyBubyBzdWNoIGxpbWl0YXRpb24sIHRoZXJlZm9yZSB0aGUgbm9ybWFsIG9tYXBf
d2R0X3N0YXJ0KCkgaXMNCnRoZSByaWdodCB0aGluZyB0byBkby4NCg0KSSBhY3R1YWxseSBoYXZl
IHN1Y2Nlc3NmdWxseSB0ZXN0ZWQgeW91ciBzZXJpZXMgYW5kIGl0J3MgZGVmaW5pdGVseQ0KdXNl
ZnVsIChJIHRlc3Qgb24gQU0zMzUyIHRob3VnaCksIGFuZCBJIHdvdWxkIGJlIGhhcHB5IHRvIHRl
c3QgdjIhDQoNCj4gDQo+IA0KPiA+IMKgwqAJCXNldF9iaXQoV0RPR19IV19SVU5OSU5HLCAmd2Rl
di0+d2RvZy5zdGF0dXMpOw0KPiA+IMKgwqAJfSBlbHNlIHsNCg0KLS0gDQpBbGV4YW5kZXIgU3Zl
cmRsaW4NClNpZW1lbnMgQUcNCnd3dy5zaWVtZW5zLmNvbQ0K
