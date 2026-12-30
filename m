Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643908;
	b=uYfsT7b/CmEz/V0eTStPsudh0az8hKUb18v16+VSyuAXWAyzUl6krChZwtWwEatCKaSN
	 oido+u4SxvxCJCbhLKITFl3McXL2PGzVJmrfeH5qvIz61nxSBm8UP1mC2kFO+Ei8akhKh
	 QVYbGogZIvq1Lwr3/LjE5FL9ZXcgYaWqvelJuyuF2CDJ6z5FABpmYMtNTCE0HixoldA8g
	 aQ0ERTSePYqzeyLqSuVlmErjBnvvOJSbzmAFHeenX/nD+6a3oGjxp2X4VA3yiWMKkfLDK
	 kf96TuxwV2DFFqJoK60ryAy23suDcMjHtJ6grQIwCGp3CFJvk/VfwEFQCS0wyf9EjNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643908;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1Uokj5jj/8mqzkkQEvU+okmRuaGo3BrGZxN3SptFjxk=;
	b=uiUWrhZjYK3KjKOutQ7CTHfpuYlRpUD52EUWMKLBeD8Ly2IZhFt8Tq2zU7wDiAE0Zd6Q
	 Wd5/V6vyVrK98FtUFHlMJKbT//eUqZwfurALKikGFbvfwhLhrAvBJTL/rDXcQGAPve4XY
	 1Zth7yueas6a+ZIcph3vgD6CnDe8Arr9aT6TaiX0yohVH3liIY/mRSuMmhRR/R++Sl4lI
	 GTUGTOKLXY534lsuGPlg0IUDDhJxolZ3nydUKPoKVp8dGIMETTDNY2CkD9tJW4GcEqnKX
	 5Q2TYhLVKmMBQOmToQUykfQTjoKJROOgiH1Sn2GAkHgpTKo5OFZ2JPHkGwbASPxHMBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0thpqjhk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49459606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 15:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0thpqjhk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904C71F000D9;
	Wed, 30 Dec 2026 15:18:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798643908;
	bh=1Uokj5jj/8mqzkkQEvU+okmRuaGo3BrGZxN3SptFjxk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=0thpqjhk5Y69DVkvQl7XlB76MO+IWOq2oJ4b486HBzkpT0OhU3DEyDPHme7YiP2jY
	 2IRCfl1yUoyd3tDt9dIwBIC3SKa1CW3FA0PmwAgoLBVSlG9B/LjABKbSCi6E696vZh
	 yosPw7to+gOavTWqCz4ltOLP1flyX5gx1Vm10IJM=
Date: Wed, 30 Dec 2026 16:19:01 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: linux-usb@vger.kernel.org, xuanzheyu6@gmail.com
Subject: Re: [PATCH] USB: usbsevseg: bound the sysfs text read
Message-ID: <2026123029-stammer-remark-8410@gregkh>
References: <20261230150918.17894-1-yigejiang86@gmail.com>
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
In-Reply-To: <20261230150918.17894-1-yigejiang86@gmail.com>

On Wed, Dec 30, 2026 at 11:09:18PM +0800, Yige Jiang wrote:
> From: Xuanzhe Yu <xuanzheyu6@gmail.com>
> 
> The text attribute can store a string that fills the display buffer.

What attribute?  What "display buffer"?

> The
> sysfs read uses an unrestricted string conversion, which requires a
> terminator beyond a full buffer.

I can not parse this, sorry.

> Bound the string conversion by the array size so the full display text
> remains supported.

how is this getting to be larger than a page size?

> 
> Our static analysis tool, currently under development, reported this
> issue.
> 
> Fixes: eb86be5424d4 ("USB: Added driver for a Delcom USB 7-segment LED Display")
> Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> 
> Testing: Applied this patch alone and built the affected x86-64 object
> with W=1 and sparse.
> Hardware behavior was not tested.
> 
>  drivers/usb/misc/usbsevseg.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/misc/usbsevseg.c b/drivers/usb/misc/usbsevseg.c
> index 89d25fcef..544de0003 100644
> --- a/drivers/usb/misc/usbsevseg.c
> +++ b/drivers/usb/misc/usbsevseg.c
> @@ -167,7 +167,8 @@ static ssize_t text_show(struct device *dev,
>  	struct usb_interface *intf = to_usb_interface(dev);
>  	struct usb_sevsegdev *mydev = usb_get_intfdata(intf);
>  
> -	return sysfs_emit(buf, "%s\n", mydev->text);
> +	return sysfs_emit(buf, "%.*s\n", (int)sizeof(mydev->text),
> +			  mydev->text);

sysfs_emit() should handle this for us automatically, otherwise why is
it not required everywhere?

thanks,

greg k-h
