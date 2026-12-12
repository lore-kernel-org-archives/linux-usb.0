Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058015;
	b=3dj/Q2jezUPQW32M8GLKpVMEHLDK5Z5TOYUcL/0rp0EUOG4GBWLlLTrfRMgGmVt65LYD
	 WItKdxBVmutnbC3HTKNxmUWT2s8syWg4idrXoWYo1g9AoiV3xXj8g+nCxAhBr6MScvjsE
	 4xwnX13w4mM9MYAIoKwnVOH0X8RyEw4QBGrlTyAFYFA3FdBBCuos/nMtn7ZXRs3dt6z4H
	 V+hZsiA5zv59BBzZx8JavmBIXKJhsNYk89vqV5tIRGDkcNyjxPyBRSbvuI0O2B2ZtuOxD
	 FTYvYiirVp+jJnHZ+t+LbiqaorI8qCr91gypFESnUkEjTcjxIm8RS5Xi4GelhKNZCKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zmPzH0u701ri+CmUu2/FImPT9NntytbwCFG5QY0RBg4=;
	b=pAMceUpIRer1VzEq3RiMMCytUiS5CVTXi7q45dotK4Xv44h1LW7uuv/E94kNnzxaqujM
	 tEeXGx/oCE6u3u4o4co8ZjfXuohFSfQG0geS8QAlIECxVvn1W3ymCwOnz/qsy4KOD/AuB
	 T6HCph3tPDQgQduKfGb6UZdn2lcnhHOiVFP/iT/IHVf8+3vq4dOhtl07I160WtB/FIliQ
	 /68t3tU9wE2GpCv29uMerrhzRyqUprmIIcX4wwaraDJlB6vTIea0A1vTalG3ir4zmD6Y6
	 8SUkAXjbO2n5Numdj/V7LEwOTqv0n6xaTuuB807v9tRfd+E35ia7mc7/LjkgZrXXqvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjmWDI9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361BA606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 06:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjmWDI9x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B94F41F01564;
	Sat, 12 Dec 2026 06:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058014;
	bh=zmPzH0u701ri+CmUu2/FImPT9NntytbwCFG5QY0RBg4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MjmWDI9xYvH6Q6UMtkqUbZaadZ3q4SrHOSQCd9I2dzAAhXVdWWarUKLSIaps+S8Sq
	 3KMdrSX95HtGXeHLP6CQEVJZ22wIblLdDIWQPlbWA+VL2KFampx3GbZqb0WwAnWoi6
	 mHSIOPU7bo6TdtXt7odC0a4zSjkHOcZuMG1m9jdN5LOOhLGQD/Ijxd9mXpRPQd7Zky
	 8Kym7QHL4yMWWiF6DPV7A0pxbhT+mME7GiHr22bT+u+lVfLNvc6NnwIH+giajGUOIJ
	 lIhSZQVkTKfEIfok3ZzGrtkPsFeAAQyJOVlYMduj0IlqHiB16jiKkWI1qSsmmbk/61
	 dwu1BvB/fhjjA==
Message-ID: <sashiko-outbox-265135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] usbip: vhci: fix use-after-free on early
 completion
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shirong Zhao" <shxzhaosr@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212062930.36-4-shxzhaosr@163.com>
References: <20261212062930.36-1-shxzhaosr@163.com>
 <20261212062930.36-4-shxzhaosr@163.com>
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
Date: Sat, 12 Dec 2026 06:46:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usbip: vhci: redundant priv_lock and priv_rx scans in
  vhci_pickup_sent_urb()
--

commit 530b874376658fb053f58187020cf31d7c340d88
Author: Shirong Zhao <shxzhaosr@163.com>

usbip: vhci: fix use-after-free on early completion

This commit ensures vhci_rx does not free a vhci_priv or give back its
URB before vhci_tx finishes sending the corresponding CMD_SUBMIT.  On
RET_SUBMIT it waits up to VHCI_RX_TX_WAIT_MS for vhci_tx to finish, and
on RET_UNLINK it treats an unsent target as a protocol error and drops
the connection.

> diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
> index 741107a964660..ce093f28ab8e4 100644
> --- a/drivers/usb/usbip/vhci_rx.c
> +++ b/drivers/usb/usbip/vhci_rx.c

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
Can vhci_pickup_sent_urb() avoid taking vdev->priv_lock twice and scanning
vdev->priv_rx three times on every normal RET_SUBMIT?

Even when priv->state is already VHCI_PRIV_SENT,
wait_event_interruptible_timeout() calls vhci_priv_sending() (first lock
and scan), and vhci_pickup_sent_urb() then re-acquires vdev->priv_lock for
vhci_find_priv_rx() and pickup_urb_and_free_priv() (second and third scans).

This adds extra IRQ-off time and contention on vdev->priv_lock, which is
shared across URB enqueue/dequeue, vhci_tx, and vhci_rx, on every normal
RET_SUBMIT completion.

Taking vdev->priv_lock once up front, freeing the found priv directly when
it is already VHCI_PRIV_SENT, and dropping the lock to sleep only when
priv->state =3D=3D VHCI_PRIV_SENDING would keep the fast path to one lock
acquisition and one list walk.

vhci_recv_ret_unlink() also scans vdev->priv_rx twice under the same
vdev->priv_lock hold by calling vhci_find_priv_rx() and then
pickup_urb_and_free_priv().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212062930.36-1=
-shxzhaosr@163.com?part=3D3
