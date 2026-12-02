Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.98
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206681;
	b=EJkWm+Zc6JTuFZu/gNgZ4vkHxlfsBREhtQ/p5MZDbrl6NBrTV/85QanpcNRd6m8xT3yR
	 b5PCPad3XGTdx1zoguQ4JBr+vNsEOj2WbZOIpcBVtsrAypFl3puIQnQHtMpzCqoAarRn+
	 d+wWmSLfkSKMf93rH+0kIL2WahPZBS6d7p89TIsYp+6adYplqvBQL2682qODTLj4HkzSk
	 z/nax2IVUgLb6rDeVqXpOpS7MjC7qti1/J4y40n3FaLuH0sBupz7EiDZLgVOAqrccahEh
	 nunGnj2L8XPgLtAjKSjuKoV9CRmP/JNZ7S152l5SaZrn+ZpLJ28DvofzVUaxsgl6cLw==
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
	bh=hyyOsqr3NW8xFUicaua+UVGw4ajg+nFHc3JXnxjkriU=;
	b=Jx3686S9xxVCqv11z9K/dwtDYU78RXztQjD50RyJTX/tYEaJFojwSBvP6szVnsWR2H6v
	 NDVHkVoIjAfpRbLOnM0SuByXRde6BuooLqxA4MDZY+IXkakwvbQqqIxEWSPURm2DMLhtl
	 HgZBOCQZVjmUB2XIhk6FdffwcJ98dLjvzysi1nA9EtMIT4eqg4PEYEgFQmJQeEdlSwhi2
	 oAmVuCHIWSGeGj/CKAgGRa903W7ewiLzsJGOCH/uGDub+3UptEMxn98ZpxYfTQoAdUhJQ
	 GmLbTLdvwVFSpe6EYdihnXuidcaVAoxZCjtXE5MSlaNr7pv9DcLwZd9FhoRPFGr3hCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amperfied.com;
	spf=pass smtp.mailfrom=amperfied.com;
	dkim=pass header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=ZxsEpvcT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.98
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11021098.outbound.protection.outlook.com [52.101.70.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52132606A32C;
	Wed,  2 Dec 2026 10:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52132606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amperfied.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amperfied.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=ZxsEpvcT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D6q5+6sCU+r2F4Jw/fT2nNKCcX8K78kgeBLf2zl31OHSy9xQC40tKrN6uoNT6MKJ8NvEQepydQ3jsSLoJMidM2TnAcqmrcuvYlIQgVYEEfdJ7PLyCTI6mb+6aLk2zlO3Thxlj21nOeCWSGgYONt6dDNtZtgambCjjPVCamQ2x9FZ3TUQ1kWqf7+96YtK9v/afVa3SPPeXok2Sjh6DovbAr1B6zNJjB/vnWpVff7IbJNuRPZ3oRZ0TWL0i/ej3ATLWyqc9jKnLsW6L1pfYHZd1+/BxF1oNGaBKOpWRRTWQQhsQF8DApXaFFRhxW9BIQY3Gz9T+aEhVHZw1l0bRqbZ+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hyyOsqr3NW8xFUicaua+UVGw4ajg+nFHc3JXnxjkriU=;
 b=X/sxVvYE+7QEJOzBkHG9q9wkvJpGsYuZb/Zg/qhl5Dp/LtFIaJRmgNXre5d4Qq6Um9YtzS2ssSJr25TIiB/5GC+DwcfeqF9R/DcOqLweossvy+uN3AAT7e9ZRRz/LTQbkKlOogbOKg+TztvD/Mn5/n7cZpjAgeDBc/4M48TRmnSFqEM7p8sWBlGYsnMGTIXg0Ubb9ZzuRS8eota26h+SS8beethBh2pZNTn13vLyUVKcZgF36A4oXPH34567TOsOebTHjFcaE7m5ddoF9oWq1rjROteBPNJ3UtOJhIrHuPSh76m19dXOoacipO1Ydes30HWJ593G2bM+Ibd84kPT1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amperfied.com; dmarc=pass action=none
 header.from=amperfied.com; dkim=pass header.d=amperfied.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=HDMnet.onmicrosoft.com; s=selector2-HDMnet-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hyyOsqr3NW8xFUicaua+UVGw4ajg+nFHc3JXnxjkriU=;
 b=ZxsEpvcTzshqNem951Jva+3fjkG/DGacFc18LxP3KqJpn02j21dThQzfaT91z9AxdEp94j877q3dl+VGKxGMEu6t6mVIGRH5AxmG/bKHKd47JMenLidsA+c2/iKfS+PXZE6wo0eNBaid/liPXou75XIGJOxFpO/KtF6qbfh0s98=
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 (2603:10a6:20b:7c2::22) by VI0PR05MB11115.eurprd05.prod.outlook.com
 (2603:10a6:800:20c::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:17:56 +0000
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281]) by AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:17:56 +0000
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
Subject: Re: [PATCH net v2 1/2] net: ethernet: ti: cpsw_ale: serialize ALE
 table accesses
Thread-Topic: [PATCH net v2 1/2] net: ethernet: ti: cpsw_ale: serialize ALE
 table accesses
Thread-Index: AQHdgQpILkNORqKdeEaMBQTNnmbE5bdIpQmAgADlrPA=
Date: Wed, 2 Dec 2026 10:17:55 +0000
Message-ID:
 <AMZPR05MB2265135BD6EC599C09EDDA0E36804C2@AMZPR05MB226513.eurprd05.prod.outlook.com>
References: <20261130-cpsw-ale-lock-v2-1-c7a59d2178bb@amperfied.com>
 <179615735313.3146.5568019864174331553@kernel.org>
In-Reply-To: <179615735313.3146.5568019864174331553@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amperfied.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AMZPR05MB226513:EE_|VI0PR05MB11115:EE_
x-ms-office365-filtering-correlation-id: c9c321dd-8e0e-40ec-fd80-08df505d8864
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|366016|1800799024|23010399003|4143699003|11063799006|6133799003|18002099003|10067099003|56012099006|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261022075727099003|38070700021|22082099003;
x-microsoft-antispam-message-info:
 g4Waa4OxKV2G9rEpLjWA1DgfVdSsGz4+4tRCnwkdXszKz+YP0P44zIIAWxr9KNniXVp47pclnE2gGVb5NkSM5HLcEl4k9aWWk67PQrX67FJ3UQQwAbedwm0giLLZdFsM1BlcwsgQ/DV39A3QM1V56MGajJMMN/AjmZ4TxLGzk4ksDvnQAtzF8bi35vhT6n1LzZ2e3U9nWQkJaLrsd+w59Nh+ruE0rPH7LIk2Rg34r7A+2DFcIrr+Dtdm2yBDl6CB6CIyyvM5h93aePKlB3ELS+lsJ6SzzGRZBki54s2aPKb01yig1eBM3qsmRmiUXlZWNPnyP55P4Gku3pl0XKxS8Qwq0E9FkiHt5yvpl25hS9hh8t/CuDw2xoeSkvzQWoQrPqnCQCCXi74w8jjEUDV9U1iBadMCB1Ci7lVVcpknGuE2q0gUcPuWjp5WwWr10723cMFh7TL7EawshrsHVayiUEPfS+gCpc7MfcIDt05FQMl1S5waiftFkDSYVLaYgBaaNfQZEVyxO+tPZLkpxbGrJM2U1cZoI8ZbwllqnCU1DnjkmRb3RkI8KUHs66QzVhcPI0mzGaITZRv3GlQZBxZKGe2i6PHPB5j9JWrRYm9mbDNj0+JGFY4wyPVCUqa3KO3xxQdMXnY48N5LEs/7q3pemQuOwPKDg/hNuBaKqdq/seAIy0E+4Hcs0umAWL5yhsXF8hEuWm8fzUFE/0KKfF6+DMuyH45AM5KHdT10/xNsk2U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMZPR05MB226513.eurprd05.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(6133799003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261022075727099003)(38070700021)(22082099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?0rdsci/cwVAmgXYdVZqm4AfTRrRAoXX0sWwKzLAg7uxzAdCOEObyv3FbkI/y?=
 =?us-ascii?Q?NQxMmuaxoHHbcyQPBMdvi3piJ664efjcolsDYda2Xq93dibrdSYZsJ6Eo5sp?=
 =?us-ascii?Q?lTs4nqu3To4titLM9eaXX8YI6BZdOJqERb9oiGy1pzcdnPGzK0zQbcqvF7Su?=
 =?us-ascii?Q?LPH+MzVyvi9BjuWTfnLYmxftt3MtUaVmyUSCleG4o+xhD/3+NGBdI2wHbF7K?=
 =?us-ascii?Q?5F+AaTUbcMB+SJk+jSNOuzIm9tpcq8oAFKLu68nVXVndmVnzW2UPVjqvppp1?=
 =?us-ascii?Q?BhUP2X5FyfIBAyzJXmaVGPcF3CCv+BARaTUZFDvj+b/rdRwLENF7MGA/gDzf?=
 =?us-ascii?Q?AotlfY5gguc/D53tISUEvi601ffscsRxXdRKOubpPvF148Sw3W1eNfD9BJTG?=
 =?us-ascii?Q?GSbHBsS3snDmankAIxMFK+iGMJ0OJ7HdOK4kcC/al0YyUWKqOurjevg+A5U+?=
 =?us-ascii?Q?g4jhDrXRiCEnflScnoy2fVFXEXCwZCLyBQbCiHvnWuTxTpnef1f9rwIg8JX/?=
 =?us-ascii?Q?5ixj+v9TOVvlyOLXdvV1a7c5PpxC9JgTJzFoyvoxUaDoeahUo1rIq0FRbkox?=
 =?us-ascii?Q?tWh+ZAEqFWy7yoE6NeoOUu9NiKqmNETaGGWq1Jo7q9JCyrLSvImO/7lboPWg?=
 =?us-ascii?Q?RRWpI+NVOOmgWdlTxMzd5J9WMRtcrpty6Epm2wDyRo/S+lEWI3sPYoZFxZ7k?=
 =?us-ascii?Q?Y7Fu+NJukuSNknYmiqGlah6XSuaYl0ujrO2HwPcFIQfGCOkbQLKaYQeHUNsG?=
 =?us-ascii?Q?nkaEUS4/rbMXjVqLrkDaMN4h38gYPfbUcvC8IfuoAavHsczU1HQ7kx0xEZs8?=
 =?us-ascii?Q?CXOGSw+tEO40cSMsBZF7sbokH/dhw+TbSd7bW4rtuGduq1uJdYsf4Zh4AuJB?=
 =?us-ascii?Q?MhWMqztnGZxuUIzDciQ1rJIzuxmsNAnFThCgJEmdqU+PjaRYcjYuN2Q7tiNi?=
 =?us-ascii?Q?Sb8fW8ADIMkyrL+ctjug9CoxxFBWYWfad8EwX0pFUYEFQr7pdIA1g5Bxf8j5?=
 =?us-ascii?Q?0YoF8+Kz+tNB8SwLoT/MM7QRZanf/Vq9koSqek7k8Nf5Oldtw0xXnSk/tWVV?=
 =?us-ascii?Q?mgOHfajwzr9l9wFcQryZM+zMtjp6xvfQhBVU9GMLvYrBNxeaS9c+MvTGqCW7?=
 =?us-ascii?Q?nmKr6AQCYZvW47/rVVl3zVMvdTjFdpsLZvBfbD1lWPLYhGoT2afKS+pUV1lR?=
 =?us-ascii?Q?HCb/GKDtTG/WgrJ39ZWFw5c7vi9UwZBLav/RYBfAMegY/4+Sm84tLDWmYeMF?=
 =?us-ascii?Q?sQCaaUMQji6UdZ28H6DUgLIDRQ+0xLDt8jj7vvqpNs5z9A7XHPCGUUAEnK0g?=
 =?us-ascii?Q?PSVPxtpzE5Dk84n14ygMrftFw0/hUarN79vAYQYN8a56+vNzguCEkq1VXyJp?=
 =?us-ascii?Q?KYkQfEXPjEw5gAACA4USNcTqdOAhUsGOVLrjXDsdiAf3GH5brH89vt5KjArl?=
 =?us-ascii?Q?hVxOKCplugOXeOcZvBK62m8rdHyK9kjQOy/awSYxE0ko69/LEcDya/66FS4u?=
 =?us-ascii?Q?wXU651Bb8kfJrTyXQ/BSpnMI3+cET4P0K/zW3gRp5vd5/axFKJhZKU0KjIp6?=
 =?us-ascii?Q?dsAoCG/NU8f0S4McY5YzouJGFLLkmGIaHxOZBFvgy4wbvNW2FtTtp8kHmtSX?=
 =?us-ascii?Q?Szqvvp0OE4tYgkBEcpSGcAN+KBnRM6MRQz8M5oqeVGA+XCOaQg4PdoMROWhu?=
 =?us-ascii?Q?/3UX8oE9XtXHa2huU8fSZFqb38FQOYdukoG4ts4XFvT6s24soJYBvBcaF+Yq?=
 =?us-ascii?Q?sD2N1G6oVQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c9c321dd-8e0e-40ec-fd80-08df505d8864
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 10:17:56.0103
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1ecae040-8cfa-4ec7-b64e-d74102821989
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: U8BYegFjJvC8c2QoZYXYRr0Eovubmdtha0O+KXvo22+tFPEq8rRT80JPV3i8lPGiKFoHzhl+FXL7LHYb8nB80lXx1te+BWscL0O1MC7eyzM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR05MB11115

> - [Medium] The new spinlock is always taken with spin_lock_irqsave() and
>   held across one or more full scans of the ALE table.

Agreed, that is a regression for am65-cpsw: the table scans now run
with hard interrupts off, and an unprivileged multicast join is enough
to trigger them.

irqsave was only there because netcp_rx_add_vid() and
netcp_rx_kill_vid() call into the ALE with netcp->lock held and
interrupts disabled. netcp->lock is otherwise only taken in
netcp_set_rx_mode() with a plain spin_lock() under
netif_addr_lock_bh(), so it is never taken from hard interrupt context
and does not need irqsave in the VLAN callbacks either.

v3 will therefore:
 - add a patch that takes netcp->lock with spin_lock_bh() in
   netcp_rx_add_vid() and netcp_rx_kill_vid(),
 - take ale->lock with spin_lock_bh() everywhere.

Hard interrupts then stay enabled during the scans. They run with
bottom halves disabled, which the rx_mode path already does today
under netif_addr_lock_bh(). The changelog will say so. netcp remains
compile-tested only, I have no Keystone hardware.

> - [Low] The patch fixes two races but the Fixes: tag covers only one.

Right. The lost update in cpsw_ale_control_set() does not depend on
1767bb2d47b7: the ageout timer and the phylink link callbacks never
ran under RTNL. v3 moves the cpsw_ale_control_set() change into its
own patch with its own Fixes: tag.

> - [Low] The new field comment in struct cpsw_ale (cpsw_ale.h:99, '/*
>   serializes access to the ALE table registers */') describes less than..=
.

Will be extended in v3 to name the table registers, the control
registers written through cpsw_ale_control_set(), the VLAN mask mux
registers and p0_untag_vid_mask.

pw-bot: cr
