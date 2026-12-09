Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829569;
	b=yV5hhsfh4WimTcHUx9NG7pAME3A3h/hxljV3aLkqIFfFPBADaA+HCHNlVvG6Ya+U0lED
	 6SMtF9NdFqztOSeHYsBIX/jhK6sfce/9QgRf8FIUnomewrOVD9XHexm8Vkw7JcyK66WaV
	 Qc6BE3bcCD6Laedop7uWQwQVigacRnW82yOH0dOzZ9c0dKcnxtMO1w5MG2fz35Y3wlq+N
	 X4dA7dUiF5MX+3u7WAAJ1XsZ8gSA/bI9/dcFgMbqE+IKK5AVmsVIgVioGAkWlszJ5XS7J
	 Omk2VcPx9P0YHdOBZUynwgRrrVWl2lh8bOjWNQDuJfenQ3flR1u3q7D4jk9yGZUHCng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DQyyScKxbIPMHynQLNtt/OvRR5GeOSSQvsQhGbxIeFk=;
	b=2F+7JoaSfLwLDjlKFg9FegMOLpmh297GQtwESx5j8o2UjUBikJR1xekGZYZ4ZjpL4568
	 I0hBfpnYYRpLUW+cDnSvO9xcGVmBeeNgzZQu2tKA7d4EOpB2BK+o5rdvVkcRRKxfraTqr
	 QvWNJ+YENGq9dZucMsNR+N0xOmD+2qGlqH2wJJv+nzARi0CpN/pnZSqFRCa9gUxArMs4z
	 W5HS1MyIqLthuCiKNhsIHlc6oiLnYgIPYawEee1Tl/4Ao+UPTOnd/Y5K6j5T2Bz4uNit+
	 jm482cWrW4UdbehGa1MqGQLWtNLGk/itXCGQQduABboVAqLSG9Gv2xsBY5s2vwZYctg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfYODnsm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8826606A32F
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 15:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfYODnsm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3D61F00936;
	Wed,  9 Dec 2026 15:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829569;
	bh=DQyyScKxbIPMHynQLNtt/OvRR5GeOSSQvsQhGbxIeFk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jfYODnsm5b2Pddyw17HUdxchph5KhBzYzqfoZfbv14SNfafILKh2r8KcYdJHXJVzb
	 E6cI3cieHD1u+haNutmCNlZR93bnEO/plHNoibz5GtzK4JG1j1HvxiPKp6Ti+N9cHs
	 ERGlLSnX9g/lly7fS6QS2DQf8iXRBKnyuTPnXKwxKNvX1cR/rZTOA1Y3tAdlGY17EL
	 bWd6AcRlI4IekgTRBvbRj0BIBZZFIAVZSglupiyUFGVqzWosp3Ah0C/Mvb1T+UBuDm
	 Pg/xI0QOqVG+CZ21h1cu21AQvGGD0vpOiqwRwzEIsWawqSps5S5Us7/IL5FOul1L/3
	 EmGSxbhr5YC7Q==
Message-ID: <sashiko-outbox-259026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usbip: vhci_hcd: fix use-after-free in
 vhci_urb_dequeue()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-usb@vger.kernel.org
In-Reply-To: <20261209150137.1451519-1-piyus@iiitd.ac.in>
References: <20261209150137.1451519-1-piyus@iiitd.ac.in>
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
Date: Wed, 09 Dec 2026 15:19:28 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usbip: vhci_rx: controller-wide lock held across
  pickup_urb_and_free_priv()
- [Low] usbip: vhci_hcd: stale locking comment on
  pickup_urb_and_free_priv()
--

commit bd41c667c158784917e21bf98683940ffb72e7a5
Author: Piyus Kedia <piyus@iiitd.ac.in>

usbip: vhci_hcd: fix use-after-free in vhci_urb_dequeue()

This commit takes vhci->lock before vdev->priv_lock around
pickup_urb_and_free_priv() in vhci_recv_ret_submit() and
vhci_recv_ret_unlink() to serialize freeing vhci_priv with
vhci_urb_dequeue().

> diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
> index 741107a964660..629e75d64d9d1 100644
> --- a/drivers/usb/usbip/vhci_rx.c
> +++ b/drivers/usb/usbip/vhci_rx.c
> @@ -61,9 +61,11 @@ static void vhci_recv_ret_submit(struct vhci_device *v=
dev,
>  	struct urb *urb;
>  	unsigned long flags;
> =20
> -	spin_lock_irqsave(&vdev->priv_lock, flags);
> +	spin_lock_irqsave(&vhci->lock, flags);
> +	spin_lock(&vdev->priv_lock);
>  	urb =3D pickup_urb_and_free_priv(vdev, pdu->base.seqnum);
> -	spin_unlock_irqrestore(&vdev->priv_lock, flags);
> +	spin_unlock(&vdev->priv_lock);
> +	spin_unlock_irqrestore(&vhci->lock, flags);

[Severity: Medium]
Does taking vhci->lock here and in vhci_recv_ret_unlink() add avoidable
controller-wide lock contention on every URB completion?

vhci->lock is shared across all ports on both root hubs (16 by default, up
to 30).  Holding it with interrupts disabled across
pickup_urb_and_free_priv() serializes every port during the linear scan of
vdev->priv_rx and kfree(priv), and takes vhci->lock twice per completion.

Since vhci_urb_enqueue() already maps each URB to vdev via
urb->dev->portnum, vhci_urb_dequeue() could derive vdev the same way and
take vdev->priv_lock under vhci->lock before reading urb->hcpriv, avoiding
vhci->lock in the receive path altogether.

[Severity: Low]
If the dual-lock approach is kept, should the locking comment above
pickup_urb_and_free_priv() also be updated?

pickup_urb_and_free_priv() is a non-static helper declared in vhci.h whose
comment still says only that the caller must hold vdev->priv_lock.
Documenting vhci->lock and its ordering before vdev->priv_lock (or adding
lockdep_assert_held()) would keep future callers from reintroducing this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209150137.1451=
519-1-piyus@iiitd.ac.in?part=3D1
