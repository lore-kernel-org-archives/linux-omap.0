Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768519;
	b=gD7jkZVSwCiBFPyU7shxqPO2E+N47jrqxQQxC09VlXS52eSADlIqsfa1CclqJG8PozIb
	 JxDb4/ZXKjNa+6hO1kMCyFotUyLnBQ6wLRTnRJzE4sdJh+cHF4Z7/ZPtWKpNDGmUq9iug
	 KuBWyrHPcdLsKOj8ZyyRQ7pU6Pg8zx/bPlHRXOVsuH2MCbzidyLC2UpTDy/KmKfVcWDSP
	 S4K+YJZPdklZIfcLXbfDQEvIJxnm9SehHNwhJnsbjnh0++4bWCIUXDYj+1s5THMSBaY8i
	 HnoW6NgYrk5VuPxB2sZhohkOiR8tniDgferULkWNaQLF5+8oNMPRz9l1C7BvMyYpZkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768519;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=wvSiPpWGDuahq2go80Woo0Vyrnwy8O/m6uyLdSpqitY=;
	b=obAAY9q8/m/ONYREHU1LPXj9cVCaq+IvT8j2/32eZ8aAVQNDMVGuio1rLXOcwpL55JD9
	 bgtGVSJ5wlrABN1L6/NdDiiFu6ZnfOs1Nwkj5owosEC8LCTUnNEgdA5ZnHY2cQ4qlwEQE
	 heeBOG5OFGVQijwoiJeWhzuRvPdWEmyu8FUFzBc/jNebLgI/9tq+K3mJjJ7eMHYms1cQ1
	 VMGJq0q14lirDwZTTYo6sr7ZaV/6OXpaYp86jP/U4Bl3oqmKYxu5/xDPQZ4Oi/EitCDBz
	 0+S+AonNuKtNJPfeDJu1L+D4FqrkWxoP4zYVxHYWN+85yxmmYLpVXYrIDPDPg5PSJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Kbw11H8c;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FB2606A332
	for <linux-omap@vger.kernel.org>; Sun, 20 Dec 2026 12:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79FB2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Kbw11H8c
DKIM2-Signature:  i=1; m=1; t=1797768516;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LW9tYXBAdmdlci5rZXJuZWwub3JnPg==;
 d=gmx.de;
 s=s31663417:rsa-sha256:fg9Hw18MZQwpjxXQLEG+FekgcJ7M
   w4NG4Sojhw5P2DN3D/x2vQJcAhBsk941MKO+554RT+ik3gDCoxtz0m5kriVWNPVqBCIgCvf1B6F
   h4VjvO3vnZ6ipqOBvFBnu+RG2mscvT2BvJysctRBUy4nArkBGhL1GJpPqI0UCulmEev7sOG5m3u
   f5aNbbZv1zRmOqjXj2w963e4coKTfPbWY8xa6spDizYzOvpc+ucN0YNx5/NQ/vscjjGU4txrUI9
   WOyheL7wMu2Q6BRpGaSwbn8QB7+K6WKjUKPvqe9hy/tWxStTuYmOnZFW/WIaZ8b1vQ4XKjxubui
   haN0Ibdu9dyeaQ==;
Message-Instance:  m=1;
 h=sha256:
   qZZYc6z2AsehBoRJ1W8kEMHRsCP2JBvOMUnl4ubJKPs=:
   tUy1MsvEVO4J6B4l8Ync4RR/UwKqOJ5XvLNhIXo8+TA=,
  sha512:
   vbI9UetD4vsTnyRoQztGTNJrjnq1NiAzV5skzdlh+A96RvBsvN3jwe/C5AxHxyHYXFmrEnrzNyaKv1nPwByDGQ==:
   cp2ThL5PLvoZu7wvGCOGRiEnTHNWebV3jpfYS2QoX9rbojk2ydwA+K5I8KU0yrtwtZ9tvR35sbO7sCem2Cc0Sw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797768506; x=1798373306; i=deller@gmx.de;
	bh=wvSiPpWGDuahq2go80Woo0Vyrnwy8O/m6uyLdSpqitY=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Kbw11H8ckfjp50HGND9rh29vGDyuttD27N3SGBehbtDvUFhre5rOFupnkvXi7Wty
	 fffpEvtoQ1ChjcUS05dPa7ib+tcnMLv+RI/Bf+JOJYwc99XKK1NdRsZpGMArR1qo6
	 jArmpspepOmckWsNJYQ+PyOFlRcvhkZFB/rME4pZdqC1gt/vCNbbRMKGgZ3FdZu5x
	 mIfGTO6LUBfIlj29japxXrkLefhZGWadhsY3Eo93K0XP9ZRJWyACzYHrbfyRbOdQw
	 LT3xtu56AXQ5UX5MsQ5ZtLJRIxsRVvxTd/Z+TljysICsNiFsAI/JDfIrsdNQpCL90
	 f0s9gqeGW3lfmURS4w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N5GDv-1yLhLY3uL7-00sgHe; Sun, 20
 Dec 2026 13:08:26 +0100
Message-ID: <5f3154ec-07b0-423c-88ef-55dc25d3139c@gmx.de>
Date: Sun, 20 Dec 2026 13:08:24 +0100
X-Mailing-List: linux-omap@vger.kernel.org
List-Id: <linux-omap.vger.kernel.org>
List-Post: <mailto:linux-omap@vger.kernel.org>
List-Help: <mailto:linux-omap+help@vger.kernel.org>
List-Subscribe: <mailto:linux-omap+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-omap+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-omap+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] fbdev: omapfb: Copy compatible strings with measured
 lengths
To: Ilyas Mallah <github@ilyasm.dev>, linux-fbdev@vger.kernel.org
Cc: linux-omap@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261220104115.7415-1-github@ilyasm.dev>
 <20261220104115.7415-2-github@ilyasm.dev>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261220104115.7415-2-github@ilyasm.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:81/wDtfjEx4WAJ+Z+OXM+ZYaeodEiyj2UyGkcSRQHOmWdWckGcc
 +1HitJuS2KX1lkRGlF8m4zj38rhizJEru2W+zXA+bgTViSaiinPlQdJChfUjUgw6DwuSuGm
 JagCScCTpxcu/T3Nellfh7sUMQuc025Uw8kT+a9q5B7eZkUY+u61tF7i47IkuSzQCR7jE5J
 ZDIiVsuA/tiZKB9E/+GrA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:9XKRH0WgChk=;la4q8CPQdxIVLbSmIObxvBqDHeG
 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
 6t5MEQE/KG0mchE

On 12/20/26 11:41, Ilyas Mallah wrote:
> The OMAP DSS boot code prepends "omapdss," to each string in the
> compatible property. The prefix has a fixed length, and the original
> string lengths include each terminating NUL. Copy those bytes directly
> and allocate the destination from the same lengths.
>=20
> Require the property to end with NUL before walking it. Keep the
> allocation size within the range of the property length field, and free
> both allocations if the property cannot be installed.
>=20
> Link: https://docs.kernel.org/process/deprecated.html#strcpy
> Signed-off-by: Ilyas Mallah <github@ilyasm.dev>

has this been runtime tested?

Helge


> ---
>   .../omap2/omapfb/dss/omapdss-boot-init.c      | 105 +++++++-----------
>   1 file changed, 43 insertions(+), 62 deletions(-)
>=20
> diff --git a/drivers/video/fbdev/omap2/omapfb/dss/omapdss-boot-init.c b/=
drivers/video/fbdev/omap2/omapfb/dss/omapdss-boot-init.c
> index 154347e5dd..f3b8256b0f 100644
> --- a/drivers/video/fbdev/omap2/omapfb/dss/omapdss-boot-init.c
> +++ b/drivers/video/fbdev/omap2/omapfb/dss/omapdss-boot-init.c
> @@ -16,7 +16,9 @@
>   #include <linux/kernel.h>
>   #include <linux/of.h>
>   #include <linux/of_graph.h>
> +#include <linux/overflow.h>
>   #include <linux/slab.h>
> +#include <linux/string.h>
>   #include <linux/list.h>
>  =20
>   static struct list_head dss_conv_list __initdata;
> @@ -29,83 +31,62 @@ struct dss_conv_node {
>   	bool root;
>   };
>  =20
> -static int __init omapdss_count_strings(const struct property *prop)
> -{
> -	const char *p =3D prop->value;
> -	int l =3D 0, total =3D 0;
> -	int i;
> -
> -	for (i =3D 0; total < prop->length; total +=3D l, p +=3D l, i++)
> -		l =3D strlen(p) + 1;
> -
> -	return i;
> -}
> -
> -static void __init omapdss_update_prop(struct device_node *node, char *=
compat,
> -	int len)
> -{
> -	struct property *prop;
> -
> -	prop =3D kzalloc_obj(*prop);
> -	if (!prop)
> -		return;
> -
> -	prop->name =3D "compatible";
> -	prop->value =3D compat;
> -	prop->length =3D len;
> -
> -	of_update_property(node, prop);
> -}
> -
> -static void __init omapdss_prefix_strcpy(char *dst, int dst_len,
> -	const char *src, int src_len)
> -{
> -	size_t total =3D 0;
> -
> -	while (total < src_len) {
> -		size_t l =3D strlen(src) + 1;
> -
> -		strcpy(dst, prefix);
> -		dst +=3D strlen(prefix);
> -
> -		strcpy(dst, src);
> -		dst +=3D l;
> -
> -		src +=3D l;
> -		total +=3D l;
> -	}
> -}
> -
>   /* prepend compatible property strings with "omapdss," */
>   static void __init omapdss_omapify_node(struct device_node *node)
>   {
> -	struct property *prop;
> -	char *new_compat;
> -	int num_strs;
> -	int new_len;
> +	const size_t prefix_len =3D sizeof(prefix) - 1;
> +	const struct property *prop;
> +	struct property *new_prop;
> +	const char *src, *end, *p;
> +	char *dst;
> +	size_t num_strs =3D 0;
> +	size_t new_len;
>  =20
>   	prop =3D of_find_property(node, "compatible", NULL);
> -
> -	if (!prop || !prop->value)
> +	if (!prop || !prop->value || prop->length <=3D 0)
>   		return;
>  =20
> -	if (strnlen(prop->value, prop->length) >=3D prop->length)
> +	src =3D prop->value;
> +	end =3D src + prop->length;
> +	if (end[-1] !=3D '\0')
>   		return;
>  =20
> -	/* is it already prefixed? */
> -	if (strncmp(prefix, prop->value, strlen(prefix)) =3D=3D 0)
> +	if (!strncmp(src, prefix, prefix_len))
>   		return;
>  =20
> -	num_strs =3D omapdss_count_strings(prop);
> +	for (p =3D src; p < end; p +=3D strlen(p) + 1)
> +		num_strs++;
>  =20
> -	new_len =3D prop->length + strlen(prefix) * num_strs;
> -	new_compat =3D kmalloc(new_len, GFP_KERNEL);
> -	if (!new_compat)
> +	new_len =3D size_add(prop->length, size_mul(prefix_len, num_strs));
> +	if (new_len > INT_MAX)
>   		return;
>  =20
> -	omapdss_prefix_strcpy(new_compat, new_len, prop->value, prop->length);
> +	new_prop =3D kzalloc_obj(*new_prop);
> +	if (!new_prop)
> +		return;
> +	new_prop->value =3D kmalloc(new_len, GFP_KERNEL);
> +	if (!new_prop->value) {
> +		kfree(new_prop);
> +		return;
> +	}
> +	new_prop->name =3D "compatible";
> +	new_prop->length =3D new_len;
> +
> +	dst =3D new_prop->value;
> +	for (p =3D src; p < end;) {
> +		size_t len =3D strlen(p) + 1;
> +
> +		memcpy(dst, prefix, prefix_len);
> +		dst +=3D prefix_len;
> +		memcpy(dst, p, len);
> +		dst +=3D len;
> +		p +=3D len;
> +	}
>  =20
> -	omapdss_update_prop(node, new_compat, new_len);
> +	if (of_update_property(node, new_prop)) {
> +		kfree(new_prop->value);
> +		kfree(new_prop);
> +	}
>   }
>  =20
>   static void __init omapdss_add_to_list(struct device_node *node, bool =
root)

