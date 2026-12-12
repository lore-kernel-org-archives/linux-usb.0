Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042400;
	b=l0v8c2GfTrBBoZjbPMV3NYdAxPCZy7bq79ahnTTnNg08FlRh6Zs452wmj5Izut82VEyK
	 KAHw9TYm/Igo9X0x+IQO+yIb5N6zezq8/s4fF+bkB/NWMD4qCJ9VEaAezWTaaJdi0cFna
	 7NLZ+jRb6IlnlN+yIN2WLD3WxPrNveBjP+Mewah5vR2ExCqau6+p2DreOhHrP+/vVoV9Q
	 gqPGg0uKqkkt9W9wwoZzQ8amBUQug0t+EOpnRVhMpk0hXtX4t670cmtNnEZdW/l6VyTeQ
	 z+KchQxPgaQlUXWDUivnLDCw7J99zccS65RQ80xCTRyEdsdg8u4GbNM94mbvsRaCKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/DZAfxh8nbv89q3HSFScYx7u79npY7/pEkck0M63qIk=;
	b=3TWHW4MaaazYeW75hSz/d3QTX3T+t2YexA7icGSH0ArpPq8QfkLEhaT5MfMsRrrydfew
	 CICyZa3xpFYL7USxl27zJSB+kgLOJQercs9EU0GKFIYOeiZAq3ImFVRpQEKXIRaAMegM+
	 q6bytDT8AMu4f2gUQ6zIMb0NQMo44eMvkq31q4R2XKT/4qRodDpCBYFbwgMoqABn52WJK
	 8bUryaThstuQasa/xM1Gc9mImNxcL1wWEHQHcO0dY3x7BnRcq09gdlr492VaFnbB8aMO/
	 F9dBbNV+QOFVBXc5zjp3Fgfouv12Sa9sTZkk8IwnVEJ2TKDKq6tcuTrFbdGT4Je6olw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMZWt+rS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D271606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMZWt+rS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E0611F00936;
	Sat, 12 Dec 2026 02:26:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797042399;
	bh=/DZAfxh8nbv89q3HSFScYx7u79npY7/pEkck0M63qIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WMZWt+rSlFv28BVfbS5BF0QJhd4gSWOiqMPMrMM632vRCRjPrSYxTsgwAe4Rmqsi8
	 LZizWP4Ri+of41QKYcoUXTqpCS4EA7IlsO1KRGXqBZnD8l5F4w/L6TnoPfe8gqi4xK
	 vMgdfg/5LfOItjBSUaPTOkgrzkZvE5adQdWLK1psO4TJnKM7YI03zd81N5UjC1petP
	 P6LbJVJr72JDxycTRZvmbwnZtJpo9DtuiifJo4HShTiKluWSgmnG8YEkj5zYyfKymF
	 Q1y8XqLllvGiXOlB3aniuXkWaHcMRUej2A1af2PijktTYV3exueZ+MgKsgy2coe/qb
	 VMheDoJDQ4pCw==
Message-ID: <sashiko-outbox-264894@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] usbip: vhci: copy unlink request fields before
 sending
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212021421.35-3-shxzhaosr@163.com>
References: <20261212021421.35-1-shxzhaosr@163.com>
 <20261212021421.35-3-shxzhaosr@163.com>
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
Date: Sat, 12 Dec 2026 02:26:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usbip: vhci: vhci_recv_ret_unlink() drops unlink on failed
  pickup
--

commit 15af37c3c369ab50550d8afae885b3cf541110b7
Author: Shirong Zhao <shxzhaosr@163.com>

usbip: vhci: fix use-after-free on early completion

This commit tracks whether the tx thread has finished sending a vhci_priv
and makes the rx thread wait until tx completes before picking up and
freeing the request.

> diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
> index 741107a964660..3301f689c9f1d 100644
> --- a/drivers/usb/usbip/vhci_rx.c
> +++ b/drivers/usb/usbip/vhci_rx.c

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

[Severity: Medium]
Can this drop unlink while the target URB is still pending on vdev->priv_rx?

vhci_recv_ret_unlink() removes unlink from vdev->unlink_rx via
dequeue_pending_unlink() before calling vhci_wait_and_pickup_urb().
With this change, vhci_wait_and_pickup_urb() returns NULL not only when the
URB was already given back, but also when priv->sent is false (tx failed) or
when kthread_should_stop() interrupts the wait:

vhci_tx                              vhci_rx
-------                              -------
vhci_send_cmd_unlink()
  move unlink to unlink_rx
  send CMD_UNLINK
vhci_send_cmd_submit()
  move priv to priv_rx
  kernel_sendmsg() fails
  vhci_tx_complete(vdev, priv, false)
                                     vhci_recv_ret_unlink()
                                       dequeue_pending_unlink()
                                       vhci_wait_and_pickup_urb()
                                         !priv->sent -> returns NULL
                                       kfree(unlink)  <-- priv stranded

Because vhci_recv_ret_unlink() unconditionally frees unlink on a NULL
return, vhci_device_unlink_cleanup() has no unlink entry left to give the
URB back during vhci_shutdown_connection().  rh_port_disconnect() ->
usb_hcd_flush_endpoint() then skips vhci_urb_dequeue() because urb->unlinked
is already set, and usb_kill_urb() blocks forever while leaking priv.

Keeping unlink on vdev->unlink_rx until pickup succeeds, or re-queuing it
when priv is still pending on vdev->priv_rx, would let
vhci_device_unlink_cleanup() give the URB back on shutdown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212021421.35-1=
-shxzhaosr@163.com?part=3D2
