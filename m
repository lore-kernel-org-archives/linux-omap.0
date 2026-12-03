Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796303522;
	b=I7DAW+d3UkX3RZlqdpWvFqGaafnL7c/BUU9C3g1Uy6APP044t9axjo0pJuFFxAuiQp69
	 STPr2nMqtR1d/rrT90QT+wXnP/Kt5zsGVrPqDFiJVBvPM7bCLeA7+tlfBc1ya/Dhtunse
	 q2PDumjATNf4pByCgkgO2/4iyNevxxoOZz8b2Dd13ezfEfnqOXbI3F9eQT5UGuhfdMjVx
	 O4jn9oFnNSxdNehD+9O9ABr4cEng/uxs88byBGAcNOHtEnAXaJ18Zts2FpSzFgoDkxGCW
	 yEYR1WJnxHzTroMg1VdtHvvaQ1bEYnQtcO5T57aIB+uvGE5ijmsS/phfVurGR5YkQgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303522;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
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
	bh=6uOXJ8KvQ3AHapEHDYz9QaQPn682huEvQY8G6UjJbZU=;
	b=KrQz2CxTKv7lYMkNtBtrskbs1ubuJFdEfcLIb/HUHB1q+CnW+H+aAE78DWHoPwNA6G9S
	 MJxQtuHDxsn2WbyLk6m23SbaPSnq3FwwTxIqkj2kl5B105xNPlLyyFrTqGw4R3NmupKq1
	 rbjyKyOSQtMLAiE+0gWfwBSR0BipKvYWtvGT8QJMOpvrEwMIx6qfiNDuD+yARLbN02cXT
	 WHcrZ7tnhcbH5rjaH/NPEYiu4y2R0mNoBYXi8PbTsRfB5T55+Y0zeABRU5bCCoMk3FkKY
	 I/oDBIEda5ECBR4j11deFBiCgbZoqk3lyjUz0doGah7odKNdzqAa89JmielktdrJrNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=qJjhxuy8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.64
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011064.outbound.protection.outlook.com [40.107.130.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73156606A322;
	Thu,  3 Dec 2026 13:12:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73156606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=qJjhxuy8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XrbFZ+EtKEFgVfi6qisZrdIhNIUQ3j+KONbIgPR7sScGFXZUd+BjwPhoQ1dLR2YK8P8NUV5VFJad9BpSni5+N6pWKzVWBrg8hB2KCivY4jUobUzcG5oiRn+HqHfiw3qT94Geva999vbVYmPpvSD629iKIodPcOeKzBmtPTDN04ptmTyruXispuwrTCdlDmEfpZexNhgEQEnRH9a8jClo95QiF8vRyaBhLHLzBylTxLE2ydqYZini7ifObgL/L9+cGfmj9wz99/hLd3Bo7tby37N+StsYV+iGWlkDHzHylschGeKB2LkafI0cNUHE8RQRgQbHCUW97dVhEeVFXk0/Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6uOXJ8KvQ3AHapEHDYz9QaQPn682huEvQY8G6UjJbZU=;
 b=dAgH3vzq6amJTkWS6YTPcz7gr1z6FCZF40da9aD8qwq02JvB8yRm66JYOJ0dU5HhV3uzd6NPO9qfSxkatyObi9qssJRYwC6/URlacJ7EDPknO16WEMnutS8IXIeXKaXE777NdI8FA4rhUPzwzN1eUO0e/3VS2u8i1yfNZRQxY6J5gMHKrnOAvXgZbD93U4NKcZYfgqmJH0OYEQZbAHdvLf5j7F18VjZx+m7hjUagfgPLtIHKvfFQuyWGQKeynnTSL3oZCMy83Ecm5yKk1DniZIihxFAQMz3mf0ts3nzzGrmURoTn0NaaXNE/CjVXs0N5w2XGTfNC9vZ/e7ZdYCEUCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6uOXJ8KvQ3AHapEHDYz9QaQPn682huEvQY8G6UjJbZU=;
 b=qJjhxuy85f5/wNCLe0kDUmuBH5w3YNcOzUVdq4fx97ofs48jtxu6wMBOWGz/VpaieIieVuBAGvdPkd805uHYFHQskBQxJT6yXGRtTBTHIFGorVG8NSefYRx5iA6nqYkkfcqDLCMtS6lb0y9FdIJfOufc/ThE8AbHIjhDCDnSfvS8Dh2VCvrAT5NCooitHuKaivqmuuMlHTMhpSYUpPFjFize67gRZRnlGfLRPwLuco+RNEge9HZLPdMT8NSB83PsYmL0bJizsPJf9hjdFNFGcqKAZi79rNcfZQ1Wo42lQsgf7ZwRCiG5yJTfRpOxZore5ej2AQYGqVWstmeIi4ZZlA==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by GV1PR10MB6050.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:9e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Thu, 3 Dec 2026
 13:11:55 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0709.004; Thu, 3 Dec 2026
 13:11:52 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "andrew@lunn.ch" <andrew@lunn.ch>
CC: "Stockmann, Lukas" <lukas.stockmann@siemens.com>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "lgs201920130244@gmail.com"
	<lgs201920130244@gmail.com>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "s-vadapalli@ti.com" <s-vadapalli@ti.com>,
	"kmehltretter@gmail.com" <kmehltretter@gmail.com>, "haokexin@gmail.com"
	<haokexin@gmail.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"ilias.apalodimas@linaro.org" <ilias.apalodimas@linaro.org>,
	"m-karicheri2@ti.com" <m-karicheri2@ti.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "aleksandr.loktionov@intel.com"
	<aleksandr.loktionov@intel.com>, "mugunthanvnm@ti.com" <mugunthanvnm@ti.com>,
	"grygorii.strashko@ti.com" <grygorii.strashko@ti.com>, "rogerq@kernel.org"
	<rogerq@kernel.org>, "linux-omap@vger.kernel.org"
	<linux-omap@vger.kernel.org>
Subject: Re: [PATCH net-next 1/3] net: ethernet: ti: cpsw_new: bypass ALE in
 promiscuous mode
Thread-Topic: [PATCH net-next 1/3] net: ethernet: ti: cpsw_new: bypass ALE in
 promiscuous mode
Thread-Index: AQHdgv0Kdp8HOJwN40C/jq23gGu2ALdLSC4AgAABkIA=
Date: Thu, 3 Dec 2026 13:11:52 +0000
Message-ID: <1d86ace0ea023139665a7d78e5359fc983e49361.camel@siemens.com>
References: <20261203080514.577407-1-alexander.sverdlin@siemens.com>
	 <20261203080514.577407-2-alexander.sverdlin@siemens.com>
	 <6d84a817-7abf-41a0-9080-8e7d622fae44@lunn.ch>
In-Reply-To: <6d84a817-7abf-41a0-9080-8e7d622fae44@lunn.ch>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|GV1PR10MB6050:EE_
x-ms-office365-filtering-correlation-id: 0f6e28a6-e691-454b-e587-08df513eff43
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|7416014|1800799024|366016|55112099003|38070700021|10067099003|56012099006|11063799006|261021121427099003|261021135927099003|261102123227099003|261021123027099003|261022075727099003|261026121527099003|18002099003|22082099003|4143699003|3023799007;
x-microsoft-antispam-message-info:
 v7lxtG4k5Whzk1BZm6+bUh2eWA92Rrcuqklh1MooLzGoHZW+MUtODSkcRqrlztH7DHZ2V6ePFNuhyBkks3esXSqPcwwdyJI/l0gIhKVQE3ONlxl7ynaQb6seAucR+Ad+IjCBXT0ma5hK29Rj03Ifv7q6C+9D2zRVAvQELtydk9uAHIJ5T0/mMCCGD7LXHekOlYHqh97oV0g/ZTkyaE9s1doOP213JFC+fTe2b7SeTlHuIWTrK/SA4D/nuGJPebkxzn547qcalRtaDqLiqBSxGPMd0Hu/SGmKHn9UfU0xV/AZyQneOh9XmOLb8l592yFvCAlztLLBFnsweJYPgmWdLYcR5LaBPm8Utb+f+wg068Usrb53UrC6MbgtZo9CVeeSuWh03ZgAuXSnShvO+tIGF2EdPPhIHBUF0tdZKI58s8t0LwJLC/942MDYYLU3KgwSwOZdMRrdIf2+pZ1M8o48NNxlYxNSxBDy3+lYpN0jyFYEe/6gHMpKviCvFR4lNhuLo1lM6iO6BUkjqn0WL5oeFcf35OHsJGyRsIVTCp8uDCCVpntlKMkzPpGO1yNdaTitAZBlfh0I4c/0kpVPiklAQ/PoxkLdS+GT6AsPKoQUy04aaTODefs82E83BaLiJNhmZslxDpkhyyvyHbANB4PokawYZ4O+t8NiSAhtaotF9PI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(1800799024)(366016)(55112099003)(38070700021)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021135927099003)(261102123227099003)(261021123027099003)(261022075727099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cjVFL2JWOTY5enF2b0M2U1I4L01pbkJrbmlSMzloOU5neldsTTExY3JnZmxv?=
 =?utf-8?B?UTRVcmY5Z0FTcTh0UUs5dSsvbHVHcm5hVGdkZno2NDFZY2ZlYmdUNy90emdY?=
 =?utf-8?B?L25pZGsySzdsenU4UnZXS1ZMWnc3a0lpMTNGN2t4Yk1WVU9YeHZyYVFRbGRx?=
 =?utf-8?B?ZlFrN094NXhXUXhRZ2drb0NPVk1sN1ovRjl6VnFLekc0M2VMRzVEWWVoelQz?=
 =?utf-8?B?V1FCQVlRMWNieVovajZTNnVYNXhVZGI1V0xkTWR6QURjUk4zT0tFR253WUE3?=
 =?utf-8?B?SW1MMGFEL2RUN0ZqSVB4YncvRWUrK1doeWcwcW1uVXJrM25CaUFKa0ZWWENw?=
 =?utf-8?B?MWVRZkhBSEhheEZhUFF3OWtQZk4xNkt2QXhpanc0K3hMVDZ0ZFRRc09PdzUv?=
 =?utf-8?B?TlplUDZEZnovbWJGK2VvMzIrdW5DTE9XZlRnSjkrSEl1Z0UxVUN3SElmemxO?=
 =?utf-8?B?MzZXQTl3THRjeXQ3ZlFTVHNoaXUwaTJiNDZKb2ZwNWZBZjVOOWFYQ3BvWE1a?=
 =?utf-8?B?elhPN2cyQTZ4bWxXWWp4WDZkOW9uQTdNd2I0R2hYK2JEN1hjMTRlaW9xcFYv?=
 =?utf-8?B?aEpZUXhuNHVhZjVVdzJkOGI5TlBOU2MxdEYvSlErTlB2Q2VyTTFVVXFvdklY?=
 =?utf-8?B?VlJmb3ovTlMySnQxWUZudW9RV0IzK0hJWkU4QTY3N05rUkl4MEZibmp1QTFV?=
 =?utf-8?B?dURvTTdFbGV2NzFTMnU1QWdqeU51dDh2RmRxYWczOENKenVTemErQ1dYc0Jk?=
 =?utf-8?B?ajZiQWZpNmlWeU5UU3RCVU1KK1QrTGxjL25TbXV2bEhGd25EVFRpZVJxNDVu?=
 =?utf-8?B?bFUvTE5kaVo2WVJrMG9oMCs3VllyQU44VG8zRndMOC8rV3pwbWVOU0w4aHpS?=
 =?utf-8?B?cU1OTkl2dm5aaXExZEhUbTRCVk9oTFdyRGx2dkMxN0Q0VTM0VHgxQWFDVjkv?=
 =?utf-8?B?c2V1d2RSdlNHM05BdHdBSjdmd0dROWJRR0dLb0E4emVQd1BIMFo4NE9sQkxy?=
 =?utf-8?B?c2J3K2ZYQ3JScmFmQmxPWEFIcGxhcEFob3pyVGdNNENBYm0xM3lQclp2aG5h?=
 =?utf-8?B?dEFqNy8xUzdDZWJyeDRGQnlmYnN0VmQrTUhqcldNUGhlWkZPTjZ5b3hULzlx?=
 =?utf-8?B?NDdOQ3pUcUhXTWNIMmdGWjZGMnRoREZMM2k3clhLNGJ1U3I5NlRTMkhNUWUr?=
 =?utf-8?B?ai9NTDNzZWxhUVdrUEhoUXE0TW9oSUR1ajBpcjBVTjN3RG5kaWFHcEJ4eUFq?=
 =?utf-8?B?Q2xpTlFCSHk5S2FXZEExSmU5MlVrQmRxRkdMa1d3YkxlNnBrOWZmb1pHMHZ2?=
 =?utf-8?B?bWFRWHB2bHAyVzhmSnZWa0h0SUI4eVFJdzMrMEdtbWFXeWFXMGNHUUdLNThN?=
 =?utf-8?B?LzVEc2sxVkhkSVVPbVMzOWttVTNGc1BQdlh1cW1zTndXbUtqUk9zdE1yek01?=
 =?utf-8?B?TTRhVGdzN2tuU0s3Q285ZHRTb2xsVGpGZkk1NEtFR2pGeTM3d1JuRitKamJ5?=
 =?utf-8?B?WGFYVWxxanQyUEtUZHN4RDFhaGRrazc4Mzk2WkNlMElXZnh5Kzl0QmJJWDkr?=
 =?utf-8?B?dDZtTGhqSERpWGlncytlbll5b052dldoTHFSbC8wUVhsQjE0YmJtdWF1TDNK?=
 =?utf-8?B?bGV3VTNkR2tEUUxLZXFrMkVwL0FEQ1lZOW1pakp4M2JPK2xXVFNxM0pscTBP?=
 =?utf-8?B?Y3c3MS9xQW9kZ21mRnp2anhUTjdYanM0dUUxd3RCVDZaY0wzVGU0TVlnTmto?=
 =?utf-8?B?WkVETFhOaUIvd1IvdlNkK0t2cDlxckNtRE9EU1dRSUZtRkg0eElhL3YxcGhW?=
 =?utf-8?B?bmhMM2Y4TWFiM3dKQ2h3M0lFaCtkTkQ3ZXNiNWVPT1B5ejh2REtmalZFb3lk?=
 =?utf-8?B?eGhYcEVVRDY5bjZSTFFUS1pKV3pmQ3dnY3JoWjNvWFFqRWJ4dzkwWFFDOU1K?=
 =?utf-8?B?b3pJc1M1WnNGR2wxTHcvQkh3Y25MLzhsckFRY2Nrenlsck9zd29CamVyWmQ5?=
 =?utf-8?B?TEhWUnUxMmJpcXN0UjJOOG1tRm9WTHdDU2Y5NC80RGV1aDFwVktSV3FEQ2FU?=
 =?utf-8?B?U0twSnBVRVludDVCcEliSnZIYUdINWcyTndWWjJmdmdOM1poM0Q1dlV2Tk9U?=
 =?utf-8?B?Qy9penlhV0NpbExCQkJWUkJVeTdMZmRqVU9UMVBDTTYydWVCZzdoMFlVS0Fj?=
 =?utf-8?B?Ym5wVEJ1OHlCOTI5SFpsb3Iydm1tYmFkMmNsOUwyNzcwWmNDSnR3QzMrbTBs?=
 =?utf-8?B?VU5GejBuSlJrVnRybUhmV1ZsdDFFRklkZlJuNUdpZnZvb0NQckxEN3RZWHBU?=
 =?utf-8?B?WkVpTzZJQzFNU3V4ai81SlJUeTg1YVowczhwRGpJOWxiYW42WUtnZ2tMdDN6?=
 =?utf-8?Q?f40KZwoYSazBFRyI=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <61D285A40B67A346BD6C268C9B1A2B28@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f6e28a6-e691-454b-e587-08df513eff43
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 13:11:52.1489
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xACetIfjo4o2ZkFZzHN/3boodqPf+yabpChelP7MTdmLUEw10g6NVk4tZHSHMtf+I8NFsvF6AlTS7hBiMjpyg8Jc1Yt1Td7W8NRJV281xIg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB6050

SGkgQW5kcmV3IQ0KDQpPbiBUaHUsIDIwMjYtMTItMDMgYXQgMTQ6MDYgKzAxMDAsIEFuZHJldyBM
dW5uIHdyb3RlOg0KPiA+IEluIGR1YWwtTUFDIG1vZGUgdGhlIEFMRSBpcyBWTEFOLWF3YXJlIGFu
ZCB0aGUgVW5rbm93biBWTEFOIHJlZ2lzdGVyIGlzDQo+ID4gbGVmdCBhdCBpdHMgcmVzZXQgdmFs
dWUsIHNvIGZyYW1lcyB0YWdnZWQgd2l0aCBhIFZJRCB0aGUgQUxFIGRvZXNuJ3Qga25vdw0KPiA+
IGFyZSBkcm9wcGVkIGV2ZW4gaWYgdGhlIGludGVyZmFjZSBpcyBwcm9taXNjdW91cy4gQUxFX1Aw
X1VOSV9GTE9PRCBvbmx5DQo+ID4gaGVscHMgd2l0aCB1bmtub3duIHVuaWNhc3QgaW4ga25vd24g
VkxBTnMuDQo+ID4gDQo+ID4gVGhpcyBicmVha3MgRFNBIHN3aXRjaGVzIHdpdGggVkxBTi1iYXNl
ZCB0YWdnaW5nIHByb3RvY29scywgbGlrZSBMQU45MzAzLA0KPiA+IHdoaWNoIGVuY29kZXMgdGhl
IHNvdXJjZSBwb3J0IGluIHRoZSBWSUQ6IERTQSBwdXRzIHRoZSBjb25kdWl0IGludG8NCj4gPiBw
cm9taXNjdW91cyBtb2RlLCBidXQgdGhlIEFMRSBkcm9wcyB0aGUgZnJhbWVzIGNvbWluZyBmcm9t
IHRoZSBzd2l0Y2guDQo+ID4gDQo+ID4gQnlwYXNzIHRoZSBBTEUgaW4gcHJvbWlzY3VvdXMgbW9k
ZSwgYXMgdGhlIGxlZ2FjeSBjcHN3IGRyaXZlciBkb2VzIGluDQo+ID4gZHVhbF9lbWFjIG1vZGUu
IEluIGR1YWwtTUFDIG1vZGUgdGhlIEFMRSBuZXZlciBmb3J3YXJkcyBiZXR3ZWVuIGV4dGVybmFs
DQo+ID4gcG9ydHMgYW5kIGJ5cGFzcyBkZWxpdmVycyBhbGwgcmVjZWl2ZWQgZnJhbWVzIHRvIHRo
ZSBob3N0IHBvcnQgb25seSwgc28NCj4gPiB0aGUgcG9ydCBzZXBhcmF0aW9uIGlzIHByZXNlcnZl
ZC4gV2hlbiBsZWF2aW5nIHByb21pc2N1b3VzIG1vZGUgcmVzdG9yZQ0KPiA+IHRoZSBieXBhc3Mg
c2V0dGluZyBjb25maWd1cmVkIHZpYSBkZXZsaW5rLg0KPiA+IA0KPiA+IFN3aXRjaCBtb2RlIGNo
YW5nZXMgcmVzZXQgQUxFX0JZUEFTUywgcmUtYXBwbHkgdGhlIHJ4IG1vZGUgb2YgdGhlIHJ1bm5p
bmcNCj4gPiBwb3J0cyBhZnRlcndhcmRzIHNvIHRoYXQgdGhlIHByb21pc2N1b3VzIHN0YXRlIGlz
bid0IGxvc3QuDQo+ID4gDQo+ID4gRml4ZXM6IGVkMzUyNWVkYTRjNCAoIm5ldDogZXRoZXJuZXQ6
IHRpOiBpbnRyb2R1Y2UgY3BzdyBzd2l0Y2hkZXYgYmFzZWQgZHJpdmVyIHBhcnQgMSAtIGR1YWwt
ZW1hYyIpDQo+IA0KPiBJcyB0aGlzIGEgcmVncmVzc2lvbj8gRGlkIGl0IGV2ZXIgd29yaz8NCg0K
SSB3b3VsZCBub3QgYmUgYWJsZSB0byB0ZWxsLCBob3cgaXQgc2hvdWxkIHdvcmtlZCBiZWZvcmUu
DQpObywgSSBkb24ndCBjb25zaWRlciBpdCBhIHJlZ3Jlc3Npb24uDQpBbmQgSSBkcm9wcGVkIENj
OiBzdGFibGVAIHJpZ2h0IGJlZm9yZSBzdWJtaXR0aW5nLg0KDQo+IEkgdGhpbmsgdGhpcyBpcyBu
ZXQtbmV4dCBtYXRlcmlhbC4NCg0KV2hpY2ggSSB0YWdnZWQgY29ycmVjdGx5LCBJIGJlbGlldmUu
DQpEbyB5b3UgbWVhbiBJIHNoYWxsIGRyb3AgRml4ZXM6IHRhZyBpbiB2Mis/DQoNCi0tIA0KQWxl
eGFuZGVyIFN2ZXJkbGluDQpTaWVtZW5zIEFHDQp3d3cuc2llbWVucy5jb20NCg==
