Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257472;
	b=GDuQzR/H/DKlFYKgENBRH9xJwhaJbjP4zyAiRJEIl+gyccMTpBGQEsgxQ+fjZ5Zr36GZ
	 fsXR/REK6RESCB87M+Yk5puHTBlEVwX5vKWmpNQMPsitxeOuLsIC4o8nvbVT61meabg+p
	 TwZV5ZSoKbu/J8CvBMfdvQ6kdVvXLnMN4KS3eb8jjNvLRGrNRePdQlb1PAeHZmBSOrLNL
	 Uq9+OqVtJiMBfGRBenkJAgRVTwalMwPYGGuZ0tkGwD0PZlYdUuWpQNnYO1mDO4qY970Af
	 fMlIJX1D7PgoO6L1iXJxQNAAwEo1dy3E/Yb4fzDxPzE00YpvXK4zna/N4D7GS2raGBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257472;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z6lLMUoWy/Rt6KkRlZAbv3UuI3H+An5GalMLViaDXFI=;
	b=m4Kinac4otQWMzzu7r/jIidZvCCpG42fr6xBILhcRfNmT16vX1wSU+LQDwMMDC6ytwXh
	 8+VE9VPXGG/9I/ovrgt/Dxto9/S6FemNn5zPMmUivXpgKAr5t3njCKKvQB1C2vrEidvXy
	 ySanUFkwYKk7Gi3ZwbgmQVuYbe7FZ3XN7CmKLJ169Q14TPAj6zdW0x9AKDNnZHv+ss5Jw
	 elA3suxr0PtdVHPUjuFy5FUsFZv9cW+3BYN4/N4H7uEZy8lMeKR+7i00P3j1c8wONs52Q
	 lnWBDbZd8JL39dlcuMzWo5ISR8LmjMud2eX3nJDsVhhXD1lyKp3Yu/bsWAcuBQMXLPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="1BJfH4t/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F12606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1BJfH4t/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D4601F00936;
	Mon, 14 Dec 2026 14:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797257471;
	bh=Z6lLMUoWy/Rt6KkRlZAbv3UuI3H+An5GalMLViaDXFI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=1BJfH4t/fLvEOXrPECpjoW4ZGwxeuwfslWR2f/Cu73so6vG4etkUGwsbGVkcZb+cN
	 nTy6iqeqxuh0g7FncdWkgP1HnF9hUbkn2fNlOl/DDuuMKDMQ4ixHE+jV1qIyetwfsG
	 UlzN9OTkjKPYZQSOqo/WifxJ2L4ISzeEKHovba2M=
Date: Mon, 14 Dec 2026 14:39:19 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Yongjin Lee <contact@marulee.dev>
Cc: valentina.manea.m@gmail.com, shuah@kernel.org, i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] usbip: stub: reject ISO frames outside the transfer
 buffer
Message-ID: <2026121419-result-dizziness-3cde@gregkh>
References: <55435fd3-e6b6-4e14-946a-3764910ebf93@marulee.dev>
 <ecf6252f995c803b8fc34999f6f3082ca6a80674.1797187895.git.contact@marulee.dev>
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
In-Reply-To: <ecf6252f995c803b8fc34999f6f3082ca6a80674.1797187895.git.contact@marulee.dev>

On Mon, Dec 14, 2026 at 04:40:24AM +0900, Yongjin Lee wrote:
> The stub allocates the transfer buffer from CMD_SUBMIT's
> transfer_buffer_length, but usbip_recv_iso() copies peer-supplied ISO
> offset and length values into the URB without checking their requested
> range. The HCD can then use a frame range outside that buffer.
> 
> On mainline revision 28a23309c8e40d651faf4cc3cc9b71458a11b987, a

That is not hwo to reference commit ids, please fix your LLM.  Actually,
just delete this whole changelog and write it all in your own words
please.

> --- a/drivers/usb/usbip/usbip_common.c
> +++ b/drivers/usb/usbip/usbip_common.c
> @@ -717,6 +717,15 @@ int usbip_recv_iso(struct usbip_device *ud, struct urb *urb)
>  	iso = (struct usbip_iso_packet_descriptor *) buff;
>  	for (i = 0; i < np; i++) {
>  		usbip_iso_packet_correct_endian(&iso[i], 0);
> +		if (ud->side == USBIP_STUB &&
> +		    (iso[i].offset > urb->transfer_buffer_length ||
> +		     iso[i].length > urb->transfer_buffer_length - iso[i].offset)) {
> +			dev_err(&urb->dev->dev,
> +				"recv iso: frame %d outside transfer buffer\n", i);

Why are you allowing a connection to spam the kernel log?

How did you test this and not see this happen?

thanks,

greg k-h
