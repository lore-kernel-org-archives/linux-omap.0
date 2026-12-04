Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.114
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390322;
	b=t9y9NRKd5A93sfPZ2pr73QszrZIkl74mmVnm9rDFa6vV8dRJz2pHUsfDhn/WrgAJ5Qb/
	 vYVnHRxyoet1S3M6Q+nqzwxVj0ZKez6DftFWrK0worNhZlFdJeCSw0ytnX98tb9boSQBT
	 UBZtETyhB5mrO1GjWvKPqUNU8iO42sO/t96jV61sTc+wFCQhsm52nM4msop1kmyrp04vY
	 zQIU0YxNPXkM7Y73THmUr9Cz9DncMgn1FzFy93uiaVyaVg/q1hRTRBChSeskFJWMmx0TE
	 tdN6vEzbsE6h1Q7XbRyFie2kk9xs+B2KkYU5TZfn9LWjDDfmNhJMyKa6vKPcs6M/OBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390322;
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
	bh=pVmMsdWJzLQ6T1IgcjWMB2AJ9hRbOlsRwBlQ0W8JkT4=;
	b=DXhs2k1mBb6wYG31Sx7C1XQJK4v3EwXETEoV9TpZTesgQ//7kmqyYL+wneZ6ZDg+v845
	 puPSGPxFOC/SFEaTOs206bUz8lc13H7QdkJlZa5FCF5RRvkcz14cyby+hhTeb1oFQL5zp
	 vclRINpNmYwP6/MU/lvt24xoC6ZrcVVOIlV7GXlojdoqIr3AZPTJWc0yLdO7KPwoDMJ8b
	 70IHNycXogx0TVsb5V8dusR4kYhwA2b11paBKczgJMklHbvq+g3dC57W2m3oJs9mvoe19
	 B3RHb0S9PKVxWhdwUcHmFsxs9S1pnnfaFwzVTlpBg4s9gLnrxJ9RFnbDGAGIkkCSYgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amperfied.com;
	spf=pass smtp.mailfrom=amperfied.com;
	dkim=pass header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=WFG1a1f6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.114
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023114.outbound.protection.outlook.com [52.101.72.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEFD606A32C;
	Fri,  4 Dec 2026 13:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEFD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amperfied.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amperfied.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=WFG1a1f6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jn3Dv1mylcnswFj/ifEDgDFq7x6IWf5hvNI94maBZGXRBmfJ9x9JLgN+GXnEm75QT5pL/x5csgpjYLDdNUfgGOqR8U+dQp2cEHVkWJ+stgPWXlqEhQZgAEOWGBHrHk/FRZ09Ame5TEWZBIB0i+4OKhuSDAMWfTfFNxalyv4YxvpT40TqftCiToDRQgpF9amYXj/tA2UWmn2Kro2qQgcPCUACATLF9opKLfYXeEbPh5W3JdDwY5mk5GNIAiBskgUTcKRFuY54FKEiefC6MU50sqj336zRwR2ta04P94g9ZdnnLEvhyyk3aNHSAJ8WrFVrsGPDAfuRIDC4KyDXtSWV+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pVmMsdWJzLQ6T1IgcjWMB2AJ9hRbOlsRwBlQ0W8JkT4=;
 b=MkyOvTS37aEFwI0knwLhSFpY7Jz6cTnVe6AfI7t8AKdEhds8FfmjxAGZhyhQdzOWwUZKs9g57MA224vqWWrwXqyzJ9VUhbGX3VF6pgLOx6JkZ8hR2qCPEiwZM64iKm2gCXCAXoNiPTM90JK182ZToY41j2yxOtUABXtr8kRVo/T/AQmJyFOGrvwgMD/uXZa/tHYXiq3qW/XzijWu7409BxH+Yt5A8GIOWqe8cqGiKU5be82wNbxkEiGU6LL62qh0jNBJolHxwmzeuoc9pVQ/E2U9AzutJ58iDjtHTtCqcYoY0vkis7V1vwtFPuLixgzgFLrLCuXb9DKcwAsqm7xRUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amperfied.com; dmarc=pass action=none
 header.from=amperfied.com; dkim=pass header.d=amperfied.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=HDMnet.onmicrosoft.com; s=selector2-HDMnet-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pVmMsdWJzLQ6T1IgcjWMB2AJ9hRbOlsRwBlQ0W8JkT4=;
 b=WFG1a1f6FU+fc/BmH+iS8Vuer3sxYzwvN5CUiFOA/GLaBOaQxFn3TURJ31Rwi/JDGkk8FHn8WffGZPh40cqJIV4FFxYw4vYlEong/D4s1XH8VmspFnXfesclky8GI20bLsUqGbPUS2F/ZAh0RzxZeKuopUihcr5QvRfcBVSvDiw=
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 (2603:10a6:20b:7c2::22) by DB9PR05MB8911.eurprd05.prod.outlook.com
 (2603:10a6:10:371::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 13:18:36 +0000
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281]) by AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 13:18:36 +0000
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
Subject: Re: [PATCH net v4 3/4] net: ethernet: ti: cpsw_ale: serialize control
 register updates
Thread-Topic: [PATCH net v4 3/4] net: ethernet: ti: cpsw_ale: serialize
 control register updates
Thread-Index: AQHdgx/WzlBolUFzK0WU1xUdvLoS87dM1QIAgAAIrcA=
Date: Fri, 4 Dec 2026 13:18:36 +0000
Message-ID:
 <AMZPR05MB226513B3544E8DA3D3A6D07851804A2@AMZPR05MB226513.eurprd05.prod.outlook.com>
References: <20261203-cpsw-ale-lock-v4-3-4ecfbc4bb042@amperfied.com>
 <179638845211.3146.15846010964997411812@kernel.org>
In-Reply-To: <179638845211.3146.15846010964997411812@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amperfied.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AMZPR05MB226513:EE_|DB9PR05MB8911:EE_
x-ms-office365-filtering-correlation-id: fc169146-62ce-4ab2-97a3-08df52091ad7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|7416014|1800799024|261026121527099003|38070700021|10067099003|56012099006|11063799006|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info:
 oyq9wxMYI9vjDkFzf9BtWAFbCBN2QqkdWZDQ9iUW2BtTki2zQKqYntzniCKxKw0KV5QrFfTrj31rtqiyQ1jKX39QnCC1NDF9eQegzJ/SByCv6SYVRcb5QRb8VufQubJja18o7f7XMXkUQZRvTMb07Qo0iSJUtkSe8jV+u0O+qrlE8LBCN3N2//7iiO3At+g3Er/h7OZB/QqcoLTqJXuE6zCf7T/3/NwS0GyY2UmjF+RMzYPsycnW2ib7rbf8AjoonWERnnT+TsN3vB3VrkSmNBwtn1doj5AVQcVuyAxDc61CzhHp3BsT8XLRJjeMFz/kpq25TD2dZbgZpkkQv1NsHXunfe1HUqVncOQo5k/7Vln7u+xUA85y0PYRBK1RzxrQC3JLs74LOzCaH1Q4X4HgtxoI9A9ceN6A+Q6+kfHfuJAvihzsKb31rHRmI8MB6Q5VkYw9QTGie/r9ojsjq7zDXkGa4U1Bzo9WFzC2hjnwv1Q++u/uXvoU0LSjFZh8/0diRMwJ7S4rgjnlwMBhEXXhCIxoEKtqvpuL/LE/hm5/DPqeQAxuPWdz8oahY+dpX88uZxU3HvmB1fVcZZVwsauZE4sU/qezsEQdnbxmok/TwsUT5KWi1mW+F8gIo51Xen3IooSQ3if8VvEd2FxIh57rxon1P8jyZc0YEQoArknd+dx4khj4f6ILttKXi18nDxPOoGLquIKH6+UCtEnmbbMlUblrgfYBAPd2+z04sr7Bt74=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMZPR05MB226513.eurprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(7416014)(1800799024)(261026121527099003)(38070700021)(10067099003)(56012099006)(11063799006)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?3o/nhMLNGaT4V5NdFz4Ty8M5abJE4TX1SVfOnLopp9NMgK5G/4e7B++UsIiQ?=
 =?us-ascii?Q?L0kt2Yufeq3Gq7y77j8xONCXBiUZkK+Zar+LowLwOxeALKCxdaGetvCZ1HC2?=
 =?us-ascii?Q?BgnEdmHgDqnD+Ry70zbWuJm4dzDOz0KmT8jZRp5exWExzK3fEBqj/hGYPkrO?=
 =?us-ascii?Q?iL98nGNsWF339SMd5tLNviRVN6J4/RI7ImU1PghnVgMOT+TGMenMaj9XqGs4?=
 =?us-ascii?Q?BFps8lZd9kuvvr3VBMLZejD/ln4RriG6LBwMYeGCfOdQEF1lU1AmP4e92BfB?=
 =?us-ascii?Q?Cd8KsOCW2irAHwxN8l3RNC/d1KR4RxBVbLqnV1Ck/0+kN0f1Uvu6x9YUbuMS?=
 =?us-ascii?Q?SeDvE/OB7sEssT4MZz1FjNzdINNn4txCXEBG6sqIsMrBGvzE/m9LL7fgCWxu?=
 =?us-ascii?Q?Fym2oZWUrGzHi43VSPHlEZGjDL9TD92ITDbzTsmlmDRmPW0hrcHjhs0W5uyU?=
 =?us-ascii?Q?DUYxn39Zqd2tmyc3+9v5B23gxJ4jvFmNQzqKhs5BjbckOAMf+mYyytxWF0dd?=
 =?us-ascii?Q?P3WyT9XMbjJki8ZbejmOBgrbZjCXtiul1vV/X0eUBizWUdQ4Lr/IcYLuvN2D?=
 =?us-ascii?Q?cvTJ9VMmjeSqjsfF+MOvteMqE6GtBCUb7BkhjCiw+mwQUHitSCHSiUE4aPNt?=
 =?us-ascii?Q?KiRTquT7kK0ku51PLfzVYpZMcTmuyHeWxqaS057QGg9CxT/sFM7Q6K2vyKqK?=
 =?us-ascii?Q?MvHg9JvoP2988DXSCErr3LM1H7YKdcFzmhpJhdJVB9XGO71G63kauKLG8ues?=
 =?us-ascii?Q?C7R8+UJlWDPzif6yXtlWP6IKX0q/yp8PtQGEEwTVrZnGk5kYvUSCn6AMMMky?=
 =?us-ascii?Q?k7LO81dhdA9WNgMNZ3e12uZIXVd4BHQt0X7dtfV2wr0N6mwm5BYMb4o8Aigm?=
 =?us-ascii?Q?EWEND9Xl86VW/jBRoXAs+fbtEMywtdIvM0YH++k42TQiIewnoGLLz2lis/Yl?=
 =?us-ascii?Q?FNDTQyd7WsHtEDZ564CZXrrUm/4riVwzErm3eDniaz/kjzK1WPgPCcX8docN?=
 =?us-ascii?Q?UZatN3W4LQgh5kEu05ZlkRZ27/e3F8zXVii2yXdr30GsM9WPxefMOC/6xMGe?=
 =?us-ascii?Q?1DZmacvGMZKxzoTgYXmVYZ31dd/71g0TrqMLBHe3aG0g8c6vVYEkiYrM46jP?=
 =?us-ascii?Q?oy0hJzhqE60h2c4wKGpzXTXClf1F8S6ljgy539OA2XBPZ19GbO1lY9lW8Mx+?=
 =?us-ascii?Q?w3QjpqaU3M1iaTqLW44tA7XR4twCbpfqOJo9rMa/tIKrvHl/ps1+l+09cxxQ?=
 =?us-ascii?Q?rquQDihlXj4yIN0aR8gTiXuHNf/xuwldZHHh2mIWSMU+bGowndE3eGoGUR2T?=
 =?us-ascii?Q?4Nu2EAg7tIq4TDIqqEcFP5uvWAu8FxETbbBilJepunQUvy3aL7RKQTHqRh5J?=
 =?us-ascii?Q?3nL7dkrd61B458dX4kglOhOGalETHRmn4A/nMKCuBRm+asz+F3zihRhHQ+Dd?=
 =?us-ascii?Q?2bx5fA9hy/t+eN7Aq3zrm9P8Y+/Ku2DMIatDWkXEX6WRCXqF6TbRlECrSkYK?=
 =?us-ascii?Q?PBEed17JO667YRl8RPVMAVidGs0yvux+ZEqgfLWHqVcRlYyVlqI2D5X+pmQ2?=
 =?us-ascii?Q?jsz8o1sCFjgSFJy6Me3JFfQbT9C98x/OJROb1cmI4hX8nEWsJVwtExrKoH0C?=
 =?us-ascii?Q?471DVdKk6ruU+60o65TcqWf/jJgl3MEnI9zJFSMIhai6xqyhEw4kTE2IxqmX?=
 =?us-ascii?Q?Ly+Z9QiG//qKmpnH61s6gF3Cl4s/iaduChTmDHekoKqSTa7JvPRmclPcZed2?=
 =?us-ascii?Q?s/PdCXCvRACArBw8GFxMMtlF7u42ThA=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: fc169146-62ce-4ab2-97a3-08df52091ad7
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 13:18:36.8117
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1ecae040-8cfa-4ec7-b64e-d74102821989
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3X04biYstU4bnTu4lQWHNh3La2EODRCbPFN0RT1c3V7zXlxCzhFk8RoiFW8tlp4f3jrPcCp21yfj537yHIO1bmFFir+quk7TWfpQrCXfmYQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR05MB8911

> Will this patch backport cleanly to the stable trees its tags select?

No. I will drop Cc: stable from this patch in the next revision. The
race was found by review and never seen on hardware, so it does not
need a stable backport. The Fixes tag stays.
