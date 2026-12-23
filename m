Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042831;
	b=t8+dgC52Df8EQg57mlxN3NkM+gEU74s9qksbZXaU/zYTHYUoxz5QN9HcN5/hnRwlpZZG
	 UHy0vPTowJwzK27LtjnTiO/nPj5ObncWu7YDdTaR/3p8W9wfHrlEwLsSdXGU2XXt0e8Ia
	 DrDdKu+X47xIDFcIrL54ivUgGd4E8p0c67cUm5BNjsjIKT8m0TFyLz3kzJc7yo6oHvpI0
	 szKgUA13P9kju8GaQqTOrf0tr9H9/PHTGN45CuABUfztMavwKkXA4wLjFbh8bJ88yQSFl
	 wrfCzYIpahucELHBFcXGMZHPXi7Fln2U5PY7o4EvYAIRLsKhAj5hHFi3NLOvAbteqZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042831;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zmX0H74gvq/a28s8ukq7Gpo5HzKeftXV/s1F+I7FMgE=;
	b=EMHEEWEWhGJru2RM9uqSfvlktFP0QEw9PCaV8kS2w+0BeM2SKHbwiyx5P4rgzFMvwxtX
	 b3g88UvNybDgXv6kaBrLoEfYnlnoMjStVJKQBKpy3dkEMYtxb/NtVPBQQYZ8cW7WfvB7Y
	 eH9bjj3qQonV6n9cMBMNfvytR82t92ZSlz3MHW3Y68uAwA910aYr8TFyT36qg/7m259yO
	 JNMax8f+fUtIFYbsmfHYOTVyZwfv5svcYP6U6Kflge9L2pKTosQdvo8TqNg0FlxJSeTvL
	 C8JmsUYVJ7HWjkGY2C3naHKihtOvjuLg2Xw35J62/wv92oKOURp+jeMow5dYgOxyAsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ZpDLonuC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WwDHwPPP;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D31A606A68D
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 16:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D31A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=ZpDLonuC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WwDHwPPP
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 997A71D00261
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 11:20:30 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 23 Dec 2026 11:20:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1798042829; x=1798129229; bh=zmX0H74gvq
	/a28s8ukq7Gpo5HzKeftXV/s1F+I7FMgE=; b=ZpDLonuCPiI0h5Zc1cChF2lPZD
	GD6+pjnOjnG8SGmpmbPkAwyp8MhxwI5DC0bkkBczp8JiSjt53uo5RBuWPdbnRN+i
	XcIX0Q1pVtN+bweTwSHpFhfUB7FR1eRoSFa9No8zJ7upmnpUW0NFb1ST1h/FtHVo
	SjJla8hV3Tjy9uQIy6cUUmpgh/KNojajkpzn8j3fbu8e6QgTalb4Oobea0/io/oO
	0p7qkRA7JzHdwo+VmANHpctZa7kfQWPnfLpDwbEVruFUDnPRUNW4Go7BmedKL5vY
	Q81xUi7uZmylykBsmKCKVlNq3ydva1LjVVkhqwU3HoXzPfGXpCkPZHtOajEA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798042829; x=1798129229; bh=zmX0H74gvq/a28s8ukq7Gpo5HzKeftXV/s1
	F+I7FMgE=; b=WwDHwPPPgRkqgZijZL5Y4tkoN/esRgn+0+zWa+fUafTKMDL08Ex
	o9CdjcpHX53JPAtO9gEHmPn0UR/c+DvtVRdLH0TrPop7KUxebnMzVYNhRQpYDkLI
	jozKELp1WM9v4cJjjj5erRpWylUqJQ8apk8PdycJI0VKq80bKJK9I7Ts1UnDjFrR
	1MWC9jkQYSJoAgZMuosRaGxOS42nMwblEye8FKoKBK69dxL/jq//wIkxLJO3ej6B
	KQdrME1HixfFv/v0nbqBP98ShBZHjjqU84XLw+/OMnSyAlPxzi2mX6U6A02D21zt
	u1SUC1xnyv6KcxxkJ5sNCaYHFpuXCFTEy1A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798042829; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:hK0Eg6/dMmGYn7WicnJNl6UxfIwaQu6j/B89c74vvy1VWCq
	UB2xR9m2RAxPbXR0Q4q7L7Z/XHYx1V8j+vrTsxiRncKjxTiqsmNVBzm4NgmgAHNN
	3Pz9/tGX+jdIlzZBTI/chzHK+Y0jxO3avB9yOTqAs7KYrUScrGN99J//kDMBPLO+
	zAiRy/OqQO28vYBQy6WRTzA7ichO7dsmcdAdN4l/gmd+pQOpm9R3JfwFW5GC13vP
	fIGuEEYb6h0wCbaKGIvWwKmPZEQtie4zg9Qrpt8ZrKaBMV3yXql8Gk1Ta49Ahz0R
	8+MCO09eEGzlLyr69Ug7tiKLdYoAYflXaXYMS2Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Is+zeB1cB+tbZHQpQNaA2t48l53JE4/XTinNszrw3sw=:HEMrYxYT9txrhRqhcEF0Atc4T0RPIm9msaHGl80dnGk=;
X-ME-Sender: <xms:zfQra4euHEVvlSh0IJQyHV5I7CPyJjmdo-bUdcZm6WuqqV5vLy3bcQ>
    <xme:zfQra6pPGToMEzuLnCslGVp0plAAx_L698ueCyxJejXlQdcj6kj6XE17mFA2zT4pH
    IVsMauLMF4cCeTu5bd3hnMs6gM6anPIerC-9h6WBGxYkXk>
X-ME-Received: <xmr:zfQra6OjGCB42u8qSOA8ZeChQxp-TlcRFDQtKjxLamWWimzC7C1oiZizNpjHpf8B2wMZPHL0ziOyVO-jFzwto02ZzNhdyGU>
X-ME-Proxy-Cause: dmFkZTFIQtMC+M1U9cpl8mwGQiirQsDMH9g56J1CNDyNn8A0w3I9+pbsDQwHjG2Lmam3nV
    r0kgIgEjCTIpyVln8Fgeq7/ZYD/wKEHw7prkZHUNaHsjn8dBfyJqjoVmOcrnfpphIL1SRK
    +5I1ntsHMKgfSHw7QNosYPWYEQ8PHZKnQGCs4sVMGIDCo7KorxLnv3Bj/r0dWXxX2snwdr
    1+RCFl8sYMCzNg9FSJAVFVfXZoY2u3WpMksLaBmGrdxdRBIn1soH7ijIX6nvXM9Cec8Mna
    IN7BuL5JfTNXcMazaaI1/uWuBiQBV2UNIbmCKX9iZgPmFvbXYPWM/dALPf3tQU2cMKvUnx
    GI2I56LTiopiTGoPuB4kTKZtzYgH5wySVvaCBhdUCHuigNaXG8xMAMhC1UPW3h8GJKkwW8
    7E7sbBFcvj97qpObt4PiWzI+vuXT1eA6w+/UKsBOXfcoWSxvBZozXXNqNMDbK5/8gqdjND
    J9gypQ2KK4rVR4l5s9pGK6TZ7Z4fDKbfGuoS3Kw5lsIO6EcJytD6Gy1eTXYZ64YOsVtJxj
    gpdTHo6Kamj6D3ca2hRQ2tlNP/6O+Cz/lPrNCA+UF28v4j86AXrJL4ozlqmRn4Wwzmvji2
    UplvkEaTMz7VR+j3vqU1WgwP9DdyfhXuaYZFOPLsdd4uIhfvZCYWaxB0Mb9Q
X-ME-Proxy: <xmx:zfQra1gFknlLpfiA-wYXRw-n4zFf1y1PaavphvSkaFQVSOBQKCYemA>
    <xmx:zfQra1uPv6RY3X5o0LDyClvgAv-ujBKmo9qZSK7e5m_kGkCYpTadCA>
    <xmx:zfQraxjNtIKzT1-IZCLpWX_Zoquyh8VVOA-bFpJ_TVG5loS4yAeHZA>
    <xmx:zfQraza7fFUcBBvcjk1xVRpG708_5aB6_ZxCP6U1NlNpy4HQpziCbg>
    <xmx:zfQra17yjOoUdlPPEA0sZE-F3V725bvSo2e8l0YH9InDppw3IIq-vTDu>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 11:20:28 -0500 (EST)
Date: Wed, 23 Dec 2026 17:21:05 +0100
From: Greg KH <greg@kroah.com>
To: sashiko-reviews@lists.linux.dev
Cc: Wencong Xu <xuwencong2003@foxmail.com>, linux-sound@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: usb-audio: shut down chip on unbind of unused
 interface
Message-ID: <2026122330-overload-mystified-311b@gregkh>
References: <tencent_A28549421819D87CED4049CF88A17A825505@qq.com>
 <sashiko-outbox-286360@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-286360@kernel.org>

On Wed, Dec 23, 2026 at 04:11:00PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] ALSA: usb-audio: binary chip->autopm_active flag leaks
>   runtime PM refs
> - [Medium] ALSA: usb-audio: partial disconnect leaks autopm refs in
>   chip->intf[]
> - [Medium] ALSA: usb-audio: unused disconnect races with offload
>   snd_usb_autoresume()

Please slow down, there is no rush here, take at least a few days
between versions.

thanks,

greg k-h
