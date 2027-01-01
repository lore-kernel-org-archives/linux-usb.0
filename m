Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818785;
	b=XuGU5ssVS2cRWaRZ0JtHXboCmYA+MxfVKSNgFikSPHty9yyQuenAsN+4sS+jzKCuqNKR
	 ArjFkK+0jgbTrclXo1mNBt8ybHC9kL7t2L6joVaR95sVI97LJfbo6XqP6rw5yCEXcYXDg
	 VWN8P3+wpycHRbCezW6byfjAUgKAqndkjyWL3S8XkOrZrPOUXe+llgJPz3ecrrt2fajV7
	 8oDHOXtebsmt9LPCt9uiA4Wt/6dIG1AvKxnu3BS5FHdirEHkO0TTZM+UShBdCVjOLCpr/
	 JJq33UkuFzDwr2Ropa5kiWHp8wqxA7lHRL3+dAgwed36OhllvGFCPjbyI/R0Yo3M5eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818785;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ur0tbt6OfjBHQJYb68WIX894iJDV0fbAyFXWAUcc4WM=;
	b=qo0mNM92WWYGH1ch5uLrAhMIiBEgi0aA1oDDghqPoJHR8LrxcxJYHAxRlajuzAAwDtQ4
	 s+V1lbCEBwZVZ2mg08V4TGecn8WdRjTxyOr2foK6pqHxUM/4J9I8CwZKtwWdw6K/3gemk
	 F3M9zsFLbktFlns4q3CwPdKbyGBEMD89Ulv40iCasreu3nnhfMKx1leiEzoK1//0dw9Qq
	 NXTGIElBEhieTBkpol/JNT5mb3BscToz4s9M8e2T3ncOc89mx30KAs3N9DOrDij3fLvsN
	 cqLdjeEBAz+bqPVfo6AgZ67MXkxINYeHK+825hjQIXuB0wxe2e/2KEnAYVluWcT+emA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xLgfNoZS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE08606A31F;
	Fri,  1 Jan 2027 15:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xLgfNoZS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605AF1F000C4;
	Fri,  1 Jan 2027 15:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798818784;
	bh=ur0tbt6OfjBHQJYb68WIX894iJDV0fbAyFXWAUcc4WM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=xLgfNoZSFhDyRr73Hj99Zcz8YRY/TQINxYArYKeF3R59fmGton4bUuyXgOLECrqQT
	 zU4KJgl7FgwppNMv7YI82Nud7BhvbpfhLrbZEG+zOssHdFp+apKtnkJbYRBCh1J7OP
	 AIyArTRtEZs7P/V1uLiVZY9dK3mvGg6GZVBv5ebQ=
Date: Fri, 1 Jan 2027 16:53:37 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
Cc: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>,
	Niels Dossche <dossche.niels@gmail.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usbip: stub: fix device lock deadlock in
 tweak_set_configuration_cmd()
Message-ID: <2027010124-endless-apply-b723@gregkh>
References: <20270101154720.5889-1-wang-p23@mails.tsinghua.edu.cn>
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
In-Reply-To: <20270101154720.5889-1-wang-p23@mails.tsinghua.edu.cn>

On Fri, Jan 01, 2027 at 11:47:20PM +0800, Pei Wang wrote:
> tweak_set_configuration_cmd() runs in the stub_rx kthread and acquires
> sdev->udev's device lock unconditionally via usb_lock_device(). When the
> exported USB device is disconnected or unbound from usbip-host, the
> driver core invokes usb_unbind_device() -> stub_disconnect() while
> holding udev->dev.mutex (usb_lock_device(udev)), creating a three-thread
> deadlock:
> 
>   stub_disconnect() [holds udev->dev.mutex]
>     -> shutdown_busid()
>       -> usbip_event_add(&sdev->ud, SDEV_EVENT_REMOVED)
>       -> usbip_stop_eh(&sdev->ud) [waits on ud->eh_waitq]
> 
>   event_handler() [on usbip_event workqueue]
>     -> stub_shutdown_connection()
>       -> kthread_stop_put(ud->tcp_rx) [waits for stub_rx exit]
> 
>   stub_rx_loop() [ud->tcp_rx]
>     -> stub_recv_cmd_submit()
>       -> tweak_special_requests()
>         -> tweak_set_configuration_cmd()
>           -> usb_lock_device(sdev->udev) [blocks on udev->dev.mutex]
> 
> Replace usb_lock_device() with usb_lock_device_for_reset(sdev->udev,
> NULL), matching tweak_reset_device_cmd() and stub_device_reset().
> Because usb_lock_device_for_reset() polls usb_trylock_device() with
> disconnect/suspend checks and a bounded timeout, stub_rx breaks out with
> -ENODEV, -EBUSY, or -EHOSTUNREACH instead of blocking teardown.
> 
> Propagate negative errors from tweak_special_requests() for
> SET_CONFIGURATION requests (both lock-acquisition failures and
> usb_set_configuration() failures after locking) and complete the URB via
> stub_complete() with that error status instead of returning 0 (not
> tweaked); otherwise errors would fall through to usb_submit_urb() and
> send a raw unlocked USB_REQ_SET_CONFIGURATION transfer directly to the
> device.
> 
> A static concurrency/deadlock analysis tool flagged this issue. I
> confirmed the locking dependency by inspecting the code.
> 
> Fixes: d088fabace2c ("usb: usbip: add missing device lock on tweak configuration cmd")
> Signed-off-by: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
> ---
> An out-of-tree module reproduced the three-task hang in a 5-vCPU SMP
> QEMU VM by feeding a SET_CONFIGURATION submit PDU to stub_rx_loop()
> while invoking stub_disconnect() under usb_lock_device(). With the fix
> applied, error propagation (-ENODEV / -EBUSY) and disconnection
> completed cleanly without hangs or warnings. No physical USB hardware
> was tested.
> 
>  drivers/usb/usbip/stub_rx.c | 22 ++++++++++++++--------
>  1 file changed, 14 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
> index 0ccc05b76c5a..e1dd4d0f8cad 100644
> --- a/drivers/usb/usbip/stub_rx.c
> +++ b/drivers/usb/usbip/stub_rx.c
> @@ -138,9 +138,11 @@ static int tweak_set_configuration_cmd(struct urb *urb)
>  	req = (struct usb_ctrlrequest *) urb->setup_packet;
>  	config = le16_to_cpu(req->wValue);
>  
> -	usb_lock_device(sdev->udev);
> -	err = usb_set_configuration(sdev->udev, config);
> -	usb_unlock_device(sdev->udev);
> +	err = usb_lock_device_for_reset(sdev->udev, NULL);
> +	if (!err) {
> +		err = usb_set_configuration(sdev->udev, config);
> +		usb_unlock_device(sdev->udev);
> +	}
>  	if (err && err != -ENODEV)
>  		dev_err(&sdev->udev->dev, "can't set config #%d, error %d\n",
>  			config, err);
> @@ -168,7 +170,8 @@ static int tweak_reset_device_cmd(struct urb *urb)
>  
>  /*
>   * clear_halt, set_interface, and set_configuration require special tricks.
> - * Returns 1 if request was tweaked, 0 otherwise.
> + * Returns 1 if request was tweaked, < 0 on set_configuration error, or 0
> + * otherwise.
>   */
>  static int tweak_special_requests(struct urb *urb)
>  {
> @@ -199,6 +202,9 @@ static int tweak_special_requests(struct urb *urb)
>  		return 0;
>  	}
>  
> +	if (err < 0 && is_set_configuration_cmd(urb))
> +		return err;
> +
>  	return !err;
>  }
>  
> @@ -626,11 +632,11 @@ static void stub_recv_cmd_submit(struct stub_device *sdev,
>  			}
>  		} else {
>  			/*
> -			 * An identical URB was already submitted in
> -			 * tweak_special_requests(). Skip submitting this URB to not
> -			 * duplicate the request.
> +			 * The request was already handled or failed in
> +			 * tweak_special_requests(). Skip submitting this URB
> +			 * and complete it with the resulting status.
>  			 */
> -			priv->urbs[i]->status = 0;
> +			priv->urbs[i]->status = is_tweaked < 0 ? is_tweaked : 0;

Please never use ? : when you don't have to.

