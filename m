Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057966;
	b=yWqvjXaJiFd1dUxn6UbMb38WvzMDgPr9eMf02RGs6pi/ejUOCnpbN90ayrxUy/wVlfCH
	 C2EJvu7S1Sidwrx6ojkCV4sPwjKwYApPN+gIXysMJox3YPXdzbemrQ7h3dtt/KxVkwXZM
	 pdjpqn5B3Q8b8V+XafDtHgxRusR3S5E8wLkVTrTSJgoaEReWXMgvbGfaykHUZtGAXHugn
	 /E0vKBWnRQxiLQsCEHfSEhlbDefPUwqwmoLrX4BKWLHlivmUfWXhEhG2wAMJKEnBEJCi1
	 nTubG5AAyxPpa8GUM+LvADeEw8RjMRga4FctQeQf1/9v8KlQd26Sr26EpF/pRVpx3Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=c5MlRWsF/5S8pI4gYnf/Ur3AJb9Wj/IA+zUSPv8CzGw=;
	b=1PQcZe3rPxC80SbbIk/Ui/E9aOqyKWY9yW56ezYAl33T/+3UXqtDNnAO0iKGL87iMufI
	 JMiTabv29qwc+rSYKpn5QhTKBan26wzzJkaUKF4uyOAU+x+iRAJBQkInkaGU6vyO/3pRi
	 43oWodioS4fR4Kc+azFDj5zhBQWYwS4zYuHv76kaRbYMCOGi9x/hwd/yCLGsdZYPcFMUH
	 tLmNZz+YxCPtB8X4z/94y9vfjW+nH10qFzgmgEbZcVlTqNUogeLfOHLiHXQCmNBirVIeS
	 xreW42BxlTPiEFfWymfWhnWo93mD0iG8ExRoFMP0XQ56bHlk0dSDhhcEYyVN+ouZU6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7bYjBqP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA8B606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 06:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7bYjBqP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48E2B1F01562;
	Sat, 12 Dec 2026 06:46:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057966;
	bh=c5MlRWsF/5S8pI4gYnf/Ur3AJb9Wj/IA+zUSPv8CzGw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O7bYjBqPHggR4HNsEOFl62tj6dR9hpDd2wBEoGw1NVrJtYhnIkp9MS5FPU6rqMqDB
	 wdLzOG3xky4BBbfr9ho3YP4Tc6Qhb9BwNbhUrFePQ+L26z6mkei+dtky4VdYbqzt+E
	 X4Ra5UKzOxz3noF8tTxRmfYKfgB/lwk4EVE59+hBrZBjotq3B+E4m0woTLDVRxZ2eU
	 1JDZS/o55JttN5w+kHb+qxKDPeAydotxL+IZwK+VPBAT1o63EIlRAtzGW/C4OnPOVk
	 DFZ1PNhMYc07EoT/hDehesSyyyu5v08r6oJ88oNSR5NpdSnJqWVuuE4J5+bU2B+/3Q
	 s+xJ8yYSEBh+w==
Message-ID: <sashiko-outbox-265134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] usbip: vhci: give back unsent URBs locally on
 unlink
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212062930.36-3-shxzhaosr@163.com>
References: <20261212062930.36-1-shxzhaosr@163.com>
 <20261212062930.36-3-shxzhaosr@163.com>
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
Date: Sat, 12 Dec 2026 06:46:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usbip: vhci: vhci_tx_done() writes priv->state after vhci_rx
  can free priv
--

commit bae66bc8d2ae6071f3ae794cf341633dad1f89fd
Author: Shirong Zhao <shxzhaosr@163.com>

usbip: vhci: give back unsent URBs locally on unlink

This commit tracks the transmission state of each vhci_priv request and
gives back unlinked URBs locally in vhci_urb_dequeue() when their
CMD_SUBMIT has not been sent or failed to send.  It also looks up vdev by
port number and reads urb->hcpriv under vdev->priv_lock.

> diff --git a/drivers/usb/usbip/vhci_tx.c b/drivers/usb/usbip/vhci_tx.c
> index c4a9418f04ad4..f5171f79c969d 100644
> --- a/drivers/usb/usbip/vhci_tx.c
> +++ b/drivers/usb/usbip/vhci_tx.c
> @@ -40,6 +40,7 @@ static struct vhci_priv *dequeue_from_priv_tx(struct vh=
ci_device *vdev)
> =20
>  	list_for_each_entry_safe(priv, tmp, &vdev->priv_tx, list) {
>  		list_move_tail(&priv->list, &vdev->priv_rx);
> +		priv->state =3D VHCI_PRIV_SENDING;
>  		spin_unlock_irqrestore(&vdev->priv_lock, flags);
>  		return priv;
>  	}
> @@ -49,6 +50,21 @@ static struct vhci_priv *dequeue_from_priv_tx(struct v=
hci_device *vdev)
>  	return NULL;
>  }
> =20
> +/*
> + * vhci_tx does not touch @priv or its URB after this, so vhci_rx may now
> + * free @priv and give the URB back.  @state is either VHCI_PRIV_SENT or
> + * VHCI_PRIV_TX_FAILED.
> + */
> +static void vhci_tx_done(struct vhci_device *vdev, struct vhci_priv *pri=
v,
> +			 enum vhci_priv_state state)
> +{
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&vdev->priv_lock, flags);
> +	priv->state =3D state;
> +	spin_unlock_irqrestore(&vdev->priv_lock, flags);
> +}

[ ... ]

> @@ -141,11 +159,14 @@ static int vhci_send_cmd_submit(struct vhci_device =
*vdev)
>  		if (ret !=3D txsize) {
>  			pr_err("sendmsg failed!, ret=3D%d for %zd\n", ret,
>  			       txsize);
> +			vhci_tx_done(vdev, priv, VHCI_PRIV_TX_FAILED);
>  			usbip_event_add(&vdev->ud, VDEV_EVENT_ERROR_TCP);
>  			err =3D -EPIPE;
>  			goto err_tx;
>  		}
> =20
> +		vhci_tx_done(vdev, priv, VHCI_PRIV_SENT);

[Severity: High]
Can vhci_tx_done() write to priv->state after vhci_rx has already freed
priv?

dequeue_from_priv_tx() publishes priv on vdev->priv_rx and drops
vdev->priv_lock without a reference count, and at this commit
vhci_recv_ret_submit() still calls pickup_urb_and_free_priv() without
checking priv->state.  On a fast link or if vhci_tx is preempted after
kernel_sendmsg(), the peer's RET_SUBMIT can arrive first:

vhci_tx                              vhci_rx
dequeue_from_priv_tx()
  list_move_tail(..., priv_rx)
  priv->state =3D VHCI_PRIV_SENDING
  unlock(priv_lock)
kernel_sendmsg() /* CMD_SUBMIT */
                                     vhci_recv_ret_submit()
                                       lock(priv_lock)
                                       pickup_urb_and_free_priv()
                                         list_del(&priv->list)
                                         kfree(priv)
                                       unlock(priv_lock)
vhci_tx_done()
  lock(priv_lock)
  priv->state =3D VHCI_PRIV_SENT  <-- use-after-free

This introduces a 4-byte slab use-after-free write on normal USB/IP
traffic, and the new comment above vhci_tx_done() claiming vhci_rx waits
until after vhci_tx_done() to free priv is not yet true here.

Although commit "usbip: vhci: fix use-after-free on early completion"
later updates vhci_rx to wait until priv->state leaves VHCI_PRIV_SENDING,
this intermediate regression breaks git bisect and standalone stable
backporting.  Ordering the vhci_rx wait before or folding it into this
patch would avoid the broken intermediate state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212062930.36-1=
-shxzhaosr@163.com?part=3D2
