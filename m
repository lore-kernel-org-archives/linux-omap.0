Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819509;
	b=M3lGgYWKIGBFLUaUq9HQbx2EyEgZagy8yNlFgSI8AkkANKMVzD4OCfRz8AgEex/lecfa
	 jRcYaonowMuCmKAz/WjF2VNx67kG4BTCTVU4qOLhaLqLLZjOwON+rXOF3o6n7yTveU83H
	 0cmBtKrupq0n5pbo23FUbQ48IgsseCHGxtaRC5x2GoFsjT88s13G4HV6+sq4nWaiV/mZ1
	 TcsaYB92IJV2PErWeVhi4FRoA9CgbcOGfcZlusXtzZvZC3N/RmBaLmoch8r+cHZVwdUv0
	 jBYox+qW1ypo+AruWUA2R3nVMC46tJ/f3KthFCvK9BuZxpLD+owZIAt/yVBfuyEYHgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819509;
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
	bh=WxELZ7CDJGmGfgewgxfpvwCEzdM9LLWNoXzOZwg/6Ws=;
	b=rVDGDsckcIx7mNcXWifwab32tf5t4XuhbhfDVRsQDwb2fTU+L3UnW6oyuVZoIy63uTp4
	 Ea4aCoG80F1WY9w5dL7if+vKOeVtk+MnUpPX3WAOYPsThrpTQ6LwfMLalnuOYMBPeWo9K
	 sPUfSArGliZxaFyoglbyZ/uQsXsw2hqN61LWGvzSgQ+kttN+FSTpmCwcXFWxHVQ0muo9W
	 RqeExlNeJsNZFGylsGLmmHVu9e9qOviukvmXZjqrh4FhGGHFk5etLEE6jHayDrjfUUZYj
	 PsT6bSKTrbS/Ia9xr+LmIRojUOSZKfewcHIf6EniIi0NwMkRrkSOTYNM7kfxecoyNgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ySINZ+0v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.56
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011056.outbound.protection.outlook.com [52.101.65.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C97606A31D;
	Wed,  9 Dec 2026 12:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=ySINZ+0v
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QW7rj0oAmkpYrGqeXxv4hMZBS63gS2NkfyztUwoFnUrpFouU/P9BByYHHShTSEVY+MLFw49r+lwDCUDCKw/11uQRgqNCs5jMBnOdY9EYPYgtDz3RkE861mxNJhT3cwKJ6SsAfQxHh6IOZsY/YE+bHYjKzzrpqDWNlfc2A0+z87FErg1UqSoJ/iH34lTIzzpeMO2NHJDIrau2u2osvuCfxQeTmehbDE579GpLXLGgMQyNzkjLQ2YQKeIT7BpOebR2RSzjNGE6pV1Y2/ueUDS19br2klIx/kGTJ9h7TIq9wMiog8K+kVIi/0QiANyKomjl4ut0WDtTIGj9j32QZ453zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WxELZ7CDJGmGfgewgxfpvwCEzdM9LLWNoXzOZwg/6Ws=;
 b=G/ay6YQmBoQjG/tFqdX5hjZ1SgzDTS5nZIyuONmEXP5HFA4b52lG3cbm9/WBOWs86ezdxKEU25ZYRtvcBqSZeBkC36fdo5G6QXYihnUcoF10sZ6wuMqWttcqG/I9EbcdPxq1f4cK/Z7jTTUsuMCBr8KYQD7bSszsScnRVK8x2Lds5SjJqr9A3BoOSO/YWGzJKBV8Oq7nnpfJv6pY6z8CWTOjAW4p3axmzVWBEDPEkUJEXgc4/9MR+PXSVWSFJXQ7FGwk3qFyJ3EUQP2ORrcIzXZidN4M0TkACBYOtUb7NwGZuhQvXQjeM48qDtIztSZ9fT5xua+gBtHfhcz3qp5vyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WxELZ7CDJGmGfgewgxfpvwCEzdM9LLWNoXzOZwg/6Ws=;
 b=ySINZ+0vGD/ajIN/EOxmNUCpeSajSjawbMS1jzSqcn/OoxZf/1kD8uEuy2plUyicJgZmdjQHQOloS40U6XbW1sif6YBeRAqxEZBRSBLsPn3QTlVaPNboWUbpMHOBeQuvxx0loeBM7SSeQTlk/MbWwbA6/hOQ7qqoPIhje9c7HozJuQiW+c6K9rYaM2n4935rASWR7467HXbsDBcb0M42bWv5jXSA35zD3u3e3+oRAnkWNTZWwRE04vJzw3cjYBE8/pfrAVQqchDt4yhUjDUp99ihfRpXwMGwHDBZTAT+KpyTazg/3KsbNSeFoC9HUEgpYFOTbo+OOK0mlEYNsBbTkg==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by AMBPR10MB9731.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 12:31:46 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.000; Wed, 9 Dec 2026
 12:31:46 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "linux-gpio@vger.kernel.org" <linux-gpio@vger.kernel.org>,
	"lee@kernel.org" <lee@kernel.org>, "haojian.zhuang@linaro.org"
	<haojian.zhuang@linaro.org>, "tony@atomide.com" <tony@atomide.com>,
	"alex@sverdlin.org" <alex@sverdlin.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-omap@vger.kernel.org"
	<linux-omap@vger.kernel.org>, "andy.shevchenko@gmail.com"
	<andy.shevchenko@gmail.com>, "linusw@kernel.org" <linusw@kernel.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"bartosz.golaszewski@oss.qualcomm.com" <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v2 03/11] pinctrl: single: Protect group and function
 updates with pctldev->mutex
Thread-Topic: [PATCH v2 03/11] pinctrl: single: Protect group and function
 updates with pctldev->mutex
Thread-Index: AQHdh7q6IGYErA2Q5UyfwoGIIgytfLdUowUA
Date: Wed, 9 Dec 2026 12:31:46 +0000
Message-ID: <d1d45b58558094043f273119a6211022c36cf925.camel@siemens.com>
References: <20261208153145.1241156-1-lee@kernel.org>
	 <20261208153145.1241156-4-lee@kernel.org>
In-Reply-To: <20261208153145.1241156-4-lee@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|AMBPR10MB9731:EE_
x-ms-publictraffictype: Email
client-request-id: 1b0a0da0-00bf-4d28-9915-c0cb7739f1d5
request-id: 85459a90-df68-40dd-a887-08df55f06398
x-ms-office365-filtering-correlation-id: 85459a90-df68-40dd-a887-08df55f06398
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|366016|1800799024|376014|23010399003|55112099003|38070700021|10067099003|56012099006|261009223027099003|261102123227099003|261026121527099003|261028144727099003|261021123027099003|261026140227099003|261022105027099003|261021121427099003|22082099003|18002099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info:
 keQiyHI8w9Qc1mELDjMQlw0jEhUHIfo/pM0FDZtZLzGNH462JEb0WrGGaudo975uhyAOuP1xf4r1BLsCJhfealx3OPqzy+Lm/AEIOX+yM7JzbmSae+S880S5GLeqwh0TkZKlapdKH+w8sk4FqdSb4xb6sbgQ7leTj+Tnxd+kZ0cM5IH4pxWeDsTuroCD2d0VnjjzRfFqCJDbh/LT5+xLXpsF+MMMLNmorL+vhQmfdlcxT8ugcWXz1fkH2vaJn4sEFwVkQ+OLuq5yozvhveufi+05kmduGzKGxJ3Bdp4aRPNg2OIungbPUlv5/S73bd6CQlh5dNPv8nplWZUG+PwdLlzjpIn6+GWLOiWTAMrhNJqCMau1Lsq8td5fMWMOBXbuU0BcfF6vXTgKzlj94Qzd8b05iNtiBhpZ6pq1HTzA6LzuraExAK58Hj+LoOYglAY6Ff6yR/o3tKYQIhqQMndnYS8S2ozcNgdmBXSGnrzBYIQwygPD7bwWLwib9OXW2qTMxtdtVjTT81KVFH2k2bssqInHGAAo2dYTK+VmqKbowMgBx0qMWdwuB2vL61+/WoHo4XSJosH0FFxb0HB8dYqvBjraes+/4S30wZUcLQyScGkg/GFFZTVnBEEZ7yjfn76qtkVSJjdTL9atPbYT0vlN9nHbGd15X4XgfztpDzc3ZzY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(1800799024)(376014)(23010399003)(55112099003)(38070700021)(10067099003)(56012099006)(261009223027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022105027099003)(261021121427099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dEEyenA2RUh5QnY2aUFNdjRCR1RweE5GQ1J6VVJHK29FOWw5MmdaMnZleG1E?=
 =?utf-8?B?Qjdic3VUZ2pxV0RYTy8xdVcxMkpERy8valFCV0U0Qkg2WnFrMXJxRUZVZ0RX?=
 =?utf-8?B?THdBRmRDOFcrRm4wekRXWlJnR3JhZXdwM1Z6NW5TTlBQLzl6cXpBeHNwaHVj?=
 =?utf-8?B?dE1ZWUlUSENZUGFSa2daMGFIMWpkOEJqaGNKQkIvUlVDZWhqUVNXZG9hUm5I?=
 =?utf-8?B?UmJPcDRHdkhuQkIvaE8xREMzN1cxTmRma2JRVDlBbzhyOC8wa3IwNnZYQmVj?=
 =?utf-8?B?dTduSXVkbkZWOGZpYWNWTnFwbUpaRWQ4R2E2WDdTNnlkVTNvV25aWll3czNn?=
 =?utf-8?B?cEJtcFVld2Jid3BZamJmdWVpUGlwbHM1aExBRkJabnE4eUNIMXlqWDhjenBE?=
 =?utf-8?B?cGRYaHpCc1JWeWJ2TXRNTldFUGpBb2dvWUxDQmFqUDZUYUpMNkk0VWgxQ2pL?=
 =?utf-8?B?RXRrSm00azdsYmppanh1WWZpYldTT3lzTFpBYzRKOGhGY1RNa3cvL2dwcVI3?=
 =?utf-8?B?a2sxYUFoeVlHSThheXRIREU1REFVU0lJbVBtYVNEVTJSSStmVlFONm1TVitR?=
 =?utf-8?B?c29OZXV6YUcvWkZaQ3NaUDJSYWhNZ1dxMHBGcm92SXRLU3hIbHhhaE5PRWhS?=
 =?utf-8?B?akdBVWplNHVOUUdvWTBOT3JSTjRnUXN6T3BuTCtLcDNjN2hZQ3hER2cyYjE3?=
 =?utf-8?B?U3RKZ0VsdW9RbG1yWmRsWm1lbmo4blk3c3ZtU3hPT2hDSU8yL1h6SmdRYWZs?=
 =?utf-8?B?aTVSMUR6VXYvY2xvS3FrVzZLTld1dDVFejJjU3g3Z1l6cDg4UGJ1VEV0RFNN?=
 =?utf-8?B?YUNFbDFoTlpCRHpjdkFvSXNlM0ZZQkVNZEg4bEsrT3F1L0NBSlh6ZzkwK1F1?=
 =?utf-8?B?L3VmOGtPckVoOTh1N0xMeUNadThHRVpSSmxqaUp1WEE1ZEZmT1I2SHBhZEJL?=
 =?utf-8?B?cDlGc3BZRkZicSsvSjlUMEpPdERnTStYbW9qa0xJMEdTMEZHNzFHTnpzZmcx?=
 =?utf-8?B?dS82RmJLSHZINE94ck9qSUl2UjV3RUwvMElKOW5XSXVsQVZOU1hnRm5PekZT?=
 =?utf-8?B?cVVQamFaVkdMYTV2OG5paUg4MmR1MXM4WGhoTkZRNDJ5WmRiZzQrd2RTbWhK?=
 =?utf-8?B?VHF3WHZKcmtZSkZLQXhCbGlHY2VRem5IRlZtQlNmM0FNVTBqMEFpMENJdkVx?=
 =?utf-8?B?N1hqd2ZtTzduMjJxcktoUlBQWUN0NzhuL3l1NXJoUVBWcGxGOWVoRHo0VU9D?=
 =?utf-8?B?bUliVlhzcGVvL1NlMGtVT3dnUFBKdzN5c0NSM3ErU0owWlY2aFpuRkphRTNi?=
 =?utf-8?B?TmhFcHplTHlsMy8xTEQ4Tk9PUDZEajhqaXExSzdacnh4N21rdkljdEJhRHlQ?=
 =?utf-8?B?aFhMT2Vtc3lHT3pPUmVQVUl6NHdPWmIxT2ZJWTlzdHhnZkNLcWpFNFI2Mm9z?=
 =?utf-8?B?amQ0M3E5YmRJRVZEaGg4UG51WjYyWVQxZ1VaTEMyeHc3NU10M2ZlSVNYbUsy?=
 =?utf-8?B?SkxrclRKeDdvdEdKNXJEK3YwOW5iWVd0Z3ZUYWxQc1dIWFU2ajNYSmN4OGhR?=
 =?utf-8?B?TUcvZ05nbVQ1bWgrVmpZbTRiQzhOMFdvTWgxNFlrVjVabFVSVGwvYXJ1QXgy?=
 =?utf-8?B?K2xMd2Jzd1BKK0s0UXA1bHRZT3F6L1FVR0lLM3cvVkFEdzFzRkp1VHR3bWUy?=
 =?utf-8?B?TFhzUWwrZW1KL0lyUkRTSUlJOGpzTUx3engrbTBrdkQyQnRyRHdLbnl4WlEv?=
 =?utf-8?B?VEh6YmgwZFkxWitTQiszVmtpUTk1ckttZzdtRk0zZEhySENya3R6ODJ6bzhX?=
 =?utf-8?B?d3ZtajRkWkQwSzRrUGNZWjd0Y3VkeHFhM0Z6Mm9LS3NUUDFUOUNvK2dKZkVJ?=
 =?utf-8?B?Q2dMTFBCMGpOWDRDclo1RG9QVU96RTV1RFpxNzM2L24xQ1c4T3MwcmhNd0hV?=
 =?utf-8?B?QTdpeExZTlM3TkNVZDY0ajQ4QXYrYmk0cjVDQ1R2RVp1R0txZ1JQVTV5dG5P?=
 =?utf-8?B?RUg2QlQxSGZOQWp0amp0SWhleFJRNmJrYXZpRjBRaytHUEtTbmlOdjBFYVdG?=
 =?utf-8?B?bkY2YXNhaFJJaTQ3NGwyUkJuOEYzLzRKY1R4QUZaNm9qMUJhQ3h0dDdVZG8z?=
 =?utf-8?B?cU5JZHhFVU52OEN4aGgwUkJhZEgxSm0zeWpFZ3h1czJoeGNGZWw3WGljaHNL?=
 =?utf-8?B?WWZod2pvMUowdVE5S3o5OXJVZWt5OHRUSDJjRGIzS2xWQ2JxM2tWekN2UU40?=
 =?utf-8?B?UWsrQXpVU2Ywc3hFRWZzcVRROW1adnRnVVlCVDQvb1VtNXpuOTY3SjVEangv?=
 =?utf-8?B?dmhSV09zaWlnaWR4UUlkMGxEemNWN2hyeDRZcWNiUjdEc0xtUHVCSTJzQzQ0?=
 =?utf-8?Q?oQupETZzBd9EEqQY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <24031C40602E1A4AAB35E83B495655D4@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 85459a90-df68-40dd-a887-08df55f06398
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 12:31:46.1011
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wYouzuen3uX6g1TGcA/jcZ2ZVTL2zBq9Sxf3CgheYf4Hi+QIDGkqXbYhNyWI547BQmjm+8JEWEYac488O/4GLsO1o8X/6nkaKkXK9TFl+8Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB9731

SGkgTGVlLA0KDQpPbiBUdWUsIDIwMjYtMTItMDggYXQgMTU6MzAgKzAwMDAsIExlZSBKb25lcyB3
cm90ZToNCj4gcGNzX3BhcnNlX29uZV9waW5jdHJsX2VudHJ5KCkgYW5kIHBjc19wYXJzZV9iaXRz
X2luX3BpbmN0cmxfZW50cnkoKQ0KPiBtdXRhdGUgcGNzLT5wY3RsLT5waW5fZnVuY3Rpb25fdHJl
ZSBhbmQgcGNzLT5wY3RsLT5waW5fZ3JvdXBfdHJlZSB2aWENCj4gcGNzX2FkZF9mdW5jdGlvbigp
LCBwaW5jdHJsX2dlbmVyaWNfYWRkX2dyb3VwKCksIGFuZCB0aGVpciByZW1vdmFsDQo+IGhlbHBl
cnMgd2hpbGUgaG9sZGluZyBvbmx5IHRoZSBkcml2ZXItcHJpdmF0ZSBwY3MtPm11dGV4LiAgSG93
ZXZlciwgdGhlDQo+IHBpbmN0cmwgY29yZSBkZWJ1Z2ZzIHJlYWRlcnMgYW5kIHRlYXJkb3duIHBh
dGhzIHRyYXZlcnNlIGFuZCBtb2RpZnkNCj4gdGhvc2UgcmFkaXggdHJlZXMgdW5kZXIgcGN0bGRl
di0+bXV0ZXgsIGxlYXZpbmcgY29uY3VycmVudCByZWFkZXJzIGFuZA0KPiB3cml0ZXJzIHJhY2lu
ZyB3aXRob3V0IGEgc2hhcmVkIGxvY2suDQo+IA0KPiBBY3F1aXJlIHBjcy0+cGN0bC0+bXV0ZXgg
aW5zdGVhZCBvZiBwY3MtPm11dGV4IGluIGJvdGggcGFyc2luZw0KPiBmdW5jdGlvbnMgc28gYWxs
IGdlbmVyaWMgZ3JvdXAgYW5kIGZ1bmN0aW9uIHRyZWUgb3BlcmF0aW9ucyBhcmUNCj4gc2VyaWFs
aXNlZCBhZ2FpbnN0IHRoZSBwaW5jdHJsIGNvcmUuDQoNCndoaWxlIHRoZSBwYXRjaCBpdHNlbGYg
bG9va3MgY29ycmVjdCBpbiB3aGF0IGl0IGNsb3Nlcywgc2VlbXMgdGhhdA0KdGhlcmUgYXJlIHN0
aWxsIG9wZW4gcmFjZXMgbGVmdCBhZnRlcndhcmRzIChjb3JlIHJlYWRlcnMgc3RheSB1bmxvY2tl
ZCk6DQoNCnBpbm11eF9tYXBfdG9fc2V0dGluZygpIGFuZCBwaW5jb25mX21hcF90b19zZXR0aW5n
KCkgdmlhIGFkZF9zZXR0aW5nKCksDQphbmQgcGlubXV4X2VuYWJsZV9zZXR0aW5nKCkgdmlhIHBj
c19zZXRfbXV4KCkuDQoNClRoZXkgY2FuIHN0aWxsIHJ1biBjb25jdXJyZW50bHkgd2l0aCBwY3Nf
cGFyc2VfKigpLCBpbmNsdWRpbmcgdGhlIGVycm9yDQpwYXRocyB0aGF0IGRldm1fa2ZyZWUoKSBh
IGdyb3VwIG9yIGZ1bmN0aW9uIGFub3RoZXIgY29uc3VtZXIgbWF5IGp1c3QNCmhhdmUgbG9va2Vk
IHVwIGJ5IG5hbWUuDQoNCkl0IGRlc2VydmVzIGEgc2VwYXJhdGUgc2VyaWVzLCB0aG91Z2ggKHNl
ZW1zIHRvIGJlIGltcG9zc2libGUgdG8gc29sdmUNCndpdGhpbiB0aGUgZHJpdmVyIG9ubHksIHdp
dGhvdXQgY29yZSBjaGFuZ2VzKS4NCg0KUmV2aWV3ZWQtYnk6IEFsZXhhbmRlciBTdmVyZGxpbiA8
YWxleGFuZGVyLnN2ZXJkbGluQHNpZW1lbnMuY29tPg0KDQpJIGFsc28gcmFuIGl0IG9uIFRJIEFN
NjI1IHdpdGggQ09ORklHX1BST1ZFX0xPQ0tJTkc6DQoNClRlc3RlZC1ieTogQWxleGFuZGVyIFN2
ZXJkbGluIDxhbGV4YW5kZXIuc3ZlcmRsaW5Ac2llbWVucy5jb20+DQoNCj4gRml4ZXM6IGE0YWIx
MDg2MDcyMyAoInBpbmN0cmw6IHNpbmdsZTogRml4IGdyb3VwIGFuZCBmdW5jdGlvbiBzZWxlY3Rv
ciB1c2UiKQ0KPiBDbG9zZXM6IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9idWcvbGludXgtZTMyYjc0
MjYtNDU3NS00MzU0LWEyZmUtNDA5Y2RlMzQ4MGNlDQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwu
b3JnDQo+IFJldmlld2VkLWJ5OiBCYXJ0b3N6IEdvbGFzemV3c2tpIDxiYXJ0b3N6LmdvbGFzemV3
c2tpQG9zcy5xdWFsY29tbS5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IExlZSBKb25lcyA8bGVlQGtl
cm5lbC5vcmc+DQo+IC0tLQ0KPiANCj4gdjEgPT4gdjI6DQo+ICAtIENvbGxlY3QgUmV2aWV3ZWQt
YnkgdGFnIGZyb20gQmFydG9zeiBHb2xhc3pld3NraQ0KPiANCj4gIGRyaXZlcnMvcGluY3RybC9w
aW5jdHJsLXNpbmdsZS5jIHwgMTIgKysrKysrLS0tLS0tDQo+ICAxIGZpbGUgY2hhbmdlZCwgNiBp
bnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMv
cGluY3RybC9waW5jdHJsLXNpbmdsZS5jIGIvZHJpdmVycy9waW5jdHJsL3BpbmN0cmwtc2luZ2xl
LmMNCj4gaW5kZXggZTM1MWNkZjUwNjY5Li42MThmOGZjNmVlNmMgMTAwNjQ0DQo+IC0tLSBhL2Ry
aXZlcnMvcGluY3RybC9waW5jdHJsLXNpbmdsZS5jDQo+ICsrKyBiL2RyaXZlcnMvcGluY3RybC9w
aW5jdHJsLXNpbmdsZS5jDQo+IEBAIC0xMDU5LDcgKzEwNTksNyBAQCBzdGF0aWMgaW50IHBjc19w
YXJzZV9vbmVfcGluY3RybF9lbnRyeShzdHJ1Y3QgcGNzX2RldmljZSAqcGNzLA0KPiAgCX0NCj4g
IA0KPiAgCXBnbmFtZXNbMF0gPSBucC0+bmFtZTsNCj4gLQltdXRleF9sb2NrKCZwY3MtPm11dGV4
KTsNCj4gKwltdXRleF9sb2NrKCZwY3MtPnBjdGwtPm11dGV4KTsNCj4gIAlmc2VsID0gcGNzX2Fk
ZF9mdW5jdGlvbihwY3MsICZmdW5jdGlvbiwgbnAtPm5hbWUsIHZhbHMsIGZvdW5kLA0KPiAgCQkJ
CXBnbmFtZXMsIDEpOw0KPiAgCWlmIChmc2VsIDwgMCkgew0KPiBAQCAtMTEwMiw3ICsxMTAyLDcg
QEAgc3RhdGljIGludCBwY3NfcGFyc2Vfb25lX3BpbmN0cmxfZW50cnkoc3RydWN0IHBjc19kZXZp
Y2UgKnBjcywNCj4gIAkJZGV2bV9rZnJlZShwY3MtPmRldiwgZnVuY3Rpb24pOw0KPiAgCQlkZXZt
X2tmcmVlKHBjcy0+ZGV2LCBwZ25hbWVzKTsNCj4gIAl9DQo+IC0JbXV0ZXhfdW5sb2NrKCZwY3Mt
Pm11dGV4KTsNCj4gKwltdXRleF91bmxvY2soJnBjcy0+cGN0bC0+bXV0ZXgpOw0KPiAgDQo+ICAJ
cmV0dXJuIDA7DQo+ICANCj4gQEAgLTExMTgsNyArMTExOCw3IEBAIHN0YXRpYyBpbnQgcGNzX3Bh
cnNlX29uZV9waW5jdHJsX2VudHJ5KHN0cnVjdCBwY3NfZGV2aWNlICpwY3MsDQo+ICAJaWYgKHBp
bm11eF9nZW5lcmljX2dldF9mdW5jdGlvbihwY3MtPnBjdGwsIGZzZWwpLT5kYXRhID09IGZ1bmN0
aW9uKQ0KPiAgCQlwaW5tdXhfZ2VuZXJpY19yZW1vdmVfZnVuY3Rpb24ocGNzLT5wY3RsLCBmc2Vs
KTsNCj4gIGZyZWVfcGluczoNCj4gLQltdXRleF91bmxvY2soJnBjcy0+bXV0ZXgpOw0KPiArCW11
dGV4X3VubG9jaygmcGNzLT5wY3RsLT5tdXRleCk7DQo+ICAJZGV2bV9rZnJlZShwY3MtPmRldiwg
cGlucyk7DQo+ICANCj4gIGZyZWVfdmFsczoNCj4gQEAgLTEyMjksNyArMTIyOSw3IEBAIHN0YXRp
YyBpbnQgcGNzX3BhcnNlX2JpdHNfaW5fcGluY3RybF9lbnRyeShzdHJ1Y3QgcGNzX2RldmljZSAq
cGNzLA0KPiAgCX0NCj4gIA0KPiAgCXBnbmFtZXNbMF0gPSBucC0+bmFtZTsNCj4gLQltdXRleF9s
b2NrKCZwY3MtPm11dGV4KTsNCj4gKwltdXRleF9sb2NrKCZwY3MtPnBjdGwtPm11dGV4KTsNCj4g
IAlmc2VsID0gcGNzX2FkZF9mdW5jdGlvbihwY3MsICZmdW5jdGlvbiwgbnAtPm5hbWUsIHZhbHMs
IGZvdW5kLA0KPiAgCQkJCXBnbmFtZXMsIDEpOw0KPiAgCWlmIChmc2VsIDwgMCkgew0KPiBAQCAt
MTI1NCw3ICsxMjU0LDcgQEAgc3RhdGljIGludCBwY3NfcGFyc2VfYml0c19pbl9waW5jdHJsX2Vu
dHJ5KHN0cnVjdCBwY3NfZGV2aWNlICpwY3MsDQo+ICAJCWRldm1fa2ZyZWUocGNzLT5kZXYsIGZ1
bmN0aW9uKTsNCj4gIAkJZGV2bV9rZnJlZShwY3MtPmRldiwgcGduYW1lcyk7DQo+ICAJfQ0KPiAt
CW11dGV4X3VubG9jaygmcGNzLT5tdXRleCk7DQo+ICsJbXV0ZXhfdW5sb2NrKCZwY3MtPnBjdGwt
Pm11dGV4KTsNCj4gIA0KPiAgCXJldHVybiAwOw0KPiAgDQo+IEBAIC0xMjYzLDcgKzEyNjMsNyBA
QCBzdGF0aWMgaW50IHBjc19wYXJzZV9iaXRzX2luX3BpbmN0cmxfZW50cnkoc3RydWN0IHBjc19k
ZXZpY2UgKnBjcywNCj4gIAlpZiAocGlubXV4X2dlbmVyaWNfZ2V0X2Z1bmN0aW9uKHBjcy0+cGN0
bCwgZnNlbCktPmRhdGEgPT0gZnVuY3Rpb24pDQo+ICAJCXBpbm11eF9nZW5lcmljX3JlbW92ZV9m
dW5jdGlvbihwY3MtPnBjdGwsIGZzZWwpOw0KPiAgZnJlZV9waW5zOg0KPiAtCW11dGV4X3VubG9j
aygmcGNzLT5tdXRleCk7DQo+ICsJbXV0ZXhfdW5sb2NrKCZwY3MtPnBjdGwtPm11dGV4KTsNCj4g
IAlkZXZtX2tmcmVlKHBjcy0+ZGV2LCBwaW5zKTsNCj4gIA0KPiAgZnJlZV92YWxzOg0KDQotLSAN
CkFsZXhhbmRlciBTdmVyZGxpbg0KU2llbWVucyBBRw0Kd3d3LnNpZW1lbnMuY29tDQo=
