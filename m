Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.114
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390323;
	b=qKhso9O2UuaKygyjSOvc3J6znWmDUAMCh9p57N27pDgnzqtJLUCsPdhiIR8LZAZZornB
	 4yxHFE/HdVsUupxPdpZD/zzaf4CFV43ZCMJRhVxSgtwzti0rdocFWOcQvH26QbJ44Ji/U
	 ZVmWfgFBFzPS3+2mTxv3uhAQOjm7tEYX0E5PpwwkOZTjlz14ZaRUUi9TCuv41/wGT/ZVI
	 vaD/GOeJR0oBB7kklazZttWUcpx7clOSa8YDTkE4tvBHTUBJtuNI+LGWc1z+Sye42QGjv
	 TzOi1/bX5J/rB9HL76JADD95fqCpC5aSLnamSvE+GbHGimu0w1X86Cbk+Dqy1OBrUIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390323;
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
	bh=OSihAAf5q94l/2kK+By00Dpgv6a8SyX/XnFvOc/zXrw=;
	b=amAaofhh7I0cRUiq4rzgpKaof1UU/ZLCUDhzPPeGwqw4Sem4OySPnY2MPwYISClpmwKc
	 n9YAsAnDlueHcVrq7w5N2+oeYHq1a07XNgF0WRcU0Z8CIOXBNAfHbHdS6EniPpJd6wF9e
	 L1iO2jRqE2NTGye0o9AVadAfNFNbzPlFpjG2h2BZxTjwqsCj8euhTR4puUhUTPFd0ZCbF
	 J/vjb/aWvWZ4SDY1XTzkx0nuwXHrB1Nz2sL6p5O2U7J9IqyJxTdAj5OPm8LyyWJlpz2Qx
	 wz/1Fuw7y7xj1mAeR+73VXCF+RxErv38nu9vVm+fgBzdxb/6vJ4XpODnbViHUnIr4EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amperfied.com;
	spf=pass smtp.mailfrom=amperfied.com;
	dkim=pass header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=Zdz8thd5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.114
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023114.outbound.protection.outlook.com [52.101.72.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED24606A330;
	Fri,  4 Dec 2026 13:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED24606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amperfied.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amperfied.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=Zdz8thd5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GzKkdyzLqWi2paLtAEs783UMEM4K4EU0WSR6RjSIzLcSe2mYta/z7bDt/WhOa+2QQvMUooAwTO8r0nUtxvN9ZjGuOigpMA14ZIiIdRfyLuWz0+BhCxi7ChfJXw/RORq+RAVv8JnGXpGQLWnQMXtZmeUyE03rA+K/81E9ERIeiv74bu2XgcEPlMLKuLb12TJtKoZzV2nzkVWM3RUqFqTAzi+yQBlIS3CHyBYGdOkMJFrIY2QBP01yUDlsiOfHZfCgyi4p0dhlsW4zzq2RblbqxsAlFJPNI0OwHrpJIWUguOqWI2R0muKUc5ZCvTjo1MJLlFaa30ctsmHBr7d3fCZqJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OSihAAf5q94l/2kK+By00Dpgv6a8SyX/XnFvOc/zXrw=;
 b=Z23vXuGtxZvj4FLzbLZldynErAFwUBuSXXOx+v6HfG+5cIwwiOUa5bOLmoQeEXTxoxY6hF71nFSdipz8w/0A/xn2qE58jaQqlTBgJDWpYx4n1NgJn0K9ZcYEci4jnmIo5+tZe8OALFHT5VTGBuZY/D41gij+LdlQcXr5NV2OQ35eqBxjAxUs7tF0AAXoiNUAs2p7qgNo0uwIHbbDd1/TVOzFl49fVMPdNdikb/vN5qd/6ts3AXEeRrYp/011uauw440jtmfWFSpoLNhcIJgkbXmB1x8odeWjQcw4pYUvfefGo2lSrkPKr0Q7iMiilMdeZsqsbPCWvzScvyXHzs1BuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amperfied.com; dmarc=pass action=none
 header.from=amperfied.com; dkim=pass header.d=amperfied.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=HDMnet.onmicrosoft.com; s=selector2-HDMnet-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OSihAAf5q94l/2kK+By00Dpgv6a8SyX/XnFvOc/zXrw=;
 b=Zdz8thd5OjbvuFCsQ4J/O/B1ebOR5mw8i9MFER+X2NkVECdvXjJsoDxH1mHO+qWvEb6gH488WqzKMv69+XSkywS57p+/LvMQO+kLyeWN5qOFdAwgNk1MpUrb+yHT2FnvhqlCnKuZg81aDV90BlbPCMGJReyNRI6xvHXrXA3cHlk=
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 (2603:10a6:20b:7c2::22) by DB9PR05MB8911.eurprd05.prod.outlook.com
 (2603:10a6:10:371::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 13:18:41 +0000
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281]) by AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 13:18:41 +0000
From: "Janocha, Manuel" <Manuel.Janocha@amperfied.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "s-vadapalli@ti.com" <s-vadapalli@ti.com>, "rogerq@kernel.org"
	<rogerq@kernel.org>, "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "vigneshr@ti.com" <vigneshr@ti.com>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "kuniyu@google.com"
	<kuniyu@google.com>
Subject: Re: [PATCH net v4 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Topic: [PATCH net v4 4/4] net: ethernet: ti: cpsw_ale: verify ALE table
 reads
Thread-Index: AQHdgx/XZs0cG2T9h0e2Zur4yA/aBrdM1QOAgAAIsVA=
Date: Fri, 4 Dec 2026 13:18:40 +0000
Message-ID:
 <AMZPR05MB226513A5E2E53D70B2CDCD6D94804A2@AMZPR05MB226513.eurprd05.prod.outlook.com>
References: <20261203-cpsw-ale-lock-v4-4-4ecfbc4bb042@amperfied.com>
 <179638845330.3146.9315395558299268483@kernel.org>
In-Reply-To: <179638845330.3146.9315395558299268483@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amperfied.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AMZPR05MB226513:EE_|DB9PR05MB8911:EE_
x-ms-office365-filtering-correlation-id: 7e90339d-d15e-41ed-610f-08df52091d53
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|7416014|1800799024|261026121527099003|38070700021|261022113327099003|261021121427099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|261021123027099003|11063799006|18002099003|22082099003|4143699003|6133799003;
x-microsoft-antispam-message-info:
 DpPgyDQmoEL1zXefM7mcLrDs1DNRvtvGTHNIVpEjEADS76U55aTjPNvjvvHSMBzUaTKVSUkEjjz5Hz4mZJmYTVkRA2E5UU6lJ9sag1dMi1JiMquyDOSeS9jetjuocKT2maNOLeWQ1KMtGnqrqKhHI7bmyhwOAL2ENUGuxScqN5PgriB3P/I3bGzHpAmdY5PZmVOxlRs/g99aG2Ajunoqdz5/c3yfCVlN8tA/JvHa9/nszaIpBL8u3Mxo1fMIGltlunRPGGaXg6E2viDj9G4PMKp6nI0UO9XYGy4yVqUzsjVppAfSYHIOFFwvGVtdLK8Ogh02IYHbR7XrqapwTw3eLOefJNdKk3zE3gxSSFibKUK24vqoQro1FldMOusGIb+XHdfFLcsNT5WchVkPvT+4EX6uVZoRd2RrjlAMrthoRvL/Q3qdLTsKqY7X00LhrpRo8NSI9rLSsuM7qmA92akhOk6LqZL7YzubbinWuM6uaFcQ3KkChunoYGnNz9n42UwA6VIFp97JlQv4o7ktdEAuzhc/d8wycaYsqoIHHprwMm3FKu2Zxza8Af3FHerlMEDolLGmCgHqrvQyxE8es2nM1jtHgPWE6c+1NT8l5WJsQFqoqHldzvYBFaovUxeMGomWqspHK0nH+6jv/ETTmH8MSar6/IESJJjeA90mgHtOsmeUzjotRAT6g+5myHIvpoRXUQCkwU+Yg/yErqR0Xur9bUfZB7g8GlB24NLGiU/lN9A=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMZPR05MB226513.eurprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(7416014)(1800799024)(261026121527099003)(38070700021)(261022113327099003)(261021121427099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261021123027099003)(11063799006)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?OzUqvxPzZFacoCXFYT5u/oHqFzNvwiFgdqqsTcTTrfV/mt5eSWL11dgrNP8u?=
 =?us-ascii?Q?YzcbPfYM6fT4GDYdoehD58qw08Dj9npWvNi4gWzqdAvjFwvLj7rjFBQhrjGr?=
 =?us-ascii?Q?mf31TwneosIWxhmCueoYJUpPMoawBf03u5t2ReBzUU4kl3vS1SE73kxsi5gZ?=
 =?us-ascii?Q?KB1v2z0Gi4JKjLdnWLrCYk2NQN3gbVvO6anElXWOtgS6GzpSlmsJcZ7mPyBZ?=
 =?us-ascii?Q?cVrPRPEHTmq8UXL+N3kShqrT5N5LCdQhZv2flMRtpl30SGKSat8eRVZvIECC?=
 =?us-ascii?Q?kYhioyxWKYbJGHaobI9b7hW/vh30VRNfuyAyZ+eT4d4Rit2cPj9pbnK2rrxb?=
 =?us-ascii?Q?rETsxYeoOX7fMzwXVWiNNfLRLYOxVYGe8CP8vel/LWCuN3BLEw6IN8Mfh/Eg?=
 =?us-ascii?Q?a4Oga3+LLKOjC1BpiTzVRed2hrTQHlNVHDEoCPx53Zg6y6lkrgDxp6q/j94t?=
 =?us-ascii?Q?tufrRrvkf1nHQxEPR/Y5ijbhIWXozMK8PtepIldklTzgm5Sdu4Gni3kjKVWa?=
 =?us-ascii?Q?SYPuFqg97Q2NBGtjnSz20MRAFojnCH0Mvk6LoBlGu6TOEBA4szxXpBLqKfr6?=
 =?us-ascii?Q?zN2+92RwReqsKEduPc5Gtz0bpihk9bt9ZHg0QgY5M4f+/ZF35aqelTdwTkSY?=
 =?us-ascii?Q?lUazl04LpemwqzZ5zdeMTuXQShTBJXZ9KQVggWK6fU3Xqi4h5PBBFLH+ZZ8k?=
 =?us-ascii?Q?mqcsu7n2wfd21iMpun30hw/lgS45J1AYcSmE2avpLud2NbE+KP+p+C8TD9s+?=
 =?us-ascii?Q?EgJmx33WKi6nJvDX/CC/EI5R89jRcPVilw/ZRyKdxS2ZzsDQZlbBJ2d6nTIs?=
 =?us-ascii?Q?0hIxXW2IivT2g1wwnHYuWcwvsNEQIKf3hobwbAL2uJ6xIJSo3JPs2OITaKeD?=
 =?us-ascii?Q?gsRv7CWW5SwBnMVZd2rZNo4syESYYlLJc+BNCVIW5VJ+AZshsI8GXIMgFSd/?=
 =?us-ascii?Q?Lg/rf37bAXBM1HlzyZvPvRD5V+hrxSAyXxK5lKfysBAUTCmO5T44VfCXk1aC?=
 =?us-ascii?Q?WIHBZwSi5nH7jGkdPtATRH7TJNscIIFks5/0kWfP9vwrzoOUr7FbdqTU1taA?=
 =?us-ascii?Q?pPZjY5nqmG3epQx7z2TIJ92qEeozUtSBHlPRuyWSpap1CYK6tnGlu3pHD+CT?=
 =?us-ascii?Q?aHqjpFOl2LLEFqSb3fdRz4VicBNj8wj2KE5h/HuUzE+hNpfGkvjdttK4LYxk?=
 =?us-ascii?Q?vVnw4aMajMhvf+RLhrNfquRrUkAW8Zq17JSgdZ8wOMOdtKklf7UJeyIYMoE+?=
 =?us-ascii?Q?OlLm2nl38V6P3Hb2nySdlw2f1TrG5ILX8LA9mewMHDN7TdkebCuOZKvsKgOP?=
 =?us-ascii?Q?P800p/ml2m/AqiDCyHV+xIhKJxRxisEZxNzZKvkTKkQFrJ+o2e5/88afw9PI?=
 =?us-ascii?Q?mAGOC2oKxm9JWHTbBjcJzvbabLsozzlx4H1kxHbGm35WFSRntCrzfNskCCox?=
 =?us-ascii?Q?TuQ3nOjTkzlqWSKFCbYI49m7ZLcGLDUufcbJUYJh4q340ksdEAuWFpCLfrhm?=
 =?us-ascii?Q?fAV9J5lT1MNjszs4MC1pqzi/SozYuCDkzMizWQyyrDm/ftxR37ZMJ1dPcvEV?=
 =?us-ascii?Q?WezBUmmq/ldaM9wnBuFYPpiAETgvbLaCfXFY/cLyS0WBlrO9PG7JpZdBVQxs?=
 =?us-ascii?Q?e5sLZbNd3bg55f2Tf4bKy1wUMbdLAFwgOAEMmybD3hV2ris0cQd6U7pXFUK6?=
 =?us-ascii?Q?UlIdqJB6eTd9Ao/zSaufuWgp9aUQFpJ8RyDrdyjE1hNjkWdMsG8CyzNYs+Nl?=
 =?us-ascii?Q?j8eU7V7Q+w=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e90339d-d15e-41ed-610f-08df52091d53
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 13:18:40.9833
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1ecae040-8cfa-4ec7-b64e-d74102821989
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ojzeLCXMM6CBYGjqcDO5UX579sstmHXzg646eLkc3P7pgH1OVgWGK17rCMtX8RELJX4ajoYxNdlnQE15O2CFIzJGWDXZ5OdZzcDIZWlTM+E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR05MB8911

> Does this -EIO reach anything that acts on it?
[...]
> Should these callers propagate or retry on -EIO? Alternatively, should
> the match functions skip the unreadable index when it cannot be the
> entry being looked up?

As for v3: am65-cpsw-nuss drops the -EIO, as it drops the add and
delete results today. It only comes after four read pairs that did not
match. The hardware entry then stays as it is and a ratelimited warning
names the index. Acting on the result in the am65 callers would be a
separate driver change, not part of this fix.

Skipping the unreadable index is not safe. The match functions cannot
tell whether that index holds the entry being looked up, and if it
does, an add would allocate a second entry for the same VLAN or
address.

> This is a pre-existing issue, but now that the suspend result depends
> on this dump: can common->ale_context be NULL here?

Yes, the allocation in am65_cpsw_nuss_probe() is not checked. This does
not depend on this series, because the dump already wrote through that
pointer before it. I will send a separate fix for net.
