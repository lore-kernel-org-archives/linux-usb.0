Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101589;
	b=J0YaCjBfU3/WCCmZr4SC0NhSDn3IgfyxdivMW0Jk4zGFM3idpUgKqKq8BDQ+hyK2CIEy
	 uA700LibF6Fbhdk2gOzwY5uKEwZPXx3WbOqmpgkywHsWcITksehPZWuy75PU45+MiJdk0
	 obH+g9bepBeBwRK49uIA78o4/weV/8nchzh7tZT0T5HR5zsRWJhyITQ89wn3UPJUHlhXB
	 ZPualPMT/a/0JKPgwpu1p+0GiX2dn22DSwQogELfXXccaznXtCyFbiVkiBCYubzbEl3VT
	 DQz8WErqgM1tw0ZCt4y0ocXlJ5heOsYeI0iA4+jfljqOL8Fm7eQrOt6qdKlHHYRcnqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oKOrH+0hQKPx7RCIkAPxjt0wer87+0OQcf3PWJOhreE=;
	b=pHWVOiEw8gtgeSjoYbE2OM+4Hk+ucqM8eHpE1bOVRMwEaQ9uYzmVIlQmtzDmXTgxFOU5
	 52FWNn+yAKtOXFMqGPlWNQrzM8dhZ6KSy2MKjxoJDofTPgSJcC6lQAZBzC9q+ot4iepMG
	 npcqDjMsAip4NH7AHvZMJbtRPAgzpchQDtaxqGt7rFWL8lireKodPafCNDbXXZh7ttWol
	 +78ACizx34bIsIZ+w5vtVnf2cF98p9tcxU4vkO7TVPOu1XzcCFh6hgfPMykTlw/whY6wg
	 ACXvIpYSl0uRHv/d4DFsq2F4znYQoMMdJB0xWhq6NN0DSyNAI+eRsUgSIe0iP6AWbpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OoFKgtX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A550C606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OoFKgtX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31CA11F00936;
	Sat, 12 Dec 2026 18:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101589;
	bh=oKOrH+0hQKPx7RCIkAPxjt0wer87+0OQcf3PWJOhreE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OoFKgtX1clCqtIQ9fvQYVjhpYjIQ0kLEYgfDbTo+Bz3swmWYLp45X0fCWakY29zYT
	 5TTf3fS1y/4rpiwAZitjN3U9gVpZ23+gWVDVXvtVd1P46qral06sQqf/qCIyION4yp
	 BGghNjIVQhPIbheXXq29ruqi+FobuxsCzTPoXl2xyl8fztrvKt3odGCwBKaS5Yrhyp
	 XImM4BCe9OYQu/RID6L58cYL7ZljjTrGN/hcjSu049w6HGmKtf6PaiNyv6k92/k9V9
	 7XgTiQO9AxFNL6KLpcGFn+tr/rBiaJVeaR9PVHOwBy1XfAZjOulY8YN6SfAQt/J752
	 Tm5KEZkUKDtMw==
Message-ID: <sashiko-outbox-265927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/4] usbip: vhci_hcd: give back unlinked URBs that
 were never sent
Reply-To: sashiko-reviews@lists.linux.dev
To: faycalbaklouti <uugzozefng@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179707125195.2941208.5144445708645206790@proton.me>
References: <179707125195.2941208.7396187423049414477@proton.me>
 <179707125195.2941208.5144445708645206790@proton.me>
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
Date: Sat, 12 Dec 2026 18:53:08 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] usbip: missing mandatory Signed-off-by trailer in commit
  message
- [Medium] usbip: vhci_giveback_unlinked_urbs() calls giveback with IRQs
  enabled
- [Medium] usbip: vhci_giveback_unlinked_urbs() leaves URB_DMA_MAP_SG
  set on priv_rx
- [Medium] usbip: quadratic priv_list rescan under vhci->lock on
  disconnect cleanup
- [Low] usbip: vhci_giveback_unlinked_urbs() duplicates
  vhci_cleanup_unlink_list()
- [Low] usbip: Fixes trailer cites partial fix instead of introducing
  commit
--

commit 4d2c99c4fa2cd9843d6df5585d479a89f826ec86
Author: faycalbaklouti <uugzozefng@proton.me>

> usbip: vhci_hcd: give back unlinked URBs that were never sent
>
> When a driver unlinks a URB while the connection is up,
> vhci_urb_dequeue() marks it with usb_hcd_check_unlink_urb() and queues
> a CMD_UNLINK. If the connection goes down before vhci_tx has sent the
> URB, vhci_cleanup_unlink_list() does not find it, because
> pickup_urb_and_free_priv() only looks at priv_rx. The unlink entry is
> freed and the URB stays on priv_tx.
>
> Nothing gives that URB back later. The USB core flushes the endpoint
> on disconnect and calls vhci_urb_dequeue() again, which now fails with
> -EBUSY in usb_hcd_check_unlink_urb(). usb_kill_urb() in the driver and
> usb_hcd_flush_endpoint() then wait forever. The same happens when the
> GFP_ATOMIC allocation of the unlink request fails after the URB was
> marked.
>
> This can happen on a normal detach. A server that stops reading from
> the socket makes it easy to hit, because vhci_tx then blocks with URBs
> still queued.
>
> After the unlink lists were processed, give back every URB on priv_tx
> and priv_rx that is already marked as unlinked. URBs that are not
> unlinked are still given back by vhci_urb_dequeue() when the USB core
> flushes them.
>
> Fixes: 258c81b341c8 ("usbip: give back URBs for unsent unlink requests du=
ring cleanup")

[Severity: High]
This patch is missing a Signed-off-by trailer.  Under the Linux DCO
(Documentation/process/submitting-patches.rst), every contribution needs
a Signed-off-by from the author under a known identity; a maintainer
cannot sign off on behalf of an author who has not done so.

[Severity: Low]
Does the Fixes trailer point to the right commit?  Commit 258c81b341c8
("usbip: give back URBs for unsent unlink requests during cleanup") was
a partial fix that added priv_rx lookups to unlink_tx cleanup; before it,
unlink_tx cleanup did not give back any URBs at all.  Both gaps fixed
here have been present since the original driver:

  Fixes: 04679b3489e0 ("Staging: USB/IP: add client driver")

> diff --git a/drivers/usb/usbip/vhci_hcd.c b/drivers/usb/usbip/vhci_hcd.c
> index 39e8faf4c18cd..ab6c66c588af8 100644
> --- a/drivers/usb/usbip/vhci_hcd.c
> +++ b/drivers/usb/usbip/vhci_hcd.c
> @@ -1022,6 +1022,49 @@ static void vhci_cleanup_unlink_list(struct vhci_d=
evice *vdev,
>  	spin_unlock_irqrestore(&vhci->lock, flags);
>  }
> =20
> +/*
> + * An unlinked URB cannot be dequeued again: usb_hcd_check_unlink_urb()
> + * returns -EBUSY. vhci_cleanup_unlink_list() only finds URBs on priv_rx
> + * that have an unlink request, so give back all other unlinked URBs her=
e.
> + */
> +static void vhci_giveback_unlinked_urbs(struct vhci_device *vdev,
> +					struct list_head *priv_list)
> +{
> +	struct vhci_hcd *vhci_hcd =3D vdev_to_vhci_hcd(vdev);
> +	struct usb_hcd *hcd =3D vhci_hcd_to_hcd(vhci_hcd);
> +	struct vhci *vhci =3D vhci_hcd->vhci;
> +	struct vhci_priv *priv;
> +	unsigned long flags;
> +	struct urb *urb;
> +
> +	spin_lock_irqsave(&vhci->lock, flags);
> +	spin_lock(&vdev->priv_lock);
> +restart:
> +	list_for_each_entry(priv, priv_list, list) {
> +		urb =3D priv->urb;
> +		if (!urb->unlinked)
> +			continue;
> +
> +		list_del(&priv->list);
> +		kfree(priv);
> +		urb->hcpriv =3D NULL;
> +
> +		urb->status =3D -ENODEV;
> +		usb_hcd_unlink_urb_from_ep(hcd, urb);
> +
> +		spin_unlock(&vdev->priv_lock);
> +		spin_unlock_irqrestore(&vhci->lock, flags);
> +
> +		usb_hcd_giveback_urb(hcd, urb, urb->status);

[Severity: Medium]
Can usb_hcd_giveback_urb() be called here with IRQs enabled?

vhci_shutdown_connection() runs in workqueue context via event_handler(),
and vhci_hc_driver does not set HCD_BH, so usb_hcd_giveback_urb() runs
urb->complete() inline.  Restoring IRQs with spin_unlock_irqrestore()
before giveback violates usb_hcd_giveback_urb()'s atomic context contract
and can trigger lockdep inversions or self-deadlocks in drivers whose
completion handlers take IRQ-shared locks with spin_lock().  Following
vhci_urb_enqueue(), releasing and reacquiring both locks with plain
spin_unlock() / spin_lock() inside the outer irqsave pair keeps IRQs
disabled across giveback while staying PREEMPT_RT-safe.

[Severity: Medium]
Does giving back a scatter-gather URB from vdev->priv_rx leave
URB_DMA_MAP_SG set?

vhci_send_cmd_submit() sets URB_DMA_MAP_SG when urb->num_sgs is non-zero
even though vhci_hcd does not set HCD_DMA and never DMA-mapped urb->sg.
usb_hcd_unmap_urb_for_dma() calls dma_unmap_sg() whenever URB_DMA_MAP_SG
is set without checking hcd_uses_dma(), which triggers DMA-API debug
errors or invalid unmap/cache operations on non-coherent platforms.
Clearing URB_DMA_MAP_SG when urb->num_sgs is non-zero before giveback,
as vhci_recv_ret_submit() does, avoids this.

> +
> +		spin_lock_irqsave(&vhci->lock, flags);
> +		spin_lock(&vdev->priv_lock);
> +		goto restart;
> +	}

[Severity: Medium]
Can jumping back to restart: cause quadratic list rescans under the
controller-wide vhci->lock?

priv_tx has no vhci-level queue-depth limit, so if N non-unlinked URBs
sit ahead of M unlinked URBs, each giveback re-walks all N entries in
O(N * M) time with IRQs disabled and vhci->lock held.  Because vhci->lock
is shared across both HS and SS root hubs and cleanup runs on the
single-threaded usbip_queue workqueue, this can stall other active
USB/IP ports.  Moving unlinked entries onto a local LIST_HEAD in a single
list_for_each_entry_safe() pass under the locks and giving them back
after dropping the locks once makes this O(N + M).

[ ... ]

> @@ -1029,6 +1072,10 @@ static void vhci_device_unlink_cleanup(struct vhci=
_device *vdev)
> =20
>  	/* give back URB of unanswered unlink request */
>  	vhci_cleanup_unlink_list(vdev, &vdev->unlink_rx);
> +
> +	/* give back unlinked URBs that were not sent or have no unlink */
> +	vhci_giveback_unlinked_urbs(vdev, &vdev->priv_tx);
> +	vhci_giveback_unlinked_urbs(vdev, &vdev->priv_rx);
>  }

[Severity: Low]
Now that vhci_giveback_unlinked_urbs() gives back every URB with
urb->unlinked set on both priv_tx and priv_rx, is the URB lookup and
giveback loop in vhci_cleanup_unlink_list() still needed?

Every vhci_unlink entry on unlink_tx or unlink_rx is created only after
usb_hcd_check_unlink_urb() marks urb->unlinked, so any URB that
vhci_cleanup_unlink_list() finds on priv_rx would already be handled by
vhci_giveback_unlinked_urbs().  Having vhci_cleanup_unlink_list() only
free the vhci_unlink entries avoids duplicating the giveback path and
extra priv_rx scans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179707125195.294120=
8.7396187423049414477@proton.me?part=3D4
