Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507864;
	b=WKgnkp2l9FE1bTJpATfKxT35WGqV+zSf9WvVozoG2V4A5Ba+PTo9b9VeoRuTSkoPxECH
	 NuXG4+QOAhG72lQMi7NpNbwf1PzW5xYHyHgjUOZXtQ/fpnVLpBUZ4zMIbCFsmflyB8nek
	 ZDNKBMEAZ/xsWzKvNr3Q/A9yIdZOGInH0KNa38G7n/+KhHMWBP6emKyLNzbhc267hBJTu
	 5A8QtneH+pjLeNATCkIweKXxL5eKhxpkRLGu2MkViHICpx46ml53s+L72rUc6o4QEf0Mk
	 +12y4f5KQUp309w/ylFLN442UD9YV5IAMvMZXiNfY9SxiFM79R5L+h122kzQKAiKoEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507864;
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
	bh=ZCPJzkQsMpJXdHPPNnBVnakO8v8AlMzwzz5ZyUUi4eg=;
	b=MUhfDx6R3r/AG3EtgLP0RvzO40gUuPkl6iLkTbUWN11tKYe/6ExU6M5Rvd0ifuS1goX4
	 3FYV8mV58p9/y8Q2nLBX6LIqO1iVvQQAmmHb3E6u/yyYrQnGPuBRIxNPdatgwoPGL+Qty
	 YWPmEvHDM5JsEcotIi4CyoHoRtoyDdyIiDyvjxmf+Wv9P14UF+9VM0Rv7s48PdIVgxabP
	 jKJA+FzhsGUM+8yhQvb+7ekP8MUTDoKvgM7MNfhKufr1I3cLkjiXr3bAf8Q5RmkdaqUr2
	 Y3C5eFUxluUJU4EQhP+iSiriErqNxbMPG1mjhx2aoIdNWv2rOpveXeQpDJMQWDVJE6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=vNMvMbst;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.0
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013000.outbound.protection.outlook.com [52.101.72.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E2B606A31D;
	Thu, 17 Dec 2026 11:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=vNMvMbst
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oJgmdptba+9tPK1yOxBf1P+CgHk89cUI6/eQG2mAnTNVLUCWTBr8TSMSq1Cpweyh1aGzUFWHPvUpEjo52HujgVtQDB76f8IYQMb5s5J26M9Q7lkqCk9/3NwW2sRfw9U4mLGNWE0BY6qZ9eieW10Nf/AXAIZKckF8J7mPwJ8VbZt60yFIpNQLY7zEDt80ZzirH8hiq/EYGf+nBMExcarjAtU/Bhaji2DlWmEpOoncHS+fIxmyXyfQWBDSSQMJVHIcNzJGVory5VqdiJWdj6xjNUfbhiVmfC79Pk55BiAz2JKa/d/9OI1zHYiFgSMlmbiN0tM9BbY+2piTbYwl8cLBZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZCPJzkQsMpJXdHPPNnBVnakO8v8AlMzwzz5ZyUUi4eg=;
 b=LHTPC3NsJ39WTpS5Gw1owbNNR7IzF3cC1JrW/ZGOaw7IUgKxROvbkBchZcot+v2BbSHCLBZuOPkH2LAtDrrntVuyeL4hhGXH5IO3ABIrkl9jypJzQ3FSgH5DOvT9HaOazW+FHft/dgiVu2SFHQnHHa7o50U6wdutjZr6wnJHDblTSQafmNp93TPdvEM4pbOiQsuUfGLByXGLQek0zpnQV2qhCUNq0n02C0jI4zI9Llq6RgmIVqZUo5dJeK13m+6X0gb8Rji3GBZsLIyqRPpiIg0sS9zwHRipW10BnscoJFUU1TAZISIE0Qpt0yjslOp9vkD/ZUOTvc7OXcqPix7IwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZCPJzkQsMpJXdHPPNnBVnakO8v8AlMzwzz5ZyUUi4eg=;
 b=vNMvMbstujhpHK0hph9PbnIDWNRH5Otz6Ncnyq7GbaG6IOUBU3cJjMKb4fBjE+pPv4IDPothdKqbOp1yRhFh6jRDOf/SHKZHtY42yVglcZ/nAI0WLatA3ECQwI+fAsdUkPwgSAfK4uEi8VAVCZCSRBfmPyp5IZ+ynU33QIUD9Kn5an5uPv8ifYilYoCVYmSPACif+I93iynnJIIT5GItdNuVD6GhzujwdCcoDn8B+0D1UH2/FgJEeCxIR7PcGIli32/BAIeFmGvsG+SId+Hg3ZQbvn74QStRomIikDutUTP8wjYzJYHz1mKR8NGD47dPnR0JJK3pv578ws1hqHcRAw==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by AM0PR10MB060966.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 17 Dec
 2026 11:44:20 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 11:44:20 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>
CC: "rogerq@kernel.org" <rogerq@kernel.org>, "andi.shyti@kernel.org"
	<andi.shyti@kernel.org>, "aaro.koskinen@iki.fi" <aaro.koskinen@iki.fi>,
	"balbi@ti.com" <balbi@ti.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "jmkrzyszt@gmail.com" <jmkrzyszt@gmail.com>,
	"apokusinski01@gmail.com" <apokusinski01@gmail.com>, "tony@atomide.com"
	<tony@atomide.com>, "al.kochet@gmail.com" <al.kochet@gmail.com>, "Stockmann,
 Lukas" <lukas.stockmann@siemens.com>, "wsa@kernel.org" <wsa@kernel.org>,
	"shubhrajyoti@ti.com" <shubhrajyoti@ti.com>, "khilman@baylibre.com"
	<khilman@baylibre.com>, "andreas@kemnade.info" <andreas@kemnade.info>,
	"vigneshr@ti.com" <vigneshr@ti.com>, "linux-omap@vger.kernel.org"
	<linux-omap@vger.kernel.org>
Subject: Re: [PATCH v2 5/5] i2c: omap: Reset the controller after arbitration
 loss
Thread-Topic: [PATCH v2 5/5] i2c: omap: Reset the controller after arbitration
 loss
Thread-Index: AQHdjgjJyrSM8EDQQEW3puiKmyBlqLdhG9QA
Date: Thu, 17 Dec 2026 11:44:19 +0000
Message-ID: <73a7583ac800ceb9ce7d0789bc14ba7bd7907a0e.camel@siemens.com>
References: <20261217092643.1091500-1-alexander.sverdlin@siemens.com>
	 <20261217092643.1091500-6-alexander.sverdlin@siemens.com>
In-Reply-To: <20261217092643.1091500-6-alexander.sverdlin@siemens.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|AM0PR10MB060966:EE_
x-ms-publictraffictype: Email
client-request-id: 514f087d-0d4e-46a3-8627-153718cc84c2
request-id: 14e55b97-a462-40fe-e4cf-08df5c33167d
x-ms-office365-filtering-correlation-id: 14e55b97-a462-40fe-e4cf-08df5c33167d
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|11063799006|4143699003|261009221227099003|261009223027099003|261028144727099003|38070700021|55112099003|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|261021123027099003|261102123227099003|261021121427099003|261022075727099003|10067099003|261022105027099003;
x-microsoft-antispam-message-info:
 ZDPzRn9mftBVxojvu7Ffh6YuMU6gY2il2hjjvsUcg232YJK+VRIbXXojqM4E95VoCZDbtdTsL0uIzwF/UbMs/xQvxRKhH3pF2HVk11Ulee7WRwWj+KQbUc8nRdtaT536gVgzkzYf+sBJk1r3nbD4Hg49Q4vCUWkOuq2N9KYizSUsg3+thg3I/YqCqt2c3tnp40f6lIAKBQ03dUNbnfZFS5CfhwnpzzMkvnSqgRcjVe8IMkBtSwsm+08OFrNpb1qAx8Es/dQ0ZZrboxTzM2OBLxifQBvciA+nURkmic0Yplcs+RBBweu7zTiltTXYTZs3ENMV+w3xip2b1n/WRkZkl9KTpXUqHvKA7y11gyBV0lUOB55WJriqByIKPuuAShBXMrPoBF1FAlS2jITxcP6MgK0SH74eAQ5686ncQPRrfLNOCw5/j0aXNk8/cYF/05x2LJe3pfPVbbSXHlZNlOq2i+xED753Heqjhfe+zaQO3bI7m7PySntq7Fdu8IHBVoT8K/eXX6QnuWX4erjcCxpZxEIgWAo0ZZyNoP3rgDzTYqaNrg6mTZLHjf9N80G0mNryTf+rGZZn4hGE/+sl7hwF1WQB5ja6vEqu2cCdUzcJR1QP54Mji2kHHf/DAU7lMaeYsMBd1SObw4Q60MQdvwhIlLdwsWufWl4I1xSZnwl3WfU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(11063799006)(4143699003)(261009221227099003)(261009223027099003)(261028144727099003)(38070700021)(55112099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003)(10067099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WWVnYkFzQUZMRkh6OTYxNVJVY0VaNFhXZytlNTY2eDc1ekhUbEFydDd3Z3Z0?=
 =?utf-8?B?dHlyV0hrNnpieEhIcGJTR21qa0REQU9makhBTFJpc1VCeTdSMm8yRG1CcWsr?=
 =?utf-8?B?dDY4MEkrNXZmVzlFKzNyWDBTZTYyZEdYZThVTUpCUkpYNFE1czMxNnZVM05I?=
 =?utf-8?B?Q3dVeFdpYndhbEJ4ZmtzR0tLeTM2MUM0RnJ5RjVJemlKU095VkYzZDkrUitH?=
 =?utf-8?B?MlYydXU4YWtaV1pmVmphU0JFTjFhMmw4M3RrK1phSE14dlFwckUvN1BRaGpp?=
 =?utf-8?B?SnNsd2pYMjZ3NUpGWmZuZTZKbUtLb2RUVFdsV3VnVUtEbVpTV1FnbFNDSHlO?=
 =?utf-8?B?TldXR3pBTTdXWFNOWGkvMFB0Y0RWcFpaQmhSQk1JcnVRaldZUWR3NVo4QThM?=
 =?utf-8?B?QjVyQTVtTHg1a2xKNUQ5aTlyS2d1WEpvQW15MUduRHB3NitKZ1JEckhXRllk?=
 =?utf-8?B?UmZsM1kyM0psK29ONTFQdnZ4Y2JkWXhzWTB3Z1F1NjRBTXpXQW9ybzFLYVJF?=
 =?utf-8?B?REo5cmhkUXZCNGk0ek5BOUpobW5mVTdmTm9tQWJOdGVKeWRQWWR2S0JGUTR3?=
 =?utf-8?B?cUp0ZEpnRmV3bWtKdGFobERqb0ZqQk9TMWFQblF6cElCS3FmV05rMDNiNVZP?=
 =?utf-8?B?cUZ5UUxONkN5c0ZhTDlWY3NXYzBNYWRvRHJaZzJZcm9KTzNsaXd1NzczdE81?=
 =?utf-8?B?SUIxcCs2a2gvSCtkOHpUTVkxVDVKZTlNaytwM1ZobWVSZUdZTzA2ZHJlcWds?=
 =?utf-8?B?VlZ2Rmo4NHQxN0phdVdrRnQzT1RoVlNUSVQ5NFJER3ZZLzVqVURYS1VMZHk3?=
 =?utf-8?B?aVBvZjM5QS9Qb0FvTWRXdmtBNTZuMk52TTF3dU94VE5vcjBNMkUxOS9LZ1No?=
 =?utf-8?B?eVpKRUpIRDVROWJNLy9oYkdCcHRqWFBjbmJjQURBVVpGQUV6T3dTOGpGVVJC?=
 =?utf-8?B?dXpaYUR1bzdBVktxcEZDSU9DaUpWUk1TVE0zMnc4WTMxYjVxVnh0YXZObXdv?=
 =?utf-8?B?YUxVVDE5MWJRY0NYWWxYdDhiNmgvSjlUWGg1SjBHM21MRU92NkJkMk5QdTIw?=
 =?utf-8?B?SlhubVZVNDQrK2hUejFRd1RCRi9GTXJDbTFVNVFmd1R6SUFDZHNmZ2d4Skxo?=
 =?utf-8?B?R0J5MGNzTmVFcXpWTGpTZkJ6eEN6akVSczArK0RtMEFtcUxBK2xlUUZPbjlB?=
 =?utf-8?B?QWJKdVlxYUFkVHVyYTZ4QWM4OW91T0QzZW5KR2x2cjVrZXBBWmVqZTdaZmR0?=
 =?utf-8?B?MXdwU3FzRG83OFJwWDlVcE1DWUoySmxRYUVuRzJrK2diK1Z0cE9aMzBVckhQ?=
 =?utf-8?B?Mkp6eFhEUk1vaEQyNzJickl0aC9zWlV5MmdSMytUcmdrWElCR0h0SFNkTGk3?=
 =?utf-8?B?WVlIaGx1NlZoamR1TXNHK0wzTE0yeTdIbGtodFpGV2s3c1drL3Q4L1RtTkxT?=
 =?utf-8?B?OTNMYUpjMTQ1VFdqbEZKMWY1bWtuaFRWNFhMSWRMT1ZkTnVIaEZFcTdENWNU?=
 =?utf-8?B?OWV4bVVWeE82VmtHaUtweVN3ZjE0bnhpWjI3NGU0UWhVelJJZEJGeVh3V3NJ?=
 =?utf-8?B?cGY2K2x5Skk1S1JJT1RNUERuTkJ4MzdwWjhtS3FWS1ZuUGJ4ZTNqeU1IQ2ZH?=
 =?utf-8?B?eE9icVRPWmdzcDN4dGJJUDVDSklXaUxlc2hCQzVlYUdCZDRYMlRxZE93Z3Fp?=
 =?utf-8?B?Y2xseC90dmV2NmNWYVpuc0l6RldsWVJqUXVFSmxsNzZwRzZmNnJya1FBeXJT?=
 =?utf-8?B?cE51M210SUM5cndhU1MwZWhpSXZjVHJKb2tYWXdBWWZrN2JHUzhtUmVpQjFW?=
 =?utf-8?B?U3J4MThYNE03QllWK2llMGVwblpwY2Jpa0lMWkI1cFN1UVVyNGY3MkxBMFhH?=
 =?utf-8?B?ZkpJN29aWmZGN1RlMmp3dFRxNWUzTGVYM1pVSG1Ba0sxaE5SWkxwaDhFbXZG?=
 =?utf-8?B?bUY5UHQwYzgzVEU2UFlrbzA1b1M5c2Uxam9HQkU0bzMrQXNMaFo3eWJaeXp3?=
 =?utf-8?B?M1VPYkNZV1N3cjBvc0l1elkza0F3OG0weXZsRXVPemI0bzF1UkhuMTl6bGpN?=
 =?utf-8?B?a2NibXpMNnR4eHA1QjNQdWs3ZVQxU0o3RzhJVzUzWWlYWHFFSEluM2xaV3Zr?=
 =?utf-8?B?d2FZek0rVG1jWG55bVRteU5DejV3UXlKVTU3SFluSEV4OXgyNld2Uk8yRTlt?=
 =?utf-8?B?TGUzTkR6ZkJxMWsvTThXZHB0VGNZcWgzazlnZW1zN3JvOU9hVDl3VVpNMU0y?=
 =?utf-8?B?Q1JOaFFoS3BsYkFTc1BZNG56OFVkQlVoUHBML3R4Ti85TUxJLzhvUUJSaDVk?=
 =?utf-8?B?WjMwS1hFcFdyS3g0YnNOSUU5T0h0cUZGS2xMU1RpVTJBb3JXU0dabVNpTkVZ?=
 =?utf-8?Q?eCxAXQocX/Gtx7QQ=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <FFC157687959D54B8D00495AFAD2580E@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 14e55b97-a462-40fe-e4cf-08df5c33167d
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 11:44:19.9612
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nUZemlVcRYq3YiaBtDvJWkmk0Rsc1qGGZFzO/iQtx5wXRN0TsCyhMwNitDfFhUPzJnBm5TXyIlMIdE+6AKFiQivCAa8THL0Dg2O9dYwAqeE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB060966

SGkhDQoNClNvIFNhc2hpa28gaGFzIGFuYWx5emVkIHRoZSBzZXJpZXMgYW5kIEkndmUgZm91bmQg
aXQgWzFdIGV2ZW4gdGhvdWdoDQpJIGRpZG4ndCBnZXQgZGlyZWN0IHJlcGxpZXMgZnJvbSBTaGFz
aGlrbyB0aGlzIHRpbWUgZWl0aGVyLg0KDQpJJ2xsIGJlIHJlLXNwaW5uaW5nIHdpdGggYWxsIGZp
bmRpbmdzIGV4Y2VwdCB0aGUgbGFzdCBvbmUgKGJlbG93KSBmaXhlZDoNCg0KT24gVGh1LCAyMDI2
LTEyLTE3IGF0IDEwOjI2ICswMTAwLCBBLiBTdmVyZGxpbiB3cm90ZToNCj4gRnJvbTogQWxleGFu
ZGVyIFN2ZXJkbGluIDxhbGV4YW5kZXIuc3ZlcmRsaW5Ac2llbWVucy5jb20+DQo+IA0KPiBPbiBh
cmJpdHJhdGlvbiBsb3NzIHRoZSBjb250cm9sbGVyIGNsZWFycyBDT04uTVNUIGFuZCBkcm9wcyBv
ZmYgdGhlIGJ1cywNCj4gYnV0IHRoZSBkcml2ZXIgb25seSByZXBvcnRzIC1FQUdBSU4gYW5kIGxl
YXZlcyB0aGUgY29udHJvbGxlciBhcyBpdCBpcy4NCj4gQWZ0ZXIgZXZlcnkgb3RoZXIgYnVzIGVy
cm9yIHRoZSBjb250cm9sbGVyIGlzIHJlc2V0IGFuZCByZWluaXRpYWxpemVkLg0KPiANCj4gVGhl
IHJlc2V0IHdhcyBkcm9wcGVkIGJ5IGNvbW1pdCBiNzY5MTFkMmZlMTQNCj4gKCJpMmM6IG9tYXA6
IGRvbid0IHJlc2V0IGNvbnRyb2xsZXIgaWYgQXJiaXRyYXRpb24gTG9zdCBkZXRlY3RlZCIpLCBh
cmd1aW5nDQo+IHRoYXQgQUwgaXMgcmVwb3J0ZWQgY29ycmVjdGx5IGFuZCB0aGF0IHRoZSBkcml2
ZXIgbmV2ZXIgY3JlYXRlcyB0aGUNCj4gY29uZGl0aW9uIG9mIGFkdmlzb3J5IDEuOTQgKE9NQVAz
KSAvIGVycmF0dW0gaTU5NSAoT01BUDQpLCAiQWZ0ZXIgYW4NCj4gQXJiaXRyYXRpb24gaXMgTG9z
dCB0aGUgTW9kdWxlIEluY29ycmVjdGx5IFN0YXJ0cyB0aGUgTmV4dCBUcmFuc2ZlciIsIGFzIGl0
DQo+IGFsd2F5cyBzZXRzIE1TVCBhbmQgU1RUIHRvZ2V0aGVyLiBUaGlzIG9ubHkgY29uc2lkZXJz
IGxvc2luZyBhcmJpdHJhdGlvbiB0bw0KPiBhbm90aGVyIG1hc3Rlciwgd2hpY2ggZmluaXNoZXMg
aXRzIHRyYW5zZmVyIHdpdGggYSBTVE9QLiBMb3NpbmcgaXQgdG8gYQ0KPiBnbGl0Y2ggaXMgZGlm
ZmVyZW50LiBPbiBBTTMzNXgsIHdpdGggU0NMIGJyaWVmbHkgcHVsbGVkIGxvdyBkdXJpbmcgYSBy
ZWFkLA0KPiB0aGUgY29udHJvbGxlciByZXBvcnRzIEFMIGFuZCBpcyBsZWZ0IHdpdGgNCj4gDQo+
ICAgQ09OPTgwMDAgU1RBVD0xMDAwIChCQikgSUU9NjAxZiBCVUZTVEFUPTgwMDMgQ05UPTAwMDMN
Cj4gDQo+IGkuZS4gbm8gbG9uZ2VyIG1hc3RlciBhbmQgdGhlIGJ1cyBjb25zaWRlcmVkIGJ1c3ks
IGFzIG5vIFNUT1AgZm9sbG93cy4NCj4gV2l0aG91dCBhIHJlc2V0LCBCQiBzdGF5cyBzZXQsIGFu
ZCBvbWFwX2kyY193YWl0X2Zvcl9iYigpIGFmdGVyIHRoZSBmYWlsZWQNCj4gdHJhbnNmZXIgYW5k
IGFnYWluIGJlZm9yZSB0aGUgbmV4dCBvbmUgd2FpdHMgdGhlIGZ1bGwgc2Vjb25kIGVhY2ggdGlt
ZSwNCj4gdW50aWwgaXQgZ2l2ZXMgdXAgaW4gb21hcF9pMmNfcmVjb3Zlcl9idXMoKS4NCj4gDQo+
IFJlc2V0IGFuZCByZWluaXRpYWxpemUgdGhlIGNvbnRyb2xsZXIgYmVmb3JlIHJldHVybmluZyAt
RUFHQUlOLiBUaGlzIGNsZWFycw0KPiBCQiwgYW5kIHRoZSBidXMtZnJlZSBkZXRlY3Rpb24gb2Yg
dGhlIEJCLWJpdCB3b3JrYXJvdW5kIHJ1bnMgb24gdGhlIG5leHQNCj4gdHJhbnNmZXIuIFRoYXQg
ZGV0ZWN0aW9uIGlzIG9ubHkgZG9uZSBvbiBJUHMgbmV3ZXIgdGhhbiBPTUFQMzQzMC8zNTMwIHNp
bmNlDQo+IGNvbW1pdCAyMzE3M2VhZTdiOWENCj4gKCJvbWFwOiBpMmM6IGRvbid0IGNoZWNrIGJ1
cyBzdGF0ZSBJUCByZXYzLjMgYW5kIGVhcmxpZXIiKS4gT24gdGhlIG9sZGVyDQo+IG9uZXMsIEJC
IHdvdWxkIGJlIHdyb25nIGFmdGVyIHRoZSByZXNldCB3aGlsZSBhbm90aGVyIG1hc3RlciBpcyB1
c2luZyB0aGUNCj4gYnVzLCB3aGljaCBpcyB0aGUgdXN1YWwgY2F1c2Ugb2YgYW4gYXJiaXRyYXRp
b24gbG9zcywgc28gZG9uJ3QgcmVzZXQgdGhlbS4NCj4gDQo+IEZpeGVzOiBiNzY5MTFkMmZlMTQg
KCJpMmM6IG9tYXA6IGRvbid0IHJlc2V0IGNvbnRyb2xsZXIgaWYgQXJiaXRyYXRpb24gTG9zdCBk
ZXRlY3RlZCIpDQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+IENjOiBBbGV4YW5kZXIg
S29jaGV0a292IDxhbC5rb2NoZXRAZ21haWwuY29tPg0KPiBSZXBvcnRlZC1ieTogTHVrYXMgU3Rv
Y2ttYW5uIDxsdWthcy5zdG9ja21hbm5Ac2llbWVucy5jb20+DQo+IFRlc3RlZC1ieTogTHVrYXMg
U3RvY2ttYW5uIDxsdWthcy5zdG9ja21hbm5Ac2llbWVucy5jb20+DQo+IFNpZ25lZC1vZmYtYnk6
IEFsZXhhbmRlciBTdmVyZGxpbiA8YWxleGFuZGVyLnN2ZXJkbGluQHNpZW1lbnMuY29tPg0KPiAt
LS0NCj4gQ2hhbmdlbG9nOg0KPiB2MjoNCj4gLSBvbmx5IGhhbmRsZSBJUHMgbmV3ZXIgdGhhbiBP
TUFQMzQzMC8zNTMwDQo+IA0KPiAgZHJpdmVycy9pMmMvYnVzc2VzL2kyYy1vbWFwLmMgfCAxMCAr
KysrKysrKystDQo+ICAxIGZpbGUgY2hhbmdlZCwgOSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9u
KC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9pMmMvYnVzc2VzL2kyYy1vbWFwLmMgYi9k
cml2ZXJzL2kyYy9idXNzZXMvaTJjLW9tYXAuYw0KPiBpbmRleCA3MTU3NDc0MWM0NTI4Li45NGYz
MWE0N2IwMGU1IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2kyYy9idXNzZXMvaTJjLW9tYXAuYw0K
PiArKysgYi9kcml2ZXJzL2kyYy9idXNzZXMvaTJjLW9tYXAuYw0KPiBAQCAtMTA0NCw4ICsxMDQ0
LDE2IEBAIHN0YXRpYyBpbnQgb21hcF9pMmNfeGZlcl9tc2coc3RydWN0IGkyY19hZGFwdGVyICph
ZGFwLA0KPiAgCQlyZXR1cm4gLUVJTzsNCj4gIAl9DQo+ICANCj4gLQlpZiAob21hcC0+Y21kX2Vy
ciAmIE9NQVBfSTJDX1NUQVRfQUwpDQo+ICsJaWYgKG9tYXAtPmNtZF9lcnIgJiBPTUFQX0kyQ19T
VEFUX0FMKSB7DQo+ICsJCS8qDQo+ICsJCSAqIE5vIGxvbmdlciBtYXN0ZXIsIHN0YXJ0IG92ZXIg
ZnJvbSBhIGtub3duIHN0YXRlLiBCQiBpcyAwDQo+ICsJCSAqIGFmdGVyIGEgcmVzZXQsIHNvIG9u
bHkgZG8gdGhpcyBpZiB0aGUgbmV4dCB0cmFuc2ZlciB3YWl0cw0KPiArCQkgKiBmb3IgdGhlIGJ1
cyB0byBiZSBmcmVlLCBhcyBhbm90aGVyIG1hc3RlciBtYXkgYmUgdXNpbmcgaXQuDQo+ICsJCSAq
Lw0KPiArCQlpZiAob21hcC0+cmV2ID4gT01BUF9JMkNfUkVWX09OXzM0MzBfMzUzMCkNCj4gKwkJ
CW9tYXBfaTJjX3JlaW5pdChvbWFwLCBwb2xsaW5nKTsNCj4gIAkJcmV0dXJuIC1FQUdBSU47DQo+
ICsJfQ0KDQoNCi0tLSBTYXNoaWtvIC0tLQ0KRG9lcyB1bmNvbmRpdGlvbmFsbHkgY2FsbGluZyBv
bWFwX2kyY19yZWluaXQoKSBvbiBPTUFQX0kyQ19TVEFUX0FMIGludHJvZHVjZQ0KYSAxMCB0byAy
MCBtcyBzdGFsbCBwZXIgYXJiaXRyYXRpb24gbG9zcyBvbiBtdWx0aW1hc3RlciBidXNlcz8NCg0K
b21hcF9pMmNfcmVzZXQoKSBkaXNhYmxlcyB0aGUgY29udHJvbGxlciBkdXJpbmcgc29mdCByZXNl
dCBhbmQgY2xlYXJzDQpvbWFwLT5iYl92YWxpZC4gIElmIHRoZSB3aW5uaW5nIG1hc3RlciBmaW5p
c2hlcyBhIHNob3J0IHRyYW5zZmVyIGJlZm9yZQ0KX19vbWFwX2kyY19pbml0KCkgcmUtZW5hYmxl
cyB0aGUgY29udHJvbGxlciwgaXQgbWlzc2VzIHRoZSBzdG9wIGNvbmRpdGlvbiwNCmxlYXZpbmcg
T01BUF9JMkNfU1RBVF9CQiBhbmQgT01BUF9JMkNfU1RBVF9CRiBjbGVhci4NCg0KT24gdGhlIG5l
eHQgdHJhbnNmZXIgb3IgX19pMmNfdHJhbnNmZXIoKSByZXRyeSwgb21hcF9pMmNfd2FpdF9mb3Jf
YmJfdmFsaWQoKQ0KdGhlbiBwb2xscyBPTUFQX0kyQ19TWVNURVNUX1JFRyB3aXRoIG1zbGVlcCgx
KSBmb3IgT01BUF9JMkNfQlVTX0ZSRUVfVElNRU9VVA0KKDEwIHRvIDIwIG1zIGRlcGVuZGluZyBv
biBIWikgd2hpbGUgaG9sZGluZyBhZGFwLT5idXNfbG9jaywgc3RhbGxpbmcgYWxsDQpjbGllbnRz
IG9uIHRoZSBhZGFwdGVyLg0KLS0tIFNhc2hpa28gLS0tDQoNClRoaXMgaXMgaW50ZW5kZWQsIGFu
ZCBhbiBpbXByb3ZlbWVudC4gV2l0aG91dCB0aGUgcmVzZXQsIGFuIGFyYml0cmF0aW9uDQpsb3Nz
IGNhdXNlZCBieSBhIGdsaXRjaCBsZWF2ZXMgQkIgc2V0LCBiZWNhdXNlIG5vIFNUT1AgZm9sbG93
cy4gVGhlbg0Kb21hcF9pMmNfd2FpdF9mb3JfYmIoKSB0aW1lcyBvdXQgYWZ0ZXIgdGhlIGZ1bGwg
c2Vjb25kIChPTUFQX0kyQ19USU1FT1VUKQ0KYm90aCBhZnRlciB0aGUgZmFpbGVkIHRyYW5zZmVy
IGFuZCBiZWZvcmUgdGhlIG5leHQgb25lLCB3aGlsZSBob2xkaW5nIHRoZQ0KYWRhcHRlciBsb2Nr
LiBvbWFwX2kyY19yZWNvdmVyX2J1cygpIHRoZW4gc2VlcyBib3RoIGxpbmVzIGhpZ2ggYW5kIHJl
dHVybnMNCndpdGhvdXQgY2xlYXJpbmcgQkIsIHNvIHRoaXMgcmVwZWF0cyBvbiB0aGUgbmV4dCB0
cmFuc2Zlci4NCg0KQWZ0ZXIgdGhlIHJlc2V0LCB0aGUgYnVzLWZyZWUgZGV0ZWN0aW9uIG9mIHRo
ZSBCQi1iaXQgd29ya2Fyb3VuZCBydW5zDQpvbmNlLCBvbiB0aGUgbmV4dCB0cmFuc2ZlciBvbmx5
LiBJdCBlbmRzIGFmdGVyIDEwIG1zDQooT01BUF9JMkNfQlVTX0ZSRUVfVElNRU9VVCkgb24gYW4g
aWRsZSBidXMsIG9yIGFzIHNvb24gYXMgQkIvQkYgc2hvd3MNCmFub3RoZXIgbWFzdGVyIGlzIGFj
dGl2ZSwgaW4gd2hpY2ggY2FzZSB3YWl0aW5nIGlzIHRoZSByaWdodCB0aGluZyB0byBkby4NCkl0
cyB3b3JzdCBjYXNlIGlzIHRoZSBzYW1lIDEgcyB0aW1lb3V0IGZvbGxvd2VkIGJ5IGJ1cyByZWNv
dmVyeSBhcw0Kb21hcF9pMmNfd2FpdF9mb3JfYmIoKSBoYWQgYmVmb3JlLiBTa2lwcGluZyBpdCB3
b3VsZCBtZWFuIHRydXN0aW5nIEJCIHJpZ2h0DQphZnRlciBhIHJlc2V0LCB3aGljaCBpcyB3cm9u
ZyBpZiBhbm90aGVyIG1hc3RlciBob2xkcyB0aGUgYnVzLg0KDQpJUHMgdXAgdG8gT01BUDM0MzAv
MzUzMCBkb24ndCBoYXZlIHRoZSBidXMtZnJlZSBkZXRlY3Rpb24sIHNvIHRoZXkgYXJlDQpub3Qg
cmVzZXQgYW5kIGtlZXAgdGhlIHByZXZpb3VzIGJlaGF2aW91ci4NCg0KWzFdIGh0dHBzOi8vc2Fz
aGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxNzA5MjY0My4xMDkxNTAwLTEtYWxleGFuZGVyLnN2
ZXJkbGluJTQwc2llbWVucy5jb20NCg0KcHctYm90OiBjcg0KDQotLSANCkFsZXhhbmRlciBTdmVy
ZGxpbg0KU2llbWVucyBBRw0Kd3d3LnNpZW1lbnMuY29tDQo=
