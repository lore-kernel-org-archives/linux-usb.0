Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354541;
	b=GMO6Is9bvaXbb2OvF3RBRA0ByxhmLBlDXy4MUot2iyg3pEL31gz/GiK5yDcYZ2LczHsH
	 wUee1jkvYnkdv0vVD1MPwNET70hJsOixiqEO0yIEdtIrc0kdHOHNoNSC8k9aQfI1VfuRe
	 Rdv9RF002kUvlmDh3pADzWFNwXgJrlJVGZih78YvXMUC321VOr/i9RQiqn1qwp2juanCm
	 yEikq6wBGIHTCEFhkk19ERfhDfjZV9uxEEAjL1ASLQK54H/BX8yIToTyzTyGkxhMazIv8
	 I8YUb3Sn/QbrQKRX/vW+WQJLtrOCrn0szehGwszhJlBcis5xXDGnX1Gwlpk1Q6Cmvdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354541;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eo+6UvgaOGlbyIjEJ22v5icxXEGUf7xtu/jtwfp2VF4=;
	b=icjCcWagow+rI33/7lWRAxdk6vmnU3ExB8KPUaRdsKwxdPSQcvm/cvp4DkEia/Vn8l9X
	 HpeYFTEROHYRLKllHdnZWUboChlNQvYfyFaWYAGIOxNcLeVsKwbw7+HPxrO+qN0qbAWtw
	 u+i2La0W/Vpkec5BNJQ1z/ASxeEKByJ5X/MBaZ+eptWZKU9RlSfW1klvY7XSmzkOsBR16
	 hxbL5QR8+0ztamSTkeasvfr0ufnsqNpx108H7ErLteZlmE0C1CFFKAXJa86aVsCoHO7YU
	 oTFS76oE3oz9qUdxmz8w0dGDbqBgfxz9xuijlb2spSEWO2d2Fysevkcpq0W5dQmVeSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HqEU9i2A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05D2606A32C;
	Fri,  4 Dec 2026 03:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HqEU9i2A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7044F1F00935;
	Fri,  4 Dec 2026 03:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796354540;
	bh=eo+6UvgaOGlbyIjEJ22v5icxXEGUf7xtu/jtwfp2VF4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HqEU9i2A5K3yon4KotYbYODJ6bYdB66wdkCMcEIBRK50gbTVJ5dDmcCE0VQ2LK3Gc
	 sl7rXXnvzb7+DhHV5mq+ZWgadO0+v4dKG69O7fnJn7SLpKj8LdBsIhPBqYD3HfODPY
	 PuYuj3SDJSuSFKN0YPlulDA5R10VHWhculCv7su4=
Date: Thu, 3 Dec 2026 17:53:19 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] usb: appledisplay: validate interrupt report length
Message-ID: <2026120350-velvet-definite-db30@gregkh>
References: <20261203033948.60708-1-pengpeng@iscas.ac.cn>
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
In-Reply-To: <20261203033948.60708-1-pengpeng@iscas.ac.cn>

On Thu, Dec 03, 2026 at 11:39:48AM +0800, Pengpeng Hou wrote:
> A successful interrupt completion does not guarantee that both bytes of
> the report were transferred. Resubmit a short URB without interpreting
> the buffer as a button event.
> 
> Fixes: 069e8a65cd79 ("[PATCH] Driver for Apple Cinema Display")
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>
> ---
> Changes since v1:
> Check the actual length before the success comment, as Greg suggested.
> Previous version: https://lore.kernel.org/r/20260830142410.37791-1-pengpeng@iscas.ac.cn
> 
> Codex assisted with patch preparation and the changelog.
> Current review: Codex (Assisted-by: gpt 5).
> Static review only; this revision was not built.
> 
>  drivers/usb/misc/appledisplay.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/usb/misc/appledisplay.c b/drivers/usb/misc/appledisplay.c
> index 16883592f7fc698ae1ca127bfd52204100e7ed97..ed7148d9a22dd9927d72aee12b3e293373e66a93 100644
> --- a/drivers/usb/misc/appledisplay.c
> +++ b/drivers/usb/misc/appledisplay.c
> @@ -81,6 +81,8 @@ static void appledisplay_complete(struct urb *urb)
>  
>  	switch (status) {
>  	case 0:
> +		if (urb->actual_length < ACD_URB_BUFFER_LEN)
> +			goto exit;
>  		/* success */
>  		break;
>  	case -EOVERFLOW:
> 
> base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790

How was this tested?

thanks,

greg k-h
