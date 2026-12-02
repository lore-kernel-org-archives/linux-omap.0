Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206681;
	b=HbSwOzsqcE4r1DmmtYALezleBaMsIwVPeOZaEphhhwI3hP/CU+w2ZSOy/FY5Y1EQzg/w
	 3wREJQDE/VBO9jeTRAsCSMiSh41m0mSPbTX1W0g8HHC/RcHIju0a5/QLdl+ja+3WVGbUk
	 ce6muPZ+ezuqNmCjuwigPXEUQR5UWri1awvRmamJrMnJ/xAV+VYJBCSxpu7Y8czH8F7f3
	 7u7fyw1hk0Q6QkH4oNzaxr67SUvKs5hkX/A3Ib1mpH2sswNeysMjo7N3QEZcR1sphAV6V
	 iJYJQba7gKDpOpGU5H+tds7cuYfcf6eurwxnqrecTxf2UpgL1bLxwq0zUVim25tn03w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206681;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=9yPhE5BTCNeMoRA3Fjrzjew4IakcuASjBIwqgG51awc=;
	b=SeLqC8kmyxc7AEHfzFSSSF9h2CtNCTXsToYuC55kFMmNAp5OH1z0DhNoDVpvT7o8kesd
	 LsWp4YcrvA1mfHwXQErDAAJ3mEsy+uCXQnnE1i8meSTDKWLn4+S0Iu6CmeVJGynTyZiiY
	 hr6ta2ybhnfGiAsMjDcYEeCdyMQ0Op4Y7KFGkiWF1T179K8uMdWyNboN2RlKa4YOxTJA9
	 dw+YCgT3AoMLUpphG+dMxDfM3QxDRA4+HEP5Mm22r9255XR8l/g4MPy2Dcenqj79S7l/T
	 Hcx6IpMZ6schgJNxTM7OnlqUKUt11LINsaKfMdYMvuChtQ51bQUSujoNVlF7sqIEONA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amperfied.com;
	spf=pass smtp.mailfrom=amperfied.com;
	dkim=pass header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=gaKnYc0G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.128
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11023128.outbound.protection.outlook.com [40.107.159.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6D2606A323;
	Wed,  2 Dec 2026 10:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C6D2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amperfied.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amperfied.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=gaKnYc0G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tMvWy3bXkfCYVWqkWfEEtYXeDD449DRhxx3ZcooipSKqQAG+apfdQEEbTqn1iQW5PRBzo2TYxSy/a2SPUElFnzD3Zu7o5rSkAkNgdykZb9dqc670EQJkc7B1MzcyFhgIyojPzkL0y0bquzI0RgOzgl8Wqj6oltanDPGFW+SWkC7+z/1Nllz6nU4D1rWP1LSTmTaKASxSmpLim+rWF4j9ZQGNZG5ajll5TtsODHFq1aWYFkdxgTd5JzSdSFwkiQKTz5mXgGElKafqfepIYsp4Tn12kns0Ioh8e5Sy6YMuvxyzLyMKnzrN2kW+CQYltC4kYtvTqx4mKTcrSV3JEnTd6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9yPhE5BTCNeMoRA3Fjrzjew4IakcuASjBIwqgG51awc=;
 b=jAGfkhFiVQIZk/0+aDI8ej1GhvQM0m4flNVACNh++RKXP9SrIt8G5ARnF9FzL9XvB2p2fxA0qUYTZKqOWawEvpW/ClBvQth8qfjMmQrxnsd2ePFMPGOZeNSu/FmzZBxeG3qZnzMH6VCLrWTj11dWk4hQCPmrGbVn+2HeyL+Ctg+i3opFJQEKB0PEqSuKaCH2zWhsX8hf6K4aSuOIjaZ1bHRYnxiVp3MZK6eemMWsoE9IT9mBYI0WAXiuRYiFaaYMoJjO2JUOi2pctuPSwHkFSQIUobQR0ANz7rzjc4EpphyGIBKpBhVq5E+go0TyV9gTRKFkWCTVhAzE4PBVX+R6rA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amperfied.com; dmarc=pass action=none
 header.from=amperfied.com; dkim=pass header.d=amperfied.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=HDMnet.onmicrosoft.com; s=selector2-HDMnet-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9yPhE5BTCNeMoRA3Fjrzjew4IakcuASjBIwqgG51awc=;
 b=gaKnYc0GCqJyanFYxDLT2+91JQuEBtzvLIM5zoV0ublW3gObkbdUXFdTmDmiYLw2DMrAgcMiVBevBdMNq6HO8gXNAbCNbekZ0cy9iWHgo/rb/Zgy88HvFIwG8FxdzQZ4Mo0NN8ey9xclvF64D8qm4K9C6kFg/b0vf75kAgCgxD8=
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 (2603:10a6:20b:7c2::22) by DUZPR05MB10923.eurprd05.prod.outlook.com
 (2603:10a6:10:4b1::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 10:17:57 +0000
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281]) by AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:17:57 +0000
From: "Janocha, Manuel" <Manuel.Janocha@amperfied.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "s-vadapalli@ti.com" <s-vadapalli@ti.com>, "rogerq@kernel.org"
	<rogerq@kernel.org>, "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "linux-omap@vger.kernel.org"
	<linux-omap@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "kuniyu@google.com" <kuniyu@google.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH net v2 2/2] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Topic: [PATCH net v2 2/2] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Index: AQHdgQpL1Ul06EjrfkiV/8v7V6QZmLdIpQoAgADlrZA=
Date: Wed, 2 Dec 2026 10:17:57 +0000
Message-ID:
 <AMZPR05MB226513D6394201E707C747553E804C2@AMZPR05MB226513.eurprd05.prod.outlook.com>
References: <20261130-cpsw-ale-lock-v2-2-c7a59d2178bb@amperfied.com>
 <179615735433.3146.6015574901215340118@kernel.org>
In-Reply-To: <179615735433.3146.6015574901215340118@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amperfied.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AMZPR05MB226513:EE_|DUZPR05MB10923:EE_
x-ms-office365-filtering-correlation-id: f5d900a5-2578-4915-46b1-08df505d8942
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|38070700021|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261022113327099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|4143699003|6133799003;
x-microsoft-antispam-message-info:
 u0hUcqpg1a0R0iBMvaFjgTtzpnwa9+KE0Zbjt5tEUcThqejYVzprUEWRKscM38KDz9Ysqum3Yq/ynYTJ8uZLHr34ieRkXdMhborR+zyja55l4rTPTI+Cnh0FxXzw1oCTLIILZKOqjbd4HnfpeYYQpU4vIBrDD2usropIbdUDqCSr77HhjXVJALHzWo6YZkaHEZJUSXjG1xqm0P+Wgcb9+sa0M+G5bxtP2+GQ7n7hf6p+Y2+CY6hTS2Wn2K9N5Mohc00gTJL+6bvXv7fdz86nUqG5Y/HiNyeVp33zi2nMtQlIHLyvMFS0O7IzKqrZXuPAUFmN2KvvZAXuESBzNrEP+u32F2GZqedsK8yKQJKKk8wCPzZ+LApFlLQ7YgckCOyQIujQikG7VKPBO+RO+45wXaCGvppAprHbZZfy/85bRVGopAfZHIHe3027J6C9HPGbv7Y4W79xXCZjDUX5jqPMme7Jcn1EWh6fISeECXQvKpWc7Wyef4F9VYEOrPwSCX/Y4mtL09tyqRa+WPqDa+BExb1x0BeMxEnQhBEblx9F/gI0+5z6TD6Tm762UdSmXYA8XiDSBTMhxfFi808sDlLou2p3GHWlPA03km4WmB9Qs4ZL7q4zA8vHRG6aEYyxGK6pUQoL3qLkgRpXkdR3wJVAREqDHTZ9+obvpJDY82BYpyC+j9tK1hhkw1iQr/XNYSf0HHDKF+H8Zwyvktv+/unLvQ==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMZPR05MB226513.eurprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(38070700021)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?DGdwCEjdG0GHbNeekPcLKj8xlx+H+9Ck6k5M5rHXGWrUBja0oupJ+fP5hLpH?=
 =?us-ascii?Q?zIbYZE2tHcUl5+cPCzuyV6o+E7cKevu2GsFtZl9XrBqrzr1dLZ+cWTo0Tb5E?=
 =?us-ascii?Q?II58srtST6GwwkfmE5JP7fVvxgSFE34x6n16mg6/1g26bpqfQ61IU+E1/QeG?=
 =?us-ascii?Q?vngwaL/FZgxnheeFd0w7LAKSSARPabmSD02Hge4yVbM1lng6lBTNX11GcaF6?=
 =?us-ascii?Q?+hKVG0XxGUPb/YA+gtSE+haFfVDeLRNK3X3cFrYdEc8N1AuscoiHqkPIq3ez?=
 =?us-ascii?Q?TeCHEzT3IX20fITDkcna0pmcQ4W5i9hm7icjx/Ay9X1CKj86l/1A4K7UJAkY?=
 =?us-ascii?Q?8NB1ii39GnFstlF2yKnrpGK3q7PtVfy88SIaWo5oc6y7MZMDi+4aZRtWebv2?=
 =?us-ascii?Q?8aitblyhmQ7wE02wrnv0nr989SSw1W40jHS81zGpTA3C04HmXxdYiQkxPgWP?=
 =?us-ascii?Q?zihU6O9WkZNUdOAaPtXqk6b23irqQUY+5BBd5+Vd2dAwAb/HStMt76EcJICr?=
 =?us-ascii?Q?8TcADOVwwDAbZHpU7S66sMjeyEQ1Bsn1gYzeR7nSUmBf6jN4DHeBU0w5/Pl7?=
 =?us-ascii?Q?IgcD9G4+MfU9baAamxvVIc7GutZzU202To5SH6Ad0ksCFjHQdqll+b2ZSEtH?=
 =?us-ascii?Q?bHMUOpZI9xmoDoCpGiUPpq/0ohgtnfcATp0e7wz+R1zjX3wi/EzirB+Q7cNX?=
 =?us-ascii?Q?RSS9egm2cQ89F9NBlPfh/NMoVZKZ2p5rGxsPFNV7lDbCi4iGRNpV5twst4i6?=
 =?us-ascii?Q?QsFogYrhjFDkVzs10ew2i2mg/Xx6SLGF1HghCdLZhGc8/vKXi87PIelzciDI?=
 =?us-ascii?Q?1QtZ/iSlOcLzRRSxmn3ZNige53wXo8PuwjrqvFBIqR4/T8QyLwFVSdS+gP/c?=
 =?us-ascii?Q?OZfgNh+/BjtyyJZW/V8UDuCusndHI6gctuK/OvV84egWsReZUCNn/krQnbxj?=
 =?us-ascii?Q?/MURQbluu8YaSJpjQvuYDOw45D6bhS0TwYTvJC/Ustht+uwaSUAAjqFVITRl?=
 =?us-ascii?Q?oy7GDtqMNkmEmPvUZkuEl5Kszz4A9bc6LLPidORHi+iAeMD46BZzHP1KS1qu?=
 =?us-ascii?Q?FisCpoRQhVfSVLMCyICjgIdGVck0W3QfI+TdrSYafpa3T7TRaAl9yl94JqhU?=
 =?us-ascii?Q?IrH1HukIcFehr/8+v0c1sq2i1A47QH9bIr6tSQwtdHeZZh2wr2B4YAWROYZ1?=
 =?us-ascii?Q?mzGum+sa4yG3EWIFZBzX88NrHJoEzEtSbbIBP4O8+/hxJ9KlItR3QWB6kCnX?=
 =?us-ascii?Q?7WmpcrbWxxzhMO1/Al19PTs6t3tQ6Hvq55Vj2zr6vaM+mOqckzmVgJi+VSC1?=
 =?us-ascii?Q?4/eDEhAJUeRNx/WpidJWmqs3YpzJfT/PNEYNLwKN6ev9YyhcYRnBCNdUr4kB?=
 =?us-ascii?Q?pY5oUYHsj0vA4iqVNDOmmgfhEYZq7GR9k4rLwHYWJGxw2i6YL7ngLPrHiPXd?=
 =?us-ascii?Q?yNXczzHMGsP5Z94KMtL2HtqgZOHpsgGHjtN4Ycln+xpJMjffcqcdnLeuvIUf?=
 =?us-ascii?Q?w/UrcUgdYX+E+gm5lZF7XWzby6ZkY0VOcQtxLsUS2sPUTEwM9ouJLDQ12NWr?=
 =?us-ascii?Q?YETypG3h7ZVNPPk+4pEvf2+le1r++DPdaK6Kpc9htEorxro6jI01D1xOlTmF?=
 =?us-ascii?Q?gG8xawhzv5FeaKlJS5jmaWereDFVWDoCj80f67yutRbKrexEKM7Uh0CJreFs?=
 =?us-ascii?Q?d8Irobl9J69+fk1ikEdIIfHtsvIguRVGgIgUg+Hszg8C8AGuM51xbAW4jKoO?=
 =?us-ascii?Q?n9sX9GhKtQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: amperfied.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AMZPR05MB226513.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5d900a5-2578-4915-46b1-08df505d8942
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 10:17:57.4648
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1ecae040-8cfa-4ec7-b64e-d74102821989
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LTI0eWpl6CAwlEFG2QwBI633dNe7gRqPCd55mXhivSF17gxAytmOKx0z+4azp1pEDeAOyNG5I3+wDF3f4R1rYibPmlzJw6akRPLGcEv4Ua0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR05MB10923

> - [Medium] The patch applies an erratum workaround to every ALE variant,
>   but the commit message only gives evidence for some of them.

Agreed. I have evidence for one variant only: the am64-cpswxg ALE on
AM625. v3 adds a feature flag in cpsw_ale_id_match[] and sets it for
"am64-cpswxg" only; all other variants keep the single read and its
cost.

The TI tracker entry I cited (EXT_EP-12856) is about the J7 CPSW,
which would be "j721e-cpswxg". I cannot test that one, so v3 leaves it
alone. If TI can confirm that it is affected, setting the flag there is
a one-line change.

The Fixes: tag was wrong for the same reason. v3 points it at
1dd3841033b3 ("net: ti: cpsw_ale: add driver data for AM64 CPSW3g").

> - [Medium] When all ALE_TABLE_READ_RETRIES (4) read pairs disagree,
>   cpsw_ale_read() (cpsw_ale.c:361-380) logs dev_warn_ratelimited() and...

Agreed, handing out an unverified entry as if it were good is wrong.
In v3 cpsw_ale_read() returns -EIO when the reads do not agree, and
the callers leave the hardware entry alone:

 - the address and VLAN lookups return the error, and the add/del
   functions return it without writing anything. They do not skip the
   entry, because skipping the entry that would have matched creates a
   duplicate;
 - the free and ageable searches skip the index, so it is not handed
   out;
 - the loops over the table (flush_multicast, set_allmulti,
   set_unreg_mcast) skip the write-back for that index.

cpsw_ale_dump() has no way to report an error and keeps what it read;
the changelog will say so.

I have not seen the give-up path on hardware: the warning did not
appear in any of the logged runs (60 on net, 30 on the vendor kernel).

On two reads latching the same wrong value: I cannot rule that out. In
the instrumented runs the two reads of a failing pair always differed,
one was correct and the other held another index's entry or zeros.
With the double read no run lost an entry (60 runs on net, 400 on the
vendor kernel), without it 2 of 19 and 1 of 29 did. I will state this
limit in the changelog.
