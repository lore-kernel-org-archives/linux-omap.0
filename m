Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797546342;
	b=ooV/dyAJHKp7Z/x2lGpZgjoIZV+wiI7iLdRUQAUwzP9xkZZzfJJfd8egHZ5nhBDrU1A0
	 P3DFpHehQUGZJeBQLXlzXDAZ+lpEraga1qUsj2RYq2p9lKcBRl1iSlQHHOhgMfBZgmO1D
	 Ph/5hfT0lQY2RFPe7xBllqKDinucjFvC6pyBVr+AdgqGeawQUTkdnGj/LQkErpV7H0XQZ
	 Z9miCVUoS938vXnHnZCelpVBruZuBxbnLnMCRM7ckTDhjU5cDHScRBj8EJ8YKYFQNXOrC
	 hFRGY/us7EskbBR7J6Knft1z/JXYo5VfR+2kaMcj6xcl7cyHHgtq/qqqpwCx7neUZGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546342;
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
	bh=VlvXmDiMEDed12dT4ozxffV08duvCKVIgoBbaSfp3io=;
	b=ns07jQ8Aa2L2c2HBYY4WeGd3+isNzQfoXscktMKQzCX/N1JQIecfF+kCyTWSGJAQ1j+H
	 MtB5+LfQM35dP917+QXo1ffeY2olbfW4NWhrd0ArMJ+Qp6FV/+CIZfTI054JDd/IIjqU5
	 fX4253fzH4Blx4ar3l1EvKasGUWRsChF9EFPj3r8jNA2bX4WvCEq3gXniWyBAwnV8vZxW
	 BI5ElblmexVHMh15LlTW8Lfyjv2Q4ZWkbkuwjWtglxbhn/JBtIAG8ilsxlqaq2JWXGmqt
	 nAMftCAtm0xaOf7IZjf+RTGzuC4s/d1nNWpSBxN9XIFQcEPTr79x+TZDP0ScJFn4S7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=gwdFHYcn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.47
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013047.outbound.protection.outlook.com [52.101.83.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF839606A31D;
	Thu, 17 Dec 2026 22:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF839606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=gwdFHYcn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rz1kS4Vs3pL1kvDBcz5xqtOO4COBRcMXOzpNNBEAClpAkz9oMHrhznHr1nHjfFwNlq5FimC8NXepGu6SJ3+OXULvzlgBVvZXGIuND5oKYaUUZDt4DLVHZGkF6XVrGohQ10Y9muzmDMmuxOOxi5eLylSJpvIOdfKtcz+6odX8owi1hjVrdzqCwjfdvYLOaCDP3S2ze7AzxoCs0TCb3PlLzFKk/O4lg4nK7OjPA/tCRdPIFedznVru4ySgLbfNeqZymzznUzMSNgGlPzzzhJWvVEtYH1MCtV8i4wmPoS0jfrePHiu87/8GnQ3GLDNg8erq5UzX6zbLnbE2iV5RvI98Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VlvXmDiMEDed12dT4ozxffV08duvCKVIgoBbaSfp3io=;
 b=f4BDCCCe7zgqK/owosRh0w8rVGHTIaDYn+UIJThpvCTtFgmEM1p6T+EhOp6cL53jMEb3YR42z31Ou1YPwOvujpilsl96HYxWtuDPloPtY/SifRGt15nIMbLsZr/0gTebOUUvpap1yWilF3d2den4vmBRXTibpydFkhlC+DYkRn6D60+GClvaPXa1FDDvzUpehZ5M2ZXbjmwzrvLn4kc0kLRCEG5CUGc8otEwnZdrPoVpikKCyuTsG9qQdmIV8JPUaEjwuLxIoIWQ/7NNoXU0Ld+h3EIzVmPWpBtfpObWyWLYZqkFAquXxGf6cxil2bUvdGOVNTobyzLfZn619xI/3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VlvXmDiMEDed12dT4ozxffV08duvCKVIgoBbaSfp3io=;
 b=gwdFHYcnBYDh2ihzlijLeVkd6BZBiQTQEYedSegwwjftd7Dc0QSs5qE7S5+aCLJ9l4y4b9yTBrTLm2qvKIupQz+O1CFgD4ABh7EOVjxX7CdLEAxVbUThaS1htzYwdJQE9gOrjVR3W6DBfknyaWkPj1zk05SwMVZFQATIUTQlxdSaFU5z8X3XxR+c/5OikwWUNbplF8d8L0S62Es+/aG9y56Gghpg/2IAc9EDwSGri0H5zppzNJSZhiAhWRrDV5Tfk/MaklNH1CZgYkJ9qUoSgrg4K/dkO9cuZNJQYLQTyd0ls8mVTMd8vUMCnrfJ5b13zYSNaHbrLfIpaTpnVONPog==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by AMBPR10MB050352.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 17 Dec
 2026 22:25:38 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:25:38 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "s-vadapalli@ti.com" <s-vadapalli@ti.com>
CC: "Stockmann, Lukas" <lukas.stockmann@siemens.com>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "lgs201920130244@gmail.com"
	<lgs201920130244@gmail.com>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "kmehltretter@gmail.com" <kmehltretter@gmail.com>,
	"haokexin@gmail.com" <haokexin@gmail.com>, "kuba@kernel.org"
	<kuba@kernel.org>, "ilias.apalodimas@linaro.org"
	<ilias.apalodimas@linaro.org>, "m-karicheri2@ti.com" <m-karicheri2@ti.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>,
	"mugunthanvnm@ti.com" <mugunthanvnm@ti.com>, "grygorii.strashko@ti.com"
	<grygorii.strashko@ti.com>, "rogerq@kernel.org" <rogerq@kernel.org>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>
Subject: Re: [PATCH net-next 1/3] net: ethernet: ti: cpsw_new: bypass ALE in
 promiscuous mode
Thread-Topic: [PATCH net-next 1/3] net: ethernet: ti: cpsw_new: bypass ALE in
 promiscuous mode
Thread-Index: AQHdgv0Kdp8HOJwN40C/jq23gGu2ALdLBwiAgBbeEoA=
Date: Thu, 17 Dec 2026 22:25:37 +0000
Message-ID: <44ef746546e738eaeca26e7b1cfb3860d25261d0.camel@siemens.com>
References: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
	 <20261203080514.577407-2-alexander.sverdlin@siemens.com>
	 <64474f41-6ac5-4286-91eb-9dd6557dd5e5@ti.com>
In-Reply-To: <64474f41-6ac5-4286-91eb-9dd6557dd5e5@ti.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|AMBPR10MB050352:EE_
x-ms-publictraffictype: Email
client-request-id: e7865a9d-58e3-42c8-8be7-417ecf5de4c1
request-id: cfe1a96a-41bf-4eb4-71b4-08df5c8cad30
x-ms-office365-filtering-correlation-id: cfe1a96a-41bf-4eb4-71b4-08df5c8cad30
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|7416014|18002099003|22082099003|55112099003|38070700021|261021121427099003|10067099003|261028144727099003|261021135927099003|261026121527099003|261022105027099003|261021123027099003|261022075727099003|261102123227099003|261026140227099003|4143699003|11063799006|56012099006|261009223027099003|3023799007;
x-microsoft-antispam-message-info:
 BbTdalqKPNYzTuMXHZg0giLP9oYFdN53D41MGfdKgmjYiuJyFSTn6v3hs78JDu0TNE0aSpEB7CiczStsS+C4dzzPNzEgkhgEWkYh2iS62g6bmuSZGrU2cfE/Hp4Hp2EGun7qBW15VlGEp8zTy7QoEkClyg6UT0OZWvSWiaYXrVfMfd21DIHqebg/WqDpqXcD11IyIxYjoj3wRsKFBdqKyXDAjsIeirixiDMR9PU2QHwwUFUsJpBArkYbcf3d/cNYd2ACnnpXLV7RFAyTLEAIpUz56LneeYoRtTIUZJbWPpQxWFF3/XqEtcvhCjEn5Ra3Bi4qWitagWHVpvozynzG9F5AMm7R0pAL0MPavLVAXhLqVyzbKyJj/x2ODv/fZsKgfQpDdy5rsbSHRabK4hMIr+g9W/bgkwXUCLklpKKv0kXR9QnWTpFkSLkMKg0lYlkfq6nLE/Qzv4NLHja6njbKRpc8oDnbxtl0kZwwY8AAHcBWs4rhXkGbK6c1bT7PJp8TTAk9gc+eQ9XQ7iynLpp2K/jA8CgWuLuYGkR2aBnwUYkJgIfYehE6PHOI0uGNvgIh1hJ4r3LduEqgkGM/urw8zuS4XiFFuNXoRrwN+3jLbM30HBMhODi27oWFPbFw90sVHbi5Cao8fl70Q7W03/7Fv7z+pNvlltEpRbd8ewe5lOk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(7416014)(18002099003)(22082099003)(55112099003)(38070700021)(261021121427099003)(10067099003)(261028144727099003)(261021135927099003)(261026121527099003)(261022105027099003)(261021123027099003)(261022075727099003)(261102123227099003)(261026140227099003)(4143699003)(11063799006)(56012099006)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TnRWRW5wbnB3OVdCdk5JYmhobURLQjNLQk5VMitqRHhLaUxsYy9HYUtPOU5O?=
 =?utf-8?B?R1IyZm1tY01yZVI5eXo5NVdmbkRHUnQrS3dBOVpETGRkU0IwekZjTiszZlJw?=
 =?utf-8?B?V1d2MFdJSHdmM3d1U1pvYUlWenVXVGxPUDk2Y3EzVzdxdllWSXJkQTRsZHRx?=
 =?utf-8?B?Y0JWOGJEVXZ1TjZRUjRyZHNXNnN0bysrWEJ6ZGlXZEpnWGMxYzdzck05bUF5?=
 =?utf-8?B?R3VLWWJnMi9nVWlNbExKRWlMSUZ1ZmFNanh6U3dldVNKcGdvMHBOWnVaRDAw?=
 =?utf-8?B?RUhBLzdRU1RXRXBERTkrTmNWckZSZDNrWEJWdzh3VTUyMmdMVkVFelFyYkRi?=
 =?utf-8?B?eEROaS9lOVdlN1Vqd1Iva1JuaVExMXg0WXpGcHVCWElNOFRRU1kxeFZRVDZi?=
 =?utf-8?B?YVVtSEQxQkdCUVU4RVlnUE5iQjREMHRtejFtU1I3RzI3WmpMVE1jRWhWdDRF?=
 =?utf-8?B?MEVGNlNiQlZXT3BnckNnQ3pqRXArM2JoQXg5ZThRaWkyL281MGd1SVdsdDMz?=
 =?utf-8?B?b0hlQytLMmZkcEx6Tll1VXZrdkpJMW5rTkNBWGQ4bFBmZWZaTlFJNVVLWGVx?=
 =?utf-8?B?VW5DT2IzSGgrK3hjZzMyQ2hEUVpkZ1JCZkNiMUs2Q0xHQUpHZHZWbFBMMWNx?=
 =?utf-8?B?TlcwRTJtMmRjanZsK3ArUFgvMERkZ0dKbXVHYWpjblNtcmJFNFFvRThJUWEr?=
 =?utf-8?B?MEJYRndMTktIZTdVVUxKNVphNG9xeDdvUnpQNTYzMCsxcUxVVUo1QzByVmRo?=
 =?utf-8?B?ZHNPRGJneUwwdDcySVBVcUxSTUM2NHk5VklpS0dJQWhBQkRpWUtOMXlla1dq?=
 =?utf-8?B?SGZlOTZTZ0hhSmJ5ZUxTeTA4RGFCUWZRMmZvaE5EclJGZU53UXFXRVpEbFNO?=
 =?utf-8?B?TTZJZTBBTXVEczFjV3RySDRUbVB6OHlXZVl2bTFZUnpxU2xNcDRLemxseStz?=
 =?utf-8?B?LzNUQWttb2ZNN3pqYURmRFgzMDBVZExMTjZGOUNaTEU5bEsyRW5leCtTc0FN?=
 =?utf-8?B?MHpWWVhaNGlTaDNJVVA4YmhHRFo3RVpuVTc1R3dYeWNROWpzcFZpN1VMcUxn?=
 =?utf-8?B?U2huVTJQUnNsazY2TlprRE16SHE1N3VIK29lc1hlUkFrc3JDZ08xOENERWI1?=
 =?utf-8?B?Q1RJbVJ5SmIvUnZ0MzRETjBranV0VzlpMEpPSG12aGo4K3EvRDQvTnFoT1pn?=
 =?utf-8?B?dFhPZmovNXBwREU2RmZmVi9iNlpMcjkwZzdzRVRQekZGWWRsbUFHem5HSFRu?=
 =?utf-8?B?S1ZPUFNuWUlnRzNRVFVOQlBOa3J1SU9hREt5MTIwTm9tOWppaDhpQ2d0Zng2?=
 =?utf-8?B?WkNxQlcxVjkrRW40MmFBa0hERWN3bEFuclNoeWVDdlFQaXNFblVGWVFQeTl4?=
 =?utf-8?B?bTVPT2FsYlpCMHRFWG9ab0FWZG1IYlp0VjVBdSs3RjZHN1dJM3VWbGQ0Rm5w?=
 =?utf-8?B?VEdMUEh5UVJnVU40MDdJTmVNNldEbTlYM3owaGdMdXdQWkNBNGpieEN2aG5K?=
 =?utf-8?B?N1MyamZJRnFKYWk3WTBYdVJsbTBWdU9pdVgyaUdmc0hsbiswZzFwQXBkNzZh?=
 =?utf-8?B?ZTA4bDJmc2E2T0cwSHJzVWZoMFN5OTJ6VE9Tc3p3ckpva0Z2dFJVREJ5amdl?=
 =?utf-8?B?MVRFeE5FT21DQmlTak5OWEFSdVhwUU1xL29rS3luVWlaSmtoWkNFOFQ4RzNG?=
 =?utf-8?B?aEJtVjdiak1wc25VRzludzd1TVBtRm41RjNadEV1bGIybXNVUi9rd0IrY2Jt?=
 =?utf-8?B?UVZrVTVMaWdIdG0yQkNCYTV1WDhOTHcwZU9qR3hYcXFESUdsd0Rid0M2aWZD?=
 =?utf-8?B?V1dxR3lyKzlMcTJVOU1Hb1dBRlNwU1F1WXhDaXJUTGVYM0lSZjVDdTNQYnVw?=
 =?utf-8?B?N1lKZ0dVeGI5K2NBL3RUNFo2WGNyeFBCU3pNd1JwNkE0d0NaMlNnVmlOYk9m?=
 =?utf-8?B?SHM5K0t1OWRGc3UyUTByd0ZkRzNvVzhvSCtKdHRpYlJFQ2IrZHp6Mmdha2Vx?=
 =?utf-8?B?ZGJHWk95aVZ5VUVRc1kwcVhFRy93WjN4QUZhOEFxcFE4S0R0Q2pzQTJ6NFJO?=
 =?utf-8?B?QnpERzg1c0dGQnhkY1UzWitHMW53eFNCQURmM2EveENHU2VkbTFzWSs3QVpQ?=
 =?utf-8?B?T1pzOG1DdUpLMjFMenIrWE1VZGI5c2t5TnJFbFh6SlhHMnp6Tmtzd2V0eEYy?=
 =?utf-8?B?b1VyMUI3bFk1WGVQUi83Z2MvT3NZdFhQQ0FUdFRyb0tucFlSbFRNL0Z6Qklz?=
 =?utf-8?B?ZWRQS2tob1hJVmh5MUpNL0FPR1ZoS1FZVWxCSHY4Sk56SGtLcmMzc2pJNEhC?=
 =?utf-8?B?RkY5VlhpN0VlYmd1MHZKQUlLR2RGck9rQXJnR1FLL0tSU0NicVJBMGZaakNX?=
 =?utf-8?Q?oLWavHkMx7mwSjzk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <5A3BF8E9775E73438261A48E3B71FB1E@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: cfe1a96a-41bf-4eb4-71b4-08df5c8cad30
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 22:25:37.9692
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LBkx6FZe8iH/i9aRZKZ23bRjwPh6or1WOaNyYsGv8Mw6+43s+RQDwIS+eTey6zUKGne1nDqboFQFKWWORfyVfi2wtEwTPworP+wEsXNPrk0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB050352

SGkgU2lkZGhhcnRoIQ0KDQpTb3JyeSBmb3IgdGhlIGRlbGF5ZWQgcmVwbHkuLi4NCg0KT24gVGh1
LCAyMDI2LTEyLTAzIGF0IDE0OjQzICswNTMwLCBTaWRkaGFydGggVmFkYXBhbGxpIHdyb3RlOg0K
PiBPbiAxMi8zLzI2IDE6MzUgUE0sIEEuIFN2ZXJkbGluIHdyb3RlOg0KPiA+IEZyb206IEFsZXhh
bmRlciBTdmVyZGxpbiA8YWxleGFuZGVyLnN2ZXJkbGluQHNpZW1lbnMuY29tPg0KPiA+IA0KPiA+
IEluIGR1YWwtTUFDIG1vZGUgdGhlIEFMRSBpcyBWTEFOLWF3YXJlIGFuZCB0aGUgVW5rbm93biBW
TEFOIHJlZ2lzdGVyIGlzDQo+ID4gbGVmdCBhdCBpdHMgcmVzZXQgdmFsdWUsIHNvIGZyYW1lcyB0
YWdnZWQgd2l0aCBhIFZJRCB0aGUgQUxFIGRvZXNuJ3Qga25vdw0KPiA+IGFyZSBkcm9wcGVkIGV2
ZW4gaWYgdGhlIGludGVyZmFjZSBpcyBwcm9taXNjdW91cy4gQUxFX1AwX1VOSV9GTE9PRCBvbmx5
DQo+ID4gaGVscHMgd2l0aCB1bmtub3duIHVuaWNhc3QgaW4ga25vd24gVkxBTnMuDQo+IA0KPiBX
b3VsZCBqdXN0IHRoZSBmb2xsb3dpbmcgZGlmZiBhbHNvIHdvcms/IChnaXZlbiB0aGF0IHRoZSBp
c3N1ZSBzZWVtcyB0byBiZSANCj4gd2l0aCBkcm9wcGluZyBwYWNrZXRzIG9mIHVua25vd24gVkxB
TnMpDQoNCnVuZm9ydHVuYXRlbHkgbm8sIHdpdGggdGhlIGJlbG93IHBhdGNoIGEgcGluZyBpcyBu
b3QgcG9zc2libGUgYW5kIHRoaXMNCmlzIHRoZSB3aG9sZSBsaXN0IG9mIGFkZGl0aW9uYWxseSBm
YWlsZWQgdGVzdHMgZnJvbQ0Ka2VybmVsLXNlbGZ0ZXN0L2RyaXZlcnMvbmV0L2RzYS9sb2NhbF90
ZXJtaW5hdGlvbi5zaCBjb21wYXJpbmcgdG8gbXkgcGF0Y2g6DQoNClRFU1Q6IHZsYW5fZmlsdGVy
aW5nPTAgYnJpZGdlOiBVbmljYXN0IElQdjQgdG8gcHJpbWFyeSBNQUMgYWRkcmVzcyAgIFtGQUlM
XQ0KICAgICAgICByZWNlcHRpb24gZmFpbGVkDQpURVNUOiB2bGFuX2ZpbHRlcmluZz0wIGJyaWRn
ZTogTXVsdGljYXN0IElQdjQgdG8gam9pbmVkIGdyb3VwICAgICAgIFtGQUlMXQ0KICAgICAgICBy
ZWNlcHRpb24gZmFpbGVkDQpURVNUOiB2bGFuX2ZpbHRlcmluZz0wIGJyaWRnZTogTXVsdGljYXN0
IElQdjYgdG8gam9pbmVkIGdyb3VwICAgICAgIFtGQUlMXQ0KICAgICAgICByZWNlcHRpb24gZmFp
bGVkDQpURVNUOiB2bGFuX2ZpbHRlcmluZz0xIGJyaWRnZTogVW5pY2FzdCBJUHY0IHRvIHByaW1h
cnkgTUFDIGFkZHJlc3MgICBbRkFJTF0NCiAgICAgICAgcmVjZXB0aW9uIGZhaWxlZA0KVEVTVDog
VkxBTiBvdmVyIHZsYW5fZmlsdGVyaW5nPTAgYnJpZGdlZCBwb3J0OiBVbmljYXN0IElQdjQgdG8g
cHJpbWFyeSBNQUMgYWRkcmVzcyAgIFtGQUlMXQ0KICAgICAgICByZWNlcHRpb24gZmFpbGVkDQpU
RVNUOiBWTEFOIG92ZXIgdmxhbl9maWx0ZXJpbmc9MSBicmlkZ2VkIHBvcnQ6IFVuaWNhc3QgSVB2
NCB0byBwcmltYXJ5IE1BQyBhZGRyZXNzICAgW0ZBSUxdDQogICAgICAgIHJlY2VwdGlvbiBmYWls
ZWQNClRFU1Q6IFZMQU4gb3ZlciB2bGFuX2ZpbHRlcmluZz0wIGJyaWRnZTogVW5pY2FzdCBJUHY0
IHRvIHByaW1hcnkgTUFDIGFkZHJlc3MgICBbRkFJTF0NCiAgICAgICAgcmVjZXB0aW9uIGZhaWxl
ZA0KVEVTVDogVkxBTiBvdmVyIHZsYW5fZmlsdGVyaW5nPTAgYnJpZGdlOiBNdWx0aWNhc3QgSVB2
NCB0byBqb2luZWQgZ3JvdXAgICBbRkFJTF0NCiAgICAgICAgcmVjZXB0aW9uIGZhaWxlZA0KVEVT
VDogVkxBTiBvdmVyIHZsYW5fZmlsdGVyaW5nPTAgYnJpZGdlOiBNdWx0aWNhc3QgSVB2NiB0byBq
b2luZWQgZ3JvdXAgICBbRkFJTF0NCiAgICAgICAgcmVjZXB0aW9uIGZhaWxlZA0KVEVTVDogVkxB
TiBvdmVyIHZsYW5fZmlsdGVyaW5nPTEgYnJpZGdlOiBVbmljYXN0IElQdjQgdG8gcHJpbWFyeSBN
QUMgYWRkcmVzcyAgIFtGQUlMXQ0KICAgICAgICByZWNlcHRpb24gZmFpbGVkDQoNClRlc3Qgc2V0
dXAgaXMgTEFOOTMwMyBjb25uZWN0ZWQgd2l0aCBpdHMgQ1BVIHBvcnQgdG8gb25lIG9mIHRoZSBj
cHN3X25ldyBwb3J0cywNCndoaWxlIHRoZSBvdGhlciBjcHN3X25ldyBwb3J0IGlzIGRpc2FibGVk
Lg0KDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC90aS9jcHN3X25ldy5jIA0K
PiBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L3RpL2Nwc3dfbmV3LmMNCj4gaW5kZXggOWVhN2I2ZmZj
OTkyLi5hZjM4NzExNzcwZjcgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L3Rp
L2Nwc3dfbmV3LmMNCj4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvdGkvY3Bzd19uZXcuYw0K
PiBAQCAtNzksNiArNzksNyBAQCBzdGF0aWMgYm9vbCBjcHN3X2lzX3N3aXRjaF9lbihzdHJ1Y3Qg
Y3Bzd19jb21tb24gKmNwc3cpDQo+ICAgc3RhdGljIHZvaWQgY3Bzd19zZXRfcHJvbWlzY2lvdXMo
c3RydWN0IG5ldF9kZXZpY2UgKm5kZXYsIGJvb2wgZW5hYmxlKQ0KPiAgIHsNCj4gICAgICAgICAg
c3RydWN0IGNwc3dfY29tbW9uICpjcHN3ID0gbmRldl90b19jcHN3KG5kZXYpOw0KPiArICAgICAg
IHN0cnVjdCBjcHN3X3ByaXYgKnByaXYgPSBuZXRkZXZfcHJpdihuZGV2KTsNCj4gICAgICAgICAg
Ym9vbCBlbmFibGVfdW5pID0gZmFsc2U7DQo+ICAgICAgICAgIGludCBpOw0KPiANCj4gQEAgLTEw
MCwxMiArMTAxLDE2IEBAIHN0YXRpYyB2b2lkIGNwc3dfc2V0X3Byb21pc2Npb3VzKHN0cnVjdCBu
ZXRfZGV2aWNlIA0KPiAqbmRldiwgYm9vbCBlbmFibGUpDQo+ICAgICAgICAgIH0NCj4gDQo+ICAg
ICAgICAgIGlmIChlbmFibGUpIHsNCj4gKyAgICAgICAgICAgICAgIGNwc3dfYWxlX2NvbnRyb2xf
c2V0KGNwc3ctPmFsZSwgcHJpdi0+ZW1hY19wb3J0LA0KPiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgQUxFX1BPUlRfRFJPUF9VTktOT1dOX1ZMQU4sIDApOw0KPiAgICAgICAg
ICAgICAgICAgIC8qIEVuYWJsZSB1bmtub3duIHVuaWNhc3QsIHJlZy91bnJlZyBtY2FzdCAqLw0K
PiAgICAgICAgICAgICAgICAgIGNwc3dfYWxlX2NvbnRyb2xfc2V0KGNwc3ctPmFsZSwgSE9TVF9Q
T1JUX05VTSwNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBBTEVfUDBf
VU5JX0ZMT09ELCAxKTsNCj4gDQo+ICAgICAgICAgICAgICAgICAgZGV2X2RiZyhjcHN3LT5kZXYs
ICJwcm9taXNjdWl0eSBlbmFibGVkXG4iKTsNCj4gICAgICAgICAgfSBlbHNlIHsNCj4gKyAgICAg
ICAgICAgICAgIGNwc3dfYWxlX2NvbnRyb2xfc2V0KGNwc3ctPmFsZSwgcHJpdi0+ZW1hY19wb3J0
LA0KPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgQUxFX1BPUlRfRFJPUF9V
TktOT1dOX1ZMQU4sIDEpOw0KPiAgICAgICAgICAgICAgICAgIC8qIERpc2FibGUgdW5rbm93biB1
bmljYXN0ICovDQo+ICAgICAgICAgICAgICAgICAgY3Bzd19hbGVfY29udHJvbF9zZXQoY3Bzdy0+
YWxlLCBIT1NUX1BPUlRfTlVNLA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIEFMRV9QMF9VTklfRkxPT0QsIDApOw0KPiANCj4gUmVnYXJkcywNCj4gU2lkZGhhcnRoLg0K
PiANCj4gPiANCj4gPiBUaGlzIGJyZWFrcyBEU0Egc3dpdGNoZXMgd2l0aCBWTEFOLWJhc2VkIHRh
Z2dpbmcgcHJvdG9jb2xzLCBsaWtlIExBTjkzMDMsDQo+ID4gd2hpY2ggZW5jb2RlcyB0aGUgc291
cmNlIHBvcnQgaW4gdGhlIFZJRDogRFNBIHB1dHMgdGhlIGNvbmR1aXQgaW50bw0KPiA+IHByb21p
c2N1b3VzIG1vZGUsIGJ1dCB0aGUgQUxFIGRyb3BzIHRoZSBmcmFtZXMgY29taW5nIGZyb20gdGhl
IHN3aXRjaC4NCj4gPiANCj4gPiBCeXBhc3MgdGhlIEFMRSBpbiBwcm9taXNjdW91cyBtb2RlLCBh
cyB0aGUgbGVnYWN5IGNwc3cgZHJpdmVyIGRvZXMgaW4NCj4gPiBkdWFsX2VtYWMgbW9kZS4gSW4g
ZHVhbC1NQUMgbW9kZSB0aGUgQUxFIG5ldmVyIGZvcndhcmRzIGJldHdlZW4gZXh0ZXJuYWwNCj4g
PiBwb3J0cyBhbmQgYnlwYXNzIGRlbGl2ZXJzIGFsbCByZWNlaXZlZCBmcmFtZXMgdG8gdGhlIGhv
c3QgcG9ydCBvbmx5LCBzbw0KPiA+IHRoZSBwb3J0IHNlcGFyYXRpb24gaXMgcHJlc2VydmVkLiBX
aGVuIGxlYXZpbmcgcHJvbWlzY3VvdXMgbW9kZSByZXN0b3JlDQo+ID4gdGhlIGJ5cGFzcyBzZXR0
aW5nIGNvbmZpZ3VyZWQgdmlhIGRldmxpbmsuDQo+ID4gDQo+ID4gU3dpdGNoIG1vZGUgY2hhbmdl
cyByZXNldCBBTEVfQllQQVNTLCByZS1hcHBseSB0aGUgcnggbW9kZSBvZiB0aGUgcnVubmluZw0K
PiA+IHBvcnRzIGFmdGVyd2FyZHMgc28gdGhhdCB0aGUgcHJvbWlzY3VvdXMgc3RhdGUgaXNuJ3Qg
bG9zdC4NCj4gPiANCj4gPiBGaXhlczogZWQzNTI1ZWRhNGM0ICgibmV0OiBldGhlcm5ldDogdGk6
IGludHJvZHVjZSBjcHN3IHN3aXRjaGRldiBiYXNlZCBkcml2ZXIgcGFydCAxIC0gZHVhbC1lbWFj
IikNCj4gPiBUZXN0ZWQtYnk6IEx1a2FzIFN0b2NrbWFubiA8bHVrYXMuc3RvY2ttYW5uQHNpZW1l
bnMuY29tPg0KPiA+IFNpZ25lZC1vZmYtYnk6IEFsZXhhbmRlciBTdmVyZGxpbiA8YWxleGFuZGVy
LnN2ZXJkbGluQHNpZW1lbnMuY29tPg0KPiA+IC0tLQ0KPiA+ICAgZHJpdmVycy9uZXQvZXRoZXJu
ZXQvdGkvY3Bzd19uZXcuYyB8IDE4ICsrKysrKysrKysrKy0tLS0tLQ0KPiA+ICAgMSBmaWxlIGNo
YW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pDQo+ID4gDQo+ID4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L3RpL2Nwc3dfbmV3LmMgYi9kcml2ZXJzL25ldC9l
dGhlcm5ldC90aS9jcHN3X25ldy5jDQo+ID4gaW5kZXggOWVhN2I2ZmZjOTkyYi4uNWYwZmU5Njgx
NGYwYyAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC90aS9jcHN3X25ldy5j
DQo+ID4gKysrIGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvdGkvY3Bzd19uZXcuYw0KPiA+IEBAIC0x
MDAsMTUgKzEwMCwxMyBAQCBzdGF0aWMgdm9pZCBjcHN3X3NldF9wcm9taXNjaW91cyhzdHJ1Y3Qg
bmV0X2RldmljZSAqbmRldiwgYm9vbCBlbmFibGUpDQo+ID4gICAJfQ0KPiA+ICAgDQo+ID4gICAJ
aWYgKGVuYWJsZSkgew0KPiA+IC0JCS8qIEVuYWJsZSB1bmtub3duIHVuaWNhc3QsIHJlZy91bnJl
ZyBtY2FzdCAqLw0KPiA+IC0JCWNwc3dfYWxlX2NvbnRyb2xfc2V0KGNwc3ctPmFsZSwgSE9TVF9Q
T1JUX05VTSwNCj4gPiAtCQkJCSAgICAgQUxFX1AwX1VOSV9GTE9PRCwgMSk7DQo+ID4gKwkJLyog
QnlwYXNzIGFsc28gZGVsaXZlcnMgZnJhbWVzIG9mIFZMQU5zIHVua25vd24gdG8gdGhlIEFMRSAq
Lw0KPiA+ICsJCWNwc3dfYWxlX2NvbnRyb2xfc2V0KGNwc3ctPmFsZSwgSE9TVF9QT1JUX05VTSwg
QUxFX0JZUEFTUywgMSk7DQo+ID4gICANCj4gPiAgIAkJZGV2X2RiZyhjcHN3LT5kZXYsICJwcm9t
aXNjdWl0eSBlbmFibGVkXG4iKTsNCj4gPiAgIAl9IGVsc2Ugew0KPiA+IC0JCS8qIERpc2FibGUg
dW5rbm93biB1bmljYXN0ICovDQo+ID4gLQkJY3Bzd19hbGVfY29udHJvbF9zZXQoY3Bzdy0+YWxl
LCBIT1NUX1BPUlRfTlVNLA0KPiA+IC0JCQkJICAgICBBTEVfUDBfVU5JX0ZMT09ELCAwKTsNCj4g
PiArCQljcHN3X2FsZV9jb250cm9sX3NldChjcHN3LT5hbGUsIEhPU1RfUE9SVF9OVU0sIEFMRV9C
WVBBU1MsDQo+ID4gKwkJCQkgICAgIGNwc3ctPmFsZV9ieXBhc3MpOw0KPiA+ICAgCQlkZXZfZGJn
KGNwc3ctPmRldiwgInByb21pc2N1aXR5IGRpc2FibGVkXG4iKTsNCj4gPiAgIAl9DQo+ID4gICB9
DQo+ID4gQEAgLTE3NjksNiArMTc2NywxNCBAQCBzdGF0aWMgaW50IGNwc3dfZGxfc3dpdGNoX21v
ZGVfc2V0KHN0cnVjdCBkZXZsaW5rICpkbCwgdTMyIGlkLA0KPiA+ICAgCQljcHN3X2FsZV9jb250
cm9sX3NldChjcHN3LT5hbGUsIDAsIEFMRV9CWVBBU1MsIDApOw0KPiA+ICAgCQljcHN3LT5kYXRh
LmR1YWxfZW1hYyA9IHRydWU7DQo+ID4gICAJfQ0KPiA+ICsNCj4gPiArCS8qIEFMRV9CWVBBU1Mg
aGFzIGJlZW4gcmVzZXQgYWJvdmUsIHJlLWFwcGx5IHByb21pc2N1aXR5ICovDQo+ID4gKwlmb3Ig
KGkgPSAwOyBpIDwgY3Bzdy0+ZGF0YS5zbGF2ZXM7IGkrKykgew0KPiA+ICsJCXN0cnVjdCBuZXRf
ZGV2aWNlICpzbF9uZGV2ID0gY3Bzdy0+c2xhdmVzW2ldLm5kZXY7DQo+ID4gKw0KPiA+ICsJCWlm
IChzbF9uZGV2ICYmIG5ldGlmX3J1bm5pbmcoc2xfbmRldikpDQo+ID4gKwkJCWNwc3dfbmRvX3Nl
dF9yeF9tb2RlKHNsX25kZXYpOw0KPiA+ICsJfQ0KPiA+ICAgZXhpdDoNCj4gPiAgIAlydG5sX3Vu
bG9jaygpOw0KPiA+ICAgDQoNCi0tIA0KQWxleGFuZGVyIFN2ZXJkbGluDQpTaWVtZW5zIEFHDQp3
d3cuc2llbWVucy5jb20NCg==
