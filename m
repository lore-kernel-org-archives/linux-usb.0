Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001210;
	b=UQcBhmrE8Nn0DRZeGrqnWZp1cWFCN/wc1fJQxFsvvhBS3D7NhfHiVlTeo46F6z8T9q3V
	 XiKKHEFQp+V2LL4sNb3UwtYrujPCTGIlV07p08DoI6vR9jUJm8POuqY7ldO6bZLe3DOcI
	 JC2sTsOiHw8ZmarVjXF4/xbfe1mjURkww2SsX72iMq4uGIto44L7KPO+gNCOzkB6qVb+F
	 zKVWkD8c0Rn0eeU7i7S444OltmA42FlM59ueJdbUu6CE17QT8mPX8MuEI2T9NmCZaBaTc
	 AXP9MK3LhF78Rz8K0riOVCAm1TPcX0de8zBes8JyP4EtP4bVREJAc1zdy7IoPcKWIBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001210;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iTfYyBgdfgvqUozgCw7MbRWYmcIamO8j+hh8iAnKkxE=;
	b=cWuSmwG0JETwOKxQgNzV+CXiqtLJoqk65hKIvAeEHSovWlAPA4Cc7xF9sBhHhiAMWgMd
	 z0Do64hfeauiNucE+0bYCAFMbgfAEwf1Xon57YU/K7xc0gYvVMVH6twFOD7sKS96Mlpla
	 MYxvCcuEgLknw1nFQhrwhHIXMWXOsLiEFB3EGJJXsi5T0TMa+1jCXhjjZrHxK6UmFp7ub
	 dCpcKdTid9XQ2nMMFsREH5A48Py+PZUwmohoX6zc7vItxS5wWiVv/YFrEphtfpgdYVDCt
	 6UzVfVTJgx1oPuV9X2KXeROivYgBXMKmANA1J35IpfITtFwQD47qOxfPV8JAz1VoSDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Vf/Q1sDR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D79606A325;
	Fri, 11 Dec 2026 15:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vf/Q1sDR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F491F01562;
	Fri, 11 Dec 2026 15:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797001209;
	bh=iTfYyBgdfgvqUozgCw7MbRWYmcIamO8j+hh8iAnKkxE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Vf/Q1sDRgchw32mVjBlA1c9S3vzc62bWnUmhJpJhwez1TWLFDIBy8gsQoEWXwJc0L
	 NCpzkR8XC7Re8vEAIz2g2KGF6SNT8OyfnpqnU+3WMUJx8oi/CQdUs/edt+hAMKNMHt
	 VJouFQaEvbnPQAvpV2qIV2LgURuosec0wyDp4FiU=
Date: Fri, 11 Dec 2026 16:00:06 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Oliver Neukum <oneukum@suse.com>
Cc: Timo Joannin <timo.joannin@gmail.com>,
	=?iso-8859-1?Q?Bj=F8rn?= Mork <bjorn@mork.no>,
	Greg Suarez <gpsuarez2512@gmail.com>,
	Gui-Dong Han <hanguidong02@gmail.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
Subject: Re: [PATCH v2] usb: cdc-wdm: fix double submission of URB
Message-ID: <2026121152-lullaby-barometer-610f@gregkh>
References: <20261203121557.249197-1-timo.joannin@gmail.com>
 <adee423b-adf8-40e0-8eb4-aa09eaf79a39@suse.com>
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
In-Reply-To: <adee423b-adf8-40e0-8eb4-aa09eaf79a39@suse.com>

On Mon, Dec 07, 2026 at 12:46:29PM +0100, Oliver Neukum wrote:
> 
> 
> On 03.12.26 13:15, Timo Joannin wrote:
> > Syzbot found a bug where "URB submitted while active".
> > This is because service_outstanding_interrupt() doesn't check whether
> > WDM_RESPONDING is already set and allows it to resubmit an already
> > active URB triggering the warning.
> > 
> > An earlier attempt to check responding in service_outstanding_interrupt()
> > was reverted in commit 1607830dadee
> > ("Revert "usb: cdc-wdm: close race between read and workqueue""),
> > because wdm_int_callback() left WDM_RESPONDING stuck at 1
> > and service_outstanding_interrupt() decremented desc->resp_count
> > before checking the bit
> > 
> > In wdm_int_callback check the desc->resp_count before setting
> > the WDM_RESPONDING bit so that when desc->resp_count >= 1,
> > we leave WDM_RESPONDING unchanged.
> > In service_outstanding_interrupt() bail if WDM_RESPONDING is set
> > before decrementing desc->resp_count.
> > 
> > Reported-by: syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
> > Closes: https://syzkaller.appspot.com/bug?extid=eb8f169da355a394fe04
> > Fixes: 73e06865ead1 ("USB: cdc-wdm: support back-to-back USB_CDC_NOTIFY_RESPONSE_AVAILABLE notifications")
> > Signed-off-by: Timo Joannin <timo.joannin@gmail.com>Acked-by: Oliver Neukum <oneukum@suse.com>

Oliver, this means your ack will never be picked up by our tools, so be
careful...
