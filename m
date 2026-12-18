Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607697;
	b=RFvaX6WVWUoJuYLtbcNQAjNAqMU8jTy4xDPBtCDveIh3ogZ1X8/pmAFtRH0Qz3v82EKF
	 Ms4c9vGEarfaytFUpQG4MsErWGy0MsAcR7zTNJcyQk7le28cCzY7PHN2bCNiFaZ5e1TfU
	 UcSvr95uaXqw3cF3ACJ6DUoSVwUYi4tJHRyKavfIOUXsmzlWOymvxHzTYAivuWvDsvrIG
	 hhKpmDWrg+Iq/n37L+1W1DMJO/bdk5vLmnUjYvVxEVxYPYYLKBFhk2P9cTcGidj2DtQIc
	 5yGucjSCdVILcGMJKITusKXeacApK/p4NSViBALnB36eXlqJwfXyZCM9mq3t/yVIGmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607697;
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
	bh=iW0kvQ3UXJ+js2ilDiXsM2kQiE0HOZX7jidGS/ef4gk=;
	b=MljlUOBZPp6Eu4lS8Cc3xQpY8C4e1pKqFFb/tyuZ+JA+HZBCx+QbLgnmVj+9H3rSV8Gu
	 ZxXtWZPgh/jBQ1iNuFmwsxyDjRbhNtDkBE+6n60uI7x/RQc7Cz1Wnya2z+gyl1kkfAmmh
	 YDG+Kap9CtLQpL/lr5jyJKmDPmSrXffHe0tQ9mfhYmk1OmEafcy0eWlhHcBtZys0/l50c
	 eUg3x+wwVPfRwJQl48X6h88Ynj+5XHDC+QvxPPaMobnc9zh00nW6PcD+pSzOFlsSXCWFc
	 bQ59TOmlCzA6KiLTv0dKWmL8pkDL3UZXFHl3Cwa1y45bWZz4Ft8WdwWWwbrLtW3ZOsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=k3+vPCt2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010012.outbound.protection.outlook.com [52.101.84.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4544F606A683;
	Fri, 18 Dec 2026 15:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4544F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=k3+vPCt2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bfSLboLU4Fkb3esLop/m+5yy0GnrC+ShKeZ8zjtrUkC12/t/gClNpSVD+iBCMEJpEca0iCZMjQhnpc1HWoda9kcpgqrCJEbalWKHBmehQrU5mIyeSwKeSmA0rmwvVA4KvWLWKHl1xuOAOlx+Mqi7cmUPCXyxOrynnTrHUYJUlnnuAeilhY/9M5eAjPsr3v2do8+u+bolO0Hu9oyrnA2MurX9MKeUyZMBoNefVN8M2BmltqyrseDYsSPDhLKOngo2NIUcGoBB3vFicUhlbU0uRHAq46376Z57+IvJRXe6KTqwjxoA/N28UwUHMUxSkuh4hQQpLXY/4O2qX1mx3B3q3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iW0kvQ3UXJ+js2ilDiXsM2kQiE0HOZX7jidGS/ef4gk=;
 b=l1eioC5RBfueCpf3K8QbVlkTRRmmUSVJ82JSH+awf+GKG2yw1M7sH6sOY7G/il0fxp3eAShC0iv00U2Kv7FJocU6bgk5WaF7irZUDfBcrbpN+UhKa2Smy+FGz4bAvQesfgDvtZWSD5F9BkltAv9i8GtgJAituj46UVZobjyRETItWe2R2xj1k9QrnH0P21SfPJoNwT3rLyWQvV7YcC7OsIbIxoHAHSSImACROJVupBoJHfyinmIky//SeUfHBqUZyoGQuC7so1OqQj5YtZn2crLP01KPSDBAt1mH0yHxseZCOLXAEuUv8HasTynb+1SE5olm7XTMnT0wpdnydG+QkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iW0kvQ3UXJ+js2ilDiXsM2kQiE0HOZX7jidGS/ef4gk=;
 b=k3+vPCt2UrkwtaoAWUvXX0vM+dvB7v1V6kktmdovxzJHuGWjF80W7fPrxMfKy6MX79D+w11kWtpOK0i3mDdlAgjAPWYQwRaDekC1x4WOviqrAs7uGnjubZtYN9oyTqzwBrtlAufRLqlqnGS6dZVxMBcuXBRuha11TTj/23ifJMzJlfbSfBIw92Epyl2tX12NNr/xm8XEXCwquWHTAx4YETN6Jyvfo7qdel5JQFp9rftdUzdysj26/tkTG9VmKeeZjeviU4LnhS1v3J2ZWbXI0y4lJK5x5z2V9imgS7NYqwAN81Xcumc/SpvkBPYKF3pRaBKDgPtaaxV0ApMnK3ufuQ==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by AM7PR10MB3527.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec
 2026 15:28:12 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 15:28:12 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "s-vadapalli@ti.com" <s-vadapalli@ti.com>
CC: "linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "lgs201920130244@gmail.com"
	<lgs201920130244@gmail.com>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "kmehltretter@gmail.com" <kmehltretter@gmail.com>,
	"haokexin@gmail.com" <haokexin@gmail.com>, "kuba@kernel.org"
	<kuba@kernel.org>, "ilias.apalodimas@linaro.org"
	<ilias.apalodimas@linaro.org>, "m-karicheri2@ti.com" <m-karicheri2@ti.com>,
	"Stockmann, Lukas" <lukas.stockmann@siemens.com>,
	"aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>,
	"mugunthanvnm@ti.com" <mugunthanvnm@ti.com>, "grygorii.strashko@ti.com"
	<grygorii.strashko@ti.com>, "rogerq@kernel.org" <rogerq@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: Re: [PATCH net-next 1/3] net: ethernet: ti: cpsw_new: bypass ALE in
 promiscuous mode
Thread-Topic: [PATCH net-next 1/3] net: ethernet: ti: cpsw_new: bypass ALE in
 promiscuous mode
Thread-Index: AQHdgv0Kdp8HOJwN40C/jq23gGu2ALdLBwiAgBbeEoCAARdkAIAABk+A
Date: Fri, 18 Dec 2026 15:28:12 +0000
Message-ID: <d6aa0984f47ce064fd7d86f4b7bffb90371b4106.camel@siemens.com>
References: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
	 <20261203080514.577407-2-alexander.sverdlin@siemens.com>
	 <64474f41-6ac5-4286-91eb-9dd6557dd5e5@ti.com>
	 <44ef746546e738eaeca26e7b1cfb3860d25261d0.camel@siemens.com>
	 <61acaf4a-1156-486d-a49b-cf97f4003b86@ti.com>
In-Reply-To: <61acaf4a-1156-486d-a49b-cf97f4003b86@ti.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|AM7PR10MB3527:EE_
x-ms-publictraffictype: Email
client-request-id: f24d9137-73e2-4f1f-b4fa-bde70d7afbd4
request-id: 55df31f0-678d-49ef-d7c6-08df5d1b8739
x-ms-office365-filtering-correlation-id: 55df31f0-678d-49ef-d7c6-08df5d1b8739
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|55112099003|38070700021|10067099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021135927099003|261009223027099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 HHwWc1xUtXGwDjfCop+6Pusff1IRZH/G/UgD31CXnd7rs+5DtRac4p8U9dQ/ovoCDwXjGETMF21OVGvnVB98i5SKkbIMhAesG9GviG+mk9bLtAHG5j+IXgoJ/8c0/AsgDYSIATR5MmHSOghjgUv3ArpVghuggLldXN/CuXzzL7fCmS9nIkHivbAgYeaFJWGo7j+kYVMr2RUXjk/E9flouo3+hlVNf8e87G/5kadacYKCJ8WPja1xDsYgDHcrO3Hwex4Vr9btWUcMBvYgOSYZbm7WxJs1PfnA14wJbtIGN74EouSYdtLvuGxwERqitnnQ1XQzxnmsc01joWRdkrdgMUvkDHj8CvqR4i/Kcf2YTZSZ0f2UAADXsMUZw9RJ+FNc4Bu9w5hYR0qEpGWxdwUv9JPnD4ThIriA2fdMUS+Iurq2du9gmD06tEyDyqDSfVfSWVJNvLyhtioo5e1zlJCrkUF9Idpm3b7DRm/3YfxmyA1fYjBuEoUrytzt3FYbIwzaykxOPh7VVwgS4goprB2nj5xK+BXTEAFWdTAD6J7iD4bfKIuOLziSBjTr9XP82LP+8rHXmcsPIUrJeP7C1p9hVDdiQbPA9voTHjm90meBYa/ZH1cv2xcHpvK6lTRk7Lh961bDv6+z+lcvYtf41vT+lxRlQPQ4yWn1LLoNN/Z+E8U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(55112099003)(38070700021)(10067099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261009223027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QmRsb3h1MVpMZ2t5dWFWenZOTDNvOWpRTW5XZnZoYy83bDJYTjlHSThwWk5s?=
 =?utf-8?B?NHl3NUhENUh0VlFVVjBrYlg4TXdSVTdpS01ETDFkalFNT1hIajl3VnFnQ0sy?=
 =?utf-8?B?VEtvdlc3L0FLcVNCUUxsTllROXRjWnZlL1JYOE5kZWo4UVF2b3Zia2ZJaUZq?=
 =?utf-8?B?VzhPZ2l3MmtUWXZSYUVwR2JndXZCMW12aExUSUY2NmN6ODhSUTl6N0FiNUlp?=
 =?utf-8?B?Sm1xU2xpU1U5Z2JvOVhSVHoxaUQ0citWQk04K0JuTUxPcjVLZWFka0VaQ0R1?=
 =?utf-8?B?SWpTQW1uZkd2TVU2K05LV2dmM2huSzY4U2hOeTBVb2grRFNZKzNRdGRqcStU?=
 =?utf-8?B?UGJmL0hrcCtrNDI3VGppcWlUMmJXMzRsRmdHY2RKU245U2puQ2l3ZmNXdWUv?=
 =?utf-8?B?dHlqcGpjUDR1Wkh6T3BoZWQwQXhZM0daUUJEOVJ5TmZ2cENFcGFHVDZTUGFa?=
 =?utf-8?B?Z0dxcS8vRWxYZ0ZkUlV6SHh0S1MrcmFuY2J1QXhDa2RwL1lKSXppc1o5bVVr?=
 =?utf-8?B?WkFJcG4vUWhDZE5FRll0Y2FUQVM0NE5ZYmtKV0xTSGpMVFJjeVl1eWJDNHdu?=
 =?utf-8?B?dnpOQTVJR0ZMTTVtZEpzcnAxV1VMTzBFVnZIdHpmZU5KYlhiMCt4Sm5TeWVl?=
 =?utf-8?B?VnpHYXhhVXI2dHpJbUNSZHhIVTBSN2R0ZExzWEdoUkw0Nm9LelVra2ZlRnkz?=
 =?utf-8?B?d0VScExzMThPOGZnNGVybmE2eHRSd1JNOHlHOS9qL1M3bXBPa3ZjYTZIRU1M?=
 =?utf-8?B?RU9ha29WK3kvK0FFYkVzdmRyMkh2cERxUVd4SS9GYm1PVTJGaWlCVUtMVkMv?=
 =?utf-8?B?NEdWWktEdUgvM084RktVS3FOM1paaFJsQ3RKb3FjQVhzTUNOU1R1bzY4K2Nt?=
 =?utf-8?B?ZTRPRHZQa0xmcUlFRCtNWnlVN0xVK1JKRytQNERocGNMblA3eWE0V0Nvb0Nu?=
 =?utf-8?B?OHBON1VOLzlKeGtWZHd5Y2JZZzExeEFodnlUd3BzUnFXejlCMVcvYTUwQVg1?=
 =?utf-8?B?QmZQOVdqWEJjRmM2OGt0bG9vcEVWT1BiVGk4czI3UjZBeUpsUTE0NnpxNEI1?=
 =?utf-8?B?U044NTQ3VW13K2ExN2crSGNFdElhSlhaQVRVTW9KY1NZSFRjNjBMeUptK1hK?=
 =?utf-8?B?RnpQT3Y2MTFkRzhzWWFhSkZuY1gwSm93ZzNSbDBxUlJ2VHBXMFlCWDlxbEY2?=
 =?utf-8?B?ZzM5clErdUl4bDJTWmpuNGRCUDJMNG91L3BXdmdzbEtXRVRxM0VxQTcrSmMr?=
 =?utf-8?B?OElmZyswbm5YQlVaNVcyVHFmRmdWZlZyUTRsNGh1T3o1L1pTVUxOOUl6MUxy?=
 =?utf-8?B?MmpBUjc2WTlIM2JheFZJNWZMVjhvR3hMUkZMeXFwSDEvYS9UcTc5VVh6V045?=
 =?utf-8?B?MlR4d083YU1tekhQbkNYUHpJUjltcUlOdS9xTXJZK2hVWFFDZFNSOFU2a0hM?=
 =?utf-8?B?L2cyUExQbURpcWo2Z2FaWmsvTXc4TjZyS3JtQU5CQkJsTSszQW1qNU1uN1BD?=
 =?utf-8?B?ck0raGtmU1oyQUhwUG96RTlKK1Zia1Z4T2VTMEVYT2o5cjRsUzZtSmJ6czR5?=
 =?utf-8?B?VEFKdzBCS1pNdzFmWGFTQlovZGtpTkJsTHlVbkZCNTM5cmR1NTlpVmpkSWlK?=
 =?utf-8?B?QWRITkkwdXk3R2J0WE9zYzRpTFRiT1F6aSt5VkV1WlJWQTRtUEtmeDNhMzF0?=
 =?utf-8?B?ZFl6UkVWV0JlcHI2d0xzY25CVUR0UThwZzkzWkk4dUpxb1AzNExPMU1XSVRO?=
 =?utf-8?B?RmZySU0raEc5K0lGeFlkN3UvdnEyR0p2TlJLRWZ1emR2U1NPRmNlaHJvVm1R?=
 =?utf-8?B?T0VxQ1NjbHpFQjFoK2NDNEExVFJYd1lYNlhrck5LN3AzdjIxV2JTaStXelZN?=
 =?utf-8?B?QksybnhFbkdrREFkN2RVQmhFdWlGeVZKYkphL3dsWER0T0dkalBkT3Q3VnJ4?=
 =?utf-8?B?cFQzY0hLVHdCdFRLMjRabkhtbjZIUGdFUGVheUZMZVUrbHMxY0c5QU4xY0Ni?=
 =?utf-8?B?WGJDY1I2TDdBWlBNY3FFelFJMzlYSjJMdEM0c1lncUhGQTBtSXhrWXhzZnFw?=
 =?utf-8?B?M0NPU3VBaVNsemM4V1g5R2N3UVVJdFpOQVQyZVJzVEpDTzQ0U3BzcXpyVVIx?=
 =?utf-8?B?YytZUnFqZ2hmWHcvLzc1YXFtUHNnMHFCeG92QW9JeWkzTnZrL1g5eDhNcmVZ?=
 =?utf-8?B?SkNVdThXblFneWp1UFEwa1VLQzJZRXBsSS9rWjlqL04wbEMwQ1BkdTYvcWFx?=
 =?utf-8?B?WEhxQy9mMUpMSGNYNjdHdG1mMVpVQWlZSWUxK3lXZjVZT1RWVnJJSTZ1elBl?=
 =?utf-8?B?UlozUXp2bWhEdHlWZlhXK0ZXNUk3NEovbW56VFRxelIyemJ0QUdvRXB2Qjk4?=
 =?utf-8?Q?oGs3UJ/GmjxA3LFU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A0A0CC2C07FF9C468E801CFB14291E02@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 55df31f0-678d-49ef-d7c6-08df5d1b8739
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 15:28:12.3711
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Y2F/v/f22QsUqdcoAV/smEMDXw/sJ/EzGgfhScNLWvsTJGKvW3rhfvPtQUYncl5066FcIV+xQgLKCotB6bq+Qi6WltCZS1p7naU6xfgHEL0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3527

SGkgU2lkZGhhcnRoIQ0KDQpPbiBGcmksIDIwMjYtMTItMTggYXQgMjA6MzUgKzA1MzAsIFNpZGRo
YXJ0aCBWYWRhcGFsbGkgd3JvdGU6DQo+ID4gPiA+IEluIGR1YWwtTUFDIG1vZGUgdGhlIEFMRSBp
cyBWTEFOLWF3YXJlIGFuZCB0aGUgVW5rbm93biBWTEFOIHJlZ2lzdGVyIGlzDQo+ID4gPiA+IGxl
ZnQgYXQgaXRzIHJlc2V0IHZhbHVlLCBzbyBmcmFtZXMgdGFnZ2VkIHdpdGggYSBWSUQgdGhlIEFM
RSBkb2Vzbid0IGtub3cNCj4gPiA+ID4gYXJlIGRyb3BwZWQgZXZlbiBpZiB0aGUgaW50ZXJmYWNl
IGlzIHByb21pc2N1b3VzLiBBTEVfUDBfVU5JX0ZMT09EIG9ubHkNCj4gPiA+ID4gaGVscHMgd2l0
aCB1bmtub3duIHVuaWNhc3QgaW4ga25vd24gVkxBTnMuDQo+ID4gPiBXb3VsZCBqdXN0IHRoZSBm
b2xsb3dpbmcgZGlmZiBhbHNvIHdvcms/IChnaXZlbiB0aGF0IHRoZSBpc3N1ZSBzZWVtcyB0byBi
ZQ0KPiA+ID4gd2l0aCBkcm9wcGluZyBwYWNrZXRzIG9mIHVua25vd24gVkxBTnMpDQo+ID4gdW5m
b3J0dW5hdGVseSBubywgd2l0aCB0aGUgYmVsb3cgcGF0Y2ggYSBwaW5nIGlzIG5vdCBwb3NzaWJs
ZSBhbmQgdGhpcw0KPiA+IGlzIHRoZSB3aG9sZSBsaXN0IG9mIGFkZGl0aW9uYWxseSBmYWlsZWQg
dGVzdHMgZnJvbQ0KPiA+IGtlcm5lbC1zZWxmdGVzdC9kcml2ZXJzL25ldC9kc2EvbG9jYWxfdGVy
bWluYXRpb24uc2ggY29tcGFyaW5nIHRvIG15IHBhdGNoOg0KPiA+IA0KPiA+IFRFU1Q6IHZsYW5f
ZmlsdGVyaW5nPTAgYnJpZGdlOiBVbmljYXN0IElQdjQgdG8gcHJpbWFyeSBNQUMgYWRkcmVzc8Kg
wqAgW0ZBSUxdDQo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgIHJlY2VwdGlvbiBmYWlsZWQNCj4gPiBU
RVNUOiB2bGFuX2ZpbHRlcmluZz0wIGJyaWRnZTogTXVsdGljYXN0IElQdjQgdG8gam9pbmVkIGdy
b3VwwqDCoMKgwqDCoMKgIFtGQUlMXQ0KPiA+IMKgwqDCoMKgwqDCoMKgwqDCoCByZWNlcHRpb24g
ZmFpbGVkDQo+ID4gVEVTVDogdmxhbl9maWx0ZXJpbmc9MCBicmlkZ2U6IE11bHRpY2FzdCBJUHY2
IHRvIGpvaW5lZCBncm91cMKgwqDCoMKgwqDCoCBbRkFJTF0NCj4gPiDCoMKgwqDCoMKgwqDCoMKg
wqAgcmVjZXB0aW9uIGZhaWxlZA0KPiA+IFRFU1Q6IHZsYW5fZmlsdGVyaW5nPTEgYnJpZGdlOiBV
bmljYXN0IElQdjQgdG8gcHJpbWFyeSBNQUMgYWRkcmVzc8KgwqAgW0ZBSUxdDQo+ID4gwqDCoMKg
wqDCoMKgwqDCoMKgIHJlY2VwdGlvbiBmYWlsZWQNCj4gPiBURVNUOiBWTEFOIG92ZXIgdmxhbl9m
aWx0ZXJpbmc9MCBicmlkZ2VkIHBvcnQ6IFVuaWNhc3QgSVB2NCB0byBwcmltYXJ5IE1BQyBhZGRy
ZXNzwqDCoCBbRkFJTF0NCj4gPiDCoMKgwqDCoMKgwqDCoMKgwqAgcmVjZXB0aW9uIGZhaWxlZA0K
PiA+IFRFU1Q6IFZMQU4gb3ZlciB2bGFuX2ZpbHRlcmluZz0xIGJyaWRnZWQgcG9ydDogVW5pY2Fz
dCBJUHY0IHRvIHByaW1hcnkgTUFDIGFkZHJlc3PCoMKgIFtGQUlMXQ0KPiA+IMKgwqDCoMKgwqDC
oMKgwqDCoCByZWNlcHRpb24gZmFpbGVkDQo+ID4gVEVTVDogVkxBTiBvdmVyIHZsYW5fZmlsdGVy
aW5nPTAgYnJpZGdlOiBVbmljYXN0IElQdjQgdG8gcHJpbWFyeSBNQUMgYWRkcmVzc8KgwqAgW0ZB
SUxdDQo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgIHJlY2VwdGlvbiBmYWlsZWQNCj4gPiBURVNUOiBW
TEFOIG92ZXIgdmxhbl9maWx0ZXJpbmc9MCBicmlkZ2U6IE11bHRpY2FzdCBJUHY0IHRvIGpvaW5l
ZCBncm91cMKgwqAgW0ZBSUxdDQo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgIHJlY2VwdGlvbiBmYWls
ZWQNCj4gPiBURVNUOiBWTEFOIG92ZXIgdmxhbl9maWx0ZXJpbmc9MCBicmlkZ2U6IE11bHRpY2Fz
dCBJUHY2IHRvIGpvaW5lZCBncm91cMKgwqAgW0ZBSUxdDQo+ID4gwqDCoMKgwqDCoMKgwqDCoMKg
IHJlY2VwdGlvbiBmYWlsZWQNCj4gPiBURVNUOiBWTEFOIG92ZXIgdmxhbl9maWx0ZXJpbmc9MSBi
cmlkZ2U6IFVuaWNhc3QgSVB2NCB0byBwcmltYXJ5IE1BQyBhZGRyZXNzwqDCoCBbRkFJTF0NCj4g
PiDCoMKgwqDCoMKgwqDCoMKgwqAgcmVjZXB0aW9uIGZhaWxlZA0KPiA+IA0KPiA+IFRlc3Qgc2V0
dXAgaXMgTEFOOTMwMyBjb25uZWN0ZWQgd2l0aCBpdHMgQ1BVIHBvcnQgdG8gb25lIG9mIHRoZSBj
cHN3X25ldyBwb3J0cywNCj4gPiB3aGlsZSB0aGUgb3RoZXIgY3Bzd19uZXcgcG9ydCBpcyBkaXNh
YmxlZC4NCj4gDQo+IFRoYW5rIHlvdSBmb3IgdGhlIGRldGFpbHMuIFRoZSB1c2FnZSBvZiBBTEUg
QnlwYXNzIGluIHRoaXMgcGF0Y2ggc2VlbXMgdG8gDQo+IGJlIHRoZSByaWdodCBmaXguDQoNCkkn
bGwgYmUgdGVzdGluZyBzaW1pbGFyIGFwcHJvYWNoIHRvIG15IGxlZ2FjeSBjcHN3IHBhdGNoIFsx
XQ0KYWZ0ZXIgdGhlIFNhc2hpa28gcmV2aWV3IFsyXS4NCg0KWzFdIGh0dHBzOi8vbG9yZS5rZXJu
ZWwub3JnL2FsbC8yMDI2MTIwMzA4MDUxNC41Nzc0MDctMy1hbGV4YW5kZXIuc3ZlcmRsaW5Ac2ll
bWVucy5jb20vDQpbMl0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzE3OTYzNzQ0MTQ3Ni4z
MTQ2LjM0MDE3NTI3ODcxMjk1MTA2QGtlcm5lbC5vcmcvDQoNCi0tIA0KQWxleGFuZGVyIFN2ZXJk
bGluDQpTaWVtZW5zIEFHDQp3d3cuc2llbWVucy5jb20NCg==
