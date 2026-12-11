Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002739;
	b=Pbw+fsmy5dvnlo0J8xHMKSFvuITFZbwIh6ltE83jwz4d7FG2S+FosHG1523cCOKkzwrU
	 tc/pFdl7UVx5aJd3+lM3ZuHHOs0ZDvh7opLC0UrG/qUZMrp1Vjk0GT0K2kDDJNi9tOjM2
	 3W8jpRBeV7mYEIQPFgOAbYxsOxNWtsGAwfcqFe4tqCsiX5mReacz65pCoYQDeOaDR/fSU
	 mr3feyGxmxP3GxdODX4eWNwYpsoI1yJbZBxt6Ne9Y6BpdrExF44JRufqnvaMdb7JmredV
	 y6GUjt3NAK9bqujIgiSTGrHN5TadBW/LTsBRb7lV/gIOGQ7O4ied3mB74e2CeBVwjvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002739;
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
	bh=RV800eA9b9EKaANasKEdHo6vSElzul8kTHCNDqnlT4Q=;
	b=MfX/YpKBE5xfzq3Mq0dUsRr7uZjyFfcpXluaLneH9iEQ/KlYWehErSTb/q+v21MCkJez
	 +t2y61wSMNn71d0Y+IvSKi8+6PV42fTK1zDY1+LXRX8VNPKBo+aLDXel6B1R9pfriXStn
	 ttOajTVDnjZvHIFL3ODjjijp4IbMFPZqsxtWovll8z2jILiztp6hagCwTfXASVTsOsLkA
	 0OR1eB16+iPF+4uiyYCAUmTeqiKsY9pfzwUrQnT9gb5z9Mxhr0PAogq6p1BR6VtBHbiiD
	 gPKCcg+qiRYPLo2odWb4vVYLxzSw7sXMTiiIGUU9yIk/NITzmlTxc4ZUwYK7Ijk5H4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=as3B1SN3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.10
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010010.outbound.protection.outlook.com [52.101.84.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0286A606A31A;
	Fri, 11 Dec 2026 15:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0286A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=as3B1SN3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GWwZbbszEQSVtsDHuV8T1/q9uITGZvnVv6IMw5uGIWmD2mCB90m3ObMoeAGai1uIfKAHtmTrTa+lY01FUCpsOCTAX7I6TYVOBbNnmkeKEkbptDg+rl3WIrKpIRo+VN/rjnJyo+gqL2bDQ7jFivXLjoUInUxO4GovpsyWK0HNsvr8bNJPBksM3C4VyTenxAAOLm8YrFMBJTKJcYqQvyXTFF3jBBY/wN1D5BW0wjWmkQ3auQcXXPmlKFR/5CANwnEBiPtlhx/WrkYfj1n++tk3Et0iaXy7jtb4atVOFbJiJW+TYkwjvIRKjbVIt5E1aVjtky8B3vdODv1mP1bYvb7kSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RV800eA9b9EKaANasKEdHo6vSElzul8kTHCNDqnlT4Q=;
 b=YWzZJbpAupHgDJvzwX9hrJaf8SOyMMMyYOeoGKHDeMJoJwHoO6wVqbNtxJET+PaLHy79uzDKIZp2rUPNv0QXcFQ+EgBW5vSU75y6wQg9aHP+qUiQVJz/QoHcvNWpISyOREyHCp1DMPjsM8nhrEkiYoxdZKtRN/sjb/wOugya7kbIl9l/VcEhAYsZMdnMzeHOcchaXL5ROXLeRw0doaD6dlDxq+v7RF6BIvZgOU5c9EFGxW/+jWKF5713PSYw9PNzWLkrZEWuD57w5lneqTu1WmUq7e4fwJ85uqkE0MuaE1iFiBz57hcOmFRXak5eyZR73ptVxliQ6xHze9kvvdEFdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RV800eA9b9EKaANasKEdHo6vSElzul8kTHCNDqnlT4Q=;
 b=as3B1SN3y+kic8ZegWozjWL7c8eMSdEyRsw4BdYiKrEcw1/dSkaUTs//27b5vamNXecDO95YYODwX2/ThwWpkdlwFVLestWDnNWdAQuCFYyWczcA/FPYPrfMYD/u1pkjhV8XR0czsQYyFIWaXeGf8WOtGIgVvR+FHcWAq02NWTYscVgA1Lnkail36a/mFRaFQP4/G1t1EaDzSpAkAHip56t70ZG5hpWSC6NCyS+r0JtfOq+wTJ//spcEk9jrfr66jqMk1nwOPYzGZEcRKE99rJy7N9/N+ERvmn/1bv9j8VtMKY9FrviZuuK8qJRXzNwuJU0uKbcnNcyhD3pFeKwlVA==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by VI0PR10MB8955.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec
 2026 15:25:35 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.000; Fri, 11 Dec 2026
 15:25:35 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "rogerq@kernel.org" <rogerq@kernel.org>, "s-vadapalli@ti.com"
	<s-vadapalli@ti.com>, "Manuel.Janocha@amperfied.com"
	<Manuel.Janocha@amperfied.com>, "vigneshr@ti.com" <vigneshr@ti.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>
Subject: Re: [PATCH net v4 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Topic: [PATCH net v4 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Index: AQHdh7GJS4wZUaw6ok+qAzcmwjs2LbdWKmUAgAFaeQCAAHN5AA==
Date: Fri, 11 Dec 2026 15:25:35 +0000
Message-ID: <f8f5e30992af6fca9b6e9cab30b6b1385ab461dc.camel@siemens.com>
References: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
		 <20261203-cpsw-ale-lock-v4-4-4ecfbc4bb042@amperfied.com>
	 <7f95f110c49b876d8cabf94e663b096ae03a5615.camel@siemens.com>
	 <AMZPR05MB2265135919FBF970E3EE20C1DA80532@AMZPR05MB226513.eurprd05.prod.outlook.com>
In-Reply-To:
 <AMZPR05MB2265135919FBF970E3EE20C1DA80532@AMZPR05MB226513.eurprd05.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|VI0PR10MB8955:EE_
x-ms-publictraffictype: Email
client-request-id: b12f9656-e78e-44e3-9d94-fa33fd31a130
request-id: 08ff94ee-1599-42db-9ada-08df579b00aa
x-ms-office365-filtering-correlation-id: 08ff94ee-1599-42db-9ada-08df579b00aa
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|55112099003|38070700021|10067099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261102123227099003|261022075727099003|261028144727099003|56012099006|6133799003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 fImRQUr9HStsGcJxOxgNSlW8NE+dLOCgvNO8aO7htn0eZQHqsY4XmXbhVKwZz7lL+dlQSHXvLlPNeNjo0LNx7UAwjAJmZdHgY73gRKQP5h2FwZX9QUM7pwrGohlZ/ssFl/fNxU/J5wW6GgFeXofJZjFDvhodhZgkEYbxSxYztk2zdDXQpRCvxyfjnSp0cKtdZND3aa7qwxHq52HNH3DYSRFudVovCI0B4/k0WphXId1KcoDDOdGKFFW1qBMFJ0RVVLN+4Hq/39gI+5wIX3Ar7dKnVEp9oRP+M+zsYUHGCoocQpVG/2jyIw29rxKP+8A8HE3iAw3J6xfPCLCGLazUAjGXUok4Sv+sYTvV+ClF8VOE02u1niXqYVR9IFLiKK2lfrkmVIzscjLeIaS6nFihfeZETN2jPhDZs7sG0aHAVkIUXgds0SBNOhofViY/bbuVLy0K+hET4YdnxBVFLpbP6+p9GRqvEHW7ztq+UX6IbRLv9GsJpJARhkZnM8VTd3m2NBPiYpBkGlZDhvMQ0/nTBSlEXQtOrCSPwvO0KhZs3phTZnOUHUtQrbZgRsPkd0IKHvHZyFAY1wa78jzGuF9+uxAWeY9tZFJFbJom5EtZuayUmLTdx8L5sBh8JYXvo7mQj0dJBT3+eAH5LJCLzCVwvv2VdBah7m7LixRUu/bk1PA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(55112099003)(38070700021)(10067099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022075727099003)(261028144727099003)(56012099006)(6133799003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?b09hQVk2cGZlMmg1Q2MvNnBlaFk3amNwNGNqdjhNTlZYTERtd1RpQThJV3l5?=
 =?utf-8?B?dlR3NXZXS0o0RFJhZUI0TExCZnUyRXBNdEJ0d2l5MkExQml4bWNaWmFXMU10?=
 =?utf-8?B?VENXZ283YmN2eVdCaDJ2OFA2TWRFRmF4L0tidTgwejlySUpONzB2UUxLQkFn?=
 =?utf-8?B?TTFRd1FGcWk2N0tKemw1WG4rR2g1RllVdUxWNFRYSk1xais4WFFkcStOY1Jt?=
 =?utf-8?B?WmxYSjIxREVnM2FGNGV6T3YxKzBnc3pGY29NSWpPSk9UWFBQTmNDYy9LZHg1?=
 =?utf-8?B?S0V2enhMK21IN1ZaZTV0WWFMS0VBUWUyaHhRR3hiYWZDTy9Wb3c2Q2JVdDRP?=
 =?utf-8?B?SThacjl6eVFjdGxCWDIzVjUvN3lmRWQwNEJWZzl5VU1JM0tjVG5nWk1wR3NQ?=
 =?utf-8?B?UHU5bXhEY1F3d2FkRlhEYm1qV2Zpem96SUZYSVVNWHRPK0ZJdnRYODJzMUZU?=
 =?utf-8?B?V3RSaENFeFc3THpIcDljMEk0T1d1WnQ1eVVRYnFkVEE4OGNXWlhQOExsbmdN?=
 =?utf-8?B?UjRDeFNybXlBZU11b2pBYkZtYml3WUxvQnplQ1FiQ2x2M09xMWJQQkszYlgv?=
 =?utf-8?B?NTMvSmZ6N0RQUUJqUXoyYmx0cWIrRHRZVCszYlRuRlFPMTUyS3g4dFJUNjQw?=
 =?utf-8?B?ZEJJYmd4K0hIM3M4aDNtNEoxdmlFaWY4OUM2MXRMYzZ6TGJqODVBamxiRlJN?=
 =?utf-8?B?aHJyZnh1am9jS3ltdVhtZFVpZjFzQjlDMHI3YWZpNzlZMlBENGcvZk9qYUpZ?=
 =?utf-8?B?U1c0ZDlnaDUxNlNzTHRKOHM2V2xiZFVpb3hhaEVwSVdCZUhrbzVrU3cvN1M5?=
 =?utf-8?B?RzFkbzcrekcxOVMvbTRQUVZYQ1JpeU9TRnE2ekFrcEkxSVVFTTZxbmdLT1pk?=
 =?utf-8?B?TVRiVnhobWUweUNwaDhBUHA5eXBhOWZDMXdBUUk0d0d4aVRWck9ZMW4rNGNo?=
 =?utf-8?B?YjlxRFppZEJTRU9IZ09HOHR1QjhiNUZTcGU0aTYwK0I3NHNiZ0VLNUEvSHp0?=
 =?utf-8?B?TlBCakFWZ2dIZUFwUnNNeVlpQXlMS2NKNmF3VmxZd0Q2cmowNTNPL2xIelE1?=
 =?utf-8?B?UEt2d0w5TGVhSmdFZElBajRhNkpvKzA4N29aZElSOGxjeWlVK2pwYnp2eVV5?=
 =?utf-8?B?cEJaT0JmRFl3N3FqaXZlVm1XS2VVVG9iMHhreEFUVW5iV0JMZXpEa1VqSmVN?=
 =?utf-8?B?Y0w3Nm9uaDNWekhsSGdkK1M3a3d6K2dGY1F2N2tMQjhING5KNDcwNnRSbkdh?=
 =?utf-8?B?eFlRYnZJWlVmOEJaTHdYd2hzM2VvSFBPWXJ6K041a2tGZ1hpUDZBemVsRS9n?=
 =?utf-8?B?M25PNGhvekRMb3ZoaEZLS2tJNHFLdjd1b2ZzRjRuS0E0M083aVlzOFdMTVVs?=
 =?utf-8?B?eU5IRXd4MjFxMDRQWk1KY2htSnBIRFZnZml2akx4cldzME1KL0lQbDRaSWhX?=
 =?utf-8?B?OU9ZU1FrTzhzVXA5TWhEUEhTVldsaHp6VkxydHpneXYzVUJ6SWp3bVlxQmF4?=
 =?utf-8?B?MitYVXl3ZzUvQzE0Kzgxelk4eDdlaS9NNVQzd3dPMEluOTJIUkVTS29MM2ZG?=
 =?utf-8?B?Mm9xd2o3WjJPR0VlRXVYUFp5TWZSSG9mL0pSZUxZc20vYklMaGFFM1RkZWR3?=
 =?utf-8?B?Sis0Zk9UOEo2cUJQeDkzeHZxZ00wdTZ0eE0wVUZjenNhcFdrSStHYlByT0lO?=
 =?utf-8?B?ZzRjbmRBeFhpK2ZJMTlyQ1pqMXQ4c1ZtdmFwOTZQcXdwaWRZUi9YbytOcCt3?=
 =?utf-8?B?SytEZ0d0MDVnZFNvaWU0NDVjaWFESkdlbFJFWm9WaFNCaTE5RHFFNzNRRjBS?=
 =?utf-8?B?SzUrM3FTZW9kUGN0MUluSVBMMmhVMS9CQ0krT2wzZnhzbG15MDBjZlpudHl6?=
 =?utf-8?B?THVFQ08xcFY0c1k4Mnh1REszcEg4ay9CbWNyUTRIdE1xUFlpN0NOL0N3RDVO?=
 =?utf-8?B?czgydWVvUENKNUQ0UkRndnJ2VFo4OTJzRmF1bW9VOWlvTHBoaTRFZ1g2ZUhX?=
 =?utf-8?B?a3pIOVZYVWlOS0NISzNzNkMrSkh5a1IzZ1ZYVGxxTXZJaTJwNGhRLzE1NmZh?=
 =?utf-8?B?aUlDWkVSL0VKUUMyYjlpUFA0RFN0N0pVcUNBQXlqNTlrcVhTcnNNbWo4ODVO?=
 =?utf-8?B?eUVIZEtFS2tYV251QUZWbFZEY3JGM09CczNoNXlWRzRyTk8yRkdod3NMNWtH?=
 =?utf-8?B?RVFKUTRkQlovNmI3Z0l1b0J2eUNQNXI2aE9PTUZkSDRYSm4wUE9PWDdMVUFM?=
 =?utf-8?B?OG1lNi93akUrb3ZvU0p0bllndjJpZ0M1UUVTckhxTTBWU1dMNU5GUVN1YTlr?=
 =?utf-8?B?S1NrTm5zOE04RGsrVVp2d3JDMDRzdTlYNlU0WlRtNUxjZ2pkNDUwcm9Kc21h?=
 =?utf-8?Q?G6MxdzYg8cvbI83c=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <640B3A6E5AC1034C99F411D147826704@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 08ff94ee-1599-42db-9ada-08df579b00aa
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 15:25:35.2265
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4NuTuS8KjVrzBp9C2WkPLlktfuRAM2ne/KGY0S5o+OwDQe1hT5odmIsFcNjaKa5MQPOYIEzCxBiW5CSNxqj9q9d8AldQoFJuZ7JZY+PdrzA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB8955

SGkgTWFudWVsLA0KDQpPbiBGcmksIDIwMjYtMTItMTEgYXQgMDg6MzIgKzAwMDAsIEphbm9jaGEs
IE1hbnVlbCB3cm90ZToNCj4gPiBJIHN1cHBvc2UgYSByZWFkbCgpIHJlYWRiYWNrIG9mIHRoZSB0
YWJsZSBpbmRleCBBTEVfVEJMQ1RMIGhhcyBiZWVuDQo+ID4gdHJpZWQgKHRvIHJ1bGUgb3V0IHBv
c3NpYmxlIHBvc3RlZC13cml0ZSBpc3N1ZXMpIGFuZCBkaWRuJ3QgaGVscD8NCj4gPiAoYmVjYXVz
ZSBpdCB3b3VsZCBjb3N0IHNpZ25pZmljYW50bHkgbGVzcyB0aGFuIGZ1bGwgZHVwbGljYXRlZCBy
ZWFkKQ0KPiANCj4gSSBoYWQgbm90LCBzbyBJIHRlc3RlZCBpdCBub3cgb24gdGhlIEFNNjI1IGJv
YXJkLCB3aXRoIHRoZSBkb3VibGUgcmVhZA0KPiBzdGlsbCBpbiBwbGFjZSB0byBkZXRlY3Qgd3Jv
bmcgcmVhZHM6DQo+IA0KPiAtIGRvdWJsZSByZWFkIG9ubHk6IDQgZGlmZmVyaW5nIHBhaXJzIGlu
IGFib3V0IDEuMmU5IHBhaXJzLCBlYWNoIG9uZQ0KPiDCoCBmaXhlZCBieSB0aGUgZmlyc3QgcmV0
cnkgKHRocmVlIHRpbWVzIHRoZSBzZWNvbmQgcmVhZCByZXR1cm5lZCBhbGwNCj4gwqAgemVyb3Ms
IG9uY2UgYm90aCByZWFkcyB3ZXJlIG5vbi16ZXJvIGJ1dCBkaWZmZXJlbnQpDQo+IC0gcmVhZGwo
KSBvZiBBTEVfVEJMQ1RMIGFmdGVyIHRoZSBpbmRleCB3cml0ZSBwbHVzIGRvdWJsZSByZWFkOg0K
PiDCoCAwIGRpZmZlcmluZyBwYWlycyBpbiBhYm91dCAxLjBlOSBwYWlycw0KPiANCj4gVGhhdCBw
b2ludHMgaW4gdGhlIGRpcmVjdGlvbiBvZiBhIHBvc3RlZCBpbmRleCB3cml0ZSwgYnV0IHdpdGgg
YSByYXRlDQo+IG9mIGFib3V0IDMgcGVyIDFlOSByZWFkcywgemVybyBpbiAxZTkgaXMgbm90IHBy
b29mIChpdCBoYXBwZW5zIGJ5DQo+IGNoYW5jZSBpbiBhYm91dCA0ICUgb2Ygc3VjaCBydW5zKS4g
VGhlIHJlYWRiYWNrIGFsb25lIGlzIGNoZWFwZXIsIGJ1dA0KPiBJIHdvdWxkIHJhdGhlciBub3Qg
cmVseSBvbiBpdCB3aXRob3V0IGEgbXVjaCBsb25nZXIgcnVuIG9yIGEgc3RhdGVtZW50DQo+IGZy
b20gVEkuIFNvIHY1IGtlZXBzIHRoZSBkb3VibGUgcmVhZDsgaWYgeW91IG9yIHRoZSBtYWludGFp
bmVycyBwcmVmZXINCj4gdGhlIHJlYWRiYWNrLCBJIGNhbiBydW4gaXQgbG9uZ2VyIGZpcnN0Lg0K
DQpNYXliZSB0aGlzIGhpbnQgY2FuIHRyaWdnZXIgYSBmYXN0ZXIgc3RhdGVtZW50IGZyb20gVEkg
cmVnYXJkaW5nIHRoZQ0Kcm9vdCBjYXVzZSBhbmQgcHJvcGVyIHdvcmthcm91bmQuLi4NCg0KPiA+
IFdoYXQgYWJvdXQgd3JpdGUgb3BlcmF0aW9ucz8gQ2FuIHRoZXkgZmFpbCBhcyB3ZWxsPw0KPiAN
Cj4gTm90IGluIG15IHRlc3RzLiBJIHJlYWQgYmFjayBldmVyeSB3cml0dGVuIGVudHJ5ICh3aXRo
IHRoZSBkb3VibGUgcmVhZCkNCj4gaW4gdGhlIHNhbWUgcnVuczogYWJvdXQgNy41ZTYgY2hlY2tl
ZCB3cml0ZXMsIG5vIGRpZmZlcmVuY2UuIFRoZSBsb3N0DQo+IGVudHJpZXMgdGhpcyBzZXJpZXMg
aXMgYWJvdXQgd2VyZSBhbHdheXMgZXhwbGFpbmVkIGJ5IGEgd3JvbmcgcmVhZC4NCg0KQXQgbGVh
c3QgZm9yIG1lIHRoaXMganVzdCBhbXBsaWZpZXMgcG9zdGVkLXdyaXRlIGh5cG90aGVzaXMuLi4g
DQoNCi0tIA0KQWxleGFuZGVyIFN2ZXJkbGluDQpTaWVtZW5zIEFHDQp3d3cuc2llbWVucy5jb20N
Cg==
