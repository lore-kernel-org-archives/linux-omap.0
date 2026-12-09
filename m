Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821082;
	b=34ECj5g0XnBAhc6MXEle9WzaMsOrwTx17jFPzlbBik+CUi73o2VkTzJmatRUC3WmCMZs
	 TRyJ6MLcP9NOk9dNnB/+50Baekh57/dxEhpsPYcR/sHC3CFV7mLJUkVvJnEesMzUdBAET
	 40axaRL2q2StB2lUQCz4FOPGZwBehCk3D3ZQ9+arI7K3PiAYWrAVg7g0AEhSvqpiqQ/73
	 ZCzTbDpUg40NlXUv++Mowc5R/KJ0vGdSo24cxaG07h1eK6+B96qlo/Yf0c2b0XdD+dHNg
	 xt90JXZ2Yv7zk1JNNumNgubfWxlz2uVNLTFC00+4fmSnxlAfDAKrcqIS7l5AP6qIyjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821082;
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
	bh=0MIYf9xrmKRTl22g7FFiu5fd06i8oIDfopEdl6IvmKI=;
	b=V5xuZXlVO1uIX+Tc80ukb5Iu8bMffHK8LaRiAnjRuKtkc1sV8vUDPfMwda4B/gmCab65
	 AzYqMhLNr87oslNbQoi57luQpG54rk7X051q7F3dxnVdudMiciU+m/mRakTYdNIjoKDWh
	 wfDoJCq4vgTYfbYgu6tj0QgqDh5gt4HUV5ySz9LTsRGvDlxcPSFUFazPCXsvFszBKEET2
	 AEj9q7Q55vCGC68sLwycsXAUvuCY91YRBbx6tE0hQlFzY+dAAJ0+0h/idf1t+Dst2pt9Z
	 +0zuJa6GVHs1jD37txpB2+HVRQgJp8oLAqktLuCN2AzsW594aK03I0tEfi3CdqJL+LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=SVWz2C31;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.48
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013048.outbound.protection.outlook.com [52.101.72.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C8B606A682;
	Wed,  9 Dec 2026 12:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C8B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=SVWz2C31
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lQumX4TfV73hQ3SL6YkOEQj1ALknGHZ1x7D+o9CRWWGB2LWhkI4uTgKuqHHiDbdBLPZtFtgrk1VRmKvfzGRMGBtIHWg315NTq4Zh9p93NnZOfNOy5DGJ7dsLH1n6quCbYw6RKL7fK8BCypE/wiE6WcT9huDseTi3Ns+D/bDyPZkiQLhBwoyMX650x5ysOgyxWo5zAbopmlTUWBZJa1EVoiSmvEt4Wlz0Fteffl8UI3t3rqKGNanDsWZI7v5F1T5fR+HqZ7f1GW8VMlqTxtYLYT9R1RgNmNPT7QS9LSNhqX+gfmtdxh3I6PtwJ+UURZvSrXWdxDpEPVS2HyrkmdSkVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0MIYf9xrmKRTl22g7FFiu5fd06i8oIDfopEdl6IvmKI=;
 b=ghqKR+POCiWgFZR9e58Y3iTW7Za06oKyop21yvZcNROHtXT+oW9jjnhRr/ChqRVi3wfbIS9cSTvjDeu3zYta5z+sm+i7MnNPkyytun7WVIxyfgX+Kfz21OSq+2TEJgSpdKzG6IJXaE+5EQcRX5x253PHJNAbOWFBOW9OTmbOgCSMqJl3BkLLwb3UIIg7JPNahXf0AiXFrHlKUgEzLnLZi3IoiMgR+nQnJ4iYafBrUai3JgAqupiEtvTmmDeqhvBqYn60xM3YCg/28lBq6zWeDH/1zDplbeCS5/0BhSbst5OkH0KYcCgj8zY4ozA+7wTdRBxcLNBe2KRADL4i9R+kCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0MIYf9xrmKRTl22g7FFiu5fd06i8oIDfopEdl6IvmKI=;
 b=SVWz2C31VoKHxEqoLQmbgcyOK92ZHA03P7ljI7OhuFPFfIfP6Yh+caQ+3OMjR3oVMi9NTZB97FfPqofk8kvElDnVwx1hWotooN7M7n1iLY4KxCFUzqhF7wFeNidW2625ebU1wToxS6gKzrS1Tt9EF+F+o7465Bjiaq1mCtx4U+Ya9F5F84oNFDpMQREpC1OoHtx39Pw5pM8ZpygoBbS25pPp/Nzru8QZhdGcyj/kIxE7hLxvyYJlz2h1Pdavdso9eJNMmLSRPvN1CZE/L5YDXnT4SMFTzJQdVh+8doSx1K9CnO0gic5Y/lcrr4nDAddOZ5R/abYskgjg5uy8kcWsig==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by MMZPR10MB839895.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec
 2026 12:57:55 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.000; Wed, 9 Dec 2026
 12:57:55 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "andreas@kemnade.info" <andreas@kemnade.info>
CC: "shubhrajyoti@ti.com" <shubhrajyoti@ti.com>, "aaro.koskinen@iki.fi"
	<aaro.koskinen@iki.fi>, "wsa@kernel.org" <wsa@kernel.org>,
	"al.kochet@gmail.com" <al.kochet@gmail.com>, "balbi@ti.com" <balbi@ti.com>,
	"jmkrzyszt@gmail.com" <jmkrzyszt@gmail.com>, "tony@atomide.com"
	<tony@atomide.com>, "Stockmann, Lukas" <lukas.stockmann@siemens.com>,
	"andi.shyti@kernel.org" <andi.shyti@kernel.org>, "vigneshr@ti.com"
	<vigneshr@ti.com>, "khilman@baylibre.com" <khilman@baylibre.com>,
	"rogerq@kernel.org" <rogerq@kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>, "linux-omap@vger.kernel.org"
	<linux-omap@vger.kernel.org>
Subject: Re: [PATCH 2/4] i2c: omap: Never move more bytes than the message has
Thread-Topic: [PATCH 2/4] i2c: omap: Never move more bytes than the message
 has
Thread-Index: AQHdgvyz9ePvaEx3m0KDm/X9mQlSPrdTm1QAgAEYgQA=
Date: Wed, 9 Dec 2026 12:57:55 +0000
Message-ID: <a318ebbc851f0b19ef498950bcdec2154bdd1a88.camel@siemens.com>
References: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
		<20261203080245.572992-3-alexander.sverdlin@siemens.com>
	 <20261208211356.26114c7a@kemnade.info>
In-Reply-To: <20261208211356.26114c7a@kemnade.info>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|MMZPR10MB839895:EE_
x-ms-publictraffictype: Email
client-request-id: bf61cdc1-e196-4381-824e-60962f8d1ba8
request-id: d103064e-2b3d-48a2-f683-08df55f40b2f
x-ms-office365-filtering-correlation-id: d103064e-2b3d-48a2-f683-08df55f40b2f
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|55112099003|38070700021|10067099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 tFNGl1XiTVDim6CFLHRxsNotYDmy5z5K53uc42gYc4nkgWS5XP3YrirWp2tuJj8ZCNFXvkYSFx8zlK3p6k5LGKelJEy2l0co1ESyh8zZR63VIJZsW/2+oD1ZMqBBIn1jf+U6cgZJrfa+TKSAZmaYNAkLvfPBNGsifB5HRj5sfoopeFF1SLPViSNmExmtTXu0R14QAl5i7zw8+jqW0IQ1sM8bd51Wu9DIwbM25qwpkZe0w1HOe8UPL5SKLGA3osGIjBThyQidvnTPlnTkniz6DJ7eSG+IQOMbxahKtH0YNdNGM1zSjBoNohPJMRvuawCmHnf4laVx0Rej5XXJMJ0Cel3fM9QDKDzM+IMhKRL90q7sZWCtmJmi4rtbmB+/QBo//C2nmaXajqc/hIDLq5vPa7YdX0XrD0iuDhK9+OEgj6H9R0oYO/4lVyGTIEnFRxW5EH6vDXprg293IdWjoeEG4x81b2PQmSHqj7Msoh9M/oIYG0AYGHk+0bVNelq3ouiJZYjVgfLOdfKZLTaWoV+7IsbXjAhImI2yHYf/JsiEGbje7xgcXpt9tXg4Vc7kjvqoG15M7xQRC/14zHKYdWaFFWesPPpGJjUQPSgygMjS94XJVF8ZZhB3eLiGrqS6oRA+I1Mfoz0ZhLf5a/vdFE5p8UBzcvOuA7nV0ydoLh7dN6w=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(55112099003)(38070700021)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?azlyTEdFcW1tWVhIbTBKVVpNWU5zSGFpQlIxU0pZV3E5N2FQVnNrTTRRWFJR?=
 =?utf-8?B?aWs0U3JIeTZFYTdOdENCSkFsaUsyNEhXcU5tT2ZxN0wvdGllNCtYQmRhT1dI?=
 =?utf-8?B?QU1BMzJFaDhNTmp5TTFhVHlkQkJGZG1OWGJ6Tk5qRFM4SDNsUjZZbHVBVllD?=
 =?utf-8?B?V0dWYmIwK0J5eFY3dDh0MHdvbkRKVzFqQThZamMzTGg2NFVNbTZCUHdHL0xI?=
 =?utf-8?B?c2tIdjh1L0M3b3BhQ2lySHRrZ3E1SnFLUk11VWNwUjVNeFdSRGxLSzg4RTg1?=
 =?utf-8?B?YW1uaHMxNFB6L2xjcEllaHJaN0c4NW04TGRIVkFMNm1LdS9lUVNqQWRIdFVP?=
 =?utf-8?B?TWdJUmt3VUltMkJ3c3M1WUpaKzdsbDIxcmxHQUJNVklJNnZpNEZCdHNHYmZk?=
 =?utf-8?B?RlZBVDhBUXpiNGJnUjlYNmVjcnhCVHlYbENQY0RTVUhCT0k2NDNOZTRQVksw?=
 =?utf-8?B?eGVJZUVIV1pzOUFDZlVCMGZXSHd6eWc3NnNLK0wvd1EzL1hCMXpjV1NRQlM0?=
 =?utf-8?B?N0tVMUZkakhaZ2FCRzdaMjhadEdEVWhVY1dJRU9aTms3R0FCdVNOZzdsTmk5?=
 =?utf-8?B?dS9VdnFEb0kzNUdCa1FnSXJWV3Y4bDhEZHljeEg0MU5yYzdvckRRZGIveW1U?=
 =?utf-8?B?ZzFOaUo3ZDczenV1bDhYMitZaCthM2ZTSHNMcVZuV1dLUDh5dGl3UVVMOXFj?=
 =?utf-8?B?N096RjdBOUdVZ2duUlBsNXl1TW9NRFBkWmV2OTZTbEIxM2JSdnRLcTQ3bXRu?=
 =?utf-8?B?MW52M2c0RU13ckhnRHdRRGJ0akZsTmprbUZ1MXpwNjBjSjdoTnl4Nkx4aUda?=
 =?utf-8?B?NnRINjFtWGgwWHZyOEZlc3R0aFBUUzMwcjgzOXd3eCtwbWZITGJ1d253YUtU?=
 =?utf-8?B?QVZHSXhRU0NHTWhNd3FBbWRQSDlyZ1lURjdCTVhrU2phYkxjcFcxVm1ENnB6?=
 =?utf-8?B?aE1OU3d5T2kzQ05EbnVkUzRnQnlaUnovSHFKRkRxdk14eldhYlR1TXg2dWlZ?=
 =?utf-8?B?SllpMUEydWI3L252QzluVnN5N3Zxdko1RGVTMzNkeEpLNXlmZDMzQ3VvZDY1?=
 =?utf-8?B?L1BVVzdxalFXbDlXZXdHdkpGT1F4V1l6aTN4ZDM3bThtWU54bVRRalYrSWNB?=
 =?utf-8?B?VkRQVDBBak91NFM2bm13OU1rVEFNa0VObjBkSEN3SXBaeVcrNWt6VWZPaEJG?=
 =?utf-8?B?andWWUdZN2VMOFpJeVZna1hjSDQxMzhJNDVaK2V5YUhwbVA0K3gwdSs1OG1s?=
 =?utf-8?B?U1ZMWWh3aGNPMnlpTlY2SmVvZTRibnJ5R2NWU1dKK0JBaUprS2JoVG5tSnUz?=
 =?utf-8?B?bE9UVzJCb0NGZTk1Skp3aHEwMDllUndXaE1EZjNPZkdydzJ0QWFaN0ptWDhr?=
 =?utf-8?B?L3MvY29CR3dPeUJjc2tzTnZlbzVKUkIvZHRyT0hXanV0ZUJQUkx2VGU1QzNl?=
 =?utf-8?B?bHlKWHlRSDlpYXgvR3lBWlhla3d2REh4QkVUeklaUTc0OXZ3ZFUyOG9PVmV4?=
 =?utf-8?B?OVRNYnY0NWFVU2VDRngrWG1Yd2EyQlV1VTZWSVNqZklsb2tiM0tEQmxBTEF0?=
 =?utf-8?B?b1dHS2pVbjRpa0NnU24rd2pMYVVIODR5NHZCM0FZRUFpTEJQTFhZd3NQRzQ2?=
 =?utf-8?B?a2o1OHU0M08wcnNkTEdXZlZoeWNic0ViMVc0akYrOFowS0hROFAxbVNWOC9B?=
 =?utf-8?B?TDMwQmppdkdoblNSMzRxZ2R6aUV1T0xxL2wwd1Irajc1cy8wVXlhY0pTNnIy?=
 =?utf-8?B?b0gyaUJ5MHIxcmJGanl2bjNOTjFRQm5kR2tBNXNMa2NBUmY4Zkp3V0NMMUpa?=
 =?utf-8?B?VzlMcTNNZDZZT0xNTVRyb3BXNFA2VkRDRmprVGlHSnVUY1dlVDZ2OWFkODVP?=
 =?utf-8?B?Ty9lakZEa1FxaFE3YWpqSHB5Nzhlb3BaSk5QalZVOGVrY2RZWHk5c1JHL3N4?=
 =?utf-8?B?ejRVbklkUzVFcEZIZ1VyQXFkN3FtOUkyZzBCck1JaUdBVzZSSW5xekVMNktw?=
 =?utf-8?B?VEszcW00d3hoSXZPNDBmOU1ncm9EcHZJcmxQYnBEajhvcWJVNCt0bDRpM0ZH?=
 =?utf-8?B?K3JLTVJrSUdaazRVcDM3Z09VaGJId3YyaGZwR2U5emZ3alV6bmZTRFJqMEtB?=
 =?utf-8?B?bG1ZR2Y5aC8rTytSUXk0L09VK0dxbk4xTHF6VTJQSi9Ocml2TFZsUTlpNElC?=
 =?utf-8?B?THV4R0tGSC9SRzZRNWtQbEtmcHpVTm85Z3hVN2xhcjNhV2pnWHQxTHVVTTBB?=
 =?utf-8?B?WmFGZU9WcVgrbHJLZllYcURJMzF1Tzk2SXpXWXZzSnNIWlNpTkh1a3h4OEtt?=
 =?utf-8?B?ekNkMnFRS3pFak84MTI2R1ZlSHFWV2l2ODA2UnlkbHUwZzMvU3YvbThUdUJG?=
 =?utf-8?Q?5ur1/IyMsS/Lq2yo=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <99B99E17852AAB45876FC1A41B38E351@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: d103064e-2b3d-48a2-f683-08df55f40b2f
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 12:57:55.7653
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xt9nNxNehiUS7PR6deL9KcwOAyBZ5vkSENZ8iVmZ+utHX3hNwgW+hQysssARfhD0lL1b4EU8W5Uu/pLruXFwJacEeU6u0/npHoHYVE/+MXs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR10MB839895

SGkgQW5kcmVhcyENCg0KT24gVHVlLCAyMDI2LTEyLTA4IGF0IDIxOjEzICswMTAwLCBBbmRyZWFz
IEtlbW5hZGUgd3JvdGU6DQo+IE9uIFRodSzCoCAzIERlYyAyMDI2IDA5OjAyOjM4ICswMTAwDQo+
ICJBLiBTdmVyZGxpbiIgPGFsZXhhbmRlci5zdmVyZGxpbkBzaWVtZW5zLmNvbT4gd3JvdGU6DQo+
IA0KPiA+IMKgIA0KPiA+IMKgwqAJCWlmIChzdGF0ICYgT01BUF9JMkNfU1RBVF9SUkRZKSB7DQo+
ID4gwqDCoAkJCXU4IG51bV9ieXRlcyA9IDE7DQo+ID4gKwkJCWludCByZXQ7DQo+ID4gwqAgDQo+
ID4gwqDCoAkJCWlmIChvbWFwLT50aHJlc2hvbGQpDQo+ID4gwqDCoAkJCQludW1fYnl0ZXMgPSBv
bWFwLT50aHJlc2hvbGQ7DQo+ID4gwqAgDQo+ID4gLQkJCW9tYXBfaTJjX3JlY2VpdmVfZGF0YShv
bWFwLCBudW1fYnl0ZXMsIGZhbHNlKTsNCj4gPiArCQkJcmV0ID0gb21hcF9pMmNfcmVjZWl2ZV9k
YXRhKG9tYXAsIG51bV9ieXRlcywgZmFsc2UpOw0KPiA+ICsJCQlpZiAocmV0IDwgMCkNCj4gPiAr
CQkJCWJyZWFrOw0KPiA+ICsNCj4gPiDCoMKgCQkJb21hcF9pMmNfYWNrX3N0YXQob21hcCwgT01B
UF9JMkNfU1RBVF9SUkRZKTsNCj4gPiDCoMKgCQkJY29udGludWU7DQo+ID4gwqDCoAkJfQ0KPiAN
Cj4gV2hhdCBpcyB0aGUgaWRlYSBiZWhpbmQgbm90IGFja2luZyBpdCBvbiBlcnJvcj8NCg0KQmFp
bGluZyBvdXQgaGVyZSBtZWFucyB0aGF0IHRoZSBjb250cm9sbGVyIGFza2VkIGZvciBtb3JlIGRh
dGEgdGhhbg0KdGhlIG1lc3NhZ2UgaGFzLCBzbyB3ZSd2ZSBnaXZlbiB1cCBvbiB0aGlzIHRyYW5z
ZmVyOg0KDQpvbWFwX2kyY19kYXRhX21pc21hdGNoKCkgbWFza3MgYWxsIGludGVycnVwdHMgYW5k
IGZsYWdzDQpPTUFQX0kyQ19DTURfRVJSX1JFU0VULCBhbmQgb21hcF9pMmNfeGZlcl9tc2coKSB0
aGVuIHJlc2V0cyB0aGUNCmNvbnRyb2xsZXIuIEFja2luZyBpdCB3b3VsZG4ndCBoZWxwLCB3aGls
ZSB0aGUgRklGTyBzdGlsbCBob2xkcyBkYXRhDQp3ZSBkaWRuJ3QgcmVhZC4NCg0KVGhpcyBpcyB0
aGUgc2FtZSB0aGluZyB0aGUgWERSL1hSRFkgcGF0aHMgaGF2ZSBhbHdheXMgZG9uZSB3aGVuDQpv
bWFwX2kyY190cmFuc21pdF9kYXRhKCkgZmFpbHMgKGk0NjIpLg0KDQotLSANCkFsZXhhbmRlciBT
dmVyZGxpbg0KU2llbWVucyBBRw0Kd3d3LnNpZW1lbnMuY29tDQo=
