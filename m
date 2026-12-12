Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042693;
	b=Rue2ERy89BN3+jmytkeddulV2reS9QHoJ9dDbu3BW6VuR1sJCAgvvhl3JnQm86QAkpnp
	 ViBpz5LPA7994IwRPG8GJVKcmWdI9POfcrAUla4wsqeYu4O4wDOMMQo1aghdH0lvoKxyF
	 KFqzCxEYrzeyTv5AIDs8+JN9TFeMLSWq7szCCt4CmYbQAkBIwxFaLMw4RG1XkRSTfAus0
	 PvZ3pi/u49BP/Ju/c7rUD5rd6ECvXtkwofLnDtfYbJfyf0WN3Nss7Uat2DzEU0mAC5u7v
	 PhIBVoby2Yp16rbV+irpDhB/O2zWUpUk8zGBl6FBCIV8l+Rh/sAOF06NvfznnHkigsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MVSI/mFaA/FqyZKI7X+9HS0g5eU2Ffu9sKiUYcRTK/M=;
	b=hytkyFl9RjTyho7nyLepZe1r6QWg7DX+xA98yNlswmQsimSKGtx7UWWd/S2NxFLrNIXr
	 XuCDvop0FC488J+vUVdL89r4ocYrdF9OlQ2lusEk6msu7lTaK28oNiDoFieQs8wMxBcWw
	 Nwa73oEenRMdOzLf0FhBMGSOfwOPsOVOb6QwGoLnyPRvik0S6+O8DDnZL4nBksG2hjWTf
	 LKtdcH1wFwt4Uo1jqYU8TsUSQwcUpk/7OH8op9f1MfivpIqZcezbT5o5qI+6E+oLSFlZW
	 7EiIiq5wVP4bvC5uwJKevGTjEt/CyHR9WjfesIK11jpFut+yx4nknxmXgIZ7U+MvHuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6hlaGNI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A879606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6hlaGNI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 163001F00936;
	Sat, 12 Dec 2026 02:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797042693;
	bh=MVSI/mFaA/FqyZKI7X+9HS0g5eU2Ffu9sKiUYcRTK/M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d6hlaGNIeIaIDOaqtIT1gStsktcmliWrnXmP0nHsqMCAbrvcX5r0zqp/SsfFOsjGm
	 qLkdz4sS+20TWlBB47J5o0wcM5SiOyliYqkPhjMMZr36xRFQO0wz8u/shyDdt/1al1
	 Evzj8RCbglI+p6ZKmkonivJMJh/KNarkhmDPqMIaGGiOeBzgDKRg73Nx0F8377LGEP
	 RCfhIxyspmTmiJmORZSIKgIRWYQQsxEl138yveJdQIU8t4lbwu9Y31d4pZ2sJjEoUF
	 OB5qa1y2KxkMMnTJpUe1zESrne8zBLOpHL0dkabwX9XtBAmpMN8crTkiFbpgnnqhro
	 ZR3vig6tPSKsw==
Message-ID: <sashiko-outbox-264896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] usbip: vhci: fix use-after-free on early completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212021421.35-2-shxzhaosr@163.com>
References: <20261212021421.35-1-shxzhaosr@163.com>
 <20261212021421.35-2-shxzhaosr@163.com>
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
Date: Sat, 12 Dec 2026 02:31:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usbip: vhci: vhci_recv_ret_unlink() drops unlink on NULL
  pickup, hanging USB
- [High] usbip: vhci: vhci_recv_ret_unlink() drops unlink on
  aborted/unsent urb
- [Medium] usbip: vhci: unbounded wait in vhci_wait_and_pickup_urb()
  stalls vhci_rx
--

commit 15af37c3c369ab50550d8afae885b3cf541110b7
Author: Shirong Zhao <shxzhaosr@163.com>

usbip: vhci: fix use-after-free on early completion

This commit tracks whether the tx thread has finished transmitting a
vhci_priv request and makes vhci_rx wait in vhci_wait_and_pickup_urb()
before freeing the request and giving back the URB.

> diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
> index 741107a964660..3301f689c9f1d 100644
> --- a/drivers/usb/usbip/vhci_rx.c
> +++ b/drivers/usb/usbip/vhci_rx.c
> @@ -10,15 +10,27 @@
>  #include "vhci.h"
> =20
>  /* get URB from transmitted urb queue. caller must hold vdev->priv_lock =
*/
> -struct urb *pickup_urb_and_free_priv(struct vhci_device *vdev, __u32 seq=
num)
> +struct urb *pickup_urb_and_free_priv(struct vhci_device *vdev, __u32 seq=
num,
> +				     bool need_sent, bool *busy)
>  {
>  	struct vhci_priv *priv, *tmp;
>  	struct urb *urb =3D NULL;
>  	int status;
> =20
> +	lockdep_assert_held(&vdev->priv_lock);
> +	if (busy)
> +		*busy =3D false;
> +
>  	list_for_each_entry_safe(priv, tmp, &vdev->priv_rx, list) {
>  		if (priv->seqnum !=3D seqnum)
>  			continue;
> +		if (need_sent && !priv->tx_done) {
> +			if (busy)
> +				*busy =3D true;
> +			return NULL;
> +		}
> +		if (need_sent && !priv->sent)
> +			continue;

[Severity: High]
Can skipping an unsent priv here strand an unlinked URB and hang USB
disconnect?

If CMD_UNLINK is sent before CMD_SUBMIT for the same URB, and
vhci_send_cmd_submit() then fails (for example on a kernel_sendmsg()
error) and calls vhci_tx_complete(vdev, priv, false), priv remains on
vdev->priv_rx with tx_done true and sent false.

When RET_UNLINK arrives, vhci_recv_ret_unlink() removes the vhci_unlink
entry from vdev->unlink_rx before calling vhci_wait_and_pickup_urb().
Because pickup_urb_and_free_priv() skips !priv->sent and returns NULL,
vhci_recv_ret_unlink() treats the URB as already given back and frees
unlink.

During teardown, vhci_device_unlink_cleanup() no longer sees unlink,
leaving priv leaked on vdev->priv_rx.  usb_hcd_flush_endpoint() ->
usb_kill_urb() then blocks forever because urb->unlinked is already
non-zero, causing usb_hcd_check_unlink_urb() to return -EBUSY.

[ ... ]

> +static struct urb *vhci_wait_and_pickup_urb(struct vhci_device *vdev,
> +					    __u32 seqnum)
> +{
> +	for (;;) {
> +		unsigned long flags;
> +		bool busy =3D false;
> +		struct urb *urb;
> +
> +		spin_lock_irqsave(&vdev->priv_lock, flags);
> +		urb =3D pickup_urb_and_free_priv(vdev, seqnum, true, &busy);
> +		spin_unlock_irqrestore(&vdev->priv_lock, flags);
> +		if (urb || !busy)
> +			return urb;
> +		if (kthread_should_stop())
> +			return NULL;
> +		wait_event_interruptible(vdev->waitq_rx,
> +					 !vhci_priv_tx_busy(vdev, seqnum) ||
> +					 kthread_should_stop());
> +	}
> +}

[Severity: Medium]
Can this unbounded wait stall vhci_rx indefinitely when vhci_tx is
blocked in kernel_sendmsg()?

vhci_send_cmd_submit() moves priv onto vdev->priv_rx with tx_done false
before calling kernel_sendmsg() on a socket with no SO_SNDTIMEO.  If a
peer stops reading an OUT transfer payload and sends an early RET_SUBMIT
or RET_UNLINK for that seqnum, vhci_tx stays blocked in kernel_sendmsg()
and never wakes vdev->waitq_rx.

While parked in wait_event_interruptible(), vhci_rx never returns to
usbip_recv() in vhci_rx_pdu(), bypassing both peer EOF detection and
SO_RCVTIMEO teardown.  All USB I/O on the attached VHCI port remains
wedged until manual sysfs detach.

[ ... ]

> @@ -153,9 +201,7 @@ static void vhci_recv_ret_unlink(struct vhci_device *=
vdev,
>  		return;
>  	}
> =20
> -	spin_lock_irqsave(&vdev->priv_lock, flags);
> -	urb =3D pickup_urb_and_free_priv(vdev, unlink->unlink_seqnum);
> -	spin_unlock_irqrestore(&vdev->priv_lock, flags);
> +	urb =3D vhci_wait_and_pickup_urb(vdev, unlink->unlink_seqnum);
> =20
>  	if (!urb) {
>  		/*

[Severity: High]
Does calling vhci_wait_and_pickup_urb() after dequeue_pending_unlink()
drop unlink during connection shutdown?

vhci_rx                            vhci_shutdown_connection
dequeue_pending_unlink()
vhci_wait_and_pickup_urb()
  wait_event_interruptible(...)
                                   kthread_stop_put(tcp_rx)
  kthread_should_stop() -> NULL
kfree(unlink)                      <-- unlink dropped, priv still on priv_rx
                                   kthread_stop_put(tcp_tx)
                                   vhci_device_unlink_cleanup()
                                   rh_port_disconnect()
                                     usb_hcd_flush_endpoint()
                                       usb_kill_urb()  <-- hangs forever

vhci_shutdown_connection() stops tcp_rx before tcp_tx, so
vhci_wait_and_pickup_urb() can return NULL on kthread_should_stop() while
tx is still in flight.  vhci_recv_ret_unlink() does not distinguish that
abort from an already-completed URB and frees unlink, leaving
vhci_device_unlink_cleanup() unable to give back the URB and hanging
usb_hub_wq in usb_kill_urb().

Keeping unlink on vdev->unlink_rx until pickup succeeds (or re-queuing it
when vhci_wait_and_pickup_urb() aborts) would let
vhci_device_unlink_cleanup() complete the URB.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212021421.35-1=
-shxzhaosr@163.com?part=3D1
