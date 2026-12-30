Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.73.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798637168;
	b=mAaVk5SkeF0jU+3vxR8jkxN4Z2aKDGUPd441mokAoZ9SfNy2FIiIqKhlHbnE+GxNl5jP
	 XfMrxX+wGtRi2uf4WKs8npu1UHKXgKp1dVEtkGAATk0D6djkRLGdQyj1enmtjySYJnF+W
	 H25vM2tVAh+2wpwq4Zisxhp/D2z1JaLiqB9k8+v9mS9Wi0VeuRXCb/kvtCLiPnmoVoVP+
	 eymdcQWjrnJpDzBEb1CHzIVgvwCPLWBaU+6mfqUwqC6cmFXDoDImOZZc+O1gr+hUCGXDt
	 xt2fPWQqk40DMtuzupExYqijCHAHlYG6+Bx0Doj2v3tlw0cDJ1MABphsy7ak/IhnQ7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637168;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:X-Change-ID:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Nnp2Ntf39tUvDWLjYDmtv6co6KltHQdXnqyGh+RutiQ=;
	b=zDc0QVmca9uLqpHcphrXXJKbMV0FYQiiA0wtU46j5/M3xjfwwSAfP2+BydCT1pWN+oHz
	 7P85iLxFKSVIw1Z30piYGSoESonzhT61uXKWNqpzCi7cmTDnbalplnCcxBQG1BtddKDM3
	 Gm/bk58b2tq7qCEBr81MlfVMmomdZKJAk4pSeSzc8j1ynevyjuNHrVEzgfSEmfkitxERg
	 9OaFf7XXMbdZvRbJfLIQX7oLci3ClgHcuCh/FUK5kjO7aL/SPeU4sKMZXvJeOlvUgNghu
	 Fe7ISgtVZ0i+9dIdvsYePuFaKKJjGK9zgSbmfbnZ4Mlai4kooV7pd069bjwBPfaAeTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=eWMBRZGU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.73.4
Received: from MEUPR01CU001.outbound.protection.outlook.com (mail-australiasoutheastazolkn19010004.outbound.protection.outlook.com [52.103.73.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8DD606A31F;
	Wed, 30 Dec 2026 13:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC8DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=eWMBRZGU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LjUyoQpygmOLhG+EwCFOqn0U/9ePLB5MdEjfj+3M4oUdmkBNjF7426XEH+ZJ2vAjLSJaAOghf7nioLoFC4X39goMwh4pxLhXmU+4iPCRa5V1MAm4EF7B0y/4rgTwVt6C+VgAwGoSgZE3xH4AAdTduhCTPzY4KyBkMtpcHOeyVD/ffsAPQy59TuIuQrV9iMvsZsN7JALp5NxCUixVZ76d7qg4W7DEiijTk6GK0o1oLoOzvmEdN0HAu3KM3Xm+RZhF6mypqcqpZaKBpzKI19bZMn7Xh0G7d+mwfiGBoytji431OO4cYDWFIZngr99F4heKEmtgwYPNCAdOaWAtJnurbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nnp2Ntf39tUvDWLjYDmtv6co6KltHQdXnqyGh+RutiQ=;
 b=cSeCLVBcrvT/VqGc9NGJPzfRrMqOg1qs6zcDpYHlp/ttJIwUi7TkbHCZW1ZrdxEkyEkBG7nPVXQeo16e4g/M7Ds8Ktkv64tnk2F5N7pQEV29OZf7iPdtiQXLsYKOKnECK4t2srO1MhYImorOD/A89BhhsPqoA9aqXQ4+1De/bG4XrbxtYRCYmVP4WRBhd6JWs5M8XtEP8gsbfMiC1toOI1LNIoVDxRggkHH++xkBCvhAzeD1KGSBeE6wPgpP4JhvgU75uoWzBplYWEFkICIgGTqlje28r22tPBik4liIgTnuu6yQWWltIEdZbComjKOSvzwasXCukx4/ikENaidOAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nnp2Ntf39tUvDWLjYDmtv6co6KltHQdXnqyGh+RutiQ=;
 b=eWMBRZGU8kDyKEvt2ghTylpV7xXgr9XulZv2aXlyj9ejVr8kptUFi6fIAwMuS6jnUhIt2b3fOymNvWZ5pWG63IUa0gmjEFfpH3XNkhCR6zbRILX60Ou2U6gXxTi8znQr4BxYmTIx0ZZMvum0V7hjQPaK/PZ/5D8woQg97dHzheNTDbXI3oJbp5Pjg3K9OjnS3AyvCIcDGhlhPSHBUXSMDEIi49mfWrIWtbcihLPgWi0sVg4Y6Kdr1vbI+RiOQUrmy4OakO4XUXXTmi6y16NeHvP9xGbsRE0m5dwbJNvJY1JtGrBXbZ/BPyEwMiG0qmIQMZTt2YVgzYvElIqLllfC/A==
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM (2603:10c6:10:261::8) by
 SY2PPFA2618C867.AUSP300.PROD.OUTLOOK.COM (2603:10c6:18::3a9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9; Wed, 30 Dec 2026 13:26:01 +0000
Received: from SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222]) by SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 ([fe80::338a:60df:663b:c222%3]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 13:26:01 +0000
From: Fengwei Tan <tfx2001@outlook.com>
To: Tony Lindgren <tony@atomide.com>,
	Haojian Zhuang <haojian.zhuang@linaro.org>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Fengwei Tan <tfx2001@outlook.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-omap@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH] pinctrl: single: use devm_platform_get_and_ioremap_resource()
Date: Wed, 30 Dec 2026 21:23:32 +0800
Message-ID:
 <SY8P300MB00411A22B47376E5DE56CC98B520A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.98.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261230-pinctrl-single-cleanup-b82b3a87a8d9
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TPYP295CA0046.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::17) To SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:261::8)
X-Microsoft-Original-Message-ID:
 <20261230-pinctrl-single-cleanup-v1-1-a09fc872971e@outlook.com>
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY8P300MB0041:EE_|SY2PPFA2618C867:EE_
X-MS-Office365-Filtering-Correlation-Id: 47453007-530b-430b-9f1e-08df6678725a
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|24021099003|15080799012|22091999003|24121999003|6090799003|25010399006|22141099003|4140399003|260925184616899003|41001999006|5072599009|8060799015|19110799012|5062599005|261223233016899003|39105399006|40105399003|26121999007|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?cklqdFNVQW52clRmdm5BMjA3RTdnWk5lYzkyMzhxQmw4aUpiakp1SkdBOCtt?=
 =?utf-8?B?cTV5U2pYeTJNeGYyeFRyZDZqZzBvSTUvT0dGM01NOGZRUzk4MVZ6dFVmNHUr?=
 =?utf-8?B?cHhGbzdKOUpQN2M2NEFCMlRsbGsxdW5pK2xrT2NhaCtuMUU1TkVWcmd3cE5q?=
 =?utf-8?B?TzIyM2lrU3hSTlEvdm9kR3JnWXRyaE1WTjZsc3JCRVFEYkx3KzhaUE56bmg1?=
 =?utf-8?B?ZVhsVms4MFM5cEZOTVNLbXZZTnBzOWdQVHZkZFAwM0pYVUNZbTgxOTY3eDhl?=
 =?utf-8?B?SXNPUHc1cDl6QjFTcG5NYWMyRmIrdHV6aW9ZSmR0MEpKV1hpZWZaNVhNQ0Jj?=
 =?utf-8?B?ZGFWRXJqRzdiUVBZVHZoUXN4ejR3OTMrTThUWmpkcVpiY05xd3hKR1NoUk1t?=
 =?utf-8?B?UXdtc3lpeDJqdjdIbTRFQ0NVTm96MEk0d3VielRtcVBJRmFpL1h3ZWVRbU4x?=
 =?utf-8?B?bEQwb1ZaWmEvWkFlNitiV3dSRUt0azUwdWtyTE13ODdncWdZc3Z2bVBUNHRy?=
 =?utf-8?B?ZCszV1piWmtwVkgrRWVyTk5MWGluVHZtbmR5TTEzSGNRd2gwK2wvVFdGNlBZ?=
 =?utf-8?B?bHQ0cnFPcFcxU0NiTHBFUGZsTWF2ZSswUS9iWm1DRmNGWXpITmpsZVFhTGNv?=
 =?utf-8?B?WVFIa1lpUjdwUWVxVDNrTk5ETkFUR3FNSkdOZVZxNWx5TnFQQUZ6b0NNc0Ez?=
 =?utf-8?B?Rm9BbytPM04vRHRabEtiQnFua1BjT09mN0JDOW9uaDFFZExEVmJZWUloRkhy?=
 =?utf-8?B?YXdjZytVSU5YdHQ1Ri9PNDR3THA5UlVXRGpoRnc1Um1FV3M1VDRTY1RaWmox?=
 =?utf-8?B?VmZGWG1MYitqZm5ER0R3QjBkb1Zpd3h5YmdLNzZZQ21VNTlSbm9aMzh0UzhO?=
 =?utf-8?B?NmhpSG4vcE1xS2kvQzdUSjRDeVlTUm9kQVNHRWZUaFFyb0ZobmZUd0syMHRD?=
 =?utf-8?B?Wkx4ZjhmREl6cHVlWUtzemZxd241MVFSMEJUQnVzclBaUVJka2RURVJITEZH?=
 =?utf-8?B?Smp4aXRSYmpoR3RDMWptdGZ2ZmsrV0VYVk5CZklSVlpaV1poQ21LUkR5ZFBR?=
 =?utf-8?B?SWVkK2UvZDZDL0ZpQVpjR1k0U1JTcmRzbkxMd1RRYitKSDNNb21xcytjNkJh?=
 =?utf-8?B?MXV2dUVpZC9OQVI1YlVVODZFc1ZkT1JTb3NsMWY4bDhYZlNtamhBL0pYaW9W?=
 =?utf-8?B?THB6aTZmcnlvSFcraW9DYlBDYjcyYS90MXFERi9DeDR2cU1sb0MvcFRxWlBC?=
 =?utf-8?B?UU1BSElxYmRHclFjcjcxSmdPZkI5WVVKejZ2R0hkWWlnQmpnQkdQd3JMM1VI?=
 =?utf-8?B?c0ZHWmJmU1RvYXdxSXdaREtteWVMU1VWbDJPZHV0VUJYMC9IakFuS0ZGWlNy?=
 =?utf-8?B?SERmQTRQd2tWNUo4cm9aOHRXemxiV3Z6V2RQTFRzRGM3cHRPd0RLaUdHU09s?=
 =?utf-8?B?aElQZ0Z1b3lvRVlxT25HY1VzR3JCaUF2TjVmQ1FvU3I5YjVyQU15TTh5ZlBC?=
 =?utf-8?B?bjdQWmxxL1ZRRm5WM21HQWl5cFY1bTQvOENRSkZTdC8xTitERjBPRzAyLzlq?=
 =?utf-8?Q?o8ZSB112uLMZuki52tt+EAn6PeSrERXPp6R8gQSmQIYc0M?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K0IvVURoRFhFcmJ5Z2llRjdBUUprTVVXUi8zT2x1T015MEhTdEtyNzE4V0po?=
 =?utf-8?B?SnNoV2RjSTJnMUU5RDdhdW9jSzd0TGRTcFFOZVB5MkcxU09kUU5TSURzVG5B?=
 =?utf-8?B?UW8zWnM4Z2FHMXhmckp0MlI2dmdmK3pXcGhGQUF2Q2tDaHpsVWZET0NoNlpN?=
 =?utf-8?B?Slk3YjNsa004aTU0aFRIOTQxTlZqR3VCMGI1QnpQeDhnQ0p3QnF0bE9GTEN2?=
 =?utf-8?B?UU5IT0QvWWRZeU92T3JSZ1FLOTlsdDcyU3AvdTF2a1QvVzQzeWpVWkJobEpH?=
 =?utf-8?B?bm9xWHZtVkRaejZVS2ZkU1RTOG5RQmZ2VjdOUWEwOVlrSEpUVWJWKys1RGFS?=
 =?utf-8?B?ZjMraGRkODZiTURBREdUUWhNRTJHam90dWJ0WGNpc0VqK0pGZzVVL3h3ZmVB?=
 =?utf-8?B?bDFuSnBGYnc3bnJUVXJQbERJdzdKMXJtTEVmOThqang1RHE3NUI1b3Myamo0?=
 =?utf-8?B?RXZRZExPTG44NDRJbmRCMlNDR0YxTEUrWVZUQ1dRejFPVUZ0dWhlaEtsM3lF?=
 =?utf-8?B?djZKa2Rnd0ptd2p0bUlneUdmN1dsdVRhY00xMHM5aExRVHVseFlBVDhXdC9G?=
 =?utf-8?B?NFVYZHJaVUlTb0txbGs0Q2E4eGNmcEcvSmJTVDY2enJsakpnaHh5eUU5N3R4?=
 =?utf-8?B?eVR2Ty9HYk03eWZnL0loaS80Q1hJZjdyaGJVcW9Mc0Q5VkxULzA0RkVhT0ZP?=
 =?utf-8?B?blg0UTRUK0hHQXFnTEFNMnU1NXpvZnJ5bG5heXJ5UnRyRXVYdWxqOGFQK3dD?=
 =?utf-8?B?eDVpTDdZK3JzYzloOHM1SkhkclhMN2RENDRRNVR5ZU5VRnVNYjQvbzlOZTFK?=
 =?utf-8?B?WlZaU3JURFVSUDVaaThxSk9QZ0xjZTduYVgzUDlKWWZmcnEvMThQaVFleWFt?=
 =?utf-8?B?M1ZKUzFRa2JtQTBMQW1Xc0NnSG84TGZhdTQ4M1N2dFV2cTlwQXhvU3orTE9y?=
 =?utf-8?B?N21YZWtGclg5My9JUW1vZE5DOGJzaHBQZHZ0eFh2SjBwNUExd2J2KzFWQ0RY?=
 =?utf-8?B?TElUTlMya2lBREhsQURlclhaVDNZMlJ2YzdRL09YRDhFbmEyME5CaTZ2b05a?=
 =?utf-8?B?ei9sejZxN1M3VzIzQ1FLSGZCTjBhOFFZbUZPRmx4UVJkNTZmVXJyK1hBVmY3?=
 =?utf-8?B?RW9QQmlOSm54eGw3WmpPZzIwMTdhblVXbDdhc1U0a3gwbjlOQURnYjRjelJz?=
 =?utf-8?B?K3FlSGdJVnBWZ0VvSG1XaldJRG5BWmRYYnNWOGhaazl1VzdKNnVhQnlyaWhy?=
 =?utf-8?B?VUhnYXdwMTlMd2FjS2M3bDRUeUN1aUxyZ0hNZlIwNm8va3NxYXk0Ui8wbUJI?=
 =?utf-8?B?TUdyaXJVZjIzQzJuelZRenUzRVBqcXdtditWbWtwWGVZR3kyaklYWSt1dm9Q?=
 =?utf-8?B?bVdhWi9zV1FDazdENTIyTFJleFgyM1N1UEJkWE9XNEZPbFhjSTVoS21FeUVv?=
 =?utf-8?B?cUdLTVAvbU9maE84TWt4UXRYZGZqWlIvaStJUVM4WUVDdGpBVnlHell5aE9W?=
 =?utf-8?B?YkpldUpDM0hMTmxoRFQ2TDNGTW4wRUdid2xlV0pKN3g4dGt2WkNFSFhCc1ZT?=
 =?utf-8?B?VVdSMFlPSVBmZklKZjVtak9PdHM3THcrOUphSUtmekJ6QmIyQmppUG5CUVZj?=
 =?utf-8?B?UEZteWpaNUpad1J5b1M4MUhuNC8vSDZwQXR2aHd3VmJnUlpXcDZlZjhobFV2?=
 =?utf-8?B?YVk2S3RGUkNLc2ZvUTdpS0hHdEdvNDcxSlk0RUFMRERHUGxoWmIzc2FVWnQ4?=
 =?utf-8?B?SEIvQ1o4Ly8rR2JETmF4UitVRWt4bjY5TjVHOWFiaE1HdDg0UEpiWWRkc0dM?=
 =?utf-8?Q?StRkitcxbOt8oh3rs1d2axX3tRqxkH7VJxvzQ=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 47453007-530b-430b-9f1e-08df6678725a
X-MS-Exchange-CrossTenant-AuthSource: SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 13:26:01.4125
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY2PPFA2618C867

Replace platform_get_resource(), devm_request_mem_region() and
devm_ioremap() with devm_platform_get_and_ioremap_resource().

Signed-off-by: Fengwei Tan <tfx2001@outlook.com>
---
 drivers/pinctrl/pinctrl-single.c | 21 +++------------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-single.c b/drivers/pinctrl/pinctrl-single.c
index 457fa90fbc50..752081acecbe 100644
--- a/drivers/pinctrl/pinctrl-single.c
+++ b/drivers/pinctrl/pinctrl-single.c
@@ -1800,7 +1800,6 @@ static int pcs_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
 	struct pcs_pdata *pdata;
-	struct resource *res;
 	struct pcs_device *pcs;
 	const struct pcs_soc_data *soc;
 	int ret;
@@ -1875,25 +1874,11 @@ static int pcs_probe(struct platform_device *pdev)
 		return ret;
 	}
 
-	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
-	if (!res) {
-		dev_err(pcs->dev, "could not get resource\n");
-		return -ENODEV;
-	}
-
-	pcs->res = devm_request_mem_region(pcs->dev, res->start,
-			resource_size(res), DRIVER_NAME);
-	if (!pcs->res) {
-		dev_err(pcs->dev, "could not get mem_region\n");
-		return -EBUSY;
-	}
+	pcs->base = devm_platform_get_and_ioremap_resource(pdev, 0, &pcs->res);
+	if (IS_ERR(pcs->base))
+		return PTR_ERR(pcs->base);
 
 	pcs->size = resource_size(pcs->res);
-	pcs->base = devm_ioremap(pcs->dev, pcs->res->start, pcs->size);
-	if (!pcs->base) {
-		dev_err(pcs->dev, "could not ioremap\n");
-		return -ENODEV;
-	}
 
 	platform_set_drvdata(pdev, pcs);
 

---
base-commit: 0ddc3f619a634427415a247b89ad6cb54e05e2a1
change-id: 20261230-pinctrl-single-cleanup-b82b3a87a8d9

Best regards,
--  
Fengwei Tan <tfx2001@outlook.com>
