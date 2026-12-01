Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121385;
	b=qeu+tNz1LsdhWXWsaPqY/pdM6xdgXeEQCcn6y+n2OW7ylWstmL+kRvyt3eyWXc8MJIlz
	 XXnvVK5V2typ/1FDQ76sFp4UfVY9EXl+GRCrWJUHvU+OpjleiOiTjhpFeDPykFz+I7jca
	 72V0Ce0vxYshmS46jGZdSTNcrjlg4La3XwqBSn4X/GpAur41cDhL4dW8Q7fb6Mp66cunr
	 MllUfy0fJWKvc9h2h2nar4sbdprjIItgKszea1iQv41dhjRoIgFxLYhgR71AKQzPl9VUV
	 n6oXOMtvP4MXeFokvP3+GVtYCZmPjKORdoIKziBG1VnWTmCN5QqEzb51vV7M7qsedtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121385;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nAc2USzrEn33KeNfKLg+b/WlubZEtGul21VTPzTZ6QQ=;
	b=aM9IELTThHfMU0dU3uZoWbaYKFVibGLT2j+2DDIl7SYCUU24GVHIAbYhsDbRfSyd0JXK
	 iW9qOGKjRoj3XxpvrsXAQazURJEP1EGEjkEk+lXS2ahb8Zd4qrYq//4ywZ4uk4h28MNUb
	 ZccQUlsA4EcNX6CjERBKg1i1AN4m+JRq32MB7hiYww9wzpTNi9NJVJ4Y3kLgMoksnAPpu
	 wcYf203yEXjJ8FO/3x4Zfz5VQvPteuv6hE+Vvx/UilVkptR230Q5PIQ+tgUcTNL9HDGUL
	 4Jl6uNkX/wnyG4/JKdskPMTasrqBhr0Gu8np67ZekLHUgiZzE7VbtR+F1dNsO0soOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="yc/SV5k1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CA7606A32C;
	Tue,  1 Dec 2026 10:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yc/SV5k1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE2391F00899;
	Tue,  1 Dec 2026 10:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796121385;
	bh=nAc2USzrEn33KeNfKLg+b/WlubZEtGul21VTPzTZ6QQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=yc/SV5k1XDS2j2L+1d8YkXsB1xKk3wZHgD0rlihd2m3smCQae6r8VBJKGGoyUcbWR
	 Gel0CToWKzemxqrD/IhzVl9xNQ8jY+QFPXDOHOQgHocrEjPHb3EoL7O2FT2XFd7i0q
	 t9NpQXSasY70JjrQ1pp3Ip3nXBaLPxVUbk2PSFgs=
Date: Tue, 1 Dec 2026 11:36:22 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH 17/19] usb: renesas_usbhs: unlink the URB if it is not
 queued
Message-ID: <2026120111-doorway-t-shirt-f071@gregkh>
References: <20261027-llm-usb-v1-0-b9751ddb9c7c@linuxfoundation.org>
 <20261027-llm-usb-v1-17-b9751ddb9c7c@linuxfoundation.org>
 <sashiko-outbox-186834@kernel.org>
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
In-Reply-To: <sashiko-outbox-186834@kernel.org>

On Tue, Oct 27, 2026 at 03:27:21PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> - [High] usb: renesas_usbhs: new_udev leak in usbhsh_urb_enqueue() on queue push error
> --
> 
> commit 3025db27a621582451ab2718c744f405f863e1c5
> Author: Josef Bacik <josef@toxicpanda.com>
> 
> usb: renesas_usbhs: unlink the URB if it is not queued
> 
> This commit fixes usbhsh_urb_enqueue() to unlink the URB from its endpoint
> and detach the pipe when queueing fails, preventing list corruption and pipe
> use count leaks on enqueue errors.
> 
> > diff --git a/drivers/usb/renesas_usbhs/mod_host.c b/drivers/usb/renesas_usbhs/mod_host.c
> > index 0652525d06fec..bdec4eaf34027 100644
> > --- a/drivers/usb/renesas_usbhs/mod_host.c
> > +++ b/drivers/usb/renesas_usbhs/mod_host.c
> > @@ -987,7 +987,7 @@ static int usbhsh_urb_enqueue(struct usb_hcd *hcd,
> >  		if (!new_udev) {
> >  			ret = -EIO;
> >  			dev_err(dev, "device attach failed\n");
> > -			goto usbhsh_urb_enqueue_error_not_linked;
> > +			goto usbhsh_urb_enqueue_error_unlink;
> >  		}
> >  	}
> >  
> > @@ -1020,14 +1020,22 @@ static int usbhsh_urb_enqueue(struct usb_hcd *hcd,
> >  		ret = usbhsh_dcp_queue_push(hcd, urb, mem_flags);
> >  	else
> >  		ret = usbhsh_queue_push(hcd, urb, mem_flags);
> > +	if (ret < 0) {
> > +		usbhsh_pipe_detach(hpriv, usbhsh_ep_to_uep(ep));
> > +		goto usbhsh_urb_enqueue_error_unlink;
> > +	}
> >  
> > -	return ret;
> > +	return 0;
> >  
> >  usbhsh_urb_enqueue_error_free_endpoint:
> >  	usbhsh_endpoint_detach(hpriv, ep);
> >  usbhsh_urb_enqueue_error_free_device:
> >  	if (new_udev)
> >  		usbhsh_device_detach(hpriv, new_udev);
> > +usbhsh_urb_enqueue_error_unlink:
> 
> [Severity: High]
> Can jumping directly to usbhsh_urb_enqueue_error_unlink when
> usbhsh_dcp_queue_push() or usbhsh_queue_push() fails leak the newly attached
> new_udev slot in hpriv->udev[] and leave a dangling pointer in
> new_udev->usbv?
> 
> When the first URB is submitted to a newly connected device at address 0,
> usbhsh_urb_enqueue() allocates new_udev via usbhsh_device_attach(), which
> claims a slot in hpriv->udev[] and sets new_udev->usbv = usbv.
> 
> Next, usbhsh_endpoint_attach() attaches ep0's struct usbhsh_ep to the device
> returned by usbhsh_device_get():
> 
> drivers/usb/renesas_usbhs/mod_host.c:usbhsh_device_get() {
> 	...
> 	/* if it is device0, return it */
> 	if (0 == usb_pipedevice(urb->pipe))
> 		return usbhsh_device0(hpriv);
> 	...
> }
> 
> Because the device is still at address 0, ep0's endpoint is linked onto
> udev0 rather than new_udev.
> 
> If usbhsh_dcp_queue_push() or usbhsh_queue_push() then fails, jumping to
> usbhsh_urb_enqueue_error_unlink skips usbhsh_urb_enqueue_error_free_endpoint
> and usbhsh_urb_enqueue_error_free_device. When enumeration later aborts and
> usbhsh_endpoint_disable() runs for ep0, it only sees udev0 and calls
> usbhsh_device_detach(hpriv, udev0), which returns early without detaching
> new_udev:
> 
> drivers/usb/renesas_usbhs/mod_host.c:usbhsh_device_detach() {
> 	...
> 	if (0 == usbhsh_device_number(hpriv, udev))
> 		return;
> 	...
> }
> 
> Should this error path jump to usbhsh_urb_enqueue_error_free_endpoint (which
> also calls usbhsh_pipe_detach() if a pipe is attached) or otherwise ensure
> new_udev is detached?

This review is correct, I'll go fix this up.

greg k-h
