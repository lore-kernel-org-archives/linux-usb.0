Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746743;
	b=LXhdGk+3vua7NybSrYrlIDP96bn9v/AQI4FcHwbzNkOAZFdH5/8pMplXfnsPP+O/Xwjb
	 0YQfKQ54/Bx8xctHEMVNNuLJLB7KVq9vZAvp0Q0G1gZkiEJSg607xNSzdlUrliFSWjfaI
	 0MuSYSwgLhhTRLocBZGNcJFtK3lll+tkeURUSKkJiHukueZ7x4OfZC7zppj+U7DgHasNC
	 ggjDEbcavsnkCK4N9PQl2dRk33H/R4FPMM3djXW0CHo1pyxLRHou0vqrLSa/UxiFaT3mN
	 7TRI8UthKFX1ERROkYCb209l7u0ryjTgnk4n4PtdaX/mS9W9lxEd4+FULCSHI0CdsCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T+VVZ7E00qC30VUgPQdlLB7i342AUJTFBMU4nEBJU5E=;
	b=bKYArL9oYYa+SfJS0pVZG/LayUoP5i8djmjIryXBeMRYN4aW6xWXyIpWxKbryV46IJ9+
	 q7TKzf7HzAol0zIR6xDZcJ72o85V1aMcn+rF2dWz1b5qZa2eaNuSCn9NNXacJsnOk81bL
	 NFDNCesQIEOT9iu/zHmg+oGoIQUnVqj27xW+bJClS7ggtVdIDY/YsJwYzeuM7yLGi313G
	 purONMqdZn2k+QGVpf8xu9xmvX6yjA7IxhCFGpxU26IvCNdwYwrRAU3WTUAtkKDTSj1iT
	 xdsIZHvqjBZRAZppIcVsZ7Y0gyuEJ9v9r/+vw+ZkBfu+5u0OXz6nnSf7oNSDTnbuhLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=YQ3OPV9i;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E5E606A32F
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E5E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=YQ3OPV9i
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9213eb1f3a7so73766d6.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796746742; x=1797351542; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T+VVZ7E00qC30VUgPQdlLB7i342AUJTFBMU4nEBJU5E=;
        b=YQ3OPV9ij4G59LQhBk1DRbcV7rq4ZUIiM6YrCW9CsvPx19+/xM13QvnVk9CGhEREEh
         SBOxAA6AdQK2eI4MqEKyV2mBu/nj9RS2ZgGX/4Ye7un0cygJN6YJn4EVsbaw0VVmzcAG
         9joCOuid67ECE85+YccAdPNiAAwSzDveYzDzcNXKpw+OzAYqClyjqy0PEZatET5cw/Dx
         pvdS5Cx0qiPuo/I+YCD294gVpiZgNs82We1JXcPeixeppZqkAjM/BY39mQaH4Rs0gn/2
         moKIXp5EGWR5fncBL5PTyTJKgxoWGFkDnEnBvkUWVLVW1YddKTjMkS4fUxEch6F3NNRt
         /Zhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746742; x=1797351542;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+VVZ7E00qC30VUgPQdlLB7i342AUJTFBMU4nEBJU5E=;
        b=PR2mNyGCJMWOEZOo6znoIR1uQhxWmtnpT4Be9T6ikE44M8QztIu9XFys4N0mIfo2Mf
         5II4pLd7//2VCaTh25KbiMMSt+AKZiTVLumnkFwvTgG2MPMgtT1IcPlhGaPTfniNK5tM
         oMnxUmWRY7z2uoi6DWtuv+9hEn0PH+8bp/ir8Dy7jsqkOcX3H6Bb1SYBiwg0p5V9s1em
         SgY2RlcHLlCqYeSuHxdiMRXugUQO18U4LPgt/3tRHIy0BHH34ujMYksmtZH7IY/wxHGT
         hOdetvL8JIuZ4mxlI406AbN5+ANiFN13HVuYlCOPlH07AlcAx9gX/SJ7EDz13BbdIszj
         ElDQ==
X-Forwarded-Encrypted: i=1; AL+hErHX0lsr9kGcNHO1UyzVMGTlcjY9hwBR713LPxv/SPIFeGzRMG1UcG+vHj38YMeWuwxc6+a7Tt1Z1MY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5lQuZL5p5Kwi0nQFzNDj93bQ9AOuxts7Q+kpUmE+pIsL1SUNi
	g9bOpefCcQ1lZHRwr84Lsu+QsYzV6HabCd3mwyw0Q/UQv+0/gqfrQRIsXVpjT0pNnQ==
X-Gm-Gg: AZFdTZdiXu25lpqjhyqbeF3p9x0sGG7xG/FXOK8y5z5e7azV8xswYYrtX58nsrBKXdF
	rgnWoeGSoR3ysIDJZ1yU9d/PWm6lGJlfm8JLAzS/NDMZb0xDbimts/5KX0i4OIOlnYrKuSnVv35
	U1G6TUgIgL5D+9c1SydIFIewSWsLH/jgH4uLrsOdSOTaaHnecuN2zogGTrSgX+hL9R4MwwXrAs8
	uwzwIEAyhjO8BJ4mT0VFA/jsASTk9wsd0aW141rPN4jgnx2Nm38oqhKaqfxs/efMXXXy/i8J+67
	fny7/ucnuQ/Vb4r2pIt2XJKMGsp6SeAyPFLHQypHzcij2/h5N0SVJHghJ653nkLdiSEnNlP9CrS
	uwCApeV657JIwxifYQMXJuxgIWRBno37ZchjhEeSsaqxILm4WMnElec5Mrqf0PRFIl9iKvnQCZh
	IiP4XwnvwxOqkbzsjS0pKhZZ7XBRaqomGvrjdyh3mTu8QnpnSVfFoXuOeiDze/XUy5Q8YHfjaRh
	XD5RDIvGKipZ2t+B76ZMeXnBmdk9sVJn9MXtRqRooe8+CsaYdsvUiFQrrQ84w65/bxRoAfE/2MF
	MQMeGh34+130TgbRbYTPZRAcrQlj
X-Received: by 2002:a05:6214:2f0c:b0:921:3f1a:ee86 with SMTP id 6a1803df08f44-921e2461299mr188255846d6.25.1796746742086;
        Tue, 08 Dec 2026 08:19:02 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e8d35af6sm101934346d6.16.2026.12.08.08.19.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:19:01 -0800 (PST)
Date: Tue, 8 Dec 2026 11:18:58 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
Message-ID: <981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
 <20261208160626.17200-2-ms1qaz@gmail.com>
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
In-Reply-To: <20261208160626.17200-2-ms1qaz@gmail.com>

On Tue, Dec 08, 2026 at 05:06:22PM +0100, Mateusz Sikora wrote:
> Drivers that keep several urbs queued, such as cdc-acm with its 16
> read urbs, kill or poison them one at a time. usb_kill_urb() and
> usb_poison_urb() wait for the host controller to give back each urb
> before the next one is cancelled, so stopping them takes one round
> trip per urb, which on OHCI is a 1 ms frame each.
> 
> Add usb_kill_urbs() and usb_poison_urbs(), which block all urbs in an
> array, unlink them all with -ENOENT as usb_kill_urb() does, and only
> then wait for each of them, so that the host controller can give them
> back together. Blocking first keeps an urb that completes while the
> others are being unlinked from being resubmitted and then waited for on
> its own. usb_kill_urbs() unblocks the urbs only once all of them are
> idle.
> 
> The following patches use the helpers in cdc-acm and usb-serial.
> 
> This patch and its description were drafted with an AI assistant
> (Claude) and reviewed and tested by me.
> 
> Suggested-by: Oliver Neukum <oneukum@suse.com>
> Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>

> +static void usb_stop_urbs(struct urb **urbs, unsigned int count, bool poison)
> +{
> +	unsigned int i;
> +
> +	might_sleep();
> +
> +	for (i = 0; i < count; i++)
> +		usb_block_urb(urbs[i]);

Does the order matter here?  I don't know; I haven't given much thought 
to the question.

> +	/*
> +	 * Order the writes of urb->reject above before the reads of
> +	 * urb->use_count below, as in usb_kill_urb().
> +	 */
> +	smp_mb__after_atomic();
> +
> +	for (i = 0; i < count; i++) {
> +		struct urb *urb = urbs[i];
> +
> +		if (urb && urb->dev && urb->ep)
> +			usb_hcd_unlink_urb(urb, -ENOENT);

But it certainly does matter here.  URBs should be unlinked in reverse 
order.  Otherwise you run the risk that you unlink URB 1, preventing it 
from being sent to the device, and then the host controller sends URB 2 
before you get around to unlinking it.  The device sees an inconsistent 
sequence of transmissions, with intermediate material omitted.

If you unlink them in reverse order, this problem cannot arise.

Alan Stern
