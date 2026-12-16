Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402671;
	b=4BCpPzjUYT/Q9aViCZJbXG74CJQXnmPVdVFqf2fu0dLISBTJrFj3uZC148pbFdhAUF0d
	 nygR4jGEouJLqIsQRC82tcmaQoQfNYL9+W2vOYY3iWKe8ndPm0qx6932h6GyXBWDaBCkP
	 NrlD90B9/f/8w1waT63mMQdCWRNiGv9zqipJaC4yJ7AXoq6zPtjzeQBn1friHzrEcUaqP
	 6gGr9pRhJjd5Y/+wXuZ8WB7ZqMKzPMfpyzivKfKd7tKqp44sq1qUFkOxOrK2B6QG5Tw2D
	 K/6dFaToSfvfu9jXNFBuzyNfmyFsewYT4h5z9A2hccjCZuYEnodKUOysv2Gh9zgMdFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402671;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aXn7/Vy+cenqm6l3Zs5dceZgjTiH0WPVrmL1/eyplEM=;
	b=Aeq1JBo/Vph2Mv/BWd7Np7G1c7831O/iWC0HRZhD1xN3jaf1q+h8JuhlbQbqw67u38/I
	 LPQNGz+EQf2ez22Ci3qEYrGDqUHyj9+Uzkn2GgNu3ZwveADEB6ev0dd+ybYsm+Qm6TJCL
	 ycEaL/hEqgtfF6scy1WETSkRcXfiPEktLYR+MJMJD8HaeXvd6Nx+2DYrVvGhB4bPzbwBW
	 bdziX7aMt7VEfsyIfW8Xpx9XF6sipeesTjdiTsuC/4xeiL7RyPFq5FKb7vK5TukvflKOY
	 QIQkaBA5mVWQw097ArJQHsaWDJqqJ0wjtLkp9hgZTYPLLB5Tlp023IuzWNG7SS8H6tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="x7H4/L5y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0256A606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 06:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x7H4/L5y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35ADC1F00936;
	Wed, 16 Dec 2026 06:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797402670;
	bh=aXn7/Vy+cenqm6l3Zs5dceZgjTiH0WPVrmL1/eyplEM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=x7H4/L5yYIAYUoVcH1WzoC12au3be3ttIwA50fuIzlo5rvO2xPq2B1qp5EDnVn35l
	 Wbt+KNhqBw4cG3gJqQs6ZcUI1kvAligqO1+sJuDGKpNj2GnVVII8opFFf6OOUXQa7C
	 fbzckHR70O2AMlrUI+5Vp24hWvSj/jxd6NnKdlRU=
Date: Wed, 16 Dec 2026 07:28:08 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: eira <kontakt@eira-cast.org>
Cc: nkapron@google.com, linux-usb@vger.kernel.org, crwulff@gmail.com
Subject: Re: [BUG] USB gadget UAC2: Hard-coded AudioStreaming interface names
 prevent correct device naming on macOS
Message-ID: <2026121636-specks-catatonic-288c@gregkh>
References: <A745FB73-DACF-49AE-8748-5A8ACE14E283@eira-cast.org>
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
In-Reply-To: <A745FB73-DACF-49AE-8748-5A8ACE14E283@eira-cast.org>

On Wed, Dec 16, 2026 at 02:01:13AM +0100, eira wrote:
> Hello Neill, Chris and Greg,
> 
> I am the initiator and architect of eira, an open-source audio routing project for people with asymmetrical hearing.
> 
> We use a Raspberry Pi 5 as a composite USB gadget with UAC2 audio and CDC-NCM networking.
> 
> During development, we encountered an issue with the USB audio device name displayed by macOS. Although both the USB product descriptor and the UAC2 function_name are configured correctly, macOS displays the audio device as "Playback Inactive".
> 
> We traced this behavior to the following hard-coded strings in drivers/usb/gadget/function/f_uac2.c:
> 
> strings_fn[STR_AS_OUT_ALT0].s = "Playback Inactive";
> strings_fn[STR_AS_OUT_ALT1].s = "Playback Active";
> According to Apple's technical note TN3190, macOS can use the AudioStreaming interface name instead of the USB product name.
> 
> As a proof of concept, we replaced these two assignments with:
> 
> strings_fn[STR_AS_OUT_ALT0].s = uac2_opts->function_name;
> strings_fn[STR_AS_OUT_ALT1].s = uac2_opts->function_name;
> I rebuilt the usb_f_uac2 module using the exact Raspberry Pi kernel source package and tested it on real hardware.

Great, want to send a patch for this to solve the issue for everyone?

thanks,

greg k-h
