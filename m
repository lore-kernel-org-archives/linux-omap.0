Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646978;
	b=euuorgm8s8PUlhlIztSnqCW96ObO5hZ2/LMnFpK4zbc93FYeb2EPc7F1EwFRcmxGa8Eq
	 rnehNA703rdJktVc537xlQaXrj/D+96QAKr9ryEoFiWH3hijsxvjloREv63M94Ie3MOPz
	 GTPxcWzjLd9dvlHPqmlMSc4bUy6nwddUrXpU6MlOJVd3+ZzaMGKuUTm1H2uCg4Vqh4Oh3
	 ipnRCYwkzzfQ2fOFXfqvc0SrsUofn+9ej+wFYYLBP/rmQq2fPAhUzuRqzFfdR8RVs51SR
	 13KYHmORYPtvhGS42Buqt4dCSVJ8PYfT7OCte7EvsfPaAwEk2DTayKKSkPeSpaqXokw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646978;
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
	bh=4lnB1qW9RWUPuFs7B/WlCmE/jCIhZyoDA8R7ub2en/k=;
	b=c/AnKJ0VuUMmsOUtIqS/w6EL2klKwRpmNEy9Acvnbz3Hm7IKVpzblZmTOfih+P8aYOcG
	 cPdkh6btNXKmKPwB8+FghWOxF6Bb11QoU7GwBtLskn//xSEzm+3OUJ37eCL+sc/Kd+ahd
	 cH90cFgqGeAlWLU5I1EIZAjOsSNQUK5udUzQHStN0y0DZOS4ybExdVxvZwbLqtuQH459f
	 4yGSrLDVRheyTqp640MreEz1Uuxvl8KA4YIqRiTynPe8c83Kckmzz4jYEpSdybRaRvFWk
	 lGue/pALXh/pFSOij0ymda2nA2h4UKPNYFm/Alo1Ex0Vj9EzvW7190PO1CrjurY1z3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=NL2lLBvv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.32
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013032.outbound.protection.outlook.com [40.107.159.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7CF606A32D;
	Mon,  7 Dec 2026 12:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7CF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=NL2lLBvv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GyqbGbuTu6NczLgaEV8qYSFk9i1lN9/3+4Xh2jEC+ycJ4Npn1vs+dmQKf0ukk58BWpsUx0PNo7icOxquZ56EePLcThZn7UNlcuQlNLEYpNtE7VX8xXi+ZQPPi+LKZpbBnF3UNpYwKTOjXU1i5yptHIGBs2AjlZipLZ25RbOb1G1Ui/6CoK6gTz7Uyjr1rPRuu8fkp0gs6qaqO8kCp5Vj4ZwIeNt+sizc8KQbMu8KNv5rj95TzBOQQgGf6l5TBTTAndqTje0fkQzTAltvsDxVNYvBjEx4m6u53roRDC5Kxy0Xf9y0jy+31RnpAZzgbpWbQTxJ7Ysg1d8YrUE44tdsVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4lnB1qW9RWUPuFs7B/WlCmE/jCIhZyoDA8R7ub2en/k=;
 b=EtsTcmJvTjqKWjkgBLOxJVqd0ddbF7XTXuGiohFWZ/kszHz/3vp8VyzrgtiS2I/UPEOGx29BstOOhJ1cD/d8MAsMCFY7oOi/PhjPqVZpK8hYolSWo+L1y1NykimJQPsJL+hGK1HyKFLcYPtLbDOHshSw0yDUvOfR2kyBnBQRIHD5EHe/D/iTzdIaZesSSTYFmEw/7516/bDqlIGp3nQLyrCBozyAGwbbLC2U+6cjdaN57lUSvjyXxl2MbZ0iaz++tklX27IL3T2uzUGrGu+QM6qkqPtQFyd5IVPa7OU9ejVoT1/Z4xMzekYywUZ4iXl+oXTzzaZAQwVayRFGC+KOJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4lnB1qW9RWUPuFs7B/WlCmE/jCIhZyoDA8R7ub2en/k=;
 b=NL2lLBvvEmLtr7a1GCbiSyjDu1QpzothfY6DS/loLffkGF+yuIi+kkUWK0Ck1Rz0/nSfZML6DfKR6bfCFAyG1Kc1kSFigOIo0EoeXHoaBO8aroqHPpfOASo6pyt79df9+kiW4ig/GQAoihALEt6cvdRX+J/WemXYeC0VpEbdrKwQsE91uh3pQ2JSVJTS4B/A0O6MpiYatJ+HDC4AXFyLQsDHo1nZZxxD1qYOudf55HW9/m1ukvemH1D9Ce3GsiUJU+VspsA7LaHwwyfULS26oHNfeF5QTeJ+Jhbhp4QkSU8+HjMcFNrWypN5OYcrDbSkGJSrflh7adSjEZh9IQmiJw==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by DU0PR10MB6276.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 12:36:14 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0709.005; Mon, 7 Dec 2026
 12:36:14 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "diogo.ivo@bootlin.com" <diogo.ivo@bootlin.com>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-watchdog@vger.kernel.org" <linux-watchdog@vger.kernel.org>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>
Subject: Re: [PATCH 1/3] watchdog: omap: Remove duplicate start() with
 early_init
Thread-Topic: [PATCH 1/3] watchdog: omap: Remove duplicate start() with
 early_init
Thread-Index: AQHdhkeLXt1VsSw6LU6xJ2Yvu7xSWg==
Date: Mon, 7 Dec 2026 12:36:14 +0000
Message-ID: <0b4e114ed46167d81d05adcf9f10329eda043cd3.camel@siemens.com>
References: <20260911-omap4-wdt_boot-v1-0-637d778a4a1e@bootlin.com>
	 <20260911-omap4-wdt_boot-v1-1-637d778a4a1e@bootlin.com>
In-Reply-To: <20260911-omap4-wdt_boot-v1-1-637d778a4a1e@bootlin.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|DU0PR10MB6276:EE_
x-ms-publictraffictype: Email
client-request-id: 54bd3943-839b-4e00-bfed-3026e674e643
request-id: 26df210c-63a1-4ff8-64f8-08df545eaea7
x-ms-office365-filtering-correlation-id: 26df210c-63a1-4ff8-64f8-08df545eaea7
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|55112099003|38070700021|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 d+9cXe0TbTTr7RFkOZ/UCIeWgeko5Z17ViwaNFUKVuzN+3IOS2iVh/w+qFZY9RDoBOQRws6wX1thX/0DqeYxthtOupOyOEVNs0WjIEW4WJwlCs60MwC0RJooBeThJ7SNwgpfSdj8UZCKcodLshSMzaCnyETnbXe1GTVtvH30k8u68UjrOUCPZ3wTAUiD2CEXP11myCP4hTZ9CsIQua42DQYqokmPlLFCxT0xx9p7WM4OrevhPTVdiiNxUQidGmUGODTxWBz3BXlQvb4sfJS7aQvCjDJ50qtWBLej5G+7hQFb0VdZIKj8bSCNfSusKjB9Np5pytqyFIsZEWb/6dHNH6xhXha/ttwNowIjVodmTzg5+1+1B1m+sa6beFKQBd/7i992XUXZbrceb402lkNIBzHW3dWQFVOOKdNSIrksYNYdowstDwB3W0Rd/AhA+DbAy+w8KKQMXDeeaHilqgYSO0SQn5BKU/h5U/xwT9lDFzD/l7KNxhkV7gljh98Ob6EO76Km9DMbEn4ANZ5zwnJwa3hZBO/5xLfJpvLK6PCqh5Y97iK9G5MvATT+oQ7gSgWoB67uQnHPWo3f+7h85vbHnhEh8mTjkuThGB+AFJ7CbEA2VC+1tsRNFvsO2FrQo5YXnjXPeRYtznbz1fF0e7LLcKaaLNUInzUMLx0r+64Vqkw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Unk5RWZzQ1NnNXI0VkFmUnhFRCtZcEp1ZFNsYm1vVEpyS0l6UXB1ZnZ0NFIr?=
 =?utf-8?B?ZWlWSVBTL1k1OC81UWZVc2IwakRkdmpNbjltL3BuMDA1alJZQTdNK3lWR0cx?=
 =?utf-8?B?Q21yM2UxOHZ1VGNTRGl5MFV1bVozbWpnVHlteTNRMmlZWFVhTUM1d1JRc0kz?=
 =?utf-8?B?d2ZvR0lvbkFPUG5XK2dhVDF3dzJYc1FtaGlSQVZlWmZDd09yV1lYMHh5SGJq?=
 =?utf-8?B?WlV0eUJrZzk2RWh1UE1JU1lzSDR6QjRBd0xRR29YWlNXS3Mrbmd4WlhXNTRv?=
 =?utf-8?B?Wms3a0RtdE1iUFpLNjJ2ZkdCdWNPL1UyOTVwV2RNZ1NyY0lSbHNNV1Q0RE1j?=
 =?utf-8?B?eTJ4b1ZqSTZoUWV6WjRtRGxNTkNrcE9jR0pvYjFpaSt2c01KTW4xWFNaZnhk?=
 =?utf-8?B?VHd2QWxtYlVSL2RvaFhaSDlxM2F6VE1jVzFIYjNoTXlPTENibTNmcE5jUXZt?=
 =?utf-8?B?am4vcFBPSldrMThQZnBpeVd4YVdrQmZ6LzNFNUk1UXE3cEJydjFFNytNTm03?=
 =?utf-8?B?YmlyNWpCN24rMkRhMFVZOHZDZ0JOYlNOM1hWa1VUUW85VWY1eDU5VEZwQW5o?=
 =?utf-8?B?cnNRWXFyNmwrNUlQU0dsMmxHY294NTNDdlZRbUwxSjh4aE9odFo1MTF2azd0?=
 =?utf-8?B?OUgxMVBaZ0cvS28xQ052bXNiaU1BYzMzU0N6RHc3TnJjcUxqVFNVWm44Sm1T?=
 =?utf-8?B?QnpQMG84N2loUmNqS2xYTEZtalRuS3dFd0IwVkIySGJGQUxVWDBwakdQQkds?=
 =?utf-8?B?K1l3K2d2dHd5bUxPc3FHVmFvUHhHMXBpSjFNK3UyYlFrLy9tZFBlMEJlcWlp?=
 =?utf-8?B?UnBLVGp1Tjk1dDVDUG5ncDAzQStkb0pTbThCSWZiVW4ySHpxMFY3bndZbGxX?=
 =?utf-8?B?NUpCUDVPZFFIRFFzZ01VYkNYRURlUy96NUVYbXREL2R2cXVDNHVKNXFhNWJH?=
 =?utf-8?B?L0I0ZHN6MjJSRUNqQXBvZGNXTzhrQXB0VE9NelBCZjdvejFlODFMT1RMZUlx?=
 =?utf-8?B?OWFKU0NGSVo5emZOSTl0bjNVVEM0SDZ6ekk0ZnMvalorWCtPVGpNZ3FTK2Nv?=
 =?utf-8?B?N09xaVFPa01zMktjTlpXamRGRHgxMTlBWmFHQ0VTODgxalJwTU5EWDNOQjd2?=
 =?utf-8?B?UXJwbXdqQXd3OTJJNTBGSG9kK2d1bTJXN1hmekdOdVUzOHQ4c2FaNXZEMXJz?=
 =?utf-8?B?Q3dhV0hnN3BKZEcvMjg3NzhENkRBNnFISXJrUVpOdXE2ZTl2eERYeGoxdGZE?=
 =?utf-8?B?R1Fqa3I2M0JsL1lzUzJqZ3ZzdkRpc2dYOFVIcDNXVEYzZlozNW9FWU12SWIv?=
 =?utf-8?B?b1BCenJGWGhzWTI2b0h5amFpTW5ZT09xNUZoY3pwaU5JNnVYZ3V0cytRUVlp?=
 =?utf-8?B?RVF1aHBScy9iWVdNMml3bWRyQnVYYkx4STJvUEVtNEtCc1JrejRPSU54N3pW?=
 =?utf-8?B?RGFpeUtXaTJPeVAzbzVRd2VKSUR1RVIrN250L0lFaEMyMG1DME5RUitpdjU3?=
 =?utf-8?B?WmNZTzJpbVNyc1N1NkUwU1oycjF5RjJxQ1NDa0JFQnBuZjVHYzJoYllFT3RI?=
 =?utf-8?B?dnJKZ1llRXVzREt6TkJJb3hVQ3ZDckpYdmZqY25CZnpJMEdqRjhpMWs1ZWNx?=
 =?utf-8?B?SEV4aTB2RittV3pCV1paSXBmdGF1SDZ5VVVMMUlpbTdPYVAxWlhhdXRrczVD?=
 =?utf-8?B?MVdtS3BKSWJHTEx3Y1JrckZhdVVXYk5BY0dSdndETi81T1YrQUNGY3Y2UnhY?=
 =?utf-8?B?MFpBaTB2eTczcFNTenBlc1ZHS0craXVQMFZxMm5lOTVjdmdXR1htQzhwbWgx?=
 =?utf-8?B?NmJWdW9lQVVXRnozbkRUeG0xSXlTRDZRbCtwZWZycUl4SXcxYnVMekRFa1F3?=
 =?utf-8?B?bTVmaUg1TlpBUTNkWFVCcDkrZ2N0bnplMU1FVEpVd0lsRVhtMjFEeUZVUmp4?=
 =?utf-8?B?VmRYZkcySjY4bU5sYXp3L1h2QXBSSFJZa1BrdjkzMVNnazRVMExuWFhYMG9U?=
 =?utf-8?B?YW5uUmR5NHg1ckxkS1M5ZDVscW5ZTDBDMFkxbmthU1Z6OWw4Y29JZFBFMk9O?=
 =?utf-8?B?aG5zbytVUGxxamx2cTFIRklDM091UWsyMjMxeE1mYmFFdStCcTZZQlZsRFhS?=
 =?utf-8?B?VXZlYVRSRkxid2RhdTY1MEpxUFl3OTRVZ1ZKNmgrRGE0RVIwVHJZL2NIN0Ny?=
 =?utf-8?B?Q0thSDBWVGxCTmVuK2ZtYVlRK0UwZXdPT0NycHo2MmJjUkw3c1JsaGpESVBQ?=
 =?utf-8?B?cmVyc2k4ZE44Y0lNZ1RvbG1BV2tpVmhNV2w0TUhxVm13TlEyTnIyYTBqTUw2?=
 =?utf-8?B?TkQ0L1duVlZmanF6NEJibUFMcGdWNjIyQTNORktGOVFPcWJXWlpyd1ZsUWcy?=
 =?utf-8?Q?7zmazHdSBidREa4I=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4D7864890DC61D45A7AE5F6AAF45F06C@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 26df210c-63a1-4ff8-64f8-08df545eaea7
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 12:36:14.3559
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EjwQngHT+3cD6Pr6qBgKxK5Uo2/1PkwRsDnZWBlXimsdH6bzykBbY54FZx9avCvFyug8c6Q5oiPD9jmEaXQh3hpf8RUk7K2aSMsteFG2pS4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6276

SGkgRGlvZ28sDQoNCnRoYW5rcyBmb3IgdGhlIHNlcmllcyHCoA0KT24gRnJpLCAyMDI2LTA5LTEx
IGF0IDExOjE3ICswMjAwLCBEaW9nbyBJdm8gd3JvdGU6DQo+IENvbW1pdCBjZDAwNGQ4Mjk5ZjEg
KCJ3YXRjaGRvZzogRml4IE9NQVAgd2F0Y2hkb2cgZWFybHkgaGFuZGxpbmciKQ0KPiByZXdvcmtl
ZCB0aGUgaGFuZGxpbmcgb2YgdGhlIGVhcmx5X2VuYWJsZSBwYXJhbWV0ZXIgYW5kIGFkZGVkIGFu
DQo+IGV4cGxpY2l0IGNhbGwgdG8gb21hcF93ZHRfc3RhcnQoKSBpbiBjYXNlIHRoYXQgcGFyYW1l
dGVyIGlzIHRydWUsDQo+IGJ1dCBsZWZ0IHRoZSBjYWxsIHRoYXQgd2FzIHByZXZpb3VzbHkgdGhl
cmUsIHdoaWNoIGJlY2FtZSBkdXBsaWNhdGUuDQo+IA0KPiBGaXggdGhpcyBieSByZW1vdmluZyB0
aGUgdW5uZWNlc3NhcnkgZHVwbGljYXRlIGNhbGwuDQo+IA0KPiBTaWduZWQtb2ZmLWJ5OiBEaW9n
byBJdm8gPGRpb2dvLml2b0Bib290bGluLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL3dhdGNoZG9n
L29tYXBfd2R0LmMgfCAzIC0tLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDMgZGVsZXRpb25zKC0pDQo+
IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy93YXRjaGRvZy9vbWFwX3dkdC5jIGIvZHJpdmVycy93
YXRjaGRvZy9vbWFwX3dkdC5jDQo+IGluZGV4IDI0ODJhMTk4MmM4Yi4uZTZkODY5ZTM2YzQzIDEw
MDY0NA0KPiAtLS0gYS9kcml2ZXJzL3dhdGNoZG9nL29tYXBfd2R0LmMNCj4gKysrIGIvZHJpdmVy
cy93YXRjaGRvZy9vbWFwX3dkdC5jDQo+IEBAIC0yODYsOSArMjg2LDYgQEAgc3RhdGljIGludCBv
bWFwX3dkdF9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQ0KPiAgCQlyZWFkbF9y
ZWxheGVkKHdkZXYtPmJhc2UgKyBPTUFQX1dBVENIRE9HX1JFVikgJiAweEZGLA0KPiAgCQl3ZGV2
LT53ZG9nLnRpbWVvdXQpOw0KPiAgDQo+IC0JaWYgKGVhcmx5X2VuYWJsZSkNCj4gLQkJb21hcF93
ZHRfc3RhcnQoJndkZXYtPndkb2cpOw0KPiAtDQo+ICAJcG1fcnVudGltZV9wdXQod2Rldi0+ZGV2
KTsNCj4gIA0KPiAgCXJldHVybiAwOw0KDQpTbyB0aGlzIHBhcnQgaXMgbm93IGZpeGVkIGJ5IDkz
MjVlOGMxODUzZQ0KKCJ3YXRjaGRvZzogb21hcDogRml4IGVhcmx5X2VuYWJsZSBoYW5kbGluZyBp
biBvbWFwX3dkdF9wcm9iZSgpIikgYW5kIGNhbg0KYmUgZHJvcHBlZCBmcm9tIHRoZSByZWJhc2Vk
IHYyLg0KDQotLSANCkFsZXhhbmRlciBTdmVyZGxpbg0KU2llbWVucyBBRw0Kd3d3LnNpZW1lbnMu
Y29tDQo=
