Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796929822;
	b=Ra7xKlyXHo1GKe9t3KpeGAsoo/Oh5+jXLFYUUIeIDgL4P6qr5yXC5FCZoFLTh3DuiC/U
	 78St2NBkqI3sIZ0aBlEJ0/s2s99xgKCzUrN7g00sLiWxd64to8KFwWEZiRfFPzgmoQM/x
	 miy1jT8hvR/pFEXHstvQRjQ7VSPWqfNGf1/11pu2W8rzkKcJ6skWes5feB5uVAKj7r/9a
	 NUpSPz35PX/HinvvHhgxRg326l3f5QvSF8qjv3owasIgTHNCYFIg/MMSm28nnsUshGq92
	 daBq/ZGcoLQKqYW/rlH2PNHX2EaqQtxRdUeZYIkzqVUBDm1KJ61Pnt0I1rccHRDfQdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929822;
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
	bh=NRo4wWG/NbP6RZuXmVN0tInoH5isduB9HzDxZldHR5E=;
	b=mgAYrpFcuEJ2e34ux1w9bJOtVWhqS2SPEY0DY8pR/t8YiNf7H+nRd1Jq74C9CYAt7cpB
	 f+UdZNWR85x7kiHsWmWUyp0INBulTMx8HdkirQo27VtD6n6PF+ZG40DCooqDl8fy3Dt9H
	 OkNd9zVG3I3Y6PVBV0505QA0MrnWdpgFLtpgO+4ibY41UkJvRw7aXDCGVC3Sd+WS5Ptie
	 jKFWt3aXmqQJEQYrmtXOIFDkb5qlYfaHwBy+koUWcU9FYDlz6T2inDd1sfN1hZhQO85Kd
	 8crGv/1Ktc774nInOBJv5ZJMHvdoi3kK3Gu/9kk/VKOt3+OKEn+A6n0YBGCi5vgFLrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Kigk1Mt4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.28
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010028.outbound.protection.outlook.com [52.101.69.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88138606A31A;
	Thu, 10 Dec 2026 19:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88138606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Kigk1Mt4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oD8zOieyVDdT41yvi91Q5MvwiD2HWZGduAYJeqkKdLe48LXVp+xeTFgyBXqYk4Nam1TRyqf6xIOv/k2ecwn3mshpmbwR96068O5H5PctTzxW67kvPDczOsUQ1L+tmYnRkEzUpN+jNbupfaRyzKD8oy8XQivUkZqxVMU2J6k3eHuA4teopcGBdoVpSBEqQqcfRiqzUR4mDKmhFbGINtHmgBad6ExLqReyAOz6R40ZBVXMI8b1bwCyGR2NU3FaGkSpXylPCr0enBz8ShKx5U97skPe3V0SoCszFM+jmP+U/hfsslxph6wtBXIR61E2DYa4LZ5GbjHTpL2zsTkglA5olw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NRo4wWG/NbP6RZuXmVN0tInoH5isduB9HzDxZldHR5E=;
 b=iyV+OFXEXK2i0Iev/BZrWh+b/WNiUkba3BWk1RjLDndxkKs64tdT4nZwBbJGkN2sZPl9jcZ//ZlNzqQdsqDcS6vsfP6tRgDRgAT3s7T4w9FUAc/tFgdW7IzKNheA2WNu7dbmpN/Pkuc7/guEZKtr5yX3KE1HwN0L4NMTWhJPPpp4I1GdCWxz8aPvLP3m3IiWB9tUarA6axjA/Syw+J2jt/qeuQbsL8ZSDsg9sp/sM6zW/ifIpt0rcAgMs+SJ5XPnKVJCdVrBbAdKFtgpjyc15puB7EPIMrE1TCSJHvX36Dtr9SGIu0mke/Cyw8i28ABNy8YHu8pvGMRzDSdq3wTvNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NRo4wWG/NbP6RZuXmVN0tInoH5isduB9HzDxZldHR5E=;
 b=Kigk1Mt4YkTgbzqZa0Eq/c+6ESwDmGlS/EDu6pne6DzoykZtO2x2DXdkF52nIpaOGMCiwJcnThO4arBfN5o/TcivkE5/QixgOqjrHgCAb3TPznhHT3ojOTuLpil6rlP8vHhDgwtiL4l5z47GuFHHbiAx7Gf8gnJ6qSjWKr3MWz0Hu0eenk+NPi7+oGK8C2audt4FAeIn3lzfqmFwmV3j2L7ox2mNqD1lPIHznkN3WSNBxgxTBZ2nqCh8QyIzfaTd/Nl1VzlEYTkIwO5T8zcXoLYe834ghdnOIHxVD0dBx+sAZ16pxWr+TlKC+L+I0SvbBjU4FgiECN4GoBM4WQ4VXA==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by GVXPR10MB8614.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 19:10:18 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 19:10:18 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "andreas@kemnade.info" <andreas@kemnade.info>
CC: "linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
	"andi.shyti@kernel.org" <andi.shyti@kernel.org>, "linux-omap@vger.kernel.org"
	<linux-omap@vger.kernel.org>
Subject: Re: [PATCH 0/4] i2c: omap: Fix interrupt storms and overruns after
 bus disturbances
Thread-Topic: [PATCH 0/4] i2c: omap: Fix interrupt storms and overruns after
 bus disturbances
Thread-Index: AQHdgvy2cjPogkebhkW4oLr4t5yI4rdVJnyAgAAD1ICAAM9RAIAAHAgAgACYjIA=
Date: Thu, 10 Dec 2026 19:10:18 +0000
Message-ID: <53f7c94c40088eb2c1dff9fc8d83aa9bf72a407a.camel@siemens.com>
References: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
		<axmwFl7xqDSX1x76@zenone.zhora.eu>	<20261209210157.5a830e99@kemnade.info>
		<012bdfe979d7f120ade8894259b25cc6eb49baa2.camel@siemens.com>
	 <20261210110418.0c55f5cf@kemnade.info>
In-Reply-To: <20261210110418.0c55f5cf@kemnade.info>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|GVXPR10MB8614:EE_
x-ms-publictraffictype: Email
client-request-id: cf36fe30-b699-4518-a720-4a2f54da743c
request-id: b4443203-8883-447a-3e7d-08df56f13ae1
x-ms-office365-filtering-correlation-id: b4443203-8883-447a-3e7d-08df56f13ae1
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|56012099006|4143699003|261009223027099003|55112099003|22082099003|18002099003|10067099003|261026121527099003|261022105027099003|261028144727099003|261021135927099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 yxDh6/VSTnG/a2YEHx8Apxndxk/+nwZ4TGrVjZnvRsogLLITAd36/zPiuRkNcivnXwNDh0rkIp8X5GQQ9DpMLt0OliNTtl5qd/1cbp6AnW+usOCn5lxJOnBmsajD0x54p3DRguquX5PwAQmHiP7W9p2N0cbHEAU0ewyBw7n8iyrtIEglamOT82+K0Ljpmb28zVdwDj01CNFyP3gg6Pu2zTwHtBDFBo9FjWQkFWIvMSLvsxrWEhda2KnOwRPwMLbeMd7pTJCpnlLV+2lvUes1AmG26HZOdW7Zk1UcWmcHfOu6qp0n0X30xedD6GWa/QRxZy0PoFhLkD5edkMJz7LdcSsK9ttIMJ7bJOZkKs4J5oQ94xPQ3QuqGsjN14Re+WSlPJDfqecJAYg8F28dT7fdBmDKPjpRocsALfbLR2DuKUiNSlNKUNdfxr4+j2so1sScY86SMc2qaffbXu/Zk2yTP+kY+tg3IHmifVGPvXGCnmMaCD0xYe3C80WzaFyJISpgzuc+h5RVja6yjChk3AmvRXaWK0eEL/KTrnlJNGDmPyIBb7+bIWu8yOKQlmlyjUM4AhlYMXlwXw0JUH0mmNZiLk7gKu/AOHxKR72RNjJy/mjQvHLktFY10CTNE6295ZuO32WGVnqL6lDoRxkbT+t5oIohUa0f0XlQuN+OuwYyYY0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(56012099006)(4143699003)(261009223027099003)(55112099003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021135927099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?azJUdkhERUNpbnF0WEVwM3JQRTRkU1VCbWozLzRDb2hJSlR2dGRSNWMzdld1?=
 =?utf-8?B?bGkvaERuWmZVd1lEaXFMdmliOXNSZ3Fhay9Xam84dDg1MjQ3VTFncmY0L2J5?=
 =?utf-8?B?d1ZERWJTRzRKbGozdU54djltZ092NE5EL0x0YVlqTmNOamxsRjJWZFloM0pt?=
 =?utf-8?B?M3pNTjkzNFNRUmJJSExwRlBLZkVIVzUwR21CTFdRRndRQ0RUTlNoUFE5d2RY?=
 =?utf-8?B?S2RPWGpZMkh1dzJEMHN2WjJCNzZmL0VGYndzS25uR0taK2xJa1JMRHdGR1ln?=
 =?utf-8?B?T0QvMlVvZHZ2VkNwL2Q2emlTZkZ5VHlrMWxZMHV3WVF0OHNvVzFwSWsya0dQ?=
 =?utf-8?B?b0RaT21vdGlFajBUOHpPME91dnZQTTFJSG8wdFMzWkZVNUpZZHloYkh2MThG?=
 =?utf-8?B?aHYyajViTkpNeDM4djJyZW9GNC9FSk9VRG8vZkYyMnJLcXVkcGxDa0FPNS9m?=
 =?utf-8?B?VmZ2eEM5YTF3MCtWdFJTK2RhSUpDb2MxK1dnTEJIZHMxVFBqcThxcmhIdWxz?=
 =?utf-8?B?V2lUQ2kxY1M1Wk00eHJUNUdpcHFRUklFS1Jvc29SSEhyVmFhSHdiRE1mWkVF?=
 =?utf-8?B?R0p5cXBiUVRnVnJFMjlHU1pNZGJCakFjbDdIcXBXaWpJUlpqaFVTWmEzeDBt?=
 =?utf-8?B?RmkvRWdNOW9aMXRIbVhGVVJ1NFdrLzVOeHlueEN1SkdYZE9DZTNNQUZSeDBQ?=
 =?utf-8?B?dVpUYnVUOENmd0NOUlU5YkpTL0lLazRUeW9jOFk3UTBkL0cvR0hnNm1HWmV6?=
 =?utf-8?B?K0pMU253S1lNVjFyZ1Q4ek9zblUrYjhIUnFEOG41ZUZKblVNNUQ3Qi9rQ2pI?=
 =?utf-8?B?dG5mdTVKWmlJYUlMZFFzY2RvUzVUYXlzQnNEb2xtcElKTVl5dlJaSFVxZmRR?=
 =?utf-8?B?bW53ZHl2VnE1dCs1anhRcjd0N1lsN1ZqZStKMHlxZmtidy9naGtrSllSWnE1?=
 =?utf-8?B?Qll3V2tlQnp3c1ZTNFJVR2ZFcFFOa2hCY041OFdqUmhvaXNPd3JHb3AvWGZi?=
 =?utf-8?B?S1drTFdPUDBqdDZSQ2RDN05oS2QyalFNM0l0eGloVkdYUjM1ZXRZNHUxMGFp?=
 =?utf-8?B?bWxGWk1pd21admI2QmpQcWI4N2psQlgvdGh0SGs1NW9sM0pCRzBqYUxvOUlR?=
 =?utf-8?B?aXJzTGNOZjVCYU9FWlZ0eS8zTGV5MlhlUG1DbHZOb3BWZ0dZWXY3MFNVOG1v?=
 =?utf-8?B?RmQvUm1VMVR0K2lsUEp0M1hQSExodW5JVE5vKzFadW9nSkl5SCtKaGQ1Y2tZ?=
 =?utf-8?B?djBDNGhWd0E0dlJKUTN5Z0ZPMmdPak1GdkhaVGMzRHNEbGFyd3JDT291T2t6?=
 =?utf-8?B?TkhoWnppZStZZ3RNTGM4Nm1qVzFMU1VZUWhFSmJQVURhYW1DOTJwdWgyZmJt?=
 =?utf-8?B?d0puSVFQL3pBZFpiNVJaV25IRTZtQ2M2YWlqajRNQ1pTVm5Od1dhYWlOdEJy?=
 =?utf-8?B?M3R0RjNBZWxqN0NuRnBRVTZwdmhiQjUralB0ZnpLTGprSlQyaGtjTmJMS0lw?=
 =?utf-8?B?WGw3Nm5SQ3dQTzJxdll3U2czSnQyNkEzekV2eVdPTmVIU3c4anFWZkE5M0hD?=
 =?utf-8?B?MW50N254ekpTVkJSMGwwaVdobHpreTZiUGRvam5LVE5HYU1sNUd5SzRVeHNr?=
 =?utf-8?B?L3hwV0lzRURkU2Y3WGVPRjdwUjdHREJwRk40MEVLeDA5RnVjMndWazQwYmlr?=
 =?utf-8?B?eDh6RnBrMTdicjlJY1ZHWHJ2WFpkeW5VVDRKTmt3UDFXRENGWWZlTHN5NzVv?=
 =?utf-8?B?ejExZFM0TmtpcklCa0NDR0QvQVhrUm55MURyd1YzQzJpakQ1UGFoN1NvVC84?=
 =?utf-8?B?VkJBWWJtTXgxTzluRXg3TXhFTFVrNzh4Sld4bmZBSWR4bklCNlhwWGpYTERr?=
 =?utf-8?B?cmlMRTNLV2tqT3N3WFZ0Ukh6eFNtaVpPT3hEYm9VWjJNc3hKaFppS21OOE5w?=
 =?utf-8?B?OUc5eFpRUU9sdWJNRjVwUHhyNU5RdUxhSDhHWXR0NWxqazhwZGl1ZmlwS2JF?=
 =?utf-8?B?WEtMWUQ4ZXNPOWtObjBmSW9HcnJJNWZPNE9zb0xBVTF6bXVyTzhVekRUU3Zp?=
 =?utf-8?B?TWpyWkVWZnJsTHUzRW42SlBiZEZLZm1odFlheW1QMTdjdVhpblE4b2VVMW1s?=
 =?utf-8?B?SUl1TDZVdnBQWVZNSWthQXgvU21KeGt3WnA5d0wwYURYVDRTbWxCYUFmTWhV?=
 =?utf-8?B?d3prcmNzdU4zeHdpaUNhK1dCZDV5YzY5L09LUmd1bHFVVHVsZ2pmbWpnSnBi?=
 =?utf-8?B?NW9Qd095VXRsT0p5dncrRU1xajNseWxhVUN0QTNwU1lqc0JBa2ZSUDJjMnFV?=
 =?utf-8?B?K1RiK21yanl2M1NJa2RpSWdFcnY1aTB4OVB1eERqbUhnTVpleGdkOXFxNC9W?=
 =?utf-8?Q?3qcl/bQBnqzqd1gA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <FB651244F27CF440AD26F33517D2FE65@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b4443203-8883-447a-3e7d-08df56f13ae1
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 19:10:18.4289
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3SgSuU8GCeggV58ULxqLkMoOUjDWRuEd/kaL5XTiLoZAnFSHV3w9dXgLENXtYr7WFVU3PARhYtNrfG8liTdnixVRNzByAKSvQ88KBA+d7jo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB8614

SGkgQW5kcmVhcyENCg0KT24gVGh1LCAyMDI2LTEyLTEwIGF0IDExOjA0ICswMTAwLCBBbmRyZWFz
IEtlbW5hZGUgd3JvdGU6DQo+ID4gPiA+ID4gwqDCoCBpMmM6IG9tYXA6IEFib3J0IHRoZSB0cmFu
c2ZlciBvbiBwZXJzaXN0ZW50IHdyb25nLWRpcmVjdGlvbiBzdGF0dXMNCj4gPiA+ID4gPiDCoMKg
IGkyYzogb21hcDogTmV2ZXIgbW92ZSBtb3JlIGJ5dGVzIHRoYW4gdGhlIG1lc3NhZ2UgaGFzDQo+
ID4gPiA+ID4gwqDCoCBpMmM6IG9tYXA6IEZhaWwgdGhlIG1lc3NhZ2Ugb24gdG9vIG11Y2ggd29y
ayBpbiBvbmUgSVJRDQo+ID4gPiA+ID4gwqDCoCBpMmM6IG9tYXA6IFJlc2V0IHRoZSBjb250cm9s
bGVyIGFmdGVyIGFyYml0cmF0aW9uIGxvc3PCoMKgwqAgDQo+ID4gPiA+IA0KPiA+ID4gPiB3b3Vs
ZCBiZSBuaWNlIHRvIGhhdmUgc29tZW9uZSBmcm9tIFRJL09NQVAgcmV2aWV3aW5nIHRoZXNlDQo+
ID4gPiA+IHBhdGNoZXMsIGJ1dCB0aGUgaTJjLW9tYXAgZHJpdmVyIGxvb2tzIGFsbW9zdCBhYmFu
ZG9uZWQuDQo+ID4gPiA+IA0KPiA+ID4gPiBJJ2xsIGhvbGQgYSBsaXR0bGUgbW9yZSB0byBzZWUg
aWYgd2UgZmluZCBzb21lIHJldmlld2Vycy4NCj4gPiA+ID4gwqDCoCANCj4gPiA+IA0KPiA+ID4g
d2VsbCwgU2FzaGlrbyBmb3VuZCBpc3N1ZXMsIEkgd2FzIGp1c3QgYWJvdXQgdG8gYWRkIG1lIFIt
QnksIGJ1dCB0aGVuIEkNCj4gPiA+IGZvdW5kIHRoZSBTYXNoaWtvIGVtYWlsLsKgIA0KPiA+IA0K
PiA+IGRpZCBpdD8gVGhlbiBJIG11c3QgYmUgZW1iYXJnb2VkIGJ5IFNhc2hpa28gOy0pDQo+ID4g
RGlkbid0IHJlY2VpdmUgYW55dGhpbmcgb24gdGhpcyBzZXJpZXMgZnJvbSBTYXNoaWtvIHVwIHRv
IG5vdywNCj4gPiBvdGhlcndpc2UgSSdkIGFkZHJlc3MgdGhlIGlzc3Vlcy4NCj4gPiANCj4gVGhh
dCBpcyBhbGwgc3RyYW5nZS4gSSBmb3VuZCBpdCBpbiB0aGUgd2ViIGludGVyZmFjZS4gSSBkbyBu
b3QgdW50ZXJzdGFuZA0KPiB0aGUgcnVsZXMgd2hvIGdldHMgd2hpY2ggcmVwb3J0IHlldC4gQXQg
bGVhc3QgSSBhbSBsaXN0ZWQgYXMgTWFpbnRhaW5lcg0KPiBmb3IgdGhhdCBmaWxlLg0KPiANCj4g
aHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAzMDgwMjQ1LjU3Mjk5Mi0xLWFs
ZXhhbmRlci5zdmVyZGxpbiU0MHNpZW1lbnMuY29tDQoNClRoYW5rcyBmb3IgdGhlIGxpbmshDQpJ
J2xsIGJlIGFkZHJlc3NpbmcgYWxsIDExIGZpbmRpbmdzOg0KDQpwdy1ib3Q6IGNyDQoNCi0tIA0K
QWxleGFuZGVyIFN2ZXJkbGluDQpTaWVtZW5zIEFHDQp3d3cuc2llbWVucy5jb20NCg==
