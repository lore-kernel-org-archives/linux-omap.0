Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904560;
	b=GteS+zJPMScI4UITUkFnXWRrQf6PoCE7o5cxXVbcvbRwxkvyYrrPEUTHYUBDo+2U5UGD
	 vwkkNDPoBR+A2XBG4BW146OmtGXby2nEo/tX9dVIFHH/AxQ3iY9YejK3b1DX4d9190Cnp
	 g77Iy8zzi43RHuV+n0iumBlBKksWB68xKAsqcQzhY3idBwbZvQiMvGYVRN6+mSAxV9OwI
	 v/ap16Gz/2tv2PyH0jDNCIWvhDVGLv286ASO5N3PIT7z12v37+J8nOp+AVUYkz9oW8loE
	 rMKSBuvIE2SdfTvG1OigBHrUVpRSNG2/Xpe98zSSde/vhYSZlVdUktepbCq/ix20nVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904560;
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
	bh=nMGWrw1aDlSkpJN3cXu1z8UhU1sty5Hj8aufXxnmSjo=;
	b=XhAk9ae/BgRHNXq+FVlpIduGuSF89EHz0AB4panuwO/hpkHrR1jpjhQ451lmx2ghpY5R
	 NeDmaql/JZKyuvb3AdZkXNTa5gWKBCYqhWB2Hgk22TEIONsBkWSYSxW/SkCp/a6P2apLb
	 Rib5rzmjW8GNF4iHgG8PI5QpURxRD9YTWlf4BnjCzPhEryfVT/t+slZsyqoABFiGI7fKg
	 3GFRglGJZCrkEObJ4MfMsKIYMlS1K0bU22+ADGKzsisZkrbr/rWjBmNSQMQufgXzpkRuJ
	 Ta1XdMKpWnBpR5uFcVU/L0YevW2FzbCwyq+VePVb7XNAbcthnFuh6tTBZ2qi53xirEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=LJ0P1m1L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.59
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011059.outbound.protection.outlook.com [52.101.65.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B54E606A31A;
	Thu, 10 Dec 2026 12:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B54E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=LJ0P1m1L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o5A/JAdW21t0YAMFFvRQcibMuWf4pK3c/h2xEeQ4OoAVlXrANVVBiis977uJzOy1zmKup2q4TcnFyQUa0fYMx/JTu7xKMmsXaK/FNRG2PlOru66+ePonI5kLhmg/9WRCb21fRlm8tKWNaEkdWz1fl46KrlkqdUAUogl0eMvus6wldY3pyYYJThZyTfmYH6sAvPO/AKvZrJIZtzTyivrJPfMBfphNgKfnow5ddn1c5rp897hMej+FWwXx8C05GJiCrAP6WRpxoK49lzqZx+UJ7zPoAvSRMgjn2rg1zolqpwZLHIZFufIWDWPMuhdlShRzOO8pk6pU8RwTkW9JkSxGYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nMGWrw1aDlSkpJN3cXu1z8UhU1sty5Hj8aufXxnmSjo=;
 b=brU3M7q+4t5OH1yjs9aKm+ojLdycbzkR7NkbG2RNjVuGWlvHAUXdpWBHYEIZGRV0AefoMElmNk7AbqrON2CQLuC41bPNgxGcicJ66PuV2logjinhEw7lVyfwVhAA/hQVyJcOjgaGcmgqVgSoTdsySvUEEGGESV5f5uX4kuDRLoitZ8prnPqT//abmqkNE4FIXBKb2hG/q1YBeegGw+5DKeip2LZybulh7pIBHpQBsDLmfhxjl9tV6WezPi8FJU205O7LH22EoTUhwFlBUcw7S8XpnPLQJu8E/l7NXz1U3vYQpyrto2jFqFhtsyMA8B/2cxUN2dkH0ahpyov1Oc8DsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nMGWrw1aDlSkpJN3cXu1z8UhU1sty5Hj8aufXxnmSjo=;
 b=LJ0P1m1LsdHObSMR8a8J5UH0VBlCFyWyfLSJ9l9WIolLbEF/1wg38JiWJxdiq5H0qyDFuDVLAh0Gai5QQAtLHnlV4RhTKs9Is78w4RpXxW9cXrBiENALMOj+kim4E1H6FV3t6U59DSFmtXigwCxZN5UB3Ypxhi85pi6HouKU68cAduYZTz8zsRDdkdTHGEun43fpFJh2qjtQD2zAl15Ax+7iC/YJcnoQeq002MXDK3B5mrusssd4DW9cQ2TEmD7XUHKuInB4xPYA2wbK5YIF2QLXIPDKctGMj6bQ3PqkNbeO1kvsnihn6P/okCsNAt36slAoJ4eDueXsDTjfqdSahw==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by GV2PR10MB9746.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 12:09:16 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 12:09:16 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "lee@kernel.org" <lee@kernel.org>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>, "linux-omap@vger.kernel.org"
	<linux-omap@vger.kernel.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 04/10] i2c: omap: Check buf_len before buffer accesses in
 data transfer helpers
Thread-Topic: [PATCH 04/10] i2c: omap: Check buf_len before buffer accesses in
 data transfer helpers
Thread-Index: AQHdh7EeL4DO46/4bU+fryY6PGZ3z7dWLygA
Date: Thu, 10 Dec 2026 12:09:15 +0000
Message-ID: <aa1240b51edeca364468689f70bafb483d30030f.camel@siemens.com>
References: <20261203183214.1939736-1-lee@kernel.org>
	 <20261203183214.1939736-5-lee@kernel.org>
In-Reply-To: <20261203183214.1939736-5-lee@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|GV2PR10MB9746:EE_
x-ms-publictraffictype: Email
client-request-id: 9e8aaec6-e6d6-412f-a3dd-7f5b19cbba72
request-id: 203fb06e-583f-492d-2c42-08df56b6694e
x-ms-office365-filtering-correlation-id: 203fb06e-583f-492d-2c42-08df56b6694e
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|55112099003|10067099003|261028144727099003|38070700021|56012099006|261022075727099003|261021121427099003|261022113327099003|261009223027099003|261022105027099003|261102123227099003|261026140227099003|261021123027099003|261026121527099003|261009221227099003|18002099003|22082099003|5023799004|4143699003|11063799006;
x-microsoft-antispam-message-info:
 3StKDBAJ8KPfZxpYQxCriFHONtO2re7Tz02LUKOwEFYmVWZ0OK+7Yv/r2T06K2Gx0xv4hwnjYWJmj7FtI/0YbmJ5u109QiOTnLhIZN0Pskzbl4eDpRzRZgWYnzJNNTc8MOcpNhE3uMjw5l+n19FAwdv2x+q91k7HxhzsWQ2oBBw3w8YahC0b/lcYFLq++omK6slgRrUFRUiWK4tBfYm8iJNJQlcsVhfP2vdu3n9pYurocFMej7GbjJb/lcIwVZ+hGGeBCjjSqU6TdYjVdSRjJ0yLfeOPHSgvEIy4iZgXTA/HlfmX0ndnnXZMPgf3Qifv8Q8WTeUugXm8NZ2YGw/21hlNECRCG+26cfL0lTSERGCmFAh6sj/5ScKlKTVKsvuHDOekaLE1+M9atH3LGs8tG72+Fbvf+ML/moSj/Rw7aSiWG+uwGPSnseLaWYVnbjYTp9qlm16g3gejpW5qGb0ysspBfSyzQXO+g6pn4jvwmBx9N3ZSEoP55Edokzs4A1zae8wJv1oVRXj9lh8A1OZulz6qKApLkdOPsnSHNHcB1f6ZompuE3tZORpKswBpVeYAsm2x3KF1DUKU0OW3l4WN41/EKslmyBZ+lryVZP8jNWbMTdlXLtgCay+wnG7sB77Dlvk6rORszyQQiVZl/wuB4V1LcVNt5FT2R/WuHhQwhEw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(55112099003)(10067099003)(261028144727099003)(38070700021)(56012099006)(261022075727099003)(261021121427099003)(261022113327099003)(261009223027099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021123027099003)(261026121527099003)(261009221227099003)(18002099003)(22082099003)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OVdMeHdxRW1SdXF3Y2doZmZDcVNvbDZFdGlNME1Dc1VCLzJSQ1Y4NUcxQ3hJ?=
 =?utf-8?B?czl2ODA4elJoemd1UFRYVU1teFUvVVpXdDcvYXVTTjZnbjgwL0tKZG5uNWNi?=
 =?utf-8?B?TE5CUEJMR1BRNXJDczJtR3V1VW5WR2xCdk10NzEra1VhbWJDMExFVXgvYno5?=
 =?utf-8?B?WU9jNWNtMFpRTUI5NjlSbWh4WU5RR1hKR3ZMdmxlc3E4OG9vYTRlYWFzWkxW?=
 =?utf-8?B?dmNvT0xrY2x1bnBERm4wL0VsUDZXZ1oyMzV3ZXYyUnJOclN1Tk1xNjZzczdl?=
 =?utf-8?B?OUFHdUlzekFRM2s0aE5oMTgzK0N1TXptc0g5UjRVU3FqOUpGVkRCeEFKV3Ji?=
 =?utf-8?B?MmxkdFhhcUswNVUvRTB3YUhtanU1MXp2cjZPVTY2N1I2a2x5Mlg0bnNTRjhw?=
 =?utf-8?B?YjNvVFAxVkpUb05hcmRqRVdDb29lOEZJNkJEL2RRdVVxVFUzdTI4dVZicmhn?=
 =?utf-8?B?cExPNkpmS3BHTktiSFNMdEV4NEovclZFQzRmM09vL2lVNmJ6K2ZzZW4vL0NF?=
 =?utf-8?B?VU8xMThhdHRrOFM3K1VqM2h3a3FRdGYxcTlMK1g1QjFuWno1RlA2TVc3anov?=
 =?utf-8?B?NFBUOSs3WGZ0S0JlUUxPQ0RnUlNSMW44aVRoeUZLMWw4dGRQMUdwYW4vZTNu?=
 =?utf-8?B?Y3JZSmJHMEpNMzV4dDVhTmdpa0wrU2NkMGpuNDdoV0NmTWFQVTdYazZkazZK?=
 =?utf-8?B?UFBWalFXNmt5Mng3NGM5QVFYTGI1U3Y5b0RTMnpCdzBjMGV1NnNsN3RPOVcz?=
 =?utf-8?B?SWg4dnYyODFDTDdvaDUyRTI2N3hFdkF5cDlzbmRidlNad29KNCswa2pya0xF?=
 =?utf-8?B?bk4vSXNDQ29iZ01NejIyNHpEalJmTW5ZVVZ1TG41QVBMT1o0L296YlJRcmYy?=
 =?utf-8?B?aG5FejdFOHcwbGhhN2RhZ2t6eWk5ODJnOFZnbXR5OEZSeGdiMnQ2bkVpZG9U?=
 =?utf-8?B?ZlJUSUwvU3hnTytSdjB6dTQ0VmtkdkMxMmo4T3VGOFJDbHZZbVBXMi9rWTRO?=
 =?utf-8?B?Z3lQL0E2THFVQVhjOU52dHVpcjAzSWN0VklzQlgvbUdFd3VUMlJveEtCMThF?=
 =?utf-8?B?VnlTSGJralZIMk4yYmNTZGVLQk1ud3pFQTFSNmhtSlV3Q2RoVDF0TDhHS0NS?=
 =?utf-8?B?ZUdzNWFyQ2ZRendnamdVMEhvbmxxa05hc2FzNEV5Mk95UlQwcW1YbjBNMmR1?=
 =?utf-8?B?Wkh0NlRoUkI4WVlJS3dQOEpMcXBLa1VBSVpEY09yUXdOM0s2UUU5dWJ4WkhZ?=
 =?utf-8?B?OUhpb0RTQ3pGWG5IMkF2Q1JWbGhvNzA3VGxqTndpVUpETWlVSDA3aVBuNW9N?=
 =?utf-8?B?V01NOXVzVGJsT1ozSDFLa0k2TkJZVzhWNVlGMlBNaXY5OGJPTmxNajAzZldk?=
 =?utf-8?B?UTQ3bXVnTndFRVJ4N2VxVSs4bW5sZzV2bEtkS08reVZaa0M5dFEzb3RuSWsw?=
 =?utf-8?B?SFV0Sk02MzUxTG9qSWpOeFlkb1E1bEVnK2ZURzRPK1kzK2t0dlQ3MDMrOTNa?=
 =?utf-8?B?Q0VMQUV5M24yUkR5eTJEdkZDRndDVGJwU0NLblpKVkJvQ0psenFRWWlXb25K?=
 =?utf-8?B?MU5Qc2I5SzNhb3k5bEkyV3l2Mzl0OEpuV1FMVTRzcTA4b1draDJFWWpnbGxH?=
 =?utf-8?B?cVhrWTk2ai9wU2tHSEdFWFk4Z0JhN0FoUngzMmQ1RHEza1FtN1NpeGtxcVVi?=
 =?utf-8?B?MkphYkY2bzZNbzVuamtpTlNSNGQzVzdadU15UGE4VnVPUG92S0ZoTWxkTTM1?=
 =?utf-8?B?aVcyVXozeXluN1NoWUtMaDRBc2FGbWN2aVFxd3JGVTBZVDZiZnc1TTBIVytM?=
 =?utf-8?B?cE80dStkYlpNQmRzbjUzdmFqQUFDU2F5L1lGV09DQ3UzckxZUVlhWjQ3cFds?=
 =?utf-8?B?ZXV5cmdzdGhkZTRaZE4yNXIxUFBvNVFqQmdNNTlGeGtTMWZXRDc4bnNlOGhS?=
 =?utf-8?B?elFMckM0dE9QTkgxUGlNNG44ZlA0bm1NRnk0dGR6UEp5djBmNFZ6OFlSUzRX?=
 =?utf-8?B?dko4bm45U2U0MHY1UTVuUnNETnVkaDgvSXR2Tng4blJlY3pIM29Rb1VDZlpu?=
 =?utf-8?B?STRoVmU0YzN6UnNEZ2dZU05ibkZ6U1ZSazdXcTlpWWFaUGErSFV2NTNFREIw?=
 =?utf-8?B?Y1lBYkR4MGh4OGRPSnhnVDdlak5XS2lBQWd0SjVsUXJkRnBoK3o5Uk1ibytJ?=
 =?utf-8?B?bFhvY3QwKzhkb1h4NXFBY3U3ekhXNUhRNFNOZXk1UVcxVGdkY3J5bC92T3Za?=
 =?utf-8?B?WVNCUkVmY3E5blRlaW5qZ0tuV1FWSlVyeWpWTHgwa1VvajZLWVJVRnlyRisv?=
 =?utf-8?B?TXBsNkN3UHRTYXF1VEpObi9LUEtobFFzT0wyZ1ZBV0pldkR2VHliTHRhOVpR?=
 =?utf-8?Q?2S6Ug6bOxqV9Q/H8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B7B6EEDD3B53B2419F8EA8B4E5F3A83F@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 203fb06e-583f-492d-2c42-08df56b6694e
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 12:09:16.0175
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lf77lXn0EGZuRLIPlzj5flDaKsJtky6Q2+KR05FM0bT+3n949C3F+9ttZQjx+pJauKF+vytRYeVIZvoR2aSCsFAkzkYc5lhaftKXUKG03RE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB9746

SGkgTGVlLA0KDQpPbiBUaHUsIDIwMjYtMTItMDMgYXQgMTg6MzEgKzAwMDAsIExlZSBKb25lcyB3
cm90ZToNCj4gb21hcF9pMmNfcmVjZWl2ZV9kYXRhKCkgYW5kIG9tYXBfaTJjX3RyYW5zbWl0X2Rh
dGEoKSBkZXJlZmVyZW5jZQ0KPiBvbWFwLT5idWYgd2l0aG91dCBjaGVja2luZyBvbWFwLT5idWZf
bGVuLiAgT24gY29udHJvbGxlcnMgd2l0aA0KPiBPTUFQX0kyQ19GTEFHXzE2QklUX0RBVEFfUkVH
LCBhbnkgb2RkLWxlbmd0aCBtZXNzYWdlIHJlYWRzIG9yIHdyaXRlcw0KPiBvbmUgYnl0ZSBwYXN0
IG1zZy0+YnVmIGFuZCB1bmRlcmZsb3dzIG9tYXAtPmJ1Zl9sZW47IEZJRk8gY291bnRzDQo+IGV4
Y2VlZGluZyBvbWFwLT5idWZfbGVuIGFsc28gb3ZlcmZsb3cgdGhlIG1lc3NhZ2UgYnVmZmVyLg0K
PiANCj4gR3VhcmQgYWxsIG9tYXAtPmJ1ZiBhY2Nlc3NlcyBhbmQgb21hcC0+YnVmX2xlbiBkZWNy
ZW1lbnRzIGFnYWluc3QgYQ0KPiB6ZXJvIHJlbWFpbmluZyBsZW5ndGgsIG1hdGNoaW5nIG9tYXBf
aTJjX29tYXAxX2lzcigpLg0KPiANCj4gRml4ZXM6IGRkNzQ1NDhkZGVjZSAoImkyYzogb21hcDog
cmVzaXplIGZpZm9zIGJlZm9yZSBlYWNoIG1lc3NhZ2UiKQ0KPiBDbG9zZXM6IGh0dHBzOi8vc2Fz
aGlrby5kZXYvIy9idWcvbGludXgtMjg4Y2E2NWEtNTVjNy00NjUxLThkMjctMjYyOWUxNTgxMDZl
DQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+IFNpZ25lZC1vZmYtYnk6IExlZSBKb25l
cyA8bGVlQGtlcm5lbC5vcmc+DQoNCnRoZXJlIGlzIG5vdGhpbmcgd3Jvbmcgd2l0aCB0aGlzIHBh
dGNoIGluIGl0cyBsaW1pdGVkIHNjb3BlIGFuZA0KSSdsbCBhZGQgbXkNCg0KUmV2aWV3ZWQtYnk6
IEFsZXhhbmRlciBTdmVyZGxpbiA8YWxleGFuZGVyLnN2ZXJkbGluQHNpZW1lbnMuY29tPg0KDQou
Li4gYW5kIHdvdWxkIGhhdmUgbm8gcHJvYmxlbSB0byByZWJhc2Ugb24gdG9wIG9mIHlvdXIgc2Vy
aWVzLCBzaG91bGQNCnRoaXMgcGF0Y2ggZ28gZmlyc3QsIGJ1dCBJIGJlbGlldmUgbXkgcGF0Y2gg
WzFdIGdvZXMgZnVydGhlciwNCm1ha2VzIHRoZSBkYXRhIGxvc3MgdmlzaWJsZSBhbmQgcHJldmVu
dHMgYW4gSVJRIHN0b3JtICh3aGlsZSBoYW5kbGluZw0KYWxsIHRoZSBjYXNlcyBoYW5kbGVkIGhl
cmUpLiBJJ3ZlIGp1c3QgbGVhcm5lZCB0aGF0IHRoZXJlIGFyZSBTYXNoaWtvDQpmaW5kaW5ncyBm
b3IgbXkgc2VyaWVzIGFuZCBJIG1pZ2h0IG5lZWQgYSByZXNwaW4gYW55d2F5IHRob3VnaC4NCg0K
WzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTIwMzA4MDI0NS41NzI5OTItMy1h
bGV4YW5kZXIuc3ZlcmRsaW5Ac2llbWVucy5jb20vDQoNCj4gLS0tDQo+ICBkcml2ZXJzL2kyYy9i
dXNzZXMvaTJjLW9tYXAuYyB8IDE0ICsrKysrKysrKystLS0tDQo+ICAxIGZpbGUgY2hhbmdlZCwg
MTAgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL2kyYy9idXNzZXMvaTJjLW9tYXAuYyBiL2RyaXZlcnMvaTJjL2J1c3Nlcy9pMmMtb21hcC5j
DQo+IGluZGV4IDZhNTc3ZGIzY2I2NC4uNDY4NGUwZDY0Y2ZmIDEwMDY0NA0KPiAtLS0gYS9kcml2
ZXJzL2kyYy9idXNzZXMvaTJjLW9tYXAuYw0KPiArKysgYi9kcml2ZXJzL2kyYy9idXNzZXMvaTJj
LW9tYXAuYw0KPiBAQCAtMTAwMywxNCArMTAwMywxNyBAQCBzdGF0aWMgdm9pZCBvbWFwX2kyY19y
ZWNlaXZlX2RhdGEoc3RydWN0IG9tYXBfaTJjX2RldiAqb21hcCwgdTggbnVtX2J5dGVzLA0KPiAg
DQo+ICAJd2hpbGUgKG51bV9ieXRlcy0tKSB7DQo+ICAJCXcgPSBvbWFwX2kyY19yZWFkX3JlZyhv
bWFwLCBPTUFQX0kyQ19EQVRBX1JFRyk7DQo+IC0JCSpvbWFwLT5idWYrKyA9IHc7DQo+IC0JCW9t
YXAtPmJ1Zl9sZW4tLTsNCj4gKwkJaWYgKG9tYXAtPmJ1Zl9sZW4pIHsNCj4gKwkJCSpvbWFwLT5i
dWYrKyA9IHc7DQo+ICsJCQlvbWFwLT5idWZfbGVuLS07DQo+ICsJCX0NCj4gIA0KPiAgCQkvKg0K
PiAgCQkgKiBEYXRhIHJlZyBpbiAyNDMwLCBvbWFwMyBhbmQNCj4gIAkJICogb21hcDQgaXMgOCBi
aXQgd2lkZQ0KPiAgCQkgKi8NCj4gLQkJaWYgKG9tYXAtPmZsYWdzICYgT01BUF9JMkNfRkxBR18x
NkJJVF9EQVRBX1JFRykgew0KPiArCQlpZiAoKG9tYXAtPmZsYWdzICYgT01BUF9JMkNfRkxBR18x
NkJJVF9EQVRBX1JFRykgJiYNCj4gKwkJICAgIG9tYXAtPmJ1Zl9sZW4pIHsNCj4gIAkJCSpvbWFw
LT5idWYrKyA9IHcgPj4gODsNCj4gIAkJCW9tYXAtPmJ1Zl9sZW4tLTsNCj4gIAkJfQ0KPiBAQCAt
MTAyMyw2ICsxMDI2LDggQEAgc3RhdGljIGludCBvbWFwX2kyY190cmFuc21pdF9kYXRhKHN0cnVj
dCBvbWFwX2kyY19kZXYgKm9tYXAsIHU4IG51bV9ieXRlcywNCj4gIAl1MTYJCXc7DQo+ICANCj4g
IAl3aGlsZSAobnVtX2J5dGVzLS0pIHsNCj4gKwkJaWYgKCFvbWFwLT5idWZfbGVuKQ0KPiArCQkJ
YnJlYWs7DQo+ICAJCXcgPSAqb21hcC0+YnVmKys7DQo+ICAJCW9tYXAtPmJ1Zl9sZW4tLTsNCj4g
IA0KPiBAQCAtMTAzMCw3ICsxMDM1LDggQEAgc3RhdGljIGludCBvbWFwX2kyY190cmFuc21pdF9k
YXRhKHN0cnVjdCBvbWFwX2kyY19kZXYgKm9tYXAsIHU4IG51bV9ieXRlcywNCj4gIAkJICogRGF0
YSByZWcgaW4gMjQzMCwgb21hcDMgYW5kDQo+ICAJCSAqIG9tYXA0IGlzIDggYml0IHdpZGUNCj4g
IAkJICovDQo+IC0JCWlmIChvbWFwLT5mbGFncyAmIE9NQVBfSTJDX0ZMQUdfMTZCSVRfREFUQV9S
RUcpIHsNCj4gKwkJaWYgKChvbWFwLT5mbGFncyAmIE9NQVBfSTJDX0ZMQUdfMTZCSVRfREFUQV9S
RUcpICYmDQo+ICsJCSAgICBvbWFwLT5idWZfbGVuKSB7DQo+ICAJCQl3IHw9ICpvbWFwLT5idWYr
KyA8PCA4Ow0KPiAgCQkJb21hcC0+YnVmX2xlbi0tOw0KPiAgCQl9DQoNCi0tIA0KQWxleGFuZGVy
IFN2ZXJkbGluDQpTaWVtZW5zIEFHDQp3d3cuc2llbWVucy5jb20NCg==
