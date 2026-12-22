Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963303;
	b=pHDHnO1jizf4eMVZc3MAL5fqe0/rCfERBr4eulGd0nV2eetOojybbWC8/7frDdmRu7Bo
	 7pwg3G5ZiLhLamnA2tondyuhQE3oXWSaQK9BL0y2Kp8Q5jNPpHLXzapC44R2mmU3WC9d0
	 FN4ENpgetDJobHDTFeoiCbjJa1pML0guth3RYXOCdq8TU7KWgvEQzIyjyvaJUDbl/AC7Y
	 JfUyTF3dXbGF4LSnGRNDIWo2ZeEu+BBemL4j5RKbznLg/sPWR+Ya37oSFC4IN4P7NraLd
	 0sAVbAj5nA0uUJTwDbCc7z0OdBxpjhuUKYEsYARFky5OpCBOB5G3ZiP7lagop1S+H2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tdvLYy4qxRwQFZsIAuzRuLlNTGuQsN1qpKJGv8GR+Wk=;
	b=vOt8zm8Ol8HM1OUX7n2sFIquWq8rHLc3OhVZn/TrIKdHsXz8lgjq5EN2BhLrQf+uNAtl
	 B5hRvZfB7/GhQq/DVANlsPG6bhStaFcJhrm9Eb2YxyTTGax31Loz4eyJO4ckDBqY1arIN
	 dfYlqQsiSN8HJk136Wm8Eu03HgqI/bpt+kuLJ5M+EJ/cIHjAmuCPlvm5QGHpZh7y7O6Xe
	 l8hsclQDghP5boEdH4bSAsUdRoA5JGLfKsAfy3p+/oA0Ergn/2Ubmcgo9VfIM8+HJWSSd
	 zsWK6TCE8IUJE+BnNmmJ8wbUYl6+WcmME7wZP3s/eWwxZlLZNUMMb481PTJH2xZr2dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhJ8nkkj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03065606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 18:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhJ8nkkj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C106E1F000D9;
	Tue, 22 Dec 2026 18:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963302;
	bh=tdvLYy4qxRwQFZsIAuzRuLlNTGuQsN1qpKJGv8GR+Wk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bhJ8nkkjHyDZJW0hjvKi7SWTiXtXn0+JUZBhHtsrv9TyO/JAxwxn+3OFWWLNkVn7C
	 grnsmiXdxdYY8APG2/ZjDxrKQm09PTDofw4LKt/MTaE16cAd4ajoteiBAnbDOFcrz5
	 sY66/SBAJ3TV35B/z8dEBroar6sw0vavCysjSjimbv/RkzdtlmrjuRZZ9bMZWe5gi5
	 v11BkQiyyju0rIP57uI0k+Ld1/cR4M6EmKwRm84vWPmEIGQQLYW/2NYn5t+nyCrn6U
	 SqAQzq7TOCObLPlOmvPbn1WC2wELS41VmcR5WCol5FZqURCtd8aXb0Z+YOOyA6486B
	 /LJsSxxTbqROw==
Message-ID: <sashiko-outbox-284789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/7] USB: core: add helpers to kill and poison
 several urbs at once
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateusz Sikora" <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222175732.58496-3-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
 <20261222175732.58496-3-ms1qaz@gmail.com>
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
Date: Tue, 22 Dec 2026 18:15:02 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] usb: core: usb_hcd_unlink_urbs() can hang on renesas_usbhs
- [Medium] usb: core: racy double-read and missing ordering on urb->ep
  in bulk unlink
- [Medium] usb: core: O(N^2)/O(N^3) scans under global hcd_urb_list_lock
  in bulk unlink
- [Medium] usb: core: usb_stop_urbs() may skip usb_wait_urb_idle() while
  URB is active
- [Low] usb: core: unmarked data race on urb->unlinked in
  usb_hcd_last_urb_to_unlink()
--

commit 3949aaff8678ee977ddc25a534ea2982206b1085
Author: Mateusz Sikora <ms1qaz@gmail.com>

USB: core: add helpers to kill and poison several urbs at once

This commit adds usb_kill_urbs() and usb_poison_urbs() along with the
usbcore helper usb_hcd_unlink_urbs() to block, unlink in reverse
submission order per endpoint, and wait on an array of URBs together.

[ ... ]

> diff --git a/drivers/usb/core/hcd.c b/drivers/usb/core/hcd.c
> index 8e8a5f59b319b..03aab06df06f8 100644
> --- a/drivers/usb/core/hcd.c
> +++ b/drivers/usb/core/hcd.c
> @@ -1625,6 +1625,156 @@ int usb_hcd_unlink_urb (struct urb *urb, int stat=
us)

[ ... ]

> +static struct urb *usb_hcd_last_urb_to_unlink(struct urb **urbs,
> +		unsigned int count)
> +{
> +	struct urb *victim =3D NULL;
> +	unsigned int i;
> +
> +	spin_lock_irq(&hcd_urb_list_lock);
> +	for (i =3D 0; i < count && !victim; i++) {
> +		struct usb_host_endpoint *ep;
> +		struct urb *urb;
> +
> +		if (!urbs[i] || !atomic_read(&urbs[i]->use_count))
> +			continue;
> +		ep =3D READ_ONCE(urbs[i]->ep);
> +		if (!ep)
> +			continue;
> +
> +		list_for_each_entry_reverse(urb, &ep->urb_list, urb_list) {
> +			if (urb->unlinked ||

[Severity: Low]
Is this plain read of urb->unlinked a data race with
usb_hcd_check_unlink_urb()?

usb_hcd_last_urb_to_unlink() holds only hcd_urb_list_lock, whereas
usb_hcd_check_unlink_urb() writes urb->unlinked =3D status under the HCD's
private spinlock.  When two unlinks race on the same endpoint (for example
acm_disconnect() racing with acm_port_shutdown()), KCSAN will report an
unmarked data race.  Using READ_ONCE() here paired with WRITE_ONCE() in
usb_hcd_check_unlink_urb() avoids it.

> +			    !usb_urb_in_array(urb, urbs, count))
> +				continue;
> +			victim =3D urb;
> +			break;
> +		}
> +	}
> +	spin_unlock_irq(&hcd_urb_list_lock);
> +
> +	return victim;
> +}

[Severity: Medium]
Can this hold the global IRQ-disabled hcd_urb_list_lock across quadratic or
cubic scans?

hcd_urb_list_lock is shared across all USB host controllers on hot-path
submission (usb_hcd_link_urb_to_ep()) and completion
(usb_hcd_unlink_urb_from_ep()).  Because this loop does not skip endpoints
already searched in the same pass, once all N1 URBs on an endpoint have
urb->unlinked set while awaiting asynchronous dequeue, it walks that
endpoint's urb_list N1 times inside one lock hold.

For multi-endpoint arrays with N1 URBs on ep1 followed by N2 URBs on ep2,
every pass for ep2 repeats that O(N1^2) scan, giving O(count^3) total
pointer chasing under the global lock (and even on a single endpoint such
as ch341's 32 read URBs, up to 1,024 list steps on the final pass).  The
first loop in usb_hcd_unlink_urbs() also acquires hcd_urb_list_lock count
separate times and scans ep->urb_list even on standard HCDs where every
active URB is queued.

Recording endpoints already visited under hcd_urb_list_lock within a pass
would avoid the redundant rescans.

> +static bool usb_urb_on_ep_queue(struct urb *urb)
> +{
> +	struct urb *u;
> +	bool queued =3D false;
> +
> +	spin_lock_irq(&hcd_urb_list_lock);
> +	list_for_each_entry(u, &urb->ep->urb_list, urb_list) {
> +		if (u =3D=3D urb) {
> +			queued =3D true;
> +			break;
> +		}
> +	}
> +	spin_unlock_irq(&hcd_urb_list_lock);
> +
> +	return queued;
> +}

[ ... ]

> +	for (i =3D count; i > 0; i--) {
> +		struct urb *urb =3D urbs[i - 1];
> +
> +		if (urb && urb->dev && urb->ep &&
> +		    atomic_read(&urb->use_count) &&
> +		    !usb_urb_on_ep_queue(urb))
> +			usb_hcd_unlink_urb(urb, status);
> +	}

[Severity: Medium]
Can a concurrent first submission leave urb->ep unobserved here and hang
usb_stop_urbs() on queue-less HCDs?

Unlike usb_hcd_last_urb_to_unlink(), this loop reads urb->ep without
READ_ONCE(), and usb_urb_on_ep_queue() reloads urb->ep a second time
without READ_ONCE().  Meanwhile usb_submit_urb() writes urb->ep =3D ep with
a plain store and no release barrier before atomic_inc(&urb->use_count) in
usb_hcd_submit_urb().

CPU0 (acm_disconnect)             CPU1 (acm_port_activate)
usb_poison_urbs()
  usb_block_urb(urb)
                                  usb_submit_urb(urb)
                                    urb->ep =3D ep
                                    atomic_inc(&urb->use_count)
                                    hcd->driver->urb_enqueue(urb)
  usb_hcd_unlink_urbs()
    sees urb->ep =3D=3D NULL  <-- skips unlink
    (loop 2 finds nothing)
  usb_stop_urbs()
    sees urb->ep !=3D NULL
    usb_wait_urb_idle(urb)  <-- hangs indefinitely

On xen-hcd and oxu210hp-hcd, neither checks urb->reject during enqueue nor
uses ep->urb_list.  If CPU0 observes urb->ep =3D=3D NULL in this loop and s=
kips
usb_hcd_unlink_urb(), then sees urb->ep !=3D NULL in usb_stop_urbs(), it
hangs indefinitely waiting for an URB that was never unlinked.  Loading
ep =3D READ_ONCE(urb->ep) once, passing ep into usb_urb_on_ep_queue(), and
ordering the urb->ep store before atomic_inc(&urb->use_count) in
usb_submit_urb() avoids both the double-read and the visibility race.

> +	for (i =3D 0; i < count; i++) {
> +		struct urb *victim =3D usb_hcd_last_urb_to_unlink(urbs, count);
> +
> +		if (!victim)
> +			break;

[ ... ]

> +		if (usb_hcd_unlink_urb(victim, status) =3D=3D -EIDRM &&
> +		    usb_urb_on_ep_queue(victim))
> +			usb_wait_urb_idle(victim);
> +	}

[Severity: Medium]
Can this loop exhaust all count passes on a single URB and hang
usb_stop_urbs() on renesas_usbhs?

In drivers/usb/renesas_usbhs/mod_host.c, usbhsh_urb_enqueue() links URBs
onto ep->urb_list via usb_hcd_link_urb_to_ep(), so they are handled by
this loop, but usbhsh_urb_dequeue() never calls usb_hcd_check_unlink_urb()
and returns 0 when urb->hcpriv (ureq) is NULL.

During normal completion in usbhsh_queue_done(), usbhsh_ureq_free() clears
urb->hcpriv before usb_hcd_unlink_urb_from_ep() removes the URB from
ep->urb_list.  If usb_hcd_unlink_urb() hits that window, usbhsh_urb_dequeue=
()
returns 0, which usb_hcd_unlink_urb() turns into -EINPROGRESS.  Since that
is not -EIDRM, usb_hcd_unlink_urbs() does not wait, leaving victim at the
tail of ep->urb_list with urb->unlinked =3D=3D 0.  Every remaining pass pic=
ks
the same victim without unlinking the other URBs in urbs[], so
usb_stop_urbs() then hangs indefinitely in usb_wait_urb_idle().

Waiting whenever victim remains on ep->urb_list with !victim->unlinked,
rather than special-casing -EIDRM, avoids burning the loop budget on one
URB.

> diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
> index ec302a61c3090..39544a5335618 100644
> --- a/drivers/usb/core/urb.c
> +++ b/drivers/usb/core/urb.c

[ ... ]

> @@ -815,6 +816,90 @@ void usb_block_urb(struct urb *urb)

[ ... ]

> +	for (i =3D 0; i < count; i++) {
> +		struct urb *urb =3D urbs[i];
> +
> +		if (urb && urb->dev && urb->ep)
> +			usb_wait_urb_idle(urb);
> +	}

[Severity: Medium]
Can gating usb_wait_urb_idle() on urb->dev && urb->ep let usb_kill_urbs()
and usb_poison_urbs() return while an URB is still active?

Unlike usb_kill_urb(), which checks urb->dev && urb->ep once before
unlinking and then waits unconditionally, usb_stop_urbs() checks them after
usb_hcd_unlink_urbs() has already started giveback.  In
__usb_hcd_giveback_urb(), urb->complete(urb) runs before
atomic_dec(&urb->use_count), so if a completion handler sets urb->dev =3D N=
ULL
before returning (as ctrl_complete() in drivers/usb/misc/usbtest.c does),
usb_stop_urbs() skips usb_wait_urb_idle() while the handler is still
running on another CPU.

On weakly ordered architectures during a concurrent first submission,
usb_stop_urbs() can also see urb->ep =3D=3D NULL while urb->use_count > 0 a=
nd
return while usb_hcd_submit_urb() is still running DMA mapping or
unmapping.  Callers that free the URB or its buffers on return risk a
use-after-free or DMA-after-free.

Since usb_wait_urb_idle() only checks urb->use_count =3D=3D 0 and returns
immediately for unsubmitted URBs, checking only if (urb) avoids both
premature returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222175732.5849=
6-1-ms1qaz@gmail.com?part=3D2
