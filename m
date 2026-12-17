Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519991;
	b=Sg9NWox0jJijD8swX2fXHzhU6dAyDElP8kJdfhyrWAD2pVTQTVwxAB9XprrogULZTzMc
	 7pNAxG8gh8K9Yv05lP/izyr7Kt9N8T0Ircd5wH4F2zLheRl4Ec8RrvhABVPxAYD5YnSnd
	 KQV8sKyv3K26RZLKD7a4a1oDC9iVj4Z39TnD1SGDqMkz/Nfrzz0Il27MwVNpbJ94R9VtZ
	 n2r/RpV3thqAfNplN40sWs3M1XtDsyWHcn7PmJvGMZK1OfFIe+iPA81VzSggvvIXxuFZa
	 ik8o0weT7qjO2Nh+bG76wsjVOkhtXbMVnHs8skh6pUZcBXxyPVSP3LHlRReS4ELc/9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519991;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gYGmErR+0u54v9RItWaCceEm96iWdOZUmViy01oJoVE=;
	b=aenczF9d5BOnglIVlMiCI5UyfWMWBdG3zP9blYTmg4Da501cI/MWfWkZdYLWbtxDwxpG
	 CvRNnd49bpy0cKtKYDRcs0HOuWJF1HLXsmOLj67OVurxz++OX5d9JHs/046MosFvuPean
	 7wliBYjre8cl6MCBEEbUJYGbQAtAIZHFgVuyEIcN0jZTEctShWvbjd+xKQNjJHYAcmaoI
	 lmCIgiNOD6VPMcyPgx3GfP3O3nAZOIv7jsZZ+0bJIJH1NnvcwBz2GL/oYAbuOjXBujuxX
	 63RPFEOetCOzHGB0Pr1MIm+FPOZubXLbHAd6K5JTmaceIOZqM41Fywi3+NJF1rquV+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N2PPHvLY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C099606A331
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 15:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N2PPHvLY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9A3E1F00936;
	Thu, 17 Dec 2026 15:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797519991;
	bh=gYGmErR+0u54v9RItWaCceEm96iWdOZUmViy01oJoVE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N2PPHvLYxdQKvpyV5GYetvu3oGb+apUWVwYgZfOj3YPzNH+rciNmgskXBaVYNF753
	 re9fRwk5Uv6Qkp1RWak7ACDpaITPjEjOPS5AF8vxzPNJWRo+oGodYpipe5eBjHUkU4
	 S8sNqjE0eDROPNnQdZ++LjnYD8mz7xi3xhA7r+LM=
Date: Thu, 17 Dec 2026 15:51:38 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
Cc: linux-usb@vger.kernel.org, nkapron@google.com
Subject: Re: [PATCH] usb: gadget: rndis: fix typo in comment
Message-ID: <2026121726-mutate-uncoiled-72f2@gregkh>
References: <20261215154835.260206-1-mahendrareddy0435@gmail.com>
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
In-Reply-To: <20261215154835.260206-1-mahendrareddy0435@gmail.com>

On Tue, Dec 15, 2026 at 09:18:35PM +0530, Mahendra Reddy Cheemalamarri wrote:
> Corret a spelling mistake in a comment by changing
> "Comunication" to "Communication".
> 
> Signed-off-by: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
> ---
>  drivers/usb/gadget/function/rndis.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/usb/gadget/function/rndis.c b/drivers/usb/gadget/function/rndis.c
> index 0a89bb14ae5a..0d3f784dc945 100644
> --- a/drivers/usb/gadget/function/rndis.c
> +++ b/drivers/usb/gadget/function/rndis.c
> @@ -731,7 +731,7 @@ static int rndis_keepalive_response(struct rndis_params *params,
>  
>  
>  /*
> - * Device to Host Comunication
> + * Device to Host Communication
>   */
>  static int rndis_indicate_status_msg(struct rndis_params *params, u32 status)
>  {
> @@ -1199,5 +1199,3 @@ static const struct proc_ops rndis_proc_ops = {
>  #define	NAME_TEMPLATE "driver/rndis-%03d"
>  
>  #endif /* CONFIG_USB_GADGET_DEBUG_FILES */
> -
> -#QC SPECIFIC COMMENTS
> -- 
> 2.47.3
> 
> 

You also did something else in this patch that you did not document,
why?
