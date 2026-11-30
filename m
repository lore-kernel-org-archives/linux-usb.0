Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037092;
	b=xX0+xSdXmBMp2K5TOk8JAfEKSk36L5NLOti3Gx9XbtDdoUI/L37TYWf+irH+TWc4eqxD
	 xVd+0fJW2Xe5BHk7atQtNimal08oehSFeCDVroX2TKC6Rr/RopMRMrSsTWFoudAyhVPNd
	 xhhsphyBHOD/SjwvEVyZTo8kikbw52tKZR9irn9fXXlaVSrM1flR4yTrpnZE86RXgOH6e
	 REfZn6fJ13nC1piOCbclL5TDCngcDcMmMmXHMLJs4E3jRuaXYLgCN/ilqTuPhhs02UfOO
	 w0OMA7ZLUeJ9Cv9Yp8+XS5O3jRIbzRHvS6l3FSwiuvP8Hesdl+hMWZPiHWmrx3paQag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037092;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fz5S3P1Vf+UggPCJG/6S3vqlutgwlW2A5tqNwu60IvQ=;
	b=vaWdF0cANHUu2XjhO1oD9CU72DDw7M35YRrntvXTPnHMG/rUD2cy1gkp0AX+HAa3K2gH
	 tRrwxhfM1Lc0T8hXBH5HX9T2PCzFXMvP3oFacVmdgUuXe8vjBbMtlZPvFBeBd0q20AGnU
	 5KT5HxQWTuIgpCUq2LuqOw3CXlAjJihSgPNbbcMLOWZMri4YHF45oxx1iOTQNcr4vbAwE
	 cYr6HvCt7vMgAKG4D0/i7UvMVsoDxcHzvUxldJGO12c6WuBYMJXn2Ldmutk9+9X9MHtQe
	 geLj7m0wPsJaoO6pJsPXReRpIga9D14l+NckMNiHZsRwKYsAp9k+8AyVWAUxpXlysHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="KGW/Vc3i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE8C606A320;
	Mon, 30 Nov 2026 11:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KGW/Vc3i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1360C1F000C1;
	Mon, 30 Nov 2026 11:11:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796037091;
	bh=fz5S3P1Vf+UggPCJG/6S3vqlutgwlW2A5tqNwu60IvQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KGW/Vc3ivLDhRFTHxFNWb7V3UEAkML97vvdgOa/7vX6Wev2Cj6sSYiyHn9smf/3hp
	 /skVp+77jHoFs0j3pqvW8utZKFUPxS885VrRcuutfw1qgYcNAU3gO+yWzfjfGF7IDH
	 MR8I4AX1K1pSqPF9mxHzJBMRgCHbUVDBD0qsZcBw=
Date: Mon, 30 Nov 2026 12:11:28 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ziheng Wei <zihengw03@163.com>
Cc: Mathias Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: xhci: drop xhci->lock around pm_runtime calls in
 test mode
Message-ID: <2026113017-enquirer-trusting-6582@gregkh>
References: <20261130103455.1384163-1-zihengw03@163.com>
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
In-Reply-To: <20261130103455.1384163-1-zihengw03@163.com>

On Mon, Nov 30, 2026 at 06:34:55PM +0800, Ziheng Wei wrote:
> xhci_enter_test_mode() calls pm_runtime_forbid() and xhci_exit_test_mode()
> calls pm_runtime_allow() while holding the IRQ-safe spinlock xhci->lock.
> Both runtime PM helpers take dev->power.lock with spin_lock_irq() and
> unconditionally re-enable hard IRQs (and may sleep if the controller is
> not irq-safe), triggering lockdep HARDIRQ-ON-W warnings and potential
> deadlock.
> 
> Drop and reacquire xhci->lock around pm_runtime_forbid() and
> pm_runtime_allow(), matching the existing lock-drop pattern in
> xhci_enter_test_mode().
> 
> Found by LLM-assisted static analysis; the xhci_enter_test_mode()
> HARDIRQ-ON-W lockdep warning was reproduced in QEMU with PROVE_LOCKING
> and the fix was compile-tested on x86_64.
> 
> Fixes: 0f1d832ed1fb ("usb: xhci: Add port test modes support for usb2.")
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---
>  drivers/usb/host/xhci-hub.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/usb/host/xhci-hub.c b/drivers/usb/host/xhci-hub.c
> index 470bafe18..4d76f7857 100644
> --- a/drivers/usb/host/xhci-hub.c
> +++ b/drivers/usb/host/xhci-hub.c
> @@ -722,14 +722,17 @@ static int xhci_enter_test_mode(struct xhci_hcd *xhci, u16 test_mode, int portnu
>  	if (retval)
>  		return retval;
>  	/* Disable runtime PM for test mode */
> +	spin_unlock_irqrestore(&xhci->lock, *flags);
>  	pm_runtime_forbid(xhci_to_hcd(xhci)->self.controller);
> +	spin_lock_irqsave(&xhci->lock, *flags);
>  	/* Set PORTPMSC.PTC field to enter selected test mode */
>  	xhci_dbg(xhci, "Enter Test Mode: %u, Port_id=%d\n", test_mode, portnum + 1);
>  	xhci_port_set_test_mode(xhci, test_mode, portnum);
>  	return retval;
>  }
>  
> -static int xhci_exit_test_mode(struct xhci_hcd *xhci)
> +static int xhci_exit_test_mode(struct xhci_hcd *xhci, unsigned long *flags)
> +	__must_hold(&xhci->lock)
>  {
>  	int retval;
>  
> @@ -743,7 +746,9 @@ static int xhci_exit_test_mode(struct xhci_hcd *xhci)
>  		if (retval)
>  			return retval;
>  	}
> +	spin_unlock_irqrestore(&xhci->lock, *flags);
>  	pm_runtime_allow(xhci_to_hcd(xhci)->self.controller);
> +	spin_lock_irqsave(&xhci->lock, *flags);
>  	xhci->test_mode = 0;
>  	return xhci_reset(xhci, XHCI_RESET_SHORT_USEC);
>  }
> @@ -1584,7 +1589,7 @@ int xhci_hub_control(struct usb_hcd *hcd, u16 typeReq, u16 wValue,
>  			xhci_set_port_power(xhci, port, false, &flags);
>  			break;
>  		case USB_PORT_FEAT_TEST:
> -			retval = xhci_exit_test_mode(xhci);
> +			retval = xhci_exit_test_mode(xhci, &flags);
>  			break;
>  		default:
>  			goto error;
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> -- 
> 2.43.0
> 

Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- You have marked a patch with a "Fixes:" tag for a commit that is in an
  older released kernel, yet you do not have a cc: stable line in the
  signed-off-by area at all, which means that the patch will not be
  applied to any older kernel releases.  To properly fix this, please
  follow the documented rules in the
  Documentation/process/stable-kernel-rules.rst file for how to resolve
  this.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
