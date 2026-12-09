Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796801285;
	b=wQJbHdk9D4gffeaC4dI0eunvWo0I0N95yos8sv9gtQk8YxmJ7Kb0AVMFlyFkLkfJ6gQo
	 SOt2kU+qU/pOA3AwREFSkfiLGJq0PQAhA5nnVODwM//6/gUZ6nLI4qphB+HmLf7xe3aI+
	 mtttZwF7tIjSOEwQltvRe67XnB4Qb6TPke/y8i3L88jZ5ltOZT7jlJhBoCsuEY70CQiV8
	 lSrPQXTiBPDs7rc//IysZofNAe6MqJ8uQtHVcdX5AaFRSLn3IA1kcq+xahE7mm92Wvnsc
	 DQfnuSKRR0KmqL3UumQZix/sVyRNItiKP9+WUKOVNdYE4mVHvP7ZucIru/7JvEznTfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801285;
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
	bh=GLKExuwVNdg7K250Ih3Da9qPCOdOt/gFbLdIsHc2RLw=;
	b=xNuAxolGcF9aUgiptobA77d9oRs0cv0ZMZSm9eCHCqUfmbBeZwAIS8QUc+SHS+crRWkl
	 SeYWu83uikdwbUXN9PWgx0sYsY+9U9VBdBfoa+5Y/aSdnEIfBarIRzJNEZdK+YviZLqB4
	 AZ1KBVyqa/ic6JCcOURDDaLTC+EFaq0WaHMMgkVFwBFahM6a0ood4Xi7sQK1iPMxx8zNm
	 hd7pT6Cr6j3fkUGE/GQksKLxgM7cTlL4/HVejfWbhbyV/zXkkMmCb+Lo0THvR/y3IbpV7
	 kyUSr5K3aktZEfE99It0kfZJ1Ki9H+DvH2qrKVWKo7XmvpqFsxf+LNJcgEFCt6tF+Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=oOiysoGq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.20
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013020.outbound.protection.outlook.com [40.107.159.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB131606A32D;
	Wed,  9 Dec 2026 07:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB131606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=oOiysoGq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PLeNvHIK2HJIfjYtpR82Y8xjwtnQ3Ilkqggg3XJ3v1UKluArKrVRKmeVwjdMZ57QdWXTkEfIfDfw+rYx0OChc5kJMX61/CuHQWwnb7PqPmzdNK2fBH7PfaYkD2ILZjgn6/aGy5HeuUkUC+GZJAz6/qR1zRay12A7suqd/KCRSzdXh52zX3fXeJ09mws3in/kVceHjicAnSc1gkc7VJziSB/bIMChBp4ad9QCsR/gCYiZem8jQnItoWf0pDa6bw7SpsK/ExKPoG1mQ1svKi35j4oQjZPzgemQCLj2kV7NGr6RgCPK8eGl2maRJXFFrZIYB/ugyYBEmQUuAUpIYVzr7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GLKExuwVNdg7K250Ih3Da9qPCOdOt/gFbLdIsHc2RLw=;
 b=VfSeTLbFPZFq3wBYqhcnvLAkt5W6T9/1RUhhaT6nP3yXRcx8Xb5m9NBlNMYuTfuDsX5whumPk90sSKJ+XdvEmjTLtarLsfxCH7gLMqPk/dhKkjfppMSD53OH+qEj4A++Ryan7kWIjAZ/HtTWkwlDhW8L/pv2Qa6a1m0UMvhrZf+qdWEDo/Xir9L2O6v9AvSEoDWE1Kr9Y+0O382DoaBuibS7zSpWGUug9K0ANCwQkzDhjRsjpPm5goTNsdDeldvB1qFPSIDBEQGdyWdlZAS/Svp2Ja+eqtI44OAbY1DLYM9JUSD8+vBW+5Q3HB405C6B1SX13TPnH9Lm8hMYD7FkQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GLKExuwVNdg7K250Ih3Da9qPCOdOt/gFbLdIsHc2RLw=;
 b=oOiysoGqZIseM4XjVmVw1UGQ0/DkAfJPirnk/6we4p6Srbqq7ctyJDsH6waN9z3d1D8YmE2GwhRMA4u5T+TGPas/W7bIJWjzQnmDRBpWKLDVOxatzBu3tSikihLASnBfpAQgmMlsgx4KlO4o7V73SVqjhD38PFDNiYkF8rzzPSxF9uI1NZHIxQ2mBKICnHsYQkdyGX6WSrdnSJKsUzYMT2AV9JIwyOqmHx3OqLILS0tRzf3zAO3K+KiRAKY9Bvi3UMGdPj6u22g+tKIFQ2RDbH1HOcov8itEQXV8FuaV5l8p5CNplEO9QX+fjCIqLU8wlO0ULnKg3lwhwdkt4BuTiQ==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by GV2PR10MB6429.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 07:27:59 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.000; Wed, 9 Dec 2026
 07:27:59 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "diogo.ivo@bootlin.com" <diogo.ivo@bootlin.com>
CC: "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"thomas.petazzoni@bootlin.com" <thomas.petazzoni@bootlin.com>,
	"linux-watchdog@vger.kernel.org" <linux-watchdog@vger.kernel.org>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>
Subject: Re: [PATCH 2/3] watchdog: omap: Add support for reading boot status
Thread-Topic: [PATCH 2/3] watchdog: omap: Add support for reading boot status
Thread-Index: AQHdhkrmUUP1Jpmf7kaFOtz6J66lXbdUUQoA
Date: Wed, 9 Dec 2026 07:27:59 +0000
Message-ID: <831543311aec2403029f18e20515e852fcdb41ba.camel@siemens.com>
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
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|GV2PR10MB6429:EE_
x-ms-publictraffictype: Email
client-request-id: 91ebda8c-d1fe-493f-89cc-f15372fa26a3
request-id: c9cc91b7-88ab-400d-be6d-08df55c5f3d9
x-ms-office365-filtering-correlation-id: c9cc91b7-88ab-400d-be6d-08df55c5f3d9
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|55112099003|18002099003|22082099003|38070700021|10067099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 6LzePI9bx4l3MVXLxWD88N+b0D2pHM2DH/0aWfUo2ZNvO0Ml21g44EYJO2LWLR2a4bFDw/uhmUxi2q6MGJenRhn1MF9tMxFB3jotK4tqyNif7WbdwYNcqw0fV3QgZiFiUroedwUVs3Iy76hL05t847s28z8EOzIi2SOEkYdcnZe855qsyR3f/lnTV038mE1dXpOhH9AE8v6WXdGsQHeEquEwpW/dc/inVd/a+1oWaLH06NdhybyHCKbYWu6Q56xsoEJriO7mSWluOFcZlHMwVl1+wOq0cudFL/cXSxR0QWN8Ajiw55y+mRjoTPhpwMXWRfebAK/br+dXIU2gNP0qrw89p/DLsQkzS031PtGs8AXWmYgLv30lxchH21aI6O2B8Ejuw+tTISWlGyo7ZDUCpIHRL2ukiDcKCk/1Qar+LB00vByfKAgpvaM3Ju+tli7uqziV+VZZFkanczirSU2KHBr9WcniwLvHawptKNcHaXnRSupH1ucuqC8LuCtGsvglDsYuuW/hQ9Cj2oMx1It+1izMw0GseKC3mDHuGjsQtvkZNuIUcreTmelhI7tqhfdU8n7MTmdLvtpW9WEls+cIEbLxm10hIEaqU0gNvhRhzuaDsCQu/BT5WdkQ4MvXYUG0hjJzjeebd4g0uCdG9i907DlDs9QJDGP+h3vPwOsz1sQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(55112099003)(18002099003)(22082099003)(38070700021)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?THBRSUdVNjlSMlkxWkhlQmUvU3JUQ1dFV3EvWHFVeit0UGhvbHI4N2EwQU5V?=
 =?utf-8?B?aGdtSnlHMkZOS2JxQUhGUzhkZnRudG0weDlSc3pMSFFaZ3pBNEpzY2kwdlpJ?=
 =?utf-8?B?SitIdEZ3TjYrQ1UrNlJYd0ZWZDJHOTBHVGR3bmhEYWNsOUx1OTlJdktmcEpO?=
 =?utf-8?B?YUM4ZWUyZXJtbS9TTEEwdVBGb1dTMHhyNWpyOFJab0U5c0M0d04xNFNHU2ZQ?=
 =?utf-8?B?aFp0VVJ5bGM4cCtCazFSWWJGOXZUZXh4cC9mN0lqY3RFTzRtdkpuUVRJOHRH?=
 =?utf-8?B?czNRTERha0czSFV4V3BramhHdHRFMEJIbW1FejZ0R3VoYmRiTVhwQmVpazN6?=
 =?utf-8?B?aURxT0U0dWhoTkIxcTh2R0Roc1V4TnlBK29Xa2NhTzdSL0w3Q0trcnJrS1cy?=
 =?utf-8?B?TXphOEVYTW9PdXhmbitKbU4zaVpMVTBpanZIalNNN3E2dWtqODE5bFAvVWxy?=
 =?utf-8?B?Y2xld3FERkdENUxKSEIrRjY4N2JCVEdiaVNFTE1MbTYwQUFyU1hKUTBTakJ3?=
 =?utf-8?B?ZXZ4RkNuTmoxL25tZk5CQy9rUDBibTlJUUhGVE9NQTIxSzdtYkFRS25sQUZI?=
 =?utf-8?B?dTVMcUpOMW82SmQrcGx6V25IeWgzV0prQmZrQldURnl3VXhOSnlEZVJmd2gw?=
 =?utf-8?B?YXdjT3dMR0gyM1pFKytJYVpxUThQSGFpNkxvbWd1dkZ5N0wrYUxVaHFpSEd1?=
 =?utf-8?B?c0xYbUhOd01obEpBMlQ0Z0RaSktGS2dYUGFvSkl0bjZ2emo2Smo0MWM2NGhW?=
 =?utf-8?B?MkJIQzFHVnlNcUlmNTc5VGh2U1ZwNjZCVW1TWXB4bTNUUTArUGRVN0JvclVt?=
 =?utf-8?B?aE5FVTNGc3dhTVRuQ3F2aFRtK0RISGkyWTVFVWRGQUNsQkEzWGJnalhSMyth?=
 =?utf-8?B?azNpRnZXeGQ3eHp6ZUpLWmtuNHc4QUFkMWdHUFBYQzhIbmRhTmNmOUVzZXZ0?=
 =?utf-8?B?SGxwandnK3RoMXp1YTgzYzFocDlqa0RORFY3T2s5UVgydVFESjRMT1lSeGE2?=
 =?utf-8?B?amVpR1Zqa0NJc2U5M3M5VW1XS01nNzgvTlRxTTV0aWRRNVhFQjBHZ01MNDdQ?=
 =?utf-8?B?YThQOWxROFhuUytTZE5LKzREOWJJUDNscEJuQVNjM0x0ditNc1I4dzFERzRn?=
 =?utf-8?B?Wmlyb0JDYTRHdzdQeGt3UlNONmJhdEJPTWpWWG4yVndEMEQyUWplZDIyOTUy?=
 =?utf-8?B?aDVOaHAvM0s5K3hNNUdOb2RURHdvaG1id1RTR2M0WWhXbU9PRUZqTnMxUXQz?=
 =?utf-8?B?L1EzQ2dTUHJQVDJKVkVTaEsrOHJ2TGRVVXZDOXVCanZ2eEhuVUM4U04xVVYz?=
 =?utf-8?B?eDdrVWkrYmdHTDc3TFRzYVJKdW9yN25IYmtIMzJEMmZobU1xWHhNUkJPWS9X?=
 =?utf-8?B?a1dteS9lOFdLeSs2R1Q2NlFzQWNQZGF3TndHLzBEQmxCTGpTclArTW5TeTJE?=
 =?utf-8?B?ckZsbVprSklmQWxzSUJyc1A5QUkxMmJKNlprQ0QyTUdZeDZFeHprdjlXNTIr?=
 =?utf-8?B?eDR6UHFPM0JQUCtESlRJODZnQzhvTlBEOStEN2EyU1ZxYWFEakFsSFJvbVlG?=
 =?utf-8?B?L0xvY0FUVWswN01zY3J3Nk5WN0JmQ3NKZFVTNkhtNzJOOS9mbG9UU25sNElG?=
 =?utf-8?B?QVBQdWwzOTBkM1d3dmFrSnJjVkU3aUtlQno0RnlRKzlBVGdjRzJLbWhLdW1t?=
 =?utf-8?B?eUtTcG1FN0E5SU1jZW51QUs0a2xBbXpyVnMybGZmS3RBV1ZhaUZUcjhoNmMx?=
 =?utf-8?B?RVpuZlM0NVRqSnBpcmVYZzNTa2lHdVhQdXl4K1JvNzVuVEU3SjdnTGo0MnpN?=
 =?utf-8?B?TjJPM0pXQ2FBWEVNci96TTQ2eEd1NEw0WlR0MmFZSHIvY0ZST3ZzeStBSVVs?=
 =?utf-8?B?eVNvWXN5UzhwWkdaVmJ1dnVQT2NQb1pwVnNxby9WaGYrM1RuS2sybDRmRWh3?=
 =?utf-8?B?dVNRZDhHczVqeW9RVDU1VThHMjdaM3Fjb1lZOGxEMmZDa1R3cDdKK01LUk16?=
 =?utf-8?B?KzNyckhZZ3ArWlFhdUNDYmlFcXIrYnhIM2haUVNlTU9qdmFzUy9KQWdzU0xG?=
 =?utf-8?B?eGI2dVBpQWVzMkFzWFlNQ0U3WXZhSWlMSnEwWWU3MHptTzdtZDZYK1FkSzVS?=
 =?utf-8?B?OUFUbldubEhJeDgxNzZYVHZSeUFsMzlWM1dtdUY5ajV1ZVJXcDhIcDNpc3JK?=
 =?utf-8?B?RThFTEFDL1V3UGdRbEF1Nm4zeFEyRFUrR0cyR2Uxbk5IUWRJSXVVOWZieUVp?=
 =?utf-8?B?QjlrWENmaHEzdkxCay9ZSkdMUzcydEtvMjc0WnJlUVZtWmJuNlpQSlFqWEU5?=
 =?utf-8?B?TnBPZnVZYmw1elFGbHlWRTcwcjk1eW5kaXJSbXd4WFpIQWpBNVRmU096a094?=
 =?utf-8?Q?wg2SL5bYlAwTGZKo=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <6C1DD4133D903E4B96C7C6BD1C550F3D@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c9cc91b7-88ab-400d-be6d-08df55c5f3d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 07:27:59.6861
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4Cw+9ioHRyfB3MFaQPoQm0o6FulYGDGbJ2CgKzHmZ0P5TW2KOHyI7MXC21w/LcUAZtrvSM4tyRwnP6aYcdPW00SPLTdCIVhS7p/hNgdAEtE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6429

SGkgRGlvZ28hDQoNCk9uIE1vbiwgMjAyNi0xMi0wNyBhdCAxNDowMCArMDEwMCwgQWxleGFuZGVy
IFN2ZXJkbGluIHdyb3RlOg0KPiA+ICtzdGF0aWMgYm9vbCBvbWFwX3dkdF9pc19ydW5uaW5nKHN0
cnVjdCBvbWFwX3dkdF9kZXYgKndkZXYpDQo+ID4gK3sNCj4gPiArCXVuc2lnbmVkIGxvbmcgcGVy
aW9kX3VzID0gVVNFQ19QRVJfU0VDIC8gUkFURV8zMks7DQo+ID4gKwl2b2lkIF9faW9tZW0gKmJh
c2UgPSB3ZGV2LT5iYXNlOw0KPiA+ICsJdTMyIHZhbHVlOw0KPiA+ICsNCj4gPiArCXZhbHVlID0g
cmVhZGxfcmVsYXhlZChiYXNlICsgT01BUF9XQVRDSERPR19DUlIpOw0KPiA+ICsNCj4gPiArCS8q
IEdpdmUgdGhlIHdhdGNoZG9nIHNvbWUgdGltZSB0byBjb3VudCBpZiBpdCdzIG9uICovDQo+ID4g
Kwl1c2xlZXBfcmFuZ2UocGVyaW9kX3VzICogMTAsIHBlcmlvZF91cyAqIDExKTsNCj4gPiArDQo+
ID4gKwlyZXR1cm4gcmVhZGxfcmVsYXhlZChiYXNlICsgT01BUF9XQVRDSERPR19DUlIpICE9IHZh
bHVlOw0KPiANCj4gV2hpbGUgdGhlIGFib3ZlIHdvcmtzIHRvZGF5LCBpdCBsb29rcyBhIGJpdCBm
cmFnaWxlIHRvIG1lDQo+IGJlY2F1c2UgaXQgcmVsaWVzIG9uIHRoZSBXRFQgYmVpbmcgY2xvY2tl
ZCBieSB1bmRpdmlkZWQgMzJrSHosDQo+IHdoaWNoIHN5c3RlbSBkZXNpZ25lcnMgbWlnaHQgd2Fu
dCB0byBjaGFuZ2UuDQo+IA0KPiBBIGNvZGUgc2ltaWxhciB0bzoNCj4gDQo+IMKgwqDCoCB3aGls
ZSAocmVhZGxfcmVsYXhlZChiYXNlICsgT01BUF9XQVRDSERPR19XUFMpICYgQklUKDQpKQkvKiBX
X1BFTkRfV1NQUiAqLw0KPiDCoMKgwqDCoMKgwqDCoCBjcHVfcmVsYXgoKTsNCg0KQXMgaXQncyBv
dXIgZmlyc3QgY29udGFjdCB3aXRoIHRoaXMgSFcgYmxvY2sgaW4gc3RhcnR1cCwgbWF5YmUgaXQN
CmRlc2VydmVzIGEgcmVhZF9wb2xsX3RpbWVvdXQoKSB3aXRoIGVycm9yIGNoZWNrIGFuZCBldmVu
dHVhbGx5IGENCmJhaWwgb3V0Li4uDQoNCj4gwqDCoMKgIHJldHVybiByZWFkbF9yZWxheGVkKGJh
c2UgKyBPTUFQX1dBVENIRE9HX1NQUikgIT0gMHg1NTU1Ow0KPiANCj4gLi4uIG1pZ2h0IGJlIGJv
dCBpbmRlcGVuZGVudCBmcm9tIHRoZSBjbG9jayBhbmQgcmVkdWNlIHRoZQ0KPiBkZWxheSBpbiBi
b290IHRvIG1pbmltdW0uDQo+IA0KPiAoIiE9IDB4NTU1NSIgcmF0aGVyIHRoYW4gIj09IDB4NDQ0
NCIgY292ZXJzIHRoZSBvdXQtb2YtcmVzZXQgc3RhdGU6DQo+IFdTUFIgcmVhZHMgMCB0aGVyZSB3
aGlsZSB0aGUgY291bnRlciBydW5zKQ0KDQotLSANCkFsZXhhbmRlciBTdmVyZGxpbg0KU2llbWVu
cyBBRw0Kd3d3LnNpZW1lbnMuY29tDQo=
