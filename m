Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858367;
	b=FPlJpl28c+7eByXKFbjiVL0nUgRXqg7MONtmkTI0sqCpEcx9j2UDC9NkRcEKuV951kHi
	 WnLNj5NNum/Vv9gNCKYTXVEbEfYlB8iqD0l6wPjXRT+17e/dNDTeOwXIOnCGDWe4sLsG5
	 3u/9l6tPelZmfufZNAELNSiJB+vqKc3CZZFD0js94JzWZzM94cJuF9DHjWRSkXWtVZrqw
	 eCGjEhHaF0ddiNOzPnvzq+nAL9+Bbb1UdV+3QrjA2P4tIDxIzPB8Mi7t7CWuDRrI6w1kk
	 fxj43AyweVcMEshEGSFVAERnoeoDwGhj99YGRp3NGP5wX1rB1M6t1dRWP8l4sio9Hkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858367;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=74NoVnBZseWofaqFlwuM5nxosBnkEozj+zoXqScGALY=;
	b=JdKSLW7dCr9CSQwlabkZwnUVR2wpYzTzqbdsLwse9B4S1QJGDkUVujQnC/TllMyehT8J
	 EjD5q7TlWyR55k+1L4rp7kK+wUeljcLOYQxbMRb88jlqCnQCNaptNvj3XGM94ELFGSv3Q
	 IlqRUZidKcvLkp++MSnO4H7M0/3pe/BBnEBavJIkffx5xP8DWEbTba9fL9kfcXCZdLAfb
	 qe7SQe704oelfM5e/pSn4vTdO/19sGTY88s0C+hXv+aQMi7d/C32KexkCMpaLh8dXD44L
	 cpz0eyScQNf98LZfcfNwOXzm0dIqlEaggFSywaa42KCP3brmJrFFISBsvAI5HLE3J/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=b2C1vHhg;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A050606A31A
	for <linux-omap@vger.kernel.org>; Mon, 21 Dec 2026 13:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A050606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=b2C1vHhg
Received: from [192.168.88.20] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 7E1A2B5;
	Mon, 21 Dec 2026 14:03:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797858192;
	bh=zJxRaUihMzOmPguKIM3/08rSt81DJrsHkdF/abdMv54=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=b2C1vHhg2S95EBpUpXkp/aiKnvSfTBxAmpk1WYVQ9Wn/l6thOyj0VeDFK4k65Ltyq
	 enbXBbL7qT82dMaJsEVW5jofMyVoP3Oxis9Uz5gv1Y6a+U+13AUfQPqGY4Oa1jydBI
	 xOhBFlWOwYGW1bupI5zAsQDPLK+IDDMk8Qf8W26Y=
Message-ID: <1e70a231-c263-45a9-8950-1775a9bc4ffd@ideasonboard.com>
Date: Mon, 21 Dec 2026 15:06:01 +0200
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
Subject: Re: [PATCH v2] drm/omap: reassign hw overlays left stale by
 suspend/resume
To: Andreas Kemnade <andreas@kemnade.info>
Cc: "Kevin Hilman (TI)" <khilman@baylibre.com>,
 dri-devel@lists.freedesktop.org, linux-omap@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Neil Armstrong <neil.armstrong@linaro.org>, Benoit Parrot <bparrot@ti.com>
References: <20261218-omapdrm-overlay-resume-v2-1-5a2ed1d7f3da@baylibre.com>
 <c682f298-3017-4f72-98c4-1da8b583004a@ideasonboard.com>
 <20261221140242.6508c9aa@kemnade.info>
Content-Language: en-US
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Autocrypt: addr=tomi.valkeinen@ideasonboard.com; keydata=
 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
In-Reply-To: <20261221140242.6508c9aa@kemnade.info>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 21/12/2026 15:02, Andreas Kemnade wrote:
> On Mon, 21 Dec 2026 11:09:14 +0200
> Tomi Valkeinen <tomi.valkeinen@ideasonboard.com> wrote:
> 
>> Hi,
>>
>> On 18/12/2026 18:45, Kevin Hilman (TI) wrote:
>>> drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
>>> but not omapdrm's global state.  Suspend's disable commit releases the
>>> planes' hw overlays from the global overlay map; resume restores the
>>> saved plane states, which still point at those overlays, and
>>> omap_plane_atomic_check() keeps them since nothing seems to have
>>> changed.  The map now says the overlays are free while planes use them,
>>> and the next suspend warns when it releases them again:
>>>
>>>     WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]
>>>
>>> Drop the hw overlays from the saved plane states before resuming, so
>>> that the resume commit assigns overlays to the visible planes again.
>>>
>>> Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
>>> Reported-by: Andreas Kemnade <andreas@kemnade.info>
>>> Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info
>>> ---
>>> Changes in v2:
>>> - Drop the stale overlays from the saved suspend state in
>>>     omap_drm_resume() instead of in omap_plane_atomic_check(), as Tomi
>>>     suggested; normal commits are unchanged.
>>> - Link to v1: https://lore.kernel.org/r/7hld5ql626.fsf@baylibre.com
>>>
>>> Tomi: resume now reassigns every visible plane's overlays from an empty
>>> map, so with several planes a plane can get a different overlay than it
>>> had before suspend.  Is that acceptable, or should omapdrm also restore
>>> its global state?
>>
>> I don't see an issue with that.
>>
>> Looks good to me. Andreas, can you test this?
>>
> Nothing odd with it here,
> 
> Tested-by: Andreas Kemnade <andreas@kemnade.info> # TD028TTEC1/DM3730
> 
> Do we need any more multi-output testing?
More testing never hurts, but I don't see anything here that 
specifically would be affected by multiple displays. But if you have a 
board with two displays and can test it there, I don't mind =).

  Tomi

