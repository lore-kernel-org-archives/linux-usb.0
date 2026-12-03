Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354708;
	b=2oHLWYblFGu9OjnX+u91BEx3hJw2ClH+mwGeGyC3LAa+VFY8mpYh9fL5eA5RrWHuLHUO
	 M3i47STPzIfbig2X1VO223ciFlOxDzaSJCtdcsoviZ+bNW5rsrZXmV1E6fBbvanBYIW0A
	 nnByabx/4Qq5Tg51k+S6BgByxNDq8Q7tub7SONMrk8gWizHae56/hGtWhRhsHLmIHHIRd
	 dKSAZnqaPc13pgNgrvuYuVsOLa/3heGOz/6etmZjp1T0MpFZxEULPTU7fTO2DNnSVyzwV
	 TfUQ/GyGf6Fuv4CAQoPDVqYm2sdoe/ujHVDpKy6lJqdba1z4AN5IB7JgGOXWMFY/wtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354708;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SUJdxQRzF2c/XRI/9gcrhSxpxIgS7843QDyX0U4P6d0=;
	b=DyJV2QjxnzG8D/35HeFx8+pUAu/oVCRMPg34XHLwfcs2hBJ/Gm0bPCj+WfR6voqCLzwy
	 tb047U3VBrrhbuoZhZMvEu3rBl59KiuVZRzr0XSxrho5VnGu6yXENbznBkoLIt/wbYGeg
	 XiOxI+1DNog/Aybyi9nswX2jufGWTas7EhiQ6qrqTi7jdtemqsyXKO8Iioyv48NuVAlEJ
	 Yzt8+svT23OvT90ezz6v1oKEiXyBgPLNbuGlLeCW7pGmgqq+Jpakmlpwdy5js90R8j/FN
	 GV1MhFCat5uz4OoSTgR40si/G9hXWtMrAq1zdiylpUpOeKIfCqoG7z1AADKsDH/Hhxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aUJmyOoe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6306B606A32C;
	Fri,  4 Dec 2026 03:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aUJmyOoe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1E371F000C2;
	Fri,  4 Dec 2026 03:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796354708;
	bh=SUJdxQRzF2c/XRI/9gcrhSxpxIgS7843QDyX0U4P6d0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aUJmyOoeqWcmLBUD0uo68VSZVOypr52P6dmK8xw9Kp7bLDYgF/SAUmZBkCu+8mjzG
	 xRzB+x5rFT2UymSVTEKElRkTNx8+wyGx+Mersv21u8RSImDx80yegzfo1xeKDOI5sz
	 ldLpST8covMSpqzUCVdVwK91Ng8pMPHV+3xR4OJk=
Date: Thu, 3 Dec 2026 20:05:09 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Liu Junyuan <2058432396@qq.com>
Cc: nkapron@google.com, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2a7ce560c30c4ca3bc22@syzkaller.appspotmail.com
Subject: Re: [PATCH v2] usb: gadget: udc: handle NULL request in tracepoint
Message-ID: <2026120326-woozy-pushiness-9181@gregkh>
References: <tencent_A0751604ACAD2E3AE803C9A9CE8FB0E1BC06@qq.com>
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
In-Reply-To: <tencent_A0751604ACAD2E3AE803C9A9CE8FB0E1BC06@qq.com>

On Mon, Nov 30, 2026 at 08:59:53PM +0800, Liu Junyuan wrote:
> usb_ep_alloc_request() passes a NULL request to
> trace_usb_ep_alloc_request() when ep->ops->alloc_request() fails.
> The udc_log_req tracepoint assumes req is non-NULL and dereferences
> req->length, causing a NULL pointer dereference.

How can that request fail?

> 
> Make the tracepoint handle req == NULL so allocation failures can still
> be recorded safely.
> 
> Reported-by: syzbot+2a7ce560c30c4ca3bc22@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=2a7ce560c30c4ca3bc22
> Fixes: 5e42d710a108 ("usb: gadget: add tracepoints to the gadget API")
> Signed-off-by: Liu Junyuan <2058432396@qq.com>
> ---
> Changes in v2:
> - Use a space-separated full name in From and Signed-off-by.
> - Keep tracing allocation failures and make the tracepoint NULL-safe
>   instead of returning early from usb_ep_alloc_request().
> 
>  drivers/usb/gadget/udc/trace.h | 30 +++++++++++++++++++++---------
>  1 file changed, 21 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/usb/gadget/udc/trace.h b/drivers/usb/gadget/udc/trace.h
> index fa3e6ddf0a12..bcf89b5693db 100644
> --- a/drivers/usb/gadget/udc/trace.h
> +++ b/drivers/usb/gadget/udc/trace.h
> @@ -239,15 +239,27 @@ DECLARE_EVENT_CLASS(udc_log_req,
>  	),
>  	TP_fast_assign(
>  		__assign_str(name);
> -		__entry->length = req->length;
> -		__entry->actual = req->actual;
> -		__entry->num_sgs = req->num_sgs;
> -		__entry->num_mapped_sgs = req->num_mapped_sgs;
> -		__entry->stream_id = req->stream_id;
> -		__entry->no_interrupt = req->no_interrupt;
> -		__entry->zero = req->zero;
> -		__entry->short_not_ok = req->short_not_ok;
> -		__entry->status = req->status;
> +		if (req) {
> +			__entry->length = req->length;
> +			__entry->actual = req->actual;
> +			__entry->num_sgs = req->num_sgs;
> +			__entry->num_mapped_sgs = req->num_mapped_sgs;
> +			__entry->stream_id = req->stream_id;
> +			__entry->no_interrupt = req->no_interrupt;
> +			__entry->zero = req->zero;
> +			__entry->short_not_ok = req->short_not_ok;
> +			__entry->status = req->status;
> +		} else {
> +			__entry->length = 0;
> +			__entry->actual = 0;
> +			__entry->num_sgs = 0;
> +			__entry->num_mapped_sgs = 0;
> +			__entry->stream_id = 0;
> +			__entry->no_interrupt = 0;
> +			__entry->zero = 0;
> +			__entry->short_not_ok = 0;
> +			__entry->status = 0;
> +		}

Isn't there a macro in the trace subsystem to set the whole entry to 0
automatically, instead of being forced to open-code it all?

thanks,

greg k-h
