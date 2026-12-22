Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947926;
	b=Xae+9CLQpHR5fY7zyPXsFM0W2/aBlYw1+gL2kiIIEV7b3n7Y6FwI7McbxyL+7REjcFBk
	 JciivsrtRiiiU8vnI8p2BtrjXWgYk0ZG5HTc+m7zkBmddGNeHmP3j9G1bcMMNdM7mJ7o+
	 v/dEF99f0IjlcDr31RCskFuqpe9KstIFm6tMJ5L7Jfk0PHTlk3DCaDZFICSnNwnPPwLFj
	 lbEXZqmLxwuCnzQPpdGM7T53Z4AdwWXFOfPMAJLdeU/SCcgQz+RV9gi+8qxdqm4FClo0V
	 m+n3rBoHDUCGaFdBjthZeU4QCx8XnFjRvd5K7NzN5C8t3jsxDtkKQiWj9363UjGbuMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EfwDPC46nzTjvOY3OlmEG1GP8rLp/1Fv/mOCT6UbkOg=;
	b=ehrtM4gnjcuETuImhstk+6oAzjTHV3RR0N4fC51+uDZTKnzM6cAWtgMLQ2HckToIPZ39
	 7HcVMHh49KURJJH++vynbz+xLGHF/vzi4Sj1Xa/Hw7dAyZHsNUjKxhFEZzptMT469BAJA
	 3g8A7bO1qATi0DtrUnC/EOwU4UBsYaGvXzPAOhc/HW/598j/pWbdBeS87NOLLaU4oE7g2
	 VuFnZw+ujUJXfkJoSE5P2W/US3ufS8fCcWNZf1gzJ/iyn6ucA1KwluXls60O6bQxOcI+m
	 3maAPnyaaMFbrvn+QKJBjxQsxnOVhpxswQFBtppOv3kKuMReuMxhF9gNWhXLvH1HzlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VcdVPOp/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF63606A339
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 13:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcdVPOp/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 156A81F000D9;
	Tue, 22 Dec 2026 13:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797947926;
	bh=EfwDPC46nzTjvOY3OlmEG1GP8rLp/1Fv/mOCT6UbkOg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VcdVPOp/TYc767qL4+qr5OYRrM23hqBbxRk+y8TNRDTYlHuxMZCeu+yCermjBopN6
	 gTrRqZlaOOW9QX540S+lBucWjRF70sFMxk208OVBjBUqiEO+3kIG0ldKW+SLQNXVsl
	 ATt5jG4I3Y1WFhiwAd40rTCnGEdOySL0f2iBWCziVD21MjydIYnfk9YtjqvOtihXFy
	 fHGeeB1nqWTSv7NCVYHLbF8KDMhS0Bb1PbUmWTpymdG9gXcbRQeiVy55Qq23OxX6+s
	 8qNR2isLNS12Y17GC6GOvYr5jwvtcV+tTPEeTB9SvPDX6jrFTopk5ZSCxhh5zG1pwD
	 Nk+BxwJO7vRdQ==
Message-ID: <sashiko-outbox-284434@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND PATCH v2] nfc: nfcmrvl: fix skb leak in
 nfcmrvl_usb_nci_send()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221135756.427301-1-dmantipov@yandex.ru>
References: <20261221135756.427301-1-dmantipov@yandex.ru>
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
Date: Tue, 22 Dec 2026 13:58:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nfc: nfcmrvl: recursive txlock deadlock in
  nfcmrvl_usb_nci_send()
- [Medium] nfc: nfcmrvl: expanded IRQ-disabled txlock scope in
  nfcmrvl_usb_nci_send()
- [Low] nfc: nfcmrvl: unconditional consume_skb() in
  nfcmrvl_tx_complete()
--

commit c6bfdb41808b63786791d7fd28f0f7bf39fcdf75
Author: Dmitry Antipov <dmantipov@yandex.ru>

nfc: nfcmrvl: fix skb leak in nfcmrvl_usb_nci_send()

This commit frees the skb on error paths in nfcmrvl_usb_nci_send(), switches
nfcmrvl_tx_complete() to consume_skb(), and folds nfcmrvl_inc_tx() into
nfcmrvl_usb_nci_send() so tx_in_flight is only incremented after
usb_submit_urb() succeeds.

> diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
> index c9a6b59606cf2..383b6d1385d0b 100644
> --- a/drivers/nfc/nfcmrvl/usb.c
> +++ b/drivers/nfc/nfcmrvl/usb.c

[ ... ]

> @@ -159,7 +145,7 @@ static void nfcmrvl_tx_complete(struct urb *urb)
>  	spin_unlock_irqrestore(&drv_data->txlock, flags);
> =20
>  	kfree(urb->setup_packet);
> -	kfree_skb(skb);
> +	consume_skb(skb);
>  }

[Severity: Low]
Should this check urb->status before calling consume_skb(skb)?

nfcmrvl_tx_complete() also runs for URBs that fail or get cancelled by
usb_kill_anchored_urbs() in nfcmrvl_usb_nci_close() or nfcmrvl_suspend().
Calling consume_skb() unconditionally reports those failed transfers as
normal packet consumption instead of drops via kfree_skb().

[ ... ]

> @@ -237,11 +228,12 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_priv=
ate *priv,
>  	usb_fill_bulk_urb(urb, drv_data->udev, pipe, skb->data, skb->len,
>  			  nfcmrvl_tx_complete, skb);
> =20
> -	err =3D nfcmrvl_inc_tx(drv_data);
> -	if (err) {
> +	spin_lock_irqsave(&drv_data->txlock, flags);
> +
> +	if (test_bit(NFCMRVL_USB_SUSPENDING, &drv_data->flags)) {
>  		usb_anchor_urb(urb, &drv_data->deferred);
>  		schedule_work(&drv_data->waker);
> -		err =3D 0;
> +		spin_unlock_irqrestore(&drv_data->txlock, flags);
>  		goto done;
>  	}
> =20
> @@ -255,10 +247,14 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_priv=
ate *priv,
>  		kfree(urb->setup_packet);
>  		usb_unanchor_urb(urb);
>  	} else {
> +		drv_data->tx_in_flight++;
>  		usb_mark_last_busy(drv_data->udev);
>  	}
> =20
> +	spin_unlock_irqrestore(&drv_data->txlock, flags);

[Severity: High]
Can holding drv_data->txlock across usb_submit_urb() cause a recursive
deadlock?

nfcmrvl_usb_nci_send()
  spin_lock_irqsave(&drv_data->txlock, flags)
  usb_submit_urb(urb, GFP_ATOMIC)
    ...
      usb_hcd_giveback_urb()
        __usb_hcd_giveback_urb()
          nfcmrvl_tx_complete()
            spin_lock_irqsave(&drv_data->txlock, flags)  <-- spins forever

On host controllers without HCD_BH, usb_hcd_giveback_urb() invokes
urb->complete() synchronously in caller context.  For example, renesas_usbhs
completes small PIO bulk OUT transfers (< 64 bytes) synchronously inside
usbhsh_urb_enqueue(), which immediately locks up the CPU with interrupts
disabled.

Incrementing tx_in_flight before dropping txlock and calling usb_submit_urb=
(),
then decrementing it under txlock on submission failure, would avoid holding
the lock across submission.

[Severity: Medium]
Even on HCD_BH host controllers that do not complete URBs synchronously, is
holding drv_data->txlock with interrupts disabled across this whole block t=
oo
broad?

usb_submit_urb() performs DMA mapping and HCD enqueue, and the error path
calls nfc_err() while interrupts are disabled and txlock is held.  This
increases interrupt latency on every NCI frame and adds contention with
nfcmrvl_tx_complete() and concurrent submissions from ndev->tx_wq and
ndev->cmd_wq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221135756.4273=
01-1-dmantipov@yandex.ru?part=3D1
