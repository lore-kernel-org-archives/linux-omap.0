Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796891043;
	b=wzw2y+rgbNbQPvat/AY093m2iJURENk/y8BrSZ17zhH4nXIxOfNosq1J+iNSXi19dI7o
	 bpq8Y2kP7J4pU8vlU8ajm4WMEYfOCYc5P+aMFuogDrcEspCFihzv1U106AEcVTeMVYNr8
	 2YX5OQVSg2NcM9gkHqlFNrHSprXpZX5R/MQx37UmhZ9SH5CCqtRcAgQJcL6lM76o+lz+w
	 0RTeg2ZCyCit3x++NF/zWf5RcQa6Ho1kgX+M9qtnxhzk+bGuTmgEJJyxLm37i2xAQRgUM
	 HFzR8iDQrf0WjGm/rok+tzzukpw4nm5ODHnQk2Q6Y3plstng4Hf10jcw0KVIHGzMb0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891043;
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
	bh=GNBRXSHk+nJ9/HZu8t/v9p5XKB9ySUHXay04Du+SuLU=;
	b=TC2qR6XhQc16PGk8JnpRgMLIGWB3kciDyx6ZgQecs54fktKucFhsD7DNzJcYtgNJUFlZ
	 hb+zCPrupt52qu6cJ53U0T54Cvkk1qI72K3zj7zyar1SCBfrbOBOA8SkLHd2RhDDiAuCw
	 kWaKbPCxWUbMugAlzX/Sv1M+VdRPpKDrnZpGm5rIeRBuxJqm3QyMRVSrvIuhXewpGQUBb
	 kqkj3DauJlpPZWg/65dpvc0KQGEPqkRdBrXbRz80NUcJtTIdkw6of4Tx8K56LJCTPSa25
	 Wk2gNA5M4uc/rb+88uC/tJlAlj7OzbKkQA1z9rI9fmH+AoghED9BUtStsIDSycFgFeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b="Ba2/7AD3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.21
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013021.outbound.protection.outlook.com [52.101.83.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B78606A31A;
	Thu, 10 Dec 2026 08:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Ba2/7AD3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HYXQT+lXCDeWEF48pU/nORZlm4t2LR82c9R8u63r2ThByUrLf6eIzTlmN8JSOIrzq6FuFo64SKlP7LjIYBZuYgEVZ81VThkm/1W9GF4fZLm518H/Z5sH9KIgB7KYNOmTiutSkUCNnWiqpLTDxbbw7BTTYFxRyLgXQt45oAl+J30BN3KJZD9p7s5qO9sLYwVPOY7/lSUQlT9AzW8NOJhts+rMkeX1KYVYH7G9/jOM8cC2iS+zMf9kt6xCyniSEpdgatQ4t24IZHTb8S01L7UdTDaf+Jc5jLDSQmFxgdXRf4TtV1NJqfHv6XACbVuYmVbQFnhY/GSREmDSkuXabvvVkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GNBRXSHk+nJ9/HZu8t/v9p5XKB9ySUHXay04Du+SuLU=;
 b=DLhH4i2OZR7FzihHG9NdcjjWfFi+KwJNznwc3jEAEV5DWaRAdlXayoJVWccuamcf9QWGm9V9XVn2OXGNmx8RbDX1PkTVCYuO5vZWCZY/zY21uT8Ml7zYeN8zSQf1C1XlUtlr6EhJiZhcOSQKB5Mlv3OL6g1EO4V7YUp0FH77xESQ4eQkVlpobUu8KgTbSu/QnfFGBsr+9A32pxQkbml35er2OaLgljo9jQVYaE7wnk0pEzPjtJvuBq4UNNJt1RrLiGPG2paSYLoKxdNGXDRC8TttFZsKP5aC6oThF+/zHaT0vW5If1WcuCE9m1NC62j5AGvUgH3FfdGqiWffSvtbPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GNBRXSHk+nJ9/HZu8t/v9p5XKB9ySUHXay04Du+SuLU=;
 b=Ba2/7AD32Mx7VNf9/rDphlMjGtxhH0eH1KdWsI2CqKIuniYdobehDNzpLr+V+AS5s2aD9ctNakxRTXb3I9EHjG/SGYeEu3rtAfMU84QoviKlbdZXM85Ga4+R19fGOSWfIVctog2PTQSwNbZmX2LGN0nu0S96IYHMzYOtPZqEDBaYd4KACR4I62j8RDAbMvN95UURHv4zi41eJvuYBVfmrY1O/39nYFcdsWK2rWhey7JqkC7jtm1l04Z7lVMsbwicONpViwpn/aJf/VIfQMFf7akuzF/b0MLDs2wV0qqrfhi7cIEzkHYzHQ1R/JIbbCFN9EMjV94y4juD13ffjFDRTQ==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by DU2PR10MB7677.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 10 Dec
 2026 08:24:00 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 08:23:59 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "andreas@kemnade.info" <andreas@kemnade.info>, "andi.shyti@kernel.org"
	<andi.shyti@kernel.org>
CC: "linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>
Subject: Re: [PATCH 0/4] i2c: omap: Fix interrupt storms and overruns after
 bus disturbances
Thread-Topic: [PATCH 0/4] i2c: omap: Fix interrupt storms and overruns after
 bus disturbances
Thread-Index: AQHdgvy2cjPogkebhkW4oLr4t5yI4rdVJnyAgAAD1ICAAM9RAA==
Date: Thu, 10 Dec 2026 08:23:59 +0000
Message-ID: <012bdfe979d7f120ade8894259b25cc6eb49baa2.camel@siemens.com>
References: <20261203080245.572992-1-alexander.sverdlin@siemens.com>
		<axmwFl7xqDSX1x76@zenone.zhora.eu> <20261209210157.5a830e99@kemnade.info>
In-Reply-To: <20261209210157.5a830e99@kemnade.info>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|DU2PR10MB7677:EE_
x-ms-publictraffictype: Email
client-request-id: 73351c60-86b9-4df2-8501-41ddbdbff736
request-id: 7efe51ef-c8e8-4a8d-613a-08df5696f0e1
x-ms-office365-filtering-correlation-id: 7efe51ef-c8e8-4a8d-613a-08df5696f0e1
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|4143699003|11063799006|56012099006|55112099003|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261021135927099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info:
 AsiwzaBwtOp5aYl6qHVEJHkCwl6p0IYpP5kJ3Bipe4sERSO7ikp583WaMZv23rCXyNh3cegbndcEAke6hR3Yi2VSWqUKr+vlOut6gouoVuoMn8AWWOQ1WCO1wvuO6KDRngez+VSay1Cb8aUw5kRN9cQraQheGECdpOkTt9ZZLP1VVqQx+q4ecw25YCQma+xfbER/keMqt73mpT0r4/l5x6SijZoZLqOWCytYCrvKrw379Cq2WiQAwU7SEWS/ZL+2wXP4Gow9zLJVxMovHINzJjjDtRiObqXYMl13kvQ/xI0mrx5RREpG4qB3rFbaQm5vWW4ioMB/ePFQJYC+zbowKNH/BYToSReEjMU2zoJ6OfTBPb9n9PXbnGV0UtyTnQGh1Zi5o/8ZK64Bt3Ur6PxPiOazUMHszA0MZm3vddAgjX24qm2v2IJDJz+KrkpWF5jKmDqMhI9Wwqa3Un+txXwg3vgS1iEX/dyRWRqCnRm4oUJl9by3hkm+hQrOhnIVmqnrBJ3AdPQsI0GJx1rUe5vmk5DFgYbioWKIBocGt6JvmcUbsdKbhq3ZxkUmgKcnCsRJq3vsWHunv7jXEdsIb1sROzrB+jD3gYMSxKB18LpLHm4HnlAUwbxO5MqqXjyqQ7qO0BvWzlnKmJwpXY5si5CBTGzSGQ3mBJx/Gyy3xvWRvGo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(55112099003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021135927099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Zm45azcwemhqR3U2bTRtdGZuODlyaTQ0TldlNmRyc3FpeXpkTDlkMHJCM1dk?=
 =?utf-8?B?RXk0ODJNcE02eXgzcng0YmZCdHNtODJIL1dzdDFwOHBHRDAvQ0Riblg1OUJH?=
 =?utf-8?B?MzA4ckt3RERaeE9JZ0lleDlPQ3lad2hXaUJLTGNsT25uQ2FtdHpFeUJnSnlN?=
 =?utf-8?B?Zk0rSTh4d2d0dm16YjhZeCtZRWlOblJOUUF2TFIvQlB5WEFhWGNGczdGTS9P?=
 =?utf-8?B?Sms1Y2RlbUtHRjFEeXM5Tjg5L2xQOEM5Tk5FdERoaFJ5dGduZmowTEpPQStv?=
 =?utf-8?B?am9JWDY3aTZEalRmalE2VEx5SGJPSFZsQUhyb2hHQ0luZEZEUk5EWnRQNG1y?=
 =?utf-8?B?SXZKRTBVVFM1ZXRRR3N6RmVrWkZsTE5jckdkRmI0NHBXdm9tOFE3M2pqbkZt?=
 =?utf-8?B?L0N5UkRTZlFtY2Qvb2NRVGRQMEtSOHpvUDdwQ2QxNXVIc2tyNXN3eUFBVmo1?=
 =?utf-8?B?WWV0ekFYVitIdk1QazBnajd5K3BXN0RqN0phTmk4WkttWlFmd2N4N2lUMHZp?=
 =?utf-8?B?UVhsakU3N2JkNWxtVjM0Rk9HRzNLK24xS0c0aXY0R2F1QjJZOTVGNjYyWTVB?=
 =?utf-8?B?emVWUkdIZXV5cittVDFNTEs2ekFkWkcrbXloeERGOFZ1M3lXUjNHb1lRRjlM?=
 =?utf-8?B?bGNKdVZ4blBxeUJxRFAwbm95eGc1NVlYeVREYTl1ZWx4UWllZTkxSU11TWpI?=
 =?utf-8?B?V3JZQ0JuNTFESWI3ekN6U3FEQ3ZjY2FCOC8yalFhTW5sTUhvYnJKaVFHVTdu?=
 =?utf-8?B?M24wc0UzY28xYlgxbmJBVnE3RkFZVUZyV1hTcm16aGFOUTR0SU9ocWlEQnhH?=
 =?utf-8?B?RzVZK3Vzb29qbmlaTE5iRGtzUXV1bmNOOURaSlpwd2lsZ3JyNTl5S0t1cDBu?=
 =?utf-8?B?MjBsL0NVZGZhaXd1RU8wYy9Ya1NyUGJPU2VZekY5YllNem5iN3NWRFRXSzRG?=
 =?utf-8?B?eTNNdlZmeGM1U1lpUUd6ekw4UWZqK0xRNHJkbXhQOExVRTBmV2NDMlArNmpL?=
 =?utf-8?B?MVU0TEo4N2JsUmpPNWVUeCsrSkMrL3VjajFIdWFveEEwcDRLT2dmRy94R0Iw?=
 =?utf-8?B?RW9GUmhRMjVCWitYTThDekg1aUZDSHUvejI0SjBoZDVJVVBXMXZrZEI3UTQr?=
 =?utf-8?B?VVFoWWlUaVZub3dRd0lNTDZSanRUNC8xcTQ1REszaGJRK0dncjRtQlUxMm14?=
 =?utf-8?B?bDlHQ09JZVp6S2xWa3Bwc2JPSWozc0JQbUxDZm1yaGNFQ0doeTNtSVluVzkr?=
 =?utf-8?B?OGJOb1VaL3dmRlVvZzdYU1Q4Nkxvb3B2aFBqbTJwSU5nQWFSdHdBdXhyM2Yw?=
 =?utf-8?B?cUloZC9admZ0Qm1uMjJEZXpWdC9ZcUZlQVljUU5IOFJwWmRkZDIzUUN2MDFq?=
 =?utf-8?B?V2RTZlB2MGloY3pLUlhJK1daa1VQLzZZYm9JdnVETEFpVGk4Y2lkSTI0QjJq?=
 =?utf-8?B?RmFySUtzSUo3dXNaSEtJOUdNRVBYNEYzMUFpem5TbnpQMTJWdHZUMWlYVy9W?=
 =?utf-8?B?VmhpWFY2TUlIbTdNRmszSXlpZTNTVWJ0TlBENmQ0OEduMEljT21HRmdJL2VB?=
 =?utf-8?B?L2pFNndrcUswVElKQ3BOdnhpV3lnTnpyeS9mWDRYWThISitWdWo1Tmx5YllI?=
 =?utf-8?B?UlJjNmxsTFl4MC9OVmhjRDBrN2I3MERzdmtQR3JhY0J1OWtKSXkzUFZ2VkhU?=
 =?utf-8?B?UFR1RjBUZnViZVgzdVg5RmJBTnV3RUZkM25taFQ4Rjgyb1Zac050eUNvR0Q3?=
 =?utf-8?B?WjBtdFhLeFpjZ3BDYTVWQkQvcWJhRzdmWDJLcWVOdVo3eW9Uc2szVlY5ZmY1?=
 =?utf-8?B?UjNjMVFERGRvUW8rcitwaEdJVWNTOWRCOTRFQ2ZWMkRQQnNLOE9GNjYvaWEx?=
 =?utf-8?B?MmFHRXRRb01WOXp4bVJYQm10V0hqNlYyNDkzL21QcjQ2SDJrT0pyOUN3WXZR?=
 =?utf-8?B?SVhFektOWHV4bVVpNVo2ZXVqVm9IbXlYQlhBRFQvSjdCazVuU1dmY1M2dlRF?=
 =?utf-8?B?SXRUTFZuTzlCTS83T0tpTkNjdUZYM0NFL2NqRCs3UGsxdjQzY1l3aDA5R0U1?=
 =?utf-8?B?emhSYXpxOUxaWlZORGE0UU4yZnJpaUUyL2xESTQvYmdvT1FxL3VNTUZOcjlT?=
 =?utf-8?B?WHVyNWZ5WFpnYitMYTBYaUFQRzR2UDBlNy9mTS9od3BmRm94QjFsVUdJSEZC?=
 =?utf-8?B?R2F0djJRZHBNcnIwYVk3Y3JpS09pNHlzR1h2ZE43SE9VZjlkbHA2clJ6ZHEz?=
 =?utf-8?B?MDlFblQ2dlFvYk0zeGN2U3M4SlNiUktFWnc4WmZ1akR3L2RzbzNhZDRtazVO?=
 =?utf-8?B?eDkzZk4yUlFsQTlIUnlGQjdsR2ZFS2RURzlyVUpKM3pFVCs2UGZ4dm5ETzVm?=
 =?utf-8?Q?LJ6QVognFg0xZIB0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <CD5673A1A872C74797883A07582991D0@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7efe51ef-c8e8-4a8d-613a-08df5696f0e1
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 08:23:59.6197
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6bDJ8fPyyrS3oXVOFJjf1L4wdwJFj5UywIuTXrOEKw9rFGCsQRFaE+QRT9hpIJqzwNbvvCXw0N2WIZgml0uL0whsUBYdn5G7yzla12J97js=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR10MB7677

SGkgQW5kcmVhcywNCg0KT24gV2VkLCAyMDI2LTEyLTA5IGF0IDIxOjAxICswMTAwLCBBbmRyZWFz
IEtlbW5hZGUgd3JvdGU6DQo+ID4gPiDCoMKgIGkyYzogb21hcDogQWJvcnQgdGhlIHRyYW5zZmVy
IG9uIHBlcnNpc3RlbnQgd3JvbmctZGlyZWN0aW9uIHN0YXR1cw0KPiA+ID4gwqDCoCBpMmM6IG9t
YXA6IE5ldmVyIG1vdmUgbW9yZSBieXRlcyB0aGFuIHRoZSBtZXNzYWdlIGhhcw0KPiA+ID4gwqDC
oCBpMmM6IG9tYXA6IEZhaWwgdGhlIG1lc3NhZ2Ugb24gdG9vIG11Y2ggd29yayBpbiBvbmUgSVJR
DQo+ID4gPiDCoMKgIGkyYzogb21hcDogUmVzZXQgdGhlIGNvbnRyb2xsZXIgYWZ0ZXIgYXJiaXRy
YXRpb24gbG9zc8KgIA0KPiA+IA0KPiA+IHdvdWxkIGJlIG5pY2UgdG8gaGF2ZSBzb21lb25lIGZy
b20gVEkvT01BUCByZXZpZXdpbmcgdGhlc2UNCj4gPiBwYXRjaGVzLCBidXQgdGhlIGkyYy1vbWFw
IGRyaXZlciBsb29rcyBhbG1vc3QgYWJhbmRvbmVkLg0KPiA+IA0KPiA+IEknbGwgaG9sZCBhIGxp
dHRsZSBtb3JlIHRvIHNlZSBpZiB3ZSBmaW5kIHNvbWUgcmV2aWV3ZXJzLg0KPiA+IA0KPiANCj4g
d2VsbCwgU2FzaGlrbyBmb3VuZCBpc3N1ZXMsIEkgd2FzIGp1c3QgYWJvdXQgdG8gYWRkIG1lIFIt
QnksIGJ1dCB0aGVuIEkNCj4gZm91bmQgdGhlIFNhc2hpa28gZW1haWwuDQoNCmRpZCBpdD8gVGhl
biBJIG11c3QgYmUgZW1iYXJnb2VkIGJ5IFNhc2hpa28gOy0pDQpEaWRuJ3QgcmVjZWl2ZSBhbnl0
aGluZyBvbiB0aGlzIHNlcmllcyBmcm9tIFNhc2hpa28gdXAgdG8gbm93LA0Kb3RoZXJ3aXNlIEkn
ZCBhZGRyZXNzIHRoZSBpc3N1ZXMuDQoNCi0tIA0KQWxleGFuZGVyIFN2ZXJkbGluDQpTaWVtZW5z
IEFHDQp3d3cuc2llbWVucy5jb20NCg==
