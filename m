Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796805000;
	b=t32g/Dv4/oyN4wO8YWC21AGwx/buczqkWulMRuyAptrVVjmrvXke0+mEtN/S87vMJtT0
	 nEy6+MpBb+g/HFDmrLO5O6mbKTmxV35pos2rjLKCrOl3diKCO/ixXzk0/iUSKpv0TOFTG
	 qehbd/CbbWEdwzpxauNcJJOXSGm+3nDcNt557S8DFqsXUcVnO6wlXXmjzSFzveYc/3H81
	 mWbwxhZcxy38Q0eazC+VIB/yqRrBRQn5Qe4PvYWrXkDGi2FX6S7eIj/Ga+NynjyEOy11W
	 rYYGGr+62smTgrfJJ7/ghZHMJk7f0UCU49+ZlkaHdk7mncYe5K44M7YVfBE8dQm3YUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805000;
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
	bh=h5E/ZDz7eXo7n7u83sGXr6pEOFSer0FAgrLF/I9v3p8=;
	b=3JTnMIePIy+1YT09DRY86Zqvso1mcOG4gQmEgVwOYoelBfbTxYkkE4/Ji88HUFo3406u
	 1ITwFUk7jpJ38FDrUAir/ilYfDIXK+UYfnkkMbg/02I6CbHS2SN6tcBOH2N7DpzEPa1qQ
	 W//3TJLluWkqQk+I5/8jSYLXbc+hB/YAyLTxQbwmK4b7ZCyitcBkTrwfZQLqrVwciCO5Q
	 2PB9bjjeSLKVN3lzUSn9c7pXQcXiQWjT6xHeGF2uvazMIXryqoQ9LX13gXzGdUdQQSiOr
	 fzkEMurg32PaGp3QL5K6BOCYCSsZTzG62jJRZQftk/ybcuoDPNDwJdR6RiaJFuFJJDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=NmsjC1Bu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.54
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012054.outbound.protection.outlook.com [52.101.66.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E293A606A32D;
	Wed,  9 Dec 2026 08:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E293A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=NmsjC1Bu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e1rUpNNqJ44og+Xv8SUERY9Hg9Z1pwOR0dyBwum0jVN2agJ6oQBpdGcD8r/urKT7h5QUQC1vti72pF7i7JP61VrQ5WRoNvb1I9//opMzNMBd7IAe6yvugvm2KOY8KQd1VO5xeE3A0WdDNriaaUCWwZ8X/kTN1Nt3YFgywISkmCo1VZvgu/2NiWsETfvnp8MwBF3ASe3+mcE3j2jML8djnnCF5kgGbCF+L6iWjqJlq+1qg8GXd09dMbg1S7Yj2M4ETYh+wjrIXKb9GOsgiSKywooBezVyzB8Kd5hv+pAa1YliNPohOMCC4epCJntL2DG/aZJNFZtHThPrzMpo/Nnwiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h5E/ZDz7eXo7n7u83sGXr6pEOFSer0FAgrLF/I9v3p8=;
 b=Mz5t22ujYrCV0Sgsr86DAERp96gUZgHb5J4JMywoB6TWcFli7O+wYh3yoLwjXzIl9XKf6XDK7GELFcYJe5psZ9GDq8cjzqtrTpDRsc3Q9FEBmdiRCtN3hKp2qsODGZ3xEE3nB0oBtLcL7ZaXz0UgYn/eS1vRLh6WqCJGQ/VoXcSMKmxyHTuwyos/L3EgbYuTOoHdzns9QwNrXaDB0IOAHsGQh2mqydsYPEb6/yjP7LK17IeDC2134FeYlKSlUwIxk9y393DHIbe8DpAhJgpU2AlOVlyZoit0oUDfNtWblGI0LlIBA+Ri613U69bgSTYJbnassrtpIF534Mhx7hiUVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h5E/ZDz7eXo7n7u83sGXr6pEOFSer0FAgrLF/I9v3p8=;
 b=NmsjC1BuPuLOen9XnuQgfpwiPD/zynkAEUvGogqSHtJQ4QoXIA1pxhz7gyPeiqv4536iwF5WljlEGP5ZT6eU4ms2JvQz5bNQRUrfIJrk8IWJFd+d0Fcao2pcTLrFaYQNp+fNiOs4Xp3I95Wqcg4Phaag7tPkJv9NUWhteH/9eOnNszdMYDeCO4CVU00UtNvJFM7zofeHrXQVIdbvCe0RMhPxLr/MEJJfihwFURJJXRy5Sv6Aff4FpM+JFxhxCm/1OzNU2uez6LfwvSRKfukfV4h+sdjXdxuTpXQSHZurVKZO1DWWOyX4CVjDHyX0UFKECKNI2FsXczx+ONi3HuFQ+w==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by AS2PR10MB7479.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 08:29:57 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.000; Wed, 9 Dec 2026
 08:29:56 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "lee@kernel.org" <lee@kernel.org>, "andreas@kemnade.info"
	<andreas@kemnade.info>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>
Subject: Re: [PATCH 04/10] i2c: omap: Check buf_len before buffer accesses in
 data transfer helpers
Thread-Topic: [PATCH 04/10] i2c: omap: Check buf_len before buffer accesses in
 data transfer helpers
Thread-Index: AQHdh2zbwNzKcy8NdU+kRfLpjAyrPbdUXHAAgAADpYA=
Date: Wed, 9 Dec 2026 08:29:56 +0000
Message-ID: <b2af2e6eac43f2ae487668f8ad75fbed5d0ebee6.camel@siemens.com>
References: <20261203183214.1939736-1-lee@kernel.org>
	 <20261203183214.1939736-5-lee@kernel.org>
	 <20261206203737.7b7c0c1b@kemnade.info> <20261207102746.GA12361@kernel.org>
	 <20261209003528.2cdcd7b0@kemnade.info> <20261209081652.GD12361@kernel.org>
In-Reply-To: <20261209081652.GD12361@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|AS2PR10MB7479:EE_
x-ms-publictraffictype: Email
client-request-id: 2d2406c0-6db9-46a7-9120-afb5e1f34f0b
request-id: e74b23ee-95cf-4d82-7328-08df55ce9b68
x-ms-office365-filtering-correlation-id: e74b23ee-95cf-4d82-7328-08df55ce9b68
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|55112099003|38070700021|10067099003|56012099006|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info:
 Vc0pDDZINUVcyrfzzCIwnKyWwt6I26qSvqvxMaroyklhUUvqagxeadlAOmSPD5hBdQoYMvdhVB4tDpMDQxj5fWUe8+IXTpi4s/AI4MDZ1xpF0sQm1xz5jZbBiSpfmRh8QuSbh37lAZViawCUF6mcj+x78v7PUs07/lAitb2vgHKJVI5jMF5urHfiTJJSVk5YJ2nCk+JmDma4KcpVXd+etgqwNImTOPIIEk2+38dvlb8YT5XjS1iU1Qom333kozRI0V/t4uz2qw3NBU09az0bg80prtFnqnxwKVI8vlv2jJPEy+Fvfq1JeNVJc5DEw0zHMkS1CH+/EVoKiJqIsoyywhKJocEiv4oAcqfUbIGCdIM/HyrYpiF0FFdWylEoO3oqeKdET1cEEYRqZ2gu+UH7+Uhj8jOkFx252oMUo96BDoxZ9G3cDpex/DNhxR0Gp3vwx4n0W4VnPjI6SME6A0g0WvuLgvIL4cuCXUKy99SuG/0Negcjz43pvThLodWh7BIuPOc5o2u0m6fGnn3FgitiQfDpMKP/tWiFvSaGoAWSHsw8gVECtaH43gfh15S+ip1GOW2SwIN/lXf8jkFggoos7wIR2U2e6WFmG2sniGsSCyOr1ZyoXepIwv8ZYuYoSFRrWV7dLQOeRKMs9JzzrNAHfGdeFPRjhVMoXixfm8UM2ZY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(55112099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?L0pSUG83TUFjbzJmR1l3WWVCWmRDUWs2M2h2MkFrUWQxMHk1QTFtcGNkb1d6?=
 =?utf-8?B?SGo1bFcvNGtFSmlzYm5VUnk5M1hFa1Z1VzNWd2dtaGRYandhOFN5Q3pMOWYv?=
 =?utf-8?B?WitSanBmYWZLQXFEeU1UdTNDZkp2RUEzYXpLY0pHR0VRdERzUXplRWt5QW9F?=
 =?utf-8?B?ZTRPRTg0UWJNb1NUbENSZjU4TFRNU0RmbHNhZnAvS1lpczNIUGNJbmNlUzY5?=
 =?utf-8?B?eERZVFRNQkxYNU9iMTkxUEtFK1dEWlVPK3kzN3B1cmNEUzB5QUpDdGFEK1U2?=
 =?utf-8?B?UlBrbVRreklTS2wyekJnWG45R0p5VHIxbXhrNDl4SjRWOHAzVkdKazFaWk0v?=
 =?utf-8?B?TGxqcmZqejFPcjlkSG56N0Vlbk51cnpHK21kOWZYUjg1ZTVqSTBmcWlZVFM1?=
 =?utf-8?B?UHJJdXJXdmZUaEtMb3IwYzFvNTdFNUdPdjFabGxhT0lDMzRGYkZWQU5Lb2FO?=
 =?utf-8?B?VW5wd2VFdU1oZDRjZUpRQWhjMWFTRS94SFU0RnQ5MloyaDNOcnNRZmpNU1h2?=
 =?utf-8?B?TGFsVHlidnNFN21ES1hMOU94UFROQWgvQkZlcEEvcHZ2QXExcFovc0l4aWxX?=
 =?utf-8?B?U01kcGJqQSt0aWpwNFJHQWl4OXluUEErdEdHNTBzRVRNSFZ6WUZjNnMzSFpU?=
 =?utf-8?B?bHcvMkYzb2FhRzBNYXlwNEtvTEkveG1mZ1dGTXlIWjNhK2RPNTZVaUR2RGor?=
 =?utf-8?B?djdvdTUydVRnZUZKQjk0VWI1TnE1UU5hYjB5R0tjdEZ5UnR3ZDd3djFseWd0?=
 =?utf-8?B?WXluZURMWnBTOFV1cUh1WFl0NlRhbVBVZFFyQjN5SmdLekxKSlZ6ajBOYVR5?=
 =?utf-8?B?Q3kyakNrcDVScHhiWWc4TmRuUzkxV2pwOXN3N1ZtZTN6UU9NUG9DUVpWTG15?=
 =?utf-8?B?TVVBWWtXb3pwWnpPSVBBRWM0WkRxZ2huY2pKVlRveTBvdDR2NEtaRVRkZXJz?=
 =?utf-8?B?TUVGT0JTd0pTam9KWFRnUVRvTEpqSWwvVGJkQkFzbDFtQnZNOHBhdTlCUXha?=
 =?utf-8?B?bG5Qd2ZiblRRSzdrNklxMHJGb3lhdTQvZmRYQmJ5S255eDAzTmdxTVd1OVJu?=
 =?utf-8?B?NWxIOWRtRWd5cGRRRmJXKzVKeWtSNW43UURLZTlLVStSSFlWazRzV205STd6?=
 =?utf-8?B?dm16ZXJWa0ZQV3RTM24yQWlubTRZWk1DSUNGVzBIeDFwT3ZhTVAvSmZsODFV?=
 =?utf-8?B?YnRjQzIxamowRjdDWUFEZWtGaWFBVjV5MkF6Z1h2c2FyeC90V0UwQk5CUk9i?=
 =?utf-8?B?MUdWV2ZOZ1pldTFlZVNuVEN6aGJpRkRINzdscmViNzlLQjhnMmgxeXJkZVc2?=
 =?utf-8?B?VVFuVFJMUG1nN1RKMjVYUUkyZlQybnlYWUtPVU55T3Z5Vit0Y3JwVzYybmZy?=
 =?utf-8?B?Y1ltUmpDMDJFRzVRbFA2TXZkVmpIalowTUVhN0xzcGxUcFFiK1EyeThKcmNE?=
 =?utf-8?B?Z3VmTmg4Q0NEcnJLenRQOXR5M0MreFpFeXRWc1NpSlNDbTBBSkJaMk0yMHRl?=
 =?utf-8?B?WlpPZE9OMjRJWTBIekUrTlNJTEJYWDJpRFh1dlM1by8yb211dnFXUXdqUS9I?=
 =?utf-8?B?YUM2RVpOT2xvVU1weUhEbzdTbnJxbDR3ZityUUI1aFNYNEM5dDBLbEpKaXQv?=
 =?utf-8?B?Qm1HV3o2NHd0Z2tLamFBRG9NTXRtdytyK2hNNUt6Q3Zvbkc2Qm5keU5EL1VF?=
 =?utf-8?B?M0JVNlRrMExtRDFhL3RNMjVEUzUydGFEQjBTZm9FV2hTcGl4TFNTbkdWZXUw?=
 =?utf-8?B?MFQ0cUpkcktOWFlidnVTZjQ5UDhlemsrYnlmZnlSRjZpL3NoUVBIL09vZFhI?=
 =?utf-8?B?ZjRpTVYvMzBNWmNvZll6QUs5Z0h5bS9WbDJZT05pVllpb0ExUUdaZU5ERGdp?=
 =?utf-8?B?OHI4bnR6STdza2NxdXczQXhNRGNRMXYrbUVvZnVTV2EvZXIwL0pxQ2hnUURK?=
 =?utf-8?B?MVAyb0NnK2cxMC9Ga05Wb2p3dG9uaDRDaEwzdE5ETWE5cGwvNU44RmFWMHJQ?=
 =?utf-8?B?RDVFbW4zYlorNUZyV0JPT3NZbi9UbTlGWnpROVZ3cXE1bzR2aDJnUCtKVCtx?=
 =?utf-8?B?RXlhQkFSN1ZNYlcwc0Q2dC9GVU04bGhhQXZlUTNpcXJ1ZUZpR0NCc1JGOThI?=
 =?utf-8?B?ek5CbUhBYm1aKytLWHhHdGYwSTk3Tk1pVitCUEgzeFMwQWxUZzZJVnQwRldP?=
 =?utf-8?B?RUduNlMzaytBQVNOQ3hJeVJmZ1I3OUJ5RlNidFBubnNRLzVUMzlYeDhGTWtq?=
 =?utf-8?B?V3kwcElGbE41NjdabVpJM3V6TzV0by9zanhJTG4zczdwZTFZSDhFbTJDYWM0?=
 =?utf-8?B?Q1dBSzcvR0VlcktGWTdtTkpjZnRlKy9NMFBZR0VpY09RUTdoQnlQbmEyZXEx?=
 =?utf-8?Q?akrjyBQnxg0GmTck=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DB34327DFA7B9F4D95CDE28A0AFC75C3@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e74b23ee-95cf-4d82-7328-08df55ce9b68
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 08:29:56.8707
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sew0vzQuivfJS4jpGzdk9ZO7c8i+xIMhby4/KZ8+3dlabTPp/PCV0H1QPexrkBsovfaNbC+NlXzefDzfR37uuMlCdeWAGFK1gC8TF+gAQf8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7479

SGkgTGVlLA0KDQpPbiBXZWQsIDIwMjYtMTItMDkgYXQgMDg6MTYgKzAwMDAsIExlZSBKb25lcyB3
cm90ZToNCj4gPiA+ID4gPiBvbWFwX2kyY19yZWNlaXZlX2RhdGEoKSBhbmQgb21hcF9pMmNfdHJh
bnNtaXRfZGF0YSgpIGRlcmVmZXJlbmNlDQo+ID4gPiA+ID4gb21hcC0+YnVmIHdpdGhvdXQgY2hl
Y2tpbmcgb21hcC0+YnVmX2xlbi7CoCBPbiBjb250cm9sbGVycyB3aXRoDQo+ID4gPiA+ID4gT01B
UF9JMkNfRkxBR18xNkJJVF9EQVRBX1JFRywgYW55IG9kZC1sZW5ndGggbWVzc2FnZSByZWFkcyBv
ciB3cml0ZXMNCj4gPiA+ID4gPiBvbmUgYnl0ZSBwYXN0IG1zZy0+YnVmIGFuZCB1bmRlcmZsb3dz
IG9tYXAtPmJ1Zl9sZW47IEZJRk8gY291bnRzDQo+ID4gPiA+ID4gZXhjZWVkaW5nIG9tYXAtPmJ1
Zl9sZW4gYWxzbyBvdmVyZmxvdyB0aGUgbWVzc2FnZSBidWZmZXIuDQo+ID4gPiA+ID4gDQo+ID4g
PiA+ID4gR3VhcmQgYWxsIG9tYXAtPmJ1ZiBhY2Nlc3NlcyBhbmQgb21hcC0+YnVmX2xlbiBkZWNy
ZW1lbnRzIGFnYWluc3QgYQ0KPiA+ID4gPiA+IHplcm8gcmVtYWluaW5nIGxlbmd0aCwgbWF0Y2hp
bmcgb21hcF9pMmNfb21hcDFfaXNyKCkuDQo+ID4gPiA+ID4gDQo+ID4gPiA+ID4gRml4ZXM6IGRk
NzQ1NDhkZGVjZSAoImkyYzogb21hcDogcmVzaXplIGZpZm9zIGJlZm9yZSBlYWNoIG1lc3NhZ2Ui
KQ0KPiA+ID4gPiA+IENsb3NlczogaHR0cHM6Ly9zYXNoaWtvLmRldi8jL2J1Zy9saW51eC0yODhj
YTY1YS01NWM3LTQ2NTEtOGQyNy0yNjI5ZTE1ODEwNmUNCj4gPiA+ID4gPiBDYzogc3RhYmxlQHZn
ZXIua2VybmVsLm9yZw0KPiA+ID4gPiA+IFNpZ25lZC1vZmYtYnk6IExlZSBKb25lcyA8bGVlQGtl
cm5lbC5vcmc+wqAgDQo+ID4gPiA+IA0KPiA+ID4gPiBJIGxvb2tlZCBhZ2Fpbiwgc2VlbXMgdGhh
dCANCj4gPiA+ID4gDQo+ID4gPiA+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2xpbnV4LWkyYy8y
MDI2MTIwMzA4MDI0NS41NzI5OTItMy1hbGV4YW5kZXIuc3ZlcmRsaW5Ac2llbWVucy5jb20vDQo+
ID4gPiA+IA0KPiA+ID4gPiBhbHNvIHByYWN0aWNhbGx5IGZpeGVzIGEgdmlzaWJsZSBwcm9ibGVt
IHRoZSBwcm9ibGVtIGFuZCB0b3VjaGVzIHRoZSBzYW1lIGNvZGUuwqAgDQo+ID4gPiANCj4gPiA+
IEFyZSB5b3Ugc2F5aW5nIHRoYXQgeW91J2QgcmF0aGVyIEkgZHJvcHBlZCB0aGlzIHBhdGNoPw0K
PiA+ID4gDQo+ID4gPiBJIGhhdmUgbm8gcHJvYmxlbSBkb2luZyBzbyAtIEkganVzdCB3YW50IHlv
dSB0byBiZSBleHBsaWNpdC4NCj4gPiA+IA0KPiA+IEkgZGlkIG5vdCBsb29rIGF0IHRoYXQgc2Vy
aWVzIGVhcmxpZXIsIG15IG1haW4gaW50ZW50aW9uIHdhcyBqdXN0IHRvDQo+ID4gcmFpc2UgYXdh
cmVuZXMuDQo+ID4gDQo+ID4gVGhlcmUgYXJlIHNvbWUgbW9yZSBpc3N1ZXMgZm91bmQgYnkgU2Fz
aGlrbyBpbiB0aGF0IG90aGVyIHNlcmllcy4gUHJvYmFibHkNCj4gPiB0aGF0IG5lZWRzIG1vcmUg
Y29va2luZyB0aGFuIHlvdXIgc2VyaWVzLCBidXQgZml4ZXMgbW9yZSwgYnV0IGNhbg0KPiA+IGJl
IGVhc2lseSByZWJhc2VkLg0KPiA+IA0KPiA+IFNvIHlvdSBzaG91bGQgbm90IGRyb3AgeW91ciBw
YXRjaCwgc28gdGhhdCB0aGlzIGNyaXRpY2FsIHRoaW5nDQo+ID4gY2FuIGdvIGluIG1vcmUgZmFz
dC10cmFjay4NCj4gPiANCj4gPiBpZiB5b3UgbmVlZCB0byBhZGQgYSB2MiBhbnl3YXlzLCB5b3Ug
Y2FuIGFkZCBhIGNvbW1lbnQgbGlrZSAicmVwb3J0ZWQgYWZ0ZXIgYSBkaXN0dXJiYW5jZSBvbiB0
aGUgYnVzLiINCj4gDQo+IE5vdCBzdXJlIEkgdW5kZXJzdGFuZCB0aGlzIGNvbW1lbnQuDQo+IA0K
PiBUaGVzZSBhcmUgU2FzaGlrbyBmaW5kaW5ncy7CoCBXZSBkaWQgbm90IGV4cGVyaWVuY2UgYW55
IGRpc3R1cmJhbmNlLg0KDQpJIGJlbGlldmUsIEFuZHJlYXMgbWVhbnQgdGhhdCB0aGlzIGlzc3Vl
IGlzIG5vdCBwdXJlbHktdGhlb3JldGljYWwsIHdlDQpjYW4gcmVwcm9kdWNlIGl0IGluIHByYWN0
aWNlIChtZXNzaW5nIHdpdGggdGhlIGJ1cyBmb3IgdGhlIHRlc3QsIGJ1dA0KaXQgYWxsIHN0YXJ0
ZWQgYXMgc29tZXRoaW5nIGhhcHBlbmluZyBpbiB0aGUgd2lsZCkuDQoNCllvdSBjYW4gY29uc2lk
ZXIgbXkgcGF0Y2ggYWJvdmUgYXMgYSBjb25maXJtYXRpb24gb3IgYSByZXBvcnQgdGhhdA0KdGhl
IGlzc3VlIGhhcHBlbnMgaW4gcHJhY3RpY2UuDQoNCi0tIA0KQWxleGFuZGVyIFN2ZXJkbGluDQpT
aWVtZW5zIEFHDQp3d3cuc2llbWVucy5jb20NCg==
