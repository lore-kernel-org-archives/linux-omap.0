Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796822779;
	b=iC2aN7uCX3dmX7iTH6sudboI4+THrg4k7fJCjniQcGOihJN+jBTBZVgP0wcUd5+GjXzY
	 JLFyIodGvh8QhxLU/VRcwlpWHa84mEw8QkCCGOYptDNz0NH5Wy2TEqs7WOZJuY54wgxCF
	 V0f7DzzCAk2KcLbU+GctJUyJQmqvHKP5PbPIO+imI8LX3tpYPjaqWGNyxx6wJEQsTiqTk
	 Z5iWSH8N9npAClWQdzXSc+OHKnx88jUfFWgaF6I75boVogzERlqhg5k8nsL5IRzbY+gry
	 PDA+pe8dpqfs/Lm/OjDU4lbYIeq8zsgRxEXTtia0vx3+FMqdlYZRK7aIOk3/HYPYSsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822779;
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
	bh=tNeLH63w3lB2vJq/PrSZY9YsnzWeV3KO+6WFYYWZS7I=;
	b=RNwwwqg7peafwtEJcNOXn03jh9CWBREehMDR0utthXbyXqOBxr/aohNXYc5EeGSGShvA
	 wSC/CpiYVUFkx/Do2jY2IKaxcl7O8UadPKaK4Ld67GXPzM0DLgjHbSE8ILr/4J/HunRd9
	 z2JZAP009DnbIoWiDOCd/m9cFpmQkbX3+9cWcKrWLPVPcC0mE5pWEEE2+kM28iiIu10bb
	 8UsyPsWMGUwZzalHJKlfAex74YukBVl87yrNX+EsStQiSoEi2Li06mTiDIVIIW4i4T/Xh
	 mDI/KAH/aGZEhn8wMS4lCRBqZjofnxpq/38As6lCcpD3j37gbWoAhPtf+ztFshpJw5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=vHfvov78;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.69
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013069.outbound.protection.outlook.com [40.107.162.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D182606A32F;
	Wed,  9 Dec 2026 13:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D182606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=vHfvov78
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k7OFGEQTiSVV81/TdHVbsEH8Qd3M1rsJJFi0oOdUfjuZQIJ1LOlJXX/lJPqQs57dtHROW+W/wWqh0Cd/1ORaQXbWcfiteo8JIntvC8KCKbKihlnKRoTTLkPbTDsLSefllqkDKpjnZm7g2ruffH2J01woeiRO440feNsWsHKoDZPLDJMxMcLfoOMYbB5eKOF/K+HEtX4LK/dj943wXiQIdemj2R+yuBV5mQZhbonJSgGusxFXMp09ZHTR/wE1M9lbc/ppyc21580MOPFACIMBrAq5xvsQ98uEIFCfSFy7CHbJhQ+2agd08XAogGIHISK+SEw0dqIzkjcq6hglCAk+Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tNeLH63w3lB2vJq/PrSZY9YsnzWeV3KO+6WFYYWZS7I=;
 b=gnoqVko8AqtnhAa5muDLnb6SvkpSJd1uWvWdN7kjEAzK/In05Oio/e7seuIxxgQGije/uLdrbWRwntspr6SC1yvjHF30VfNzIwbIkP4n4EIbLLtBoBIXA+LAhN4q3EjchTboerzhuhgIfxsyrBLZv1OFXSoFK/vzr1Zwq9y9D20xx29hcUfcpEDMHZ6NIh5N4ZIPi3QvaOEgiF4iV7kVRPl78CFb6knEnuaX0Y+SGEAWrSGAj22tgauOQUfeN+/JflZw/oXukdiO9i8aJMn90DWpb9g44dnqw0LHsgHWH4L5rm/d8+VY6vo/mh3UHtfjk5Wi4u90b21cKrkRWH1ckQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tNeLH63w3lB2vJq/PrSZY9YsnzWeV3KO+6WFYYWZS7I=;
 b=vHfvov78Bd167f1FuLSSpH24CurBnm5Avs7W2AeS95abR9q1VAg4itMuVglYCfkY8xMHJQuFLqaFpeXhLY5mB5GdTQBfxUXOCq60PA1uo0CcjUJajKGCZEO55e30RzyesEbzyJMHhG2mg1WFof6Cgelt7DXrstIjW59YVbbJ52pOjfn6Muweh4X6npOlANAMzn6sUVU3sqabui+jP546uzJfY68ZSMx+59j6eKRjc6Iq+80PgIhpk1cg1juOPokSmDAxrAoWK0ceSuQgswIIG4ZlowI8Rh2a97cKxYGW4YFoIpbXo184WQZTW8/8qRg1xt0nN4iCa00W2fQdOEs3vA==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by AS4PR10MB5371.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 13:26:14 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.000; Wed, 9 Dec 2026
 13:26:14 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "mfd@lists.linux.dev" <mfd@lists.linux.dev>, "shao.mingyin@zte.com.cn"
	<shao.mingyin@zte.com.cn>
CC: "ckeepax@opensource.cirrus.com" <ckeepax@opensource.cirrus.com>,
	"support.opensource@diasemi.com" <support.opensource@diasemi.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-omap@vger.kernel.org" <linux-omap@vger.kernel.org>,
	"patches@opensource.cirrus.com" <patches@opensource.cirrus.com>
Subject: Re: [PATCH v2 1/3] mfd: tps65219: Fix the TPS65214 main IRQ bit
 mapping
Thread-Topic: [PATCH v2 1/3] mfd: tps65219: Fix the TPS65214 main IRQ bit
 mapping
Thread-Index: AQHdh7EDiA7N3bGgOEWhwoXAuJLreLdUslaA
Date: Wed, 9 Dec 2026 13:26:14 +0000
Message-ID: <e78f638216e1c096a14b7a7d52d8ca1263734384.camel@siemens.com>
References: 20261127121734430rp7P_HaHukJyZYs7OMQjx@zte.com.cn
 <202611271217367487h3LD_GuX64e0UExSRdAR@zte.com.cn>
In-Reply-To: <202611271217367487h3LD_GuX64e0UExSRdAR@zte.com.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|AS4PR10MB5371:EE_
x-ms-publictraffictype: Email
client-request-id: 22104e11-c46e-4fc0-acd0-b8f08dfd1a1c
request-id: c60d1c55-12b7-488b-7407-08df55f7ffaa
x-ms-office365-filtering-correlation-id: c60d1c55-12b7-488b-7407-08df55f7ffaa
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|55112099003|10067099003|56012099006|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|38070700021|261102123227099003;
x-microsoft-antispam-message-info:
 jj+ui2cIz1ftd0wm+4XBBHwQB2I9DW6vfOi1yOf47xQMZSVpJeRd3jjBtC9f9wSB3ZXr6hQEVOnBETaQoQetLH7MrrtgKBotq4fuz5JDOLmPwwC5KdPrgv0QgTr7JBW9reX4HLgjINwFJ1YEpbrQt6BWQLRRj1xXrv5dD4t5blO2Q6VCRQfAorEPH1c7QKdgYB76SonWMSQtt2CvVabg50y996UMomDuC3Phi56pyVDKo45ZQLkXbKS1wkYilNKV+9x2MJvaF2t7HVifmbjGBp+xNMEPeF+diAZsb7Lss6vLHCSa7HDkIytJlSm0pCHIyKyAV+IVu722VgPxORCikGGFXwYi6cBYN2KhOM+rzbxX/usyaZapB5xFo6CmC0Afaw9ULg2ygiazn4kvxg0mSW6ttr/fMQ36TYh9MFM3b5FlsRHsfVwmDWjtSr7TTCqWoyZxEQo6nADm47Ov3aK+rih1M9W/0qcTttFZxfg/lE2Sa5tXbYoCyfBsCQW4fRUooMpJPFL0jHAQx876rhjapDQwzrObdBYWBbz3Ii58zUuIwHOpMznjQHebX0xgaYP4oY16R1Msf++1VcPpw/wCOq2haHzAoT4t586oIn0NubNMHwLnoXkj0Gt52VN1Y4JAXijnsWpCV1ZRiC/OLxjKURlGJzFsWfTC1ycZBExeSeQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(55112099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(38070700021)(261102123227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZFIrUDR0KzFqa1VjTGc2YmRLWGE4S0hscXFJKzk4MmVqT29SRXJJbkx4aUpF?=
 =?utf-8?B?RmNjSXdjU0RqOC9lZlQ2NlhlN2FLc283Y2ZESkRQallpMmZxc0RFQTd5dDhN?=
 =?utf-8?B?WmwzM3k3TGJHeWNZU0ZkRnM3T0RFQWtBR3NqY0c2TTJ3enFUNWk4WmZhS01V?=
 =?utf-8?B?ZGZsREdSYWxXTk1MVTNXc2tUbVlRMGErdXczWkl0K3ptdHFWem5OU3FLREx3?=
 =?utf-8?B?VG5QWGdvWEUvNG9OME1oYUtpWmIxdFlKSFMyOTVwSjIvVm5ibmhvYzBBQXNP?=
 =?utf-8?B?QzRrTkpIRFRSYWxpVFJkTXduUzZTTVliaWc3SVpGTzJaa0JzbkUzWGpRdnlt?=
 =?utf-8?B?OXNEMHRqM1hTbUI4Uzhsc3FvZlVPYnhLZmIwV0duMFM1ZTF4K3l2bWYvcUo2?=
 =?utf-8?B?WFErcGp0WFcyOUpCMlJ2cnp5T25NU1E5STVCQ0JSV2RYb2VIVWdrSlJzRVQw?=
 =?utf-8?B?OVduSGtWZ1RLelZvSCsyM2h0ZlNuY3c4bXZDWmt6Wk4vdkVYZlFWWkJXSG1z?=
 =?utf-8?B?ZjRWcWR3Nk5SRjNaRTVVY21GUWR2WXJCU1F2b2xTWUJBNTkyZmwzVXpudUhO?=
 =?utf-8?B?bW9lWTRkelhlSk4zU3RDczZPemNQSm5meE1MUmswNlg4Zm51WnNFelZ4a3Qv?=
 =?utf-8?B?eVMyMnVPWldjMkhtYk9OZEMzNlZCTFhDVXBYQkFoRGx5KzIxeHU0M01hcGgr?=
 =?utf-8?B?Q2lOTjc1OUZpRU5ZQTdmSE5aZ0FPWENNYWxSWGh6LzNic1lKTHdJNHFqajBk?=
 =?utf-8?B?aW9OeHQ5MkxXLyt4VzV3NmlsUGY3RnpmdENSWkFkUnZJTlZtMFB5aEk3MTRF?=
 =?utf-8?B?TmF5ZVE0dGdHTldEazR5S2ZIekp3b3FRRkIvc2d2SWlEekNRM3Z2bXR1c1gv?=
 =?utf-8?B?MVJZZmVpeUhDeGkvRDk0dUR2dFg3ZzVOcDI1OThHM2JnK2E5ekRjNHR2UTZv?=
 =?utf-8?B?OEpKZXJSWS9qNUdRRXRKNTFDT0d0dUtqbnFZS0hKb3Yza1l6UjZWT01DMFBZ?=
 =?utf-8?B?U3RocW91S1VRcjlKYmlFaXZRUlVoZDRnTWNwVTJvR29FalB4c2J6STU1SENi?=
 =?utf-8?B?MWNCSFV0bnZKRzN6M3FXenpOL1c0MTZEZEZlZ0xGZ1puUmdkLzhKZytzdjlJ?=
 =?utf-8?B?M0hYMDIyUk1UaGRqQVVpZ3MvbCtIMzV2V3phbk85SnNTR2hRZ212WWh0VnVQ?=
 =?utf-8?B?VUs1bEhKeHB5TVowNVdsZHNBZlBQLzB5eGkydkdZTjBRYUhlZmR3bUJ2dlho?=
 =?utf-8?B?UnltY0NvSjFVVncrMHpXRmZTOUJJU2dtYlFGV3hyRHNRMkdxbVpxbFEwM0pq?=
 =?utf-8?B?MysyYUx1elBKeGpNNUhRTXRlcFRnWDlYdDhDUDRMdkdIL1dHZkF4YjdGZTRv?=
 =?utf-8?B?OXR5Tnd0NFNNOUVxdWdhVjUxY3h0cWlBa2gzUjNENDhOSXRrYmk2TENUckJC?=
 =?utf-8?B?UHhrb0Y3eHVRRnZwQkJyaDNkMkF0MVFDazRXQWNYMjkzWmcvY2hPNlVhS0J3?=
 =?utf-8?B?dWNBN2h5VHNuL2RVR09hbVRtTytCTUtsWmsrWHRuQjBiVEt6d3ZhbUxjZExH?=
 =?utf-8?B?WnRoK1kyNVBtZ1hlNDg3WGFyK3lEYWFmZzVscEc2UWU4Nk9BQld0M1Q4WUw1?=
 =?utf-8?B?V1VEMWVBdVR1WmlYUjB6bDZJdjdhOU9HQS9lTHdoenJDQjY0NXZZR0NNZmpn?=
 =?utf-8?B?Z2RkMFdUQjk0MC90ZWRGdkd4dzh6dUhjb2xPSkZiOGtGTjAvZ3BuZmhPRlVD?=
 =?utf-8?B?T24xSllkZ21TbC9OdVBTZlIybTB4UE1uMm5hL3hYSWljNktWMkh0WkJWWHc4?=
 =?utf-8?B?WHhXR3JIUW5SSzV0NnlqQkpHWGloaGtTTHQ2NkhTUTZvSXA3aHJOWkt3VCtQ?=
 =?utf-8?B?WlNvdHp2WUw0K3lHTGc5bzM4ZjlFb2UraTFRcjdiL0c1dERVOGgvVDkrMmhP?=
 =?utf-8?B?OG5lazMweEMyY2ttSjZFT21IWFNoakxVL1ovNS9qbW9EQ2owYjZ4dExMZ2FI?=
 =?utf-8?B?aGZUeDhFQkJQUHZKamNpSDZtVG9pUi9UdUpuQ2JWS2ZiZHdaMndEZVdRZDFF?=
 =?utf-8?B?aEVYVkRyWDFLQWxZL2tIeUdsSjZ6ZTJFalJ4T1h5QWp3S2t0cy9xOGVqMlp5?=
 =?utf-8?B?WUdiaDhpTXY1SVl6Q1ltQ0ZjODB4VXJja0U1WlpKWWx2SVZPTEVNanlxQ1dG?=
 =?utf-8?B?L0xmT0RNMklDNDZBTGhDcHhpRnVUQkJhOHVlQkNSM0xxOCszWWZhYTgrcHAv?=
 =?utf-8?B?OCtSWlpKd2ZhVENISDdhSnd2L1lhOXEvTWNiejVRREorT0FiU3k4K01VNVpB?=
 =?utf-8?B?MXlLR2pZNTJzYWlDK2NtOVNLNlE1NDlGOGxvQnRlNEJSckV1K3BXOHNIbENW?=
 =?utf-8?Q?d+4ixrr9Er9bItF0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <082986E1F861BD4CBE50B6C3E3B13BDD@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c60d1c55-12b7-488b-7407-08df55f7ffaa
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 13:26:14.4221
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8eQ85WyxxxiJIypGd5Tixewy3FFTC6sOpN88CgH/by/es2vYAS6I+xz47JTkFy0vw4kYzlF8sshlSrlGuvKObcXtkn6fKm9jHuUQvftHzT0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5371

SGkgU2hhbyENCg0KT24gRnJpLCAyMDI2LTExLTI3IGF0IDEyOjE3ICswODAwLCBzaGFvLm1pbmd5
aW5AenRlLmNvbS5jbiB3cm90ZToNCj4gVGhlIFRQUzY1MjE0IHN1Yi1JUlEgdGFibGUgaGFzIHNl
dmVuIGVudHJpZXMgYmVjYXVzZSBJTlRfU09VUkNFIGJpdCA2DQo+IGlzIHJlc2VydmVkLiBSZWdt
YXAgSVJRIGluZGV4ZXMgdGhlIHRhYmxlIGJ5IGJpdCBudW1iZXIsIHNvIHRoZSBwb3dlcg0KPiBi
dXR0b24gc3RhdHVzIG9uIGJpdCA3IGFjY2Vzc2VzIHRoZSB0YWJsZSBwYXN0IGl0cyBlbmQuDQo+
IA0KPiBJbml0aWFsaXplIGVhY2ggZW50cnkgYXQgaXRzIGhhcmR3YXJlIGJpdCBpbmRleC4gQml0
IDYgaXMgaW1wbGljaXRseQ0KPiB6ZXJvLWluaXRpYWxpemVkLCBzbyByZWdtYXAgSVJRIHNraXBz
IGl0IHdpdGhvdXQgcmVhZGluZyBhIHN0YXR1cw0KPiByZWdpc3Rlci4NCj4gDQo+IEZpeGVzOiA3
OTQ3MjE5YWIxYTIgKCJtZmQ6IHRwczY1MjE5OiBBZGQgc3VwcG9ydCBmb3IgVEkgVFBTNjUyMTQg
UE1JQyIpDQo+IFNpZ25lZC1vZmYtYnk6IFNoYW8gTWluZ3lpbiA8c2hhby5taW5neWluQHp0ZS5j
b20uY24+DQoNClJldmlld2VkLWJ5OiBBbGV4YW5kZXIgU3ZlcmRsaW4gPGFsZXhhbmRlci5zdmVy
ZGxpbkBzaWVtZW5zLmNvbT4NCg0KPiAtLS0NCj4gQ2hhbmdlcyBpbiB2MjoNCj4gLSBVc2UgZGVz
aWduYXRlZCBpbml0aWFsaXplcnMgZm9yIHRoZSBoYXJkd2FyZSBiaXQgaW5kaWNlcy4NCj4gDQo+
IFByZXZpb3VzIHZlcnNpb246IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2FsbC8yMDI2MTEwNzE2
MjExOTgzNlZSM2pIamdhT0YtTnA3Q21tMG5sM0B6dGUuY29tLmNuLw0KPiANCj4gQnVpbGQtdGVz
dGVkIG9uIExpbnV4LW5leHQgbmV4dC0yMDI2MTExOCB3aXRoIEdDQyAxMy4zLjAgZm9yIHg4Nl82
NC4NCj4gDQo+ICBkcml2ZXJzL21mZC90cHM2NTIxOS5jIHwgMTQgKysrKysrKy0tLS0tLS0NCj4g
IDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pDQo+IA0KPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9tZmQvdHBzNjUyMTkuYyBiL2RyaXZlcnMvbWZkL3RwczY1MjE5
LmMNCj4gaW5kZXggNjljZjUyYTU5NWQ2Li5mNjVmZGE2YWNjNzQgMTAwNjQ0DQo+IC0tLSBhL2Ry
aXZlcnMvbWZkL3RwczY1MjE5LmMNCj4gKysrIGIvZHJpdmVycy9tZmQvdHBzNjUyMTkuYw0KPiBA
QCAtMjYyLDEzICsyNjIsMTMgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCByZWdtYXBfaXJxX3N1Yl9p
cnFfbWFwIHRwczY1MjE1X3N1Yl9pcnFfb2Zmc2V0c1tdID0gew0KPiAgfTsNCj4gIA0KPiAgc3Rh
dGljIGNvbnN0IHN0cnVjdCByZWdtYXBfaXJxX3N1Yl9pcnFfbWFwIHRwczY1MjE0X3N1Yl9pcnFf
b2Zmc2V0c1tdID0gew0KPiAtCVJFR01BUF9JUlFfTUFJTl9SRUdfT0ZGU0VUKHRwczY1MjE0X2Jp
dDBfb2Zmc2V0cyksDQo+IC0JUkVHTUFQX0lSUV9NQUlOX1JFR19PRkZTRVQodHBzNjUyMTRfYml0
MV9vZmZzZXRzKSwNCj4gLQlSRUdNQVBfSVJRX01BSU5fUkVHX09GRlNFVCh0cHM2NTIxNF9iaXQy
X29mZnNldHMpLA0KPiAtCVJFR01BUF9JUlFfTUFJTl9SRUdfT0ZGU0VUKHRwczY1MjE0X2JpdDNf
b2Zmc2V0cyksDQo+IC0JUkVHTUFQX0lSUV9NQUlOX1JFR19PRkZTRVQodHBzNjUyMTRfYml0NF9v
ZmZzZXRzKSwNCj4gLQlSRUdNQVBfSVJRX01BSU5fUkVHX09GRlNFVCh0cHM2NTIxNF9iaXQ1X29m
ZnNldHMpLA0KPiAtCVJFR01BUF9JUlFfTUFJTl9SRUdfT0ZGU0VUKHRwczY1MjE0X2JpdDdfb2Zm
c2V0cyksDQo+ICsJWzBdID0gUkVHTUFQX0lSUV9NQUlOX1JFR19PRkZTRVQodHBzNjUyMTRfYml0
MF9vZmZzZXRzKSwNCj4gKwlbMV0gPSBSRUdNQVBfSVJRX01BSU5fUkVHX09GRlNFVCh0cHM2NTIx
NF9iaXQxX29mZnNldHMpLA0KPiArCVsyXSA9IFJFR01BUF9JUlFfTUFJTl9SRUdfT0ZGU0VUKHRw
czY1MjE0X2JpdDJfb2Zmc2V0cyksDQo+ICsJWzNdID0gUkVHTUFQX0lSUV9NQUlOX1JFR19PRkZT
RVQodHBzNjUyMTRfYml0M19vZmZzZXRzKSwNCj4gKwlbNF0gPSBSRUdNQVBfSVJRX01BSU5fUkVH
X09GRlNFVCh0cHM2NTIxNF9iaXQ0X29mZnNldHMpLA0KPiArCVs1XSA9IFJFR01BUF9JUlFfTUFJ
Tl9SRUdfT0ZGU0VUKHRwczY1MjE0X2JpdDVfb2Zmc2V0cyksDQo+ICsJWzddID0gUkVHTUFQX0lS
UV9NQUlOX1JFR19PRkZTRVQodHBzNjUyMTRfYml0N19vZmZzZXRzKSwNCj4gIH07DQo+ICANCj4g
ICNkZWZpbmUgVFBTNjUyMTlfUkVHTUFQX0lSUV9SRUcoaW50X25hbWUsIHJlZ2lzdGVyX3Bvc2l0
aW9uKSBcDQoNCi0tIA0KQWxleGFuZGVyIFN2ZXJkbGluDQpTaWVtZW5zIEFHDQp3d3cuc2llbWVu
cy5jb20NCg==
