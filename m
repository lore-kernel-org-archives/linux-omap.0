Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.98
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977943;
	b=pVQE3vRw5v95zQ4Hj2EeI4U9eXKlpLKT/hI4B0Smxo/5RG2vbACjLdcRcSTMaIfocds+
	 sL0L4Exmfe2Ugcs9qon97/vT9gAPiVmQ2lP7PWEBvB6Raaualcr5sohT/yGuq65ZNStGR
	 xqatOLXLhrFgz4nnyzGuDgW1bcEAvqrt3mlhsmkN8Jgoi6Pow4tkUowLMYjRVjyVJUDUN
	 nQeoK+I0E+BFIzqaQGWZHIUPYyjLTBoISwlW5R9Vdcz9jw0O2IN58ty/d7jr9JXNgRNT3
	 lkJ0TUJzCBin8MEavXcd3M83fBLqk/ZUOdDgQtwCdau/Fs+Axzm8kC39CMeSWXzWKMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977943;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=+ZsHcNQyFABKFjFO5nNhmJyqmy4SlroNjA5Cy5DH9JQ=;
	b=MFM3/0DygXMfvELbWIwTWAF5Yujn8rSQq9qoVApR6K6kXpALKJUWmNSG6G+vZY2myNWl
	 kn9AY3YVfpcMpU+s07cMaycyfpxJoRoIM+TXIaPfHTHuGhJM8bpeUep6gsVDNXDINv0HG
	 AiqYAvmutel7uSLLmoYRMI6WClbdyjRJ8oQStZ8M92uqceMkb0KwSKqYPV5SfKhXHdkKa
	 5g/FBGIbMNIA6J/5NQTF7qAE+dGEiHNTr5BfzfZN225077IODgYmYeR8SGLS29rME66Ym
	 CxYDrE4tGFc8qXlB9FobC6C9dnIEpBhc3yUpELGKK95kqtE4jmnuggyod6tCE2VB+HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amperfied.com;
	spf=pass smtp.mailfrom=amperfied.com;
	dkim=pass header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=HJv06nUd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.98
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11021098.outbound.protection.outlook.com [52.101.70.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DF9606A334;
	Fri, 11 Dec 2026 08:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3DF9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amperfied.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amperfied.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=HJv06nUd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cWeRrt8kI7c9iuuf5ZKlR2L6d21ZDGH2mfsSggZToXKHCBe1BCWa5SbNhH2/KaQjecktOSJU5TNWf1RrfAUNDkv7taUbmqHn0BB6STMDDNRSH3ejbRchXOSkPxhI1nlUCKxmv0PPPS5fnqkt1nPIOkNfdMlu6AKX1Mf30fORRJNn9GITeBHU0lfYD9dJbBYuIOW0jT/ZFbnLHD6USBCgI6WSVYTT843LLr9yB/jknksLfEK8q2Swxp0TL+LKUviDHlwrBluQ1bynDv4pdcHDWXdT8Q+5pOicNA1XUZxw4SfVosqalGT9cMU2ZQ3tgCf82ty8E4f4lWh0ti4kyxbHLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+ZsHcNQyFABKFjFO5nNhmJyqmy4SlroNjA5Cy5DH9JQ=;
 b=raDWAjbeu/BPvWCpLaEk/8FGSkwKavCk50QQK2bqObETYXtsHo/cjgaOVamtFC0mzY6VXEuf5ZkdJwISpQUTJWET5jIgLSm+ZCzhAFVnKs2uEk9ZSO8WQgOvvIJdgwZNNSXYPblw68MFLeB8VI5tWCXx8EC0vZKlOJ/2VfRyrj8oMCT5uITC15DnO+ZsyUVv8B+NYpyFSIlSdo2oXkOt3PoJMEP2Ph4sIa44uY7OCEZ8gxbZX19D5QamZ6qf2gT3PUC6uTRNXDBpQS6NF3CUXxBt9L+jZOst0yjo/mfCKdlV6dCUzVjMdukzkeqljX7p3YRzgGmF7ZeF2x5WAVM+cQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amperfied.com; dmarc=pass action=none
 header.from=amperfied.com; dkim=pass header.d=amperfied.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=HDMnet.onmicrosoft.com; s=selector2-HDMnet-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+ZsHcNQyFABKFjFO5nNhmJyqmy4SlroNjA5Cy5DH9JQ=;
 b=HJv06nUd48/ATh6yc/qfwr99RUu01FZLoNihvgG7/kSeYgC/gWEUG2U5ZSRzGKrNDlIpZF2v3IDRMUAOldz5cLrK7tsfNWzfHJWQB1VTY4rmNmgjA5tOTbwzkEZi2jr4BEqQbxx/YldJJ385xdXMctgMzfQgk8uNehFMtK4vb3U=
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 (2603:10a6:20b:7c2::22) by BR2PR05MB065330.eurprd05.prod.outlook.com with
 HTTP via P2P; Fri, 11 Dec 2026 08:32:19 +0000
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281]) by AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281%7]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 08:32:19 +0000
From: "Janocha, Manuel" <Manuel.Janocha@amperfied.com>
To: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "s-vadapalli@ti.com"
	<s-vadapalli@ti.com>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"davem@davemloft.net" <davem@davemloft.net>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "kuba@kernel.org" <kuba@kernel.org>, "vigneshr@ti.com"
	<vigneshr@ti.com>, "rogerq@kernel.org" <rogerq@kernel.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "kuniyu@google.com"
	<kuniyu@google.com>, "linux-omap@vger.kernel.org"
	<linux-omap@vger.kernel.org>
Subject: Re: [PATCH net v4 2/4] net: ethernet: ti: cpsw_ale: serialize ALE
 table accesses
Thread-Topic: [PATCH net v4 2/4] net: ethernet: ti: cpsw_ale: serialize ALE
 table accesses
Thread-Index: AQHdgx/ZDfdDXQ0edUmlyZbuvvzF8bdV97+AgAGWQuA=
Date: Fri, 11 Dec 2026 08:32:19 +0000
Message-ID:
 <AMZPR05MB226513F126C0F381394F5C83CB80532@AMZPR05MB226513.eurprd05.prod.outlook.com>
References: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
	 <20261203-cpsw-ale-lock-v4-2-4ecfbc4bb042@amperfied.com>
 <9dc63d0f71cc8e613d9370702ac200cc1d2916b8.camel@siemens.com>
In-Reply-To: <9dc63d0f71cc8e613d9370702ac200cc1d2916b8.camel@siemens.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amperfied.com;
x-ms-traffictypediagnostic: AMZPR05MB226513:EE_|BR2PR05MB065330:EE_
x-ms-publictraffictype: Email
client-request-id: 0a69e1fc-fdb5-47ea-805b-c5e2c4696446
request-id: c5d1a719-09bc-4515-9a90-08df57614519
x-ms-office365-filtering-correlation-id: c5d1a719-09bc-4515-9a90-08df57614519
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|366016|23010399003|1800799024|376014|22082099003|18002099003|921020|38070700021|10067099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|11063799006|56012099006|4143699003|3023799007;
x-microsoft-antispam-message-info:
 Cwr49BRaVzNPWVJovwTMi/hbdvi6SbKJXEFG1dbbioX4hoki2egT1V3g9JIT0p+YxXrJ+I4sMqKMlMJUVTd3Hkg7s4AD5zQwOKD2sz+X4tIiclcpg177NJPvtTkTuoYh+XtMfnp5T/7RbtKOa4uQPuGc66mOmfHU6v5sjfk2VOhwHYGDWUi0cw6uKlrvy7EEBBTuOL2bHP9BF+mcVokyv6dWq5eC2JMRMCpJ4roV7NcfunZTQ9dAGlvMiX9ugp8nUYNO0hWPkzSNMnGEvINeVBj+JLJbvg8ymiTwbf0Ov3Ju0tuKh1zZjElqxbYEn/yVf5T3CiWD8qOnbeDwADVxfHV20ywY7c1APO9UzSh2tipno34K1+84VtNoKumxbMOqjtG9GxNz4CwNW3z+oQWNj0jDVSbihpwnwmxVWF10BiZDC8quc+eAqx/pWveS46z6bHH85HC5bGL82hKFjLzKOf2JmGTvZEdt+nvH3sbf5GrT6oeQH1vHiS3wZfBnGnkwZQ8hux+iuX3OnMooRyEkQ9Yb7R5mCIf50tEoVDwN+CWhp6+PzcyX/ICx221zYFX/1CaYjBtIszcIIgSk+QUFe/akc3iVZzK7xZ696KnvXcI8OabQPdA2kquIJ3r9UdTxIc5E0u7Qn7GmuZxE0lnzsRElmws4LulJG/0VidNgfThBSWkuoFlos4In+yS/THZoJta9NAwEAqhNA/pnEIKeqFln+iQr3pQe4D6rCEME/OgrzyWTGxvC2rP9y054Sq9u
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(921020)(38070700021)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?43sMBNd4L1n2+V3fj0OLsYpGg1ZpsLTF0fWX5y2r39TR3ezgpGt2QnUtbzSE?=
 =?us-ascii?Q?bMszl3XVuAwg0oa1C4R55WdezqposvnkZpDQUodsSiZqLMP+A8TO4jkiPU4u?=
 =?us-ascii?Q?Xsw+vlVJLMTv+s4rTjBQ+fQMNYllOwkirAS0g68jpCbthEcDhxKsjGNofnln?=
 =?us-ascii?Q?nJ19nDEba04/Zx9FhDd0mFZh4hrpTKB4Jk6e87T7YUpAgfC1/M96Ms5cJ4cy?=
 =?us-ascii?Q?78Xu1On0hQKAApH9NMSxYth/ZNQ74Cemm7z2Ir3xyAs5j9m02kAzdoTW8Lyx?=
 =?us-ascii?Q?rx7BRhQ1DlBvwq34OquCkZYON9OUGmLcNeCo/UnVkWJ461AIWkb9/8tNgRoq?=
 =?us-ascii?Q?CF2YpwTsyJm1uElitjtKxGx9yilMmfz9RSRfY26XCujCw6OyExJFtdL9UrFy?=
 =?us-ascii?Q?KkXqMRDdXexo+HHaZFfEo1WmniXiEURRGf6JN95d4T4AILQhnuj8cDkhDrEO?=
 =?us-ascii?Q?r1a6vvmMKnZRh7DJXz17XFFzBy/wkVRUVHe5XuAdlgaHUj7n9J6wYkqDAReO?=
 =?us-ascii?Q?zXEwmQGHnl/tjS3h37KsO8zyAaL9nbFC71q7X1iEhR08NXbfmJFeOrIkV46H?=
 =?us-ascii?Q?Uk1Wab2oyXCOse3WHxCioPFxuGCGZCaa6VXq/oF4QlNuiRBlpiXk4E8nkoin?=
 =?us-ascii?Q?K/E9GRsaHWgQTf/NrFvIyE++xW9FkK7ll3RJ6YSUWz91v6lQxFZknOx0AvQq?=
 =?us-ascii?Q?/gWEfCThFU22Job5uvxZm1aYZhtZu2W2GlOG/LDiHfGdXNld8eDJUGMn5Q5G?=
 =?us-ascii?Q?uX21H0e1eUrMUnWb7fI7X2bRhXnaWgTweAskAKARtxn1P81iiwlzM8o83zCn?=
 =?us-ascii?Q?xhSvtr2Dsp0uhjcoqql9vcEgDVi77U0ymnJrI8vKV1PismP6hr3xgG1rkjJJ?=
 =?us-ascii?Q?xjl82GE9CRRYwtcH8swcq/pO/mYLKuQr50UN0i25XaQ5VTQnJDazpkg8dsGw?=
 =?us-ascii?Q?c6UfQY2pzRBP+q2Y/tch/yJ4m+nNjXcOxl/fz3YUw9B7JH06Atv2rfcE2T6I?=
 =?us-ascii?Q?T/lr6bEYDamMt4kPpDYqy+xVOhia0JJxUqc0fu0BFFpJR4/arWNqxrP0ChRa?=
 =?us-ascii?Q?7groyKMuljoM69LnL1bmm4JTrlRx7rU9rE4Ixi9puzlgikGwYfH5yBFsVSts?=
 =?us-ascii?Q?yvsjCwSv9mI+dbmptw1sCWKLmEQNrqMfl5aPUZe5++RqmEKhGU0vy1FTo6si?=
 =?us-ascii?Q?8FVKE1+6Os5gEsIlI2dhNQCCi0NGBSPiwsx7uYNojzrQ7hqTSGj0UbQskYdf?=
 =?us-ascii?Q?4cYoI7CGUuiq4Agh/51OOcqfoj6385xOxhYQ3EL2z+dXMlgtp/tlHBntrjOx?=
 =?us-ascii?Q?c8kNQJAA0kHIWbhIqbUcVsNnr59pqzxvRV06Z68KnwOeA0SJCR7wCfTfaSki?=
 =?us-ascii?Q?p/X43A4BfylTAIxhxSSrevNZj0UEokQndxlZCZR7plnj2lUwgnc8b0s0Mnp3?=
 =?us-ascii?Q?0YI0tUCl7BTqieHuPUPkycH20kdZgcAHXoZGHUeFORRVl8Ygmu80ZVr3hH1I?=
 =?us-ascii?Q?0dOgkpd9Tl8TupeHXNQw6gvJPesOYdgitNCU2bhRdngmfK7WREqvQMYglXLp?=
 =?us-ascii?Q?jnqHXDNiShTwflAEo0jMAVEMxZVRyqutzlloPyXbKUB+x1u5kERvL+x9aR5A?=
 =?us-ascii?Q?dfdwTU1VF3OFTtzLGImZsj2op+T279+RCTs3Ha/YdNWG9Uz8CbplHL7bK4CV?=
 =?us-ascii?Q?328zIFHPnnat1FmFHW67eQtNZYmlbCetmwYyop5kAdxukpcAwJk8OaVkKLDD?=
 =?us-ascii?Q?zrN1SNLe+Q=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c5d1a719-09bc-4515-9a90-08df57614519
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 08:32:19.2090
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1ecae040-8cfa-4ec7-b64e-d74102821989
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: O205Uhi00UFQ+9L3ZX02tyfaLgQr1fEDjw6ifpGC7zKLu4FxCff7F+7tDN7W94o4zuJkzi9dln2kIB/uXkFuioj0W9RoZh3PQ8AXQctBq5k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR05MB065330

Hi Alexander,

thank you for the review and for the offer to test.

On Thu, 2026-12-10 at 08:18 +0000, Sverdlin, Alexander wrote:
> > The lock is put into
> > the ALE library instead of repeating that approach in the other
> > drivers because the table protocol (index plus data registers) is an
> > invariant of the library itself, one lock covers all users including
> > the ageout timer, and it does not depend on every present and future
> > caller holding RTNL.
>
> But this is not the case until patch 3/4
> "net: ethernet: ti: cpsw_ale: serialize control register updates",
> right?

Right. This patch only covers the table (index and data registers). The
ageout timer only touches ALE_CONTROL, which the lock covers from 3/4
on. I will fix the wording in v5 and name that patch.

> It could be argued that patch 4/4 would double the bh-disabled latency.

Yes, it does. I measured it on the AM625 board (dual EMAC, 512 entry
table) with an instrumented kernel: hold time of the table lock per
call site, 10 x 120 s of multicast/VLAN churn per variant:

                     without 4/4       with 4/4
                     mean / max        mean / max
  add_mcast          0.34 / 4.3 ms     0.68 / 4.3 ms
  set_allmulti       0.50 / 1.3 ms     0.98 / 1.4 ms
  flush_multicast    0.51 / 7.6 ms     0.98 / 1.3 ms
  vlan_add_modify    1.04 / 5.1 ms     2.05 / 2.3 ms
  control_set        2.7 us            2.7 us

So the mean doubles, as expected from two reads per entry. The
outliers of several ms show up without 4/4 as well. The kernel had
lockdep and spinlock debugging enabled, so the absolute numbers are
too high, the ratio should hold. I will put this below "---" in v5.

> Probably the preferred way forward would be workqueue rework similar
> to cpsw/cpsw_new (c0b5dc73a38f9, 0b8c878d11731) and it's unclear to me
> if this series makes such a rework simpler being an intermediate step
> towards it (or is it a sidestep).

I see the lock as independent of such a rework:

- With rx_mode moved into a work item under RTNL in am65-cpsw and netcp,
  the table accesses would be serialized by RTNL again and the table
  lock would be uncontended. The control register updates from the
  ageout timer and from phylink mac_link_up()/mac_link_down() do not
  run under RTNL, so 3/4 is needed either way.
- 4/4 does not depend on the locking scheme: the wrong reads happen with
  the accesses already serialized.
- The rework changes the rx_mode path of two drivers and when the
  hardware filter is updated, which looks like net-next material to me.
  This series is meant as the small fix for the regression from
  1767bb2d47b7 that can go to stable.

If the maintainers prefer the workqueue approach, I can do that for
am65-cpsw and netcp instead of 1/4 and 2/4 and keep 3/4 and 4/4.

> This is quite a long commit message. Maybe you may think what is
> really essential to remain in the git history and what can go below
> "---". All the development steps of the series belong to the latter.

Agreed. In v5 the changelog keeps the problem, the fix, why the lock is
in the ALE library and a short test summary. The development history and
the per-version numbers move below "---".

Regards,
Manuel
