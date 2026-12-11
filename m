Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977946;
	b=XPTJZPFZYcvvK3W4DZuK4JXCN/26CD/nwvyNyWzItA7LfbKOg7psEu5Cw6pF1+E0GUI2
	 dQTP09+sejT6DM5Zv2iTxXO5hAqtTBZMIArgMCaVPZ6RQ6hfsPmnhGMyXSfYXBiBkemdY
	 zJKLPsRDHMpL8x7GfsNGgg/0o2qy7inXVOPzmIZFpqqq2FQ4vVcXeB5G4N3sPtYpGnY0G
	 NZc1FG3MmQeMQCdbJN0TOcPY+bxMx+QDC0uThXoMRM9Uyxwd/mS7xKEPwzMjMT+S3tV6p
	 klOR9CL2ZODQJRuuuvM6TSTmna3FON2njle/XASeqgdPmQJcLnLMg6D9qRnXe9Zjebg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977946;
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
	bh=DmvuHIIRjlEs4EjSOyGW6nsol/eTwZ2paQgF2hWAMOY=;
	b=M4qFKuLWdeH1iVkJ9wibSH3KfcVVT5KXkWkR11gSbjdKRLnGx/uOuGPPvWhuslr4T8I5
	 HEQLizU7uVxHGEku/6PPwywsDaPTE6rGWfEhJPfsClNIHlBBfKVTy3Qe6C1qMjoxDrvn0
	 ZUtjvhd00Ao2vSj1JDNshKWgq+4hVSAQvql+lT+FF/U5Dr7zM19RyEwxm+kdUZ5fy0+QK
	 xPHh3H6G4OkkBNJfBhfeB7gp5sh1oCVCKh4F6faGIr+Dgfbt66EiGGsTqsytXHmVWoLDj
	 2TElx2LGp4a12vft7yi9lpkwNjJW0Oq1aCaMIiTXMO4OQOcgc+eAvzPlR2KfFxvcxPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amperfied.com;
	spf=pass smtp.mailfrom=amperfied.com;
	dkim=pass header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=B+3d8PjB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.138
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11021138.outbound.protection.outlook.com [40.107.130.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB8D606A31A;
	Fri, 11 Dec 2026 08:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amperfied.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amperfied.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=HDMnet.onmicrosoft.com header.i=@HDMnet.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-HDMnet-onmicrosoft-com header.b=B+3d8PjB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Cb4UN5E4Vz93He40zWTUEuubsi5BcSkzRad6SkMzIjFs8noJNALwPe0UMPXxGTwlqYjNUF0xqNUmI6A/8Bq3zRb2/GQ0IP+qB9wSGbDHfP1mzn3DlrulTzbl+tcAlytkfv28HLwRqguunSqjUuNfMnao7BWEnnaFbeoO+ckm089N+tSehd0E4HrduFULKZktiooRz7vkMi3uUbpbkG28amU5bB4/QXXfnQmx35lbt5k8PigSrUbZ79+A2JOFBxjy8Dp4wo2cti/+FSYNfx9sXq+1/isS5unYYFSZusCE2t/18pGU6hRGbsNH3tCnmyNTepxuZP2vFPtToxeQixqY+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DmvuHIIRjlEs4EjSOyGW6nsol/eTwZ2paQgF2hWAMOY=;
 b=URRIkmh1WMuXqKUOJF57JcdoXzs/PFy2ar0J0SRlr2P33ecDq7dyO2z5qdp9qmdPqRS0lzCBCC6FWXgYfH6h7qvFV3Woa31uBaj8PyELOSMMH10e9o5yY7x8/uTCLH+H3t1+Q2SNiITXAymFMX5/dz2Zw4X8hlJ4t0nQw3cfk8a99jRHk/Le0aE8BuRCQOVh5cP1OBYvxH0oBzB2IVMB35dXRo4yqrjbZeisCU+0Nq+KcabmrYpBFciGfhPzDgdZEQ/JUOpxqXev5TRAoNkKe99zHLGtkX3g07Pke35OTcBbmdysAVaK0Jaks+fGkfhyd9RfU56l/qZuDNc2J7LwAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amperfied.com; dmarc=pass action=none
 header.from=amperfied.com; dkim=pass header.d=amperfied.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=HDMnet.onmicrosoft.com; s=selector2-HDMnet-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DmvuHIIRjlEs4EjSOyGW6nsol/eTwZ2paQgF2hWAMOY=;
 b=B+3d8PjBqxxSTmCjhz5IqQkdm0HipsbCt/vUCaetb7nv+YtqYWeylwGrBSOkh0EX80HhvB/mBH2uYPqLS/2PGk8DKZDub3BSdaGe2O+9NStuP80YsJX99nIPbIaE5rnLBQPHGG7bgYA1g/88cC2d0M/ErNRn/RVX2NmcHz5rmfY=
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 (2603:10a6:20b:7c2::22) by GV2PR05MB11897.eurprd05.prod.outlook.com with HTTP
 via P2P; Fri, 11 Dec 2026 08:32:20 +0000
Received: from AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281]) by AMZPR05MB226513.eurprd05.prod.outlook.com
 ([fe80::fe73:350a:5eb5:8281%7]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 08:32:20 +0000
From: "Janocha, Manuel" <Manuel.Janocha@amperfied.com>
To: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "kuniyu@google.com"
	<kuniyu@google.com>, "linux-omap@vger.kernel.org"
	<linux-omap@vger.kernel.org>
Subject: Re: [PATCH net v4 1/4] net: netcp: do not disable interrupts in the
 VLAN callbacks
Thread-Topic: [PATCH net v4 1/4] net: netcp: do not disable interrupts in the
 VLAN callbacks
Thread-Index: AQHdgx/WOL1HW0DyGUKBVANDrNo4hbdV9sQAgAGXPqA=
Date: Fri, 11 Dec 2026 08:32:20 +0000
Message-ID:
 <AMZPR05MB22651392FC2EEE85B4B431B71B80532@AMZPR05MB226513.eurprd05.prod.outlook.com>
References: <20261203-cpsw-ale-lock-v4-0-4ecfbc4bb042@amperfied.com>
	 <20261203-cpsw-ale-lock-v4-1-4ecfbc4bb042@amperfied.com>
 <dde2883e146a4439b9b72e80ed12a6c6a7c39839.camel@siemens.com>
In-Reply-To: <dde2883e146a4439b9b72e80ed12a6c6a7c39839.camel@siemens.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amperfied.com;
x-ms-traffictypediagnostic: AMZPR05MB226513:EE_|GV2PR05MB11897:EE_
x-ms-publictraffictype: Email
client-request-id: 62704228-6f8b-4541-935e-cef3f891f58e
request-id: 212a83bb-595b-4861-2bf4-08df576145e3
x-ms-office365-filtering-correlation-id: 212a83bb-595b-4861-2bf4-08df576145e3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|4143699003|11063799006|18002099003|22082099003|56012099006|261026121527099003|261028144727099003|261022105027099003|261026140227099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 9Mm/jWfz4GbiRMtyHcxWx/iev9bMyjFimnkDN1q88tecxiSUWaB+BoUycqdzcnTFomlfRwsTYCN7joN/7/A3aHiFVNknBcBHTI+htcaFQfSHTH7WkFsh/FIjx/afpAJrv1KZ/kYkpMzR1P8eOI49YdBmTQ3LbQ9XWcgD8mpNk5UITpLDgwf1Li9HRjdLTQ32QafV7Nz9af2uzrLdqdc33qJKz15Ag0n4yP5CuHjfzYU8LaRSqzRONZjrJidzkjPXJE03GrgJ7TJlW6R23JjrNWo6czvFeaumjcyd4px8WihPSiUV4hs0zx+I78m6EqESX+2AG2OwKEfwTllCijrqnLlPOTR2xRWtMEvUY8WAjyDvI93E4Z2dNndiMLdkQbGRUW9HKZc5Mjtm3kXPC2HtvmbeIVfPxFomZamroyvPEGotOb7XO8PhSSDW6XsoJpgnRTSqd7EylwcYycEpxUv9w+ZMfNPvnDxuZ/VOWdlGYzMYjMHN+QV4iS7DB2+hH3exz2neUR4QpRve/RqEWXKX/jmlgo2Mak4gunwXDm0x+2scqiivbDx24ClFeEGXjRREpq6r+x+iD+mYF27hB79QvaMvC6xshJlZQnxR8hWgYeHyNxh+n22yBMyyGmaEr4DOrzK5xYQKRNKssrHruXUFdGE4etNPI7Z3j+7Qbs8mJRpbcNlSIL3kgAW8d90ig6iZoE1Wjp0RO3s4yynaUoKTC1Y+WigXC7ogtvPj95TU87Y=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(38070700021)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?aRiCawaRo7G1bzgvYH+EBSCCLwh4WSygg3Y4XqFYRTVg7KzGgn0T/wiJXhyt?=
 =?us-ascii?Q?gFdTmqRwBhqN9pu0oluW4Ire8QGo9FP01jHeLjlWi+R9Pc3dowuNNowbmYhD?=
 =?us-ascii?Q?3tr2hSp/7bcynTFsdNjSnEBNeNyK4zNrom51y97Eri/IxPyH0immiTgydiYy?=
 =?us-ascii?Q?7YqMkDA+3tkxQLAOP+IFoIhW+H70Npo9Jk5HZITxhgie/6qNHQrYfAJHBpkV?=
 =?us-ascii?Q?g9a28rkZFlg3vNqdH667I09PGvQabwuMxmyoyxmhChZKTrbNPnGARbjGu1KM?=
 =?us-ascii?Q?YjbvOeO55a7/5mHanDP3UbI1ix8BEK7E+FxjnRzoacSTT7ZfvMNfPDG2Mke/?=
 =?us-ascii?Q?yGf7uCHkrgR5+GfCJtdQVRfglymwD+aL+CBy2jYPLquzwgGMfs9A4j5fhOsc?=
 =?us-ascii?Q?b+RULmhjKCP+4Us07yx/jSsYoJW/XAOWQWyMd9EYiNkfTfvbcY4z0pf+yvx9?=
 =?us-ascii?Q?CG9ULsdesmTlZVczes88n/K+j6ozlIq0W4yRDODvef0Iug6vRg/2QUX9lnXC?=
 =?us-ascii?Q?XVsPdZUynho/HNge8ZzM7/U/YxQQBjCc/LzObznq9yp0UnmAU5/IeOFo6xxV?=
 =?us-ascii?Q?m2+H46qBoJUG2PDECsOdsdkyBnjkvnTNDAIWrw78YNWpyPyIFxlTc8z8/FOi?=
 =?us-ascii?Q?mL//M3PO7B6hvPBEUYRG3Bi25oe/L+XUNF7ZdJ1KK2ll90TMIoA4x1FJQGIF?=
 =?us-ascii?Q?TcIMbD7JQzkmQ4C6Ig1uM3zOytNzCR6A01ppz5XCYmHNe4YVvi22AkxkumSN?=
 =?us-ascii?Q?A8LB7BHv6L4eJxtWq1U2ubmbjXCtE3cIKgeGxRT6D7jjVmJx8KWCoQmMrrB9?=
 =?us-ascii?Q?jqPMjXJoJeCYfz0lMkRhyPXNWdzaM/+3TK3mPtsjfdKKj/NYqKbLBseOTYPo?=
 =?us-ascii?Q?b9CQ6Vxq0HSV87iuj5LYv7qnwPb7kDiDNhVGrC99NJKL6DWhMIfKUiARUKSh?=
 =?us-ascii?Q?4u5+fgDem13JbcEFB785QS8R32idcsSDS1nkMv98cuNJ5hMOPbwuKaf9nodl?=
 =?us-ascii?Q?hiIeb/4OkvISHD+9YqTB34qZFhQoyrg+LIZO12pr5fJWEz1WeTlHkwp7qCVd?=
 =?us-ascii?Q?KZr/Vge26E0i5DPFZWy2/Ofr1GB5NupbLt3rAwj1xiEduSnM3NX1YFvsTfgD?=
 =?us-ascii?Q?A5+BYCHOgfNjOuM/saX+SXxLPpw5ehuPXaTv+L7QwCXSyEXiPwlpF1e7Zuq6?=
 =?us-ascii?Q?e2fNtPQGd2XMZXpb96OTNZ+kQPu0nA2T9M2+1gvXM9SJwIopD87k7Glm9jQO?=
 =?us-ascii?Q?UjHa37/dAogTksnvgRTBduWFojI7HBmHAtLVj2Tdjn4vHtBBcrZLwFt3RVON?=
 =?us-ascii?Q?yJyvqiQKBH22aiAbi83LtbqvPuUTMF1QkzPqj3FicwUrkecHSu6IXWpzmlox?=
 =?us-ascii?Q?+eePSVxgyoVNK4Pr4AgKnwphMvKlqqf/P5O2IjJRX3xLSkezXiVDHAin09RG?=
 =?us-ascii?Q?qfk9BrRdt9UoUnK0DZ+tTmIId3kCjWbLqgnGntelYzePSlLMdgKn9KNk64/C?=
 =?us-ascii?Q?fEj6Nb2niIM9J3PX33V2GUBr4eKjrYLfVIYORfg3scmBw+h0527bL0/QytrF?=
 =?us-ascii?Q?8c9e3NXhR8+YmOKndgkZRXnrBaeD3WDShW5Kr45rvK0cszqsVt4r1VlW7GvD?=
 =?us-ascii?Q?gNt5bHZ2ZiRPvA7R444xeaNpsc60iFXXd9OPNuuJArScX6ZgqClhbbBD3Lvr?=
 =?us-ascii?Q?P2Zy6IkZQvbbcwjYwy+MEsVkJ7z3LAsIcY9YSS0kjB7qr+RenfyNmVLfATpQ?=
 =?us-ascii?Q?6va7bJr5HQ=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 212a83bb-595b-4861-2bf4-08df576145e3
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 08:32:20.5628
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 1ecae040-8cfa-4ec7-b64e-d74102821989
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YvkNOu6UIbAETu9kfp99oBMvhR2sEDgDksIL0/06lRJ7sUr0xzksFvxPxBOeVrFAYL0urs6cg3TWPVcmM3oLuwNN7aR3cSeprfETCGcFFY0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR05MB11897

Hi Alexander,

thank you for the review.

On Thu, 2026-12-10 at 08:14 +0000, Sverdlin, Alexander wrote:
> > Fixes: 1767bb2d47b7 ("ipv6: mcast: Don't hold RTNL for
> > IPV6_ADD_MEMBERSHIP and MCAST_JOIN_GROUP.")
>
> Could you please explain, why Subject patch fixes the patch referenced
> here?

It does not. On its own, taking netcp->lock with interrupts disabled is
not a bug, it only keeps interrupts off longer than needed. The tag was
only there so that stable picks this patch for the same branches as the
next one, which needs it.

In v5 I will drop the Fixes tag from this patch.

> > Cc: stable@vger.kernel.org
>
> Shall the dependency of the 2/4 onto 1/4 be clearly stated here after
> a "#"?

Yes, v5 will have:

  Cc: stable@vger.kernel.org # 6.17.x: prerequisite for "net: ethernet: ti:=
 cpsw_ale: serialize ALE table accesses"

1767bb2d47b7 is in v6.17, so older branches need neither patch.

Regards,
Manuel
