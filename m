Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796890486;
	b=g4GmtzaaecclRSHXSrIpNQSK53G2qzLKf/75wkDEEGgMTDy7656SRENMyw8HUi9XsnaM
	 w2kYzSxUraNRvc+Y+pB0y/Qbm3vG+kS8bQMZ7JOWoBZr5WlGoAS2RjshlibjrznHXkYJ3
	 vkwTHBT9As/Lj8ecQ/MOLa8Dg5QoANa92J8zj6aMDB/kzRul0FWBbEny3RTIpQQbeeBUO
	 wyOULYpUmuKdOfK09x1ry4dXZzbqUaW0KQhBOJtQjLwuLUJQwagUNhMOmikthzQktLq9i
	 ISWmP6/yzMTIrF1g08kS7Sy+07rupoPw/psHXzDHEzfmSfzil5XRQagHMRgtKkASgoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890486;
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
	bh=G496iCm8FfSZzvIrZkLfcOtWvl/QpZIT2IQiXJ8Wmio=;
	b=C0fx24bf/5FGsfy+TivvZbh3gLhYCravD0Krx8JVXbTI3xGw25tUtkamqRi6flQX+Q/x
	 im1oHJEMp53CmWUWZWQstVxu6oB0wQpyRYjnuSOfFOVzLZQ4zoY2UeQcaMXrrDAR1zThm
	 HHIuuH3CLa9vF4gUQt2GTGvdD/r0Ngj4V/X9IKfOhPfH3NlfzGXsGtBGBOJxnBDrlIf/E
	 /8IQG5JPW1pi2Apd6l2LnZ546faED16l4EaENo1+aZXidYhHNLL1ajIiDHm/87dLD8kxt
	 vp8ttwC7VaVfjM7PVgl/BgLTntBtoKZTO7tY/0vZui49bTaSZSrRkoNQGYVPpxUeGFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=rcWH2hJg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.36
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013036.outbound.protection.outlook.com [52.101.72.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCA5606A31A;
	Thu, 10 Dec 2026 08:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=rcWH2hJg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hs+uYJAXAoB1+SNNcUzI3BQ7xHZjdNiQj3GmJwj5K8kr5WmpE5ZODFw/bmYBrvaqRZA/7ny5Dm13hQSqZoGIKLYwo5gzfFeCtyoYnhoJUTmLdNjqgMmdsTJoskJYYqxJKy0QmLVYJrVvFboTVUw9A5zvfjTgPn9Y/HHs9GrMwqFyAxZPxkn+DPRrBs9cgjkNBwcC93ekj682Z7LrTqk0+5npOxFqKy/qpimht7sfcDkDPiv5cLH1/SUl72IQDCOrZZ/8Wi+myq2mMmi0SXhzphRicoJIiYcE7TERLzH3yZRTcHa4e4tY13HoOr9IMhK41B3rfhUrhVqlYi5+IUmHSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G496iCm8FfSZzvIrZkLfcOtWvl/QpZIT2IQiXJ8Wmio=;
 b=m95ZRsvnRRSkDUnaY4p607LjZuHIac+l2IZ9GlK/pcvO87IDvBA4VNH8kHV3CMvQtsjYi5ch6RllTmvVe9BCEM2bLHKXwGmfihoMwV3u2Wb7u80r6b2n1tTpBKbOXxVVDXoAVyX/9PPW2Je89aRgqX3kh9zMvY57jmPbNYPEq4Iajj2HPWd72hT17Kw7vKWyfjmiR2YytqaQAslwInq+XtF3JhO5lH3QxQqp1Psm1zG+FBc4LRyShQxbLcCZ+kLz1CKZmMH3hIyL0bzJB4Iq5qxFKODxTa5gzQEJX9Ayq/3n4VoP9BPzgmP9CnUpOP9qMFwpi/zYDzezQk8il2i1Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G496iCm8FfSZzvIrZkLfcOtWvl/QpZIT2IQiXJ8Wmio=;
 b=rcWH2hJgfrpzho3lSi8V448Q1k3EO6Z6N4gSVN8FQ2lAgghKzB7ZKhe2U+oqBL78fARWn6TJR/Hn4QRD/ljZ0N4t9nWfL8TsTrssNvmdR93aeTHm2FVViWgXLjSZEGBPLK+QEM/hDIJLWC5JJuQV96b+bkLVekBtvIBOpfCGs1eLOkMybkNGLr/iLKtlm6vhpwdf9W+Xe0kS4L7LYQDl7d+Yv8DgeJrTOn39AZRl/Fuh1vP7v8cbLGiP0ZdwTSiFBiDWrBmRFulQ96chiDvCMOcTdMsYy+PY91V0Y2tjqwT4SS1J4Qibm9cC30nB6IZ6LaSm/gdHLAWoKlTJXwfQfA==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by VI1PR10MB3679.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 08:14:42 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 08:14:42 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "manuel.janocha@amperfied.com" <manuel.janocha@amperfied.com>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "kuniyu@google.com"
	<kuniyu@google.com>, "linux-omap@vger.kernel.org"
	<linux-omap@vger.kernel.org>
Subject: Re: [PATCH net v4 1/4] net: netcp: do not disable interrupts in the
 VLAN callbacks
Thread-Topic: [PATCH net v4 1/4] net: netcp: do not disable interrupts in the
 VLAN callbacks
Thread-Index: AQHdh7GJSVQ+lrM0PUmR4V8mupA477dV7Z4A
Date: Thu, 10 Dec 2026 08:14:42 +0000
Message-ID: <dde2883e146a4439b9b72e80ed12a6c6a7c39839.camel@siemens.com>
References: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
	 <20261203-cpsw-ale-lock-v4-1-4ecfbc4bb042@amperfied.com>
In-Reply-To: <20261203-cpsw-ale-lock-v4-1-4ecfbc4bb042@amperfied.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|VI1PR10MB3679:EE_
x-ms-publictraffictype: Email
client-request-id: 46b525ce-78a4-4b55-b950-1d368690ea7b
request-id: db53de93-5feb-4e71-3bf7-08df5695a4b6
x-ms-office365-filtering-correlation-id: db53de93-5feb-4e71-3bf7-08df5695a4b6
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|55112099003|18002099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261021121427099003|261028144727099003|261102123227099003|261021123027099003|56012099006|261009223027099003|5023799004|10067099003|4143699003|11063799006|38070700021|6133799003;
x-microsoft-antispam-message-info:
 25wof0xPKGnJnAXUWN4bkk8QtPF3YjcZ8TlvE+dO+xhwXw79cAuUMJ1N0+njc65M6330ITqvJkHTQJqeYQOMsDYrBPIQo1pVfNRwHLNk0fqyyZN2uX1LgkHPnQ1czS2ASwIEwwW0NMdVZELBFXReLfNL9reHxMkMEe3TGAC+fEuZU5g7jh82C8TgxWp38T4glCtgN7Cg9SI0U38sa+F7NWY47FLmYzhnImOT4SZhMjB0Qjuq43PtcfIYpsGcAxSfOQCFHrisjBMbFrydZjFaSzagPTmzR2sgwTXp3ooEJG3tiImUOPBjRy0maFpnOHcJoKkYoTPCFaag2r6oPgsCnz694MJKqdcGcRXVArryYvu8UsEwDMHxc3CS9sTw5IKLLvX566MwOq89mqnt7X2Au+/1AqVICQ8kTNb3O2HKN96xr/LPswZvchmR5Xza3DnPfWMuAqwTrF+Oc4uUsJClHUSylmifnUTWtwtiVAqQSe81KUZ49y3BPtCZ8FeSspMjehsVlrRdSUGveJPsdEI38j1wTtwQ6A/2OmblsZOFq5svQJEGfsBF+6YN89e/OtHkJbbFaDr9pu6cD02lufCEs0cYG4SqErO9Fo52n4vleDH83PIpuuhxIRA+mjJW4swTaIyM0+hDJvGf4i6zku2Rbkb7htuvDMRcF+48RgxNXDg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(55112099003)(18002099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261028144727099003)(261102123227099003)(261021123027099003)(56012099006)(261009223027099003)(5023799004)(10067099003)(4143699003)(11063799006)(38070700021)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dllOR3RHOVV2VHhZeUpSbG1sWFI3K21XbE80UkNUWld4WEkrcmxSK3J0ZUdk?=
 =?utf-8?B?NEFsVGJjQUlQaWt4MHowTmphWFdZN1grU3hlcWZEMkVpM1VtbGN3dE1qVm9m?=
 =?utf-8?B?K0NFUG9BNEUzMXNtVXVTL20reTF2aW1heXpEalZlY2ZTdVJ0SER1QlZGdHU0?=
 =?utf-8?B?VU5YeE9RdDJaeXB0Nkc1Yi94VTFKRXk3VnFKNzIrN2JMckZxOWxHSXJKajZI?=
 =?utf-8?B?dnVEdWRkVnlzN2V6QTdOR3llQlRuVFJFSUNhSHhHWDNTcUZaT1h0SThwVlVm?=
 =?utf-8?B?QlVBUmprM2IzVjl2K1RlTVJkNVFlemNneEx6dUNjNzU0ZlFiOGRodzA4RWhi?=
 =?utf-8?B?VTY1WHR6czhIcXJ0aElWWURTVGdoeEJNS1dDUy9DanhSZ0ZPcFRZTlI1OU5G?=
 =?utf-8?B?OVRpbk1KbyszVXp2UUxzQk9yK1BYVTArS05adnFOVXdiZDRheThUay9kSitD?=
 =?utf-8?B?MkxWSUIzekRJclEwVmhabGVZTGFlMzBDQWhZM1g2eCtvSU9PY2x0M1hmMjht?=
 =?utf-8?B?RDlBZlVTOW9kWVpnSTU0cGFRY1dCaHlHbCt0NW85Mk4xYVZWcGZ1Q2dzSmpl?=
 =?utf-8?B?R1M1U0lBUlYrUE9UeW5paEV6MzJFT2ZmQ25IZkljQU9TMjVKVXdndFBLWmM1?=
 =?utf-8?B?enI3cDNTZm13NEh6amdSOVoyWVpnM2JoQVdoNjg4S1VtdEptNmZQZUgrcHhw?=
 =?utf-8?B?OFhqa2NjbjV0TlNPbzI2ek11K243d0krYVRPTVNDU3pqYnlEdFNTSzlMU3FQ?=
 =?utf-8?B?Nisrc2ViTnFTc3h6a0FKS0p4TXA1YUM2dEhXTGU1MWRjR28vbXEyaXhHbFF5?=
 =?utf-8?B?YS9vb1F5SnU2K0N4enlSL2tiOW5ja2Q2bTRmbkVtdUg2TzU2NndMZ1VHYnJ2?=
 =?utf-8?B?a0x5YUljZ1o2MDNBSHhRaXZYc1Z6NGptK2JvQUYrNmZPWjJqS0k2ZEFGZEFk?=
 =?utf-8?B?Y2N2YU9XRCtmK2ZLTmZKdmZ4cTl0NnM5WmkwWDZFL0d2QkRkbTNQK1o2ZzJa?=
 =?utf-8?B?MzVlVnFmcHVWZlVnZkUwdUJsVzdMeEhYM0pNT0tRM2Q3eWQrN3ArUSswYjEx?=
 =?utf-8?B?NmJIQ2xhVFVPS28wS3NNa01Ib3pBTlE1cG5UZjZCcWNqTTJhUEZLTUhkTUZX?=
 =?utf-8?B?MkZUNHJxTnNhYi9lNE50NFB3dHpFdkdDQlFLZUtsL0w3aHBGUWdYbWNUNDdV?=
 =?utf-8?B?dmF4MFpWeFJ3WHlzY2hiK2k1L2ZXZDZtVCtQcExNNDRvajBSOUpTdHM2Nkh0?=
 =?utf-8?B?cVNCRnpzSFVyanR3dW9hblJ0UlZZbHVDRVlka0JhQW9KeGM3ME9KWDEvQkdz?=
 =?utf-8?B?QldNeEdvTS9aa0pSa0FXYTBKUUwwbUZhdnVzc1hkU2I4L1VCT25UU1I0NUpo?=
 =?utf-8?B?NTVnQmEzSDRTbEhRR3RMVktUaTcyeHZOWldPbGgrbUJJOXhSYkxsdGJDT2dV?=
 =?utf-8?B?V2sybEZMK0k4MitUM0o4eTNrK2J2dDVIcGxmTndaNUhXQjBGU21ad2xSODdZ?=
 =?utf-8?B?Tk1IL1dzZ0g0bGorMGxQeUVLM1pTa1ltOXFwNlVaZ2x0ZHV4NENpOC9GTnRT?=
 =?utf-8?B?M3FOY3p6VUNDYmhvT3RaNUV1RDdhOStaQlBTQTVLSk40a0luVXp2ejZTTjhk?=
 =?utf-8?B?RmRVcUJPdFpKaHUzM1FMako3anFmN2RsbEwvRkxxT1lmTThjSEZNTkpQSTI3?=
 =?utf-8?B?TTk1NEVLQng2Ni8wNkR2YVNQWWlMakZZbGh5YVZzOEVkVWlEaFdNS3dRZGNr?=
 =?utf-8?B?S094WDhVekZvclNBL2JkMVNra3JXK0t4OHV0cjhJV2V4U3Y1cE9CM0FBaHRU?=
 =?utf-8?B?Y1M0QjZEamlpM20vUWsvWE1YWEh5eStnMVRhSGZodnlTaXRpeFZEUk5uaE9a?=
 =?utf-8?B?emQzeW1nY001WE9jTEVFUnU1dUdjN21aZnRxYmJIcFRJNkZCWVEwMmw5emQ5?=
 =?utf-8?B?cllpU3pBMkNQNHV6YTYveDA4ZUdSWXU1NzczVzB1OERIQ2h4VWt0L1pLQmFr?=
 =?utf-8?B?R25SWmhvQVYzcFZ0c1hOSWlDNnhrTWdnNnVNSzFiK2lVNHFmcU82bzRzNURn?=
 =?utf-8?B?a2h5L0xYMHdJTEd5MG9DeHF1NGFmc0JoaUJsTU93TmRraWtYRFFnS1Q2TjIz?=
 =?utf-8?B?ejBIMjJ1QVpleHJ4ZitpK1lHRUlqYUFzbXU3bW9oaENwdUZ5alQvcExPZDhk?=
 =?utf-8?B?Z1JSMkRMVlpYMWE1RVR6V0pSN3dqblhPVi94bWpjUmJkZ2RPbmRIVWRxMGVP?=
 =?utf-8?B?ek1sLzNiOUg1VlBHZDcxeGlZL05KelFXQmVhMVZOcnRkRUhNRXl2djcyL2dw?=
 =?utf-8?B?SXpBbmRWSEYzQ3grSWFIRWR5Skg4a1BNQzBxMy9HK21BYlBuVkJOekRXWTBT?=
 =?utf-8?Q?FfrUfCNUHB5I8CSQ=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <47D599809E403E42B9D4670B0E088DF8@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: db53de93-5feb-4e71-3bf7-08df5695a4b6
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 08:14:42.2920
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: G6zAUuGOkcBzQ5es2iKsjEL7uTuDq+Ke4WHDxnti9Eifvkn40AdjsGcKw18IIAWumBSSo5wcWBjwkI2YsUKMkBmgUoSrXl8X6gof7Aek/No=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB3679

SGkgTWFudWVsLA0KDQpPbiBUaHUsIDIwMjYtMTItMDMgYXQgMTI6MTQgKzAwMDAsIE1hbnVlbCBK
YW5vY2hhIHZpYSBCNCBSZWxheSB3cm90ZToNCj4gbmV0Y3BfcnhfYWRkX3ZpZCgpIGFuZCBuZXRj
cF9yeF9raWxsX3ZpZCgpIHRha2UgbmV0Y3AtPmxvY2sgd2l0aA0KPiBzcGluX2xvY2tfaXJxc2F2
ZSgpLiBUaGUgbG9jayBvbmx5IHByb3RlY3RzIHRoZSBtb2R1bGUgbGlzdCB3YWxrIGFuZA0KPiBp
cyBvdGhlcndpc2UgdGFrZW4gaW4gbmV0Y3Bfc2V0X3J4X21vZGUoKSB3aXRoIHNwaW5fbG9jaygp
IHVuZGVyDQo+IG5ldGlmX2FkZHJfbG9ja19iaCgpLCBhbmQgd2l0aCBzcGluX2xvY2tfaXJxc2F2
ZSgpIGluIHRoZSBob29rDQo+IHJlZ2lzdHJhdGlvbiBmdW5jdGlvbnMsIHdoaWNoIHJ1biBpbiBw
cm9jZXNzIGNvbnRleHQuIEl0IGlzIG5ldmVyIHRha2VuDQo+IGZyb20gaGFyZCBpbnRlcnJ1cHQg
Y29udGV4dC4gQm90aCBjYWxsYmFja3MgYXJlIG5kb192bGFuX3J4X2FkZF92aWQgYW5kDQo+IG5k
b192bGFuX3J4X2tpbGxfdmlkLCB3aGljaCB0aGUgVkxBTiBjb3JlIGNhbGxzIGluIHByb2Nlc3Mg
Y29udGV4dC4NCj4gDQo+IFRoZSBjYWxsYmFja3MgZW5kIHVwIGluIGdiZV9hZGRfdmlkKCkgYW5k
IGdiZV9kZWxfdmlkKCksIHdoaWNoIGNhbGwNCj4gY3Bzd19hbGVfYWRkX3ZsYW4oKSBhbmQgY3Bz
d19hbGVfZGVsX3ZsYW4oKS4gVGhlc2Ugc2NhbiB0aGUgd2hvbGUgQUxFDQo+IHRhYmxlIHdpdGgg
TU1JTyBhY2Nlc3NlcyBhbmQgcnVuIHdpdGggaW50ZXJydXB0cyBkaXNhYmxlZCBmb3IgdGhhdA0K
PiB0aW1lLg0KPiANCj4gVXNlIHNwaW5fbG9ja19iaCgpIGluc3RlYWQuIFRoaXMga2VlcHMgdGhl
IGV4Y2x1c2lvbiBhZ2FpbnN0DQo+IG5ldGNwX3NldF9yeF9tb2RlKCkgYW5kIGRvZXMgbm90IGRp
c2FibGUgaGFyZCBpbnRlcnJ1cHRzLg0KPiANCj4gVGhlIG5leHQgcGF0Y2gsICJuZXQ6IGV0aGVy
bmV0OiB0aTogY3Bzd19hbGU6IHNlcmlhbGl6ZSBBTEUgdGFibGUNCj4gYWNjZXNzZXMiLCBtYWtl
cyBjcHN3X2FsZV9hZGRfdmxhbigpIGFuZCBjcHN3X2FsZV9kZWxfdmxhbigpIHRha2UgYQ0KPiBs
b2NrIHdpdGggc3Bpbl9sb2NrX2JoKCkuIFdpdGggbmV0Y3AtPmxvY2sgc3RpbGwgdGFrZW4gYnkN
Cj4gc3Bpbl9sb2NrX2lycXNhdmUoKSwgc3Bpbl91bmxvY2tfYmgoKSB3b3VsZCB0aGVuIHJ1biB3
aXRoIGhhcmQNCj4gaW50ZXJydXB0cyBkaXNhYmxlZCwgd2hpY2ggdHJpcHMgbG9ja2RlcF9hc3Nl
cnRfaXJxc19lbmFibGVkKCkgaW4NCj4gX19sb2NhbF9iaF9lbmFibGVfaXAoKSBhbmQgY2FuIHJ1
biBwZW5kaW5nIHNvZnRpcnFzIHdpdGggaW50ZXJydXB0cw0KPiBvZmYuIFRoYXQgcGF0Y2ggbmVl
ZHMgdGhpcyBvbmUgdG8gYmUgY29ycmVjdCwgc28gdGhpcyBvbmUgY2FycmllcyB0aGUNCj4gc2Ft
ZSBGaXhlcyB0YWcgYW5kIGJvdGggYXJlIGJhY2twb3J0ZWQgdG9nZXRoZXIuDQo+IA0KPiBUZXN0
aW5nOiBjb21waWxlLXRlc3RlZCBvbmx5IChhcm0sIG11bHRpX3Y3X2RlZmNvbmZpZyB3aXRoIHRo
ZSBuZXRjcA0KPiBkcml2ZXJzIGVuYWJsZWQsIFc9MSkuIE5vIGhhcmR3YXJlIHdpdGggbmV0Y3Ag
d2FzIGF2YWlsYWJsZS4NCj4gDQo+IFRvb2xpbmc6IHRoaXMgcGF0Y2ggYW5kIGl0cyBjaGFuZ2Vs
b2cgd2VyZSBwcmVwYXJlZCB3aXRoIGFuIEFJIGNvZGluZw0KPiBhc3Npc3RhbnQgKENsYXVkZSku
DQo+IA0KPiBGaXhlczogMTc2N2JiMmQ0N2I3ICgiaXB2NjogbWNhc3Q6IERvbid0IGhvbGQgUlRO
TCBmb3IgSVBWNl9BRERfTUVNQkVSU0hJUCBhbmQgTUNBU1RfSk9JTl9HUk9VUC4iKQ0KDQpDb3Vs
ZCB5b3UgcGxlYXNlIGV4cGxhaW4sIHdoeSBTdWJqZWN0IHBhdGNoIGZpeGVzIHRoZSBwYXRjaCBy
ZWZlcmVuY2VkDQpoZXJlPw0KDQpBcyBhIHByZS1yZXF1aXNpdGUgZm9yIHRoZSBmb2xsb3dpbmcg
cGF0Y2ggMi80DQoibmV0OiBldGhlcm5ldDogdGk6IGNwc3dfYWxlOiBzZXJpYWxpemUgQUxFIHRh
YmxlIGFjY2Vzc2VzIiB0aGUgY2hhbmdlDQpsb29rcyBjb3JyZWN0IHRvIG1lIHRob3VnaC4NCg0K
PiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KDQpTaGFsbCB0aGUgZGVwZW5kZW5jeSBvZiB0
aGUgMi80IG9udG8gMS80IGJlIGNsZWFybHkgc3RhdGVkIGhlcmUgYWZ0ZXINCmEgIiMiPw0KDQo+
IFNpZ25lZC1vZmYtYnk6IE1hbnVlbCBKYW5vY2hhIDxtYW51ZWwuamFub2NoYUBhbXBlcmZpZWQu
Y29tPg0KPiAtLS0NCj4gwqBkcml2ZXJzL25ldC9ldGhlcm5ldC90aS9uZXRjcF9jb3JlLmMgfCAx
MCArKysrLS0tLS0tDQo+IMKgMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNiBkZWxl
dGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC90aS9uZXRj
cF9jb3JlLmMgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC90aS9uZXRjcF9jb3JlLmMNCj4gaW5kZXgg
ZjVlMDkzZGM5ODNiLi4wOWZhNGM3MzIxNTUgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L2V0
aGVybmV0L3RpL25ldGNwX2NvcmUuYw0KPiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC90aS9u
ZXRjcF9jb3JlLmMNCj4gQEAgLTE4ODEsMTIgKzE4ODEsMTEgQEAgc3RhdGljIGludCBuZXRjcF9y
eF9hZGRfdmlkKHN0cnVjdCBuZXRfZGV2aWNlICpuZGV2LCBfX2JlMTYgcHJvdG8sIHUxNiB2aWQp
DQo+IMKgCXN0cnVjdCBuZXRjcF9pbnRmICpuZXRjcCA9IG5ldGRldl9wcml2KG5kZXYpOw0KPiDC
oAlzdHJ1Y3QgbmV0Y3BfaW50Zl9tb2Rwcml2ICppbnRmX21vZHByaXY7DQo+IMKgCXN0cnVjdCBu
ZXRjcF9tb2R1bGUgKm1vZHVsZTsNCj4gLQl1bnNpZ25lZCBsb25nIGZsYWdzOw0KPiDCoAlpbnQg
ZXJyID0gMDsNCj4gwqANCj4gwqAJZGV2X2RiZyhuZXRjcC0+bmRldl9kZXYsICJhZGRpbmcgcngg
dmxhbiBpZDogJWRcbiIsIHZpZCk7DQo+IMKgDQo+IC0Jc3Bpbl9sb2NrX2lycXNhdmUoJm5ldGNw
LT5sb2NrLCBmbGFncyk7DQo+ICsJc3Bpbl9sb2NrX2JoKCZuZXRjcC0+bG9jayk7DQo+IMKgCWZv
cl9lYWNoX21vZHVsZShuZXRjcCwgaW50Zl9tb2Rwcml2KSB7DQo+IMKgCQltb2R1bGUgPSBpbnRm
X21vZHByaXYtPm5ldGNwX21vZHVsZTsNCj4gwqAJCWlmICgobW9kdWxlLT5hZGRfdmlkKSAmJiAo
dmlkICE9IDApKSB7DQo+IEBAIC0xODk4LDcgKzE4OTcsNyBAQCBzdGF0aWMgaW50IG5ldGNwX3J4
X2FkZF92aWQoc3RydWN0IG5ldF9kZXZpY2UgKm5kZXYsIF9fYmUxNiBwcm90bywgdTE2IHZpZCkN
Cj4gwqAJCQl9DQo+IMKgCQl9DQo+IMKgCX0NCj4gLQlzcGluX3VubG9ja19pcnFyZXN0b3JlKCZu
ZXRjcC0+bG9jaywgZmxhZ3MpOw0KPiArCXNwaW5fdW5sb2NrX2JoKCZuZXRjcC0+bG9jayk7DQo+
IMKgDQo+IMKgCXJldHVybiBlcnI7DQo+IMKgfQ0KPiBAQCAtMTkwOCwxMiArMTkwNywxMSBAQCBz
dGF0aWMgaW50IG5ldGNwX3J4X2tpbGxfdmlkKHN0cnVjdCBuZXRfZGV2aWNlICpuZGV2LCBfX2Jl
MTYgcHJvdG8sIHUxNiB2aWQpDQo+IMKgCXN0cnVjdCBuZXRjcF9pbnRmICpuZXRjcCA9IG5ldGRl
dl9wcml2KG5kZXYpOw0KPiDCoAlzdHJ1Y3QgbmV0Y3BfaW50Zl9tb2Rwcml2ICppbnRmX21vZHBy
aXY7DQo+IMKgCXN0cnVjdCBuZXRjcF9tb2R1bGUgKm1vZHVsZTsNCj4gLQl1bnNpZ25lZCBsb25n
IGZsYWdzOw0KPiDCoAlpbnQgZXJyID0gMDsNCj4gwqANCj4gwqAJZGV2X2RiZyhuZXRjcC0+bmRl
dl9kZXYsICJyZW1vdmluZyByeCB2bGFuIGlkOiAlZFxuIiwgdmlkKTsNCj4gwqANCj4gLQlzcGlu
X2xvY2tfaXJxc2F2ZSgmbmV0Y3AtPmxvY2ssIGZsYWdzKTsNCj4gKwlzcGluX2xvY2tfYmgoJm5l
dGNwLT5sb2NrKTsNCj4gwqAJZm9yX2VhY2hfbW9kdWxlKG5ldGNwLCBpbnRmX21vZHByaXYpIHsN
Cj4gwqAJCW1vZHVsZSA9IGludGZfbW9kcHJpdi0+bmV0Y3BfbW9kdWxlOw0KPiDCoAkJaWYgKG1v
ZHVsZS0+ZGVsX3ZpZCkgew0KPiBAQCAtMTkyNSw3ICsxOTIzLDcgQEAgc3RhdGljIGludCBuZXRj
cF9yeF9raWxsX3ZpZChzdHJ1Y3QgbmV0X2RldmljZSAqbmRldiwgX19iZTE2IHByb3RvLCB1MTYg
dmlkKQ0KPiDCoAkJCX0NCj4gwqAJCX0NCj4gwqAJfQ0KPiAtCXNwaW5fdW5sb2NrX2lycXJlc3Rv
cmUoJm5ldGNwLT5sb2NrLCBmbGFncyk7DQo+ICsJc3Bpbl91bmxvY2tfYmgoJm5ldGNwLT5sb2Nr
KTsNCj4gwqAJcmV0dXJuIGVycjsNCj4gwqB9DQo+IMKgDQoNCi0tIA0KQWxleGFuZGVyIFN2ZXJk
bGluDQpTaWVtZW5zIEFHDQp3d3cuc2llbWVucy5jb20NCg==
