Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065171;
	b=tQnAYehL7bjjrDA36Mgo0v2XwYTGjMo+zvsd+2zdAydqBLjk+1F4CddRG5u3/VuwCOTE
	 CsJV8o9bK17HkobjoauADOjIhADc+XWyr4ZoN0kGfNHguhLgKKfHNEwmv2SaASdiw2/Zf
	 rGD6cCdnbhzwi+mJsXmhNMuPHEwZQ13cfRq8iUKyuaDkvI6Y6uv4zTF/d21M4y0Ejo8IS
	 UKmxCf9CZqKlLT0d3nX/v+vym0sD3OI6XKaTPoP9e7bktxu/n+Mb4IYit6SWzINfHekDr
	 3ke9pL/TtsjtINrVa19abEhMswQdRD4OkPg9CNGc5tU/vyLOEZkFs9qJLZVeCZM4Ngg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065171;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JDk//Y/uNgvwaoUhxk1+/Io3HvRUShi3SUo6ag7t2Ac=;
	b=tSPcZPpxrMfnnWtZPEiAx4mN7fTTeRPUGs/9W2cBslDkSipXAm7d+c5FQu7S+eedrPp8
	 /uiP0gKpm4xPZhhlxbqQYEmeJ5zTx0ga3qknWmNabrEI29cXOCw2QfulDaKYQvZMc1K0K
	 pOFVKOVF2fhWuHzDSYXd6Wfua5nfpbINhMvohQADhpyt4YGE6O36xMRi2FMDl9KPGzQFs
	 8DUFjCpOX8G8q2rl7GOx4PPrqYHMR/llTA99s/6RCb7rSspzpkSpf78FvyoC1h/P6lEK+
	 9HEDT+HpBWQqv2PDspScBGmwzgiDYP7x5RF3lFEHPTmgUB8Afc0g0znaHw6ebjdJKUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTTJQDqb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35BF606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 08:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTTJQDqb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7276C1F01562;
	Sat, 12 Dec 2026 08:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065171;
	bh=JDk//Y/uNgvwaoUhxk1+/Io3HvRUShi3SUo6ag7t2Ac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FTTJQDqb5t/4qEOWIQi+uhFDfMql3RDI90YW0/6zv9nMmehTE+nwiYzHELLLjdPdF
	 Np+yxVp5ESi6EQek78CV+6ZVsZ4cEltI4orVi8gredYbzcPn7g5dV4d3DlBv/I3xBT
	 0CswgLZ9iT0lxPHzZXxBRoSK9xp2DGFFeJHsX4uKkE5pdXrZiwz9rcQnfxZcZlS4Hq
	 ZtBeVVuwC8IhgLAPuJpqj16O5Jod68E/eG2MIWR5wZec3EdrqD/QFn/rLOACzkeeAj
	 VVoP/GQnGoDySQ4Ix8XX2LLQh/q3+W0ezmvalu0YF2TrBIgCb1ZZYWJRSewM0uDdfh
	 cMH5MEzrEmlJg==
Message-ID: <sashiko-outbox-265240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] usbip: vhci: fix use-after-free on early
 completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212083057.24-3-shxzhaosr@163.com>
References: <20261212083057.24-1-shxzhaosr@163.com>
 <20261212083057.24-3-shxzhaosr@163.com>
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
Date: Sat, 12 Dec 2026 08:46:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usbip: vhci: redundant priv_lock and priv_rx scans in
  vhci_pickup_sent_urb()
--

commit 654a9e451f3c855246b44b9b67482f1be8dd238b
Author: Shirong Zhao <shxzhaosr@163.com>

usbip: vhci: fix use-after-free on early completion

This commit tracks the transmission state of each vhci_priv request so
vhci_rx waits for vhci_tx to finish sending a CMD_SUBMIT before freeing
the request and giving the URB back on RET_SUBMIT, and rejects early
RET_UNLINK replies.

> diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
> index 741107a964660..ce093f28ab8e4 100644
> --- a/drivers/usb/usbip/vhci_rx.c
> +++ b/drivers/usb/usbip/vhci_rx.c
> @@ -52,6 +52,69 @@ struct urb *pickup_urb_and_free_priv(struct vhci_devic=
e *vdev, __u32 seqnum)
>  	return urb;
>  }
> =20

[ ... ]

> +static bool vhci_priv_sending(struct vhci_device *vdev, __u32 seqnum)
> +{
> +	struct vhci_priv *priv;
> +	unsigned long flags;
> +	bool sending;
> +
> +	spin_lock_irqsave(&vdev->priv_lock, flags);
> +	priv =3D vhci_find_priv_rx(vdev, seqnum);
> +	sending =3D priv && priv->state =3D=3D VHCI_PRIV_SENDING;
> +	spin_unlock_irqrestore(&vdev->priv_lock, flags);
> +
> +	return sending;
> +}
> +
> +/*
> + * Pick up the URB a RET_SUBMIT refers to, but only once its CMD_SUBMIT =
has
> + * been fully sent: until then vhci_tx is still using the request and the
> + * transfer buffer.  If the request exists but was not sent, return NULL
> + * and set *unsent; the request is then left for connection shutdown.
> + */
> +static struct urb *vhci_pickup_sent_urb(struct vhci_device *vdev,
> +					__u32 seqnum, bool *unsent)
> +{
> +	struct vhci_priv *priv;
> +	struct urb *urb =3D NULL;
> +	unsigned long flags;
> +
> +	wait_event_interruptible_timeout(vdev->waitq_rx,
> +					 !vhci_priv_sending(vdev, seqnum) ||
> +					 kthread_should_stop(),
> +					 msecs_to_jiffies(VHCI_RX_TX_WAIT_MS));
> +
> +	spin_lock_irqsave(&vdev->priv_lock, flags);
> +	priv =3D vhci_find_priv_rx(vdev, seqnum);
> +	*unsent =3D priv && priv->state !=3D VHCI_PRIV_SENT;
> +	if (priv && !*unsent)
> +		urb =3D pickup_urb_and_free_priv(vdev, seqnum);
> +	spin_unlock_irqrestore(&vdev->priv_lock, flags);
> +
> +	return urb;
> +}

[Severity: Medium]
Does vhci_pickup_sent_urb() need to take vdev->priv_lock twice and walk
vdev->priv_rx three times on every normal RET_SUBMIT completion?

In the common case where priv->state is already VHCI_PRIV_SENT,
vhci_priv_sending() takes priv_lock and scans priv_rx, then
vhci_pickup_sent_urb() retakes priv_lock, calls vhci_find_priv_rx()
again, and calls pickup_urb_and_free_priv() despite already having priv.

This doubles IRQ-disabling priv_lock acquisitions and triples linear
priv_rx scans on the RX completion path, adding IRQ-off latency and
contention on priv_lock.  vhci_recv_ret_unlink() also scans priv_rx
twice under the same lock hold, even when priv is NULL.

Acquiring vdev->priv_lock once upfront, consuming the found priv directly
via a helper when it is VHCI_PRIV_SENT, and only dropping the lock to
wait when priv->state =3D=3D VHCI_PRIV_SENDING would keep the fast path to a
single lock acquisition and list walk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212083057.24-1=
-shxzhaosr@163.com?part=3D2
