Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749927;
	b=LzsNJSuKDd2pJvdX2HJLALbFVKU3AzAwJqTxjf+rvtIFGV3tqVlICaAMsk+28KVqEwSt
	 opXjRI2xJsJNuhj9f8rvdRsU1QjI+A1zE2+mpaKPGSUjZosTBcw1Rbf4qsMITX5/3TOdn
	 eue9ll49ik4/89shkYS+GYyZnFL3zQtqFZBKVu6KOjcV6XBkgCOFpe8v01BmIfrAqoXaF
	 tW9xHR68m+Fqh9hnAlJTF9FrnBOr8tv79Ton0Vx9043FSMS7kawYxz7gDwlSnhnjlbPzN
	 hjTf34HEUnX/J1qehxKWtyS3xkgt5lh4AgXnM11IKufmdERVkCLB888B2rEah+TE6Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749927;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gvYx+0szCEr3evP0O10j1NnoUPiuckrQpu0Gabwl48I=;
	b=XcCxtakzAmBAc3oFEQNfIxetpLNp08+aMhmhaFSJUIKGITmQarT2NH9cRY8R3Tc1C2Wa
	 GKo/jFzoYk7BKlJniBd+4DBPfg/hy7hdjIpd3e419EpV8rKBbSmibc8ubAS8VHavvJBQd
	 9XhzR2auhVwC5RAHM0zKvywA4wrjmlnR2cbkfKC3wQeiL7zq0meOXar/gxodEs6R8QIY8
	 Hjd96hifPUvukxiOGaJWlQC8Ri7qJhbDqhB4dPnBbueu4cQEzTxIUWRDvIoa6Ujf4ozLu
	 bwuPVHlTjnP29Id+pnJxiJT2ZYhFhjG2IMjpvPE5au/tWL5ENz4ypM14e/bBuTE0RhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ls1JHiWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D39606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 17:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ls1JHiWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E1261F0092B;
	Tue,  8 Dec 2026 17:12:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749927;
	bh=gvYx+0szCEr3evP0O10j1NnoUPiuckrQpu0Gabwl48I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ls1JHiWyW5dESLCBrrr7mvrD3Gcu8uU9/hrJQstqEasQwNP7nDWjQKQzYTg7xkewF
	 WAnLI4lAeooY+MBTcECeHAHFoMY1nXZeBuiDjZbH4pxVjf9G+0djCfLQ98ze44YPUg
	 uxEv7vcGVvB9F/pBa8YE6tttqEn7jMXQy1W/xntymvPL2OSjBkFQeoRXUOomhogu1L
	 SSVRE54e2NMZxUpQVI/tWyrgkkKdsjphWhg/vydKawwfU8bAhtfNFelHgS8boN5EVT
	 93DU+HVm6PzHqE9TlwuJSHwtVKdbMX9Jug8ZCDgaYbfMbm3mUIUzgEgAviS/0syRUM
	 sfc71eeAMa7oQ==
Message-ID: <sashiko-outbox-257147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] USB: sisusbvga: fail probe on early init error
 and drop open retry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ayush Yaduvanshi" <ayush37735@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208165550.446651-3-ayush37735@gmail.com>
References: <20260907074308.109603-1-ayush37735@gmail.com>
 <20261208165550.446651-1-ayush37735@gmail.com>
 <20261208165550.446651-3-ayush37735@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 17:12:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] usb: sisusbvga: non-USB 2.0 probe still binds with stale
  deferring init
- [Medium] usb: sisusbvga: UAF on sisusb->wait_q in sisusb_probe() error
  path
- [Low] usb: sisusbvga: unlocked error teardown before
  usb_deregister_dev()
- [Low] usb: sisusbvga: missing Fixes trailer on syzbot bug-fix commit
--

commit 781e5871035925fdafa683a87cdae306359079f4
Author: Ayush Yaduvanshi <ayush37735@gmail.com>

> USB: sisusbvga: fail probe on early init error and drop open retry
>
> The USB core holds minor_rwsem while invoking a USB character device's
> open callback. Avoid retrying graphics-device initialization from
> sisusb_open() and fail sisusb_probe() when early initialization fails.
>
> Reported-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D3bc656a9271e7c8a5c6b
> Tested-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
> Signed-off-by: Ayush Yaduvanshi <ayush37735@gmail.com>

[Severity: Low]
This looks like a bug fix for running graphics-device initialization in
sisusb_open() while the USB core holds minor_rwsem.  Should this include:

  Fixes: d4ead16f50f9 ("USB: prevent char device open/deregister race")

> diff --git a/drivers/usb/misc/sisusbvga/sisusbvga.c b/drivers/usb/misc/si=
susbvga/sisusbvga.c
> index 9acc9717f1cf5..88d5c61021852 100644
> --- a/drivers/usb/misc/sisusbvga/sisusbvga.c
> +++ b/drivers/usb/misc/sisusbvga/sisusbvga.c

[ ... ]

> @@ -2928,9 +2918,16 @@ static int sisusb_probe(struct usb_interface *intf,
> =20
>  	if (dev->speed =3D=3D USB_SPEED_HIGH || dev->speed >=3D USB_SPEED_SUPER=
) {
>  		int initscreen =3D 1;
> -		if (sisusb_init_gfxdevice(sisusb, initscreen))
> +
> +		if (sisusb_init_gfxdevice(sisusb, initscreen)) {
>  			dev_err(&sisusb->sisusb_dev->dev,
> -					"Failed to early initialize device\n");
> +				"Failed to early initialize device\n");
> +			sisusb->present =3D 0;
> +			usb_set_intfdata(intf, NULL);

[Severity: Low]
Can clearing sisusb->present and intfdata here race with a concurrent
sisusb_open()?

sisusb_probe() calls usb_register_dev() before sisusb_init_gfxdevice(), so
userspace can open the minor while early init is running or failing.
Unlike sisusb_disconnect(), this error path writes sisusb->present without
holding sisusb->lock and clears intfdata before usb_deregister_dev() at
error_2 drains concurrent opens via minor_rwsem:

CPU0 (sisusb_probe)               CPU1 (sisusb_open)
usb_register_dev(...)
usb_set_intfdata(intf, sisusb)
sisusb_init_gfxdevice() -> err
                                  down_read(&minor_rwsem)
                                  usb_get_intfdata(interface)
                                  mutex_lock(&sisusb->lock)
sisusb->present =3D 0               if (!sisusb->present ...)  <-- data race
usb_set_intfdata(intf, NULL)
usb_deregister_dev(...)

Calling usb_register_dev() only after sisusb_init_gfxdevice() succeeds
would avoid both the data race and transient device node creation on init
failure.

> +			usb_put_dev(sisusb->sisusb_dev);
> +			retval =3D -EIO;
> +			goto error_4;
> +		}

[Severity: Medium]
Can jumping straight to error_4 cause a use-after-free on sisusb->wait_q?

During sisusb_init_gfxdevice(), sisusb_bulkout_msg() and
sisusb_bulkin_msg() submit URBs whose completion callbacks clear
SU_URB_BUSY or set sisusb->completein before calling
wake_up(&sisusb->wait_q).  If an URB completes with an error such as
-EPROTO, wait_event_timeout() can observe the flag and return without
calling usb_kill_urb().

error_4 calls sisusb_free_urbs() and kfree(sisusb), and usb_free_urb()
only drops the URB reference without waiting for __usb_hcd_giveback_urb()
to finish running urb->complete():

CPU0 (sisusb_probe)               CPU1 (<softirq>)
sisusb_init_gfxdevice()
  sisusb_bulkout_msg()
    usb_submit_urb(urb)
                                  __usb_hcd_giveback_urb()
                                    sisusb_bulk_completeout()
                                      urbstatus[i] &=3D ~SU_URB_BUSY
    wait_event_timeout() returns
    returns error
  sisusb_free_urbs()
  ...
  kfree(sisusb)
                                      wake_up(&sisusb->wait_q)
                                        <-- use-after-free

Calling usb_kill_urb() on sisusb->sisurbin and all sisusb->sisurbout[]
before sisusb_free_urbs() ensures the callbacks have finished before
sisusb is freed.

> =20
>  	} else
>  		dev_info(&sisusb->sisusb_dev->dev,

[Severity: Medium]
Should this else branch also fail probe for non-USB 2.0/SuperSpeed
devices?

With sisusb_init_gfxdevice() removed from sisusb_open(), sisusb_probe() is
now the only path that can set sisusb->devinit, so deferred initialization
no longer exists.  A dongle on a USB 1.x hub still binds, logs "Not
attached to USB 2.0 hub, deferring init", and holds its transfer buffers,
URBs, and minor until disconnect, even though every sisusb_open() will
permanently fail with -EIO and a generic "Device not initialized" message.

Rejecting unsupported speeds in sisusb_probe() (ideally before allocating
buffers/URBs and registering the minor) would avoid binding a permanently
unusable device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208165550.4466=
51-1-ayush37735@gmail.com?part=3D2
