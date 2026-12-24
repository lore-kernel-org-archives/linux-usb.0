Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124043;
	b=4xuLh+8ChiAyds4wUf/QkDUDhJFJfY192gjpYH0SfoLg/iq+wXT1KTSRT5ffYPLZ1GsE
	 OZ3bf91KNp0TZMcbJV3+OhWEaNSRiXk+wAM5vJt1N/IH2NFruwJRIEsclZAb9Pa27hhKW
	 A0lNJKm1acBxBxe8y6uPeGDHy/pZyY/FiWOo1feDQQzjh1AnWcPNXCFNob+5g9P+EVfGg
	 8aPudvw9IhM9OxzQF+ImczMdxCmhcTcObzMwdHFs8sPw40iBwNm5G2mXl0Pd93W6dRxHH
	 mIE5EbkR3B3dJ1EvS5+MsjJ/Tqdvo+mAyGlUOmiNrAIudQfchDv0ulJ3fbqSslrZ0RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124043;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tBWbcQaFFFXUgKOPlgc0SBRMqtN4hQBoogZy85xoZAA=;
	b=u/j3wv/KUHfxjGNpRL+K0tGhx7lxdkoNX3Iwk2LO8ekns9u3u7mTfk3OH8wxjIQ4ZgmQ
	 1ub8/XWk15WwCN3V/ngCATfo8WrXRDFYPfl5ZpWUz6D+piuQOvZsrLuygxvMgT/inu2jR
	 3XmFWz4l4ctpcCwXoTXeVS0IUug5j7/IgJrGIZEB76emp650eegvtY9+5XX6iCZNMZGhg
	 OIzuhGIFxDwU6FKK/Ue8kggG2kaQZAi0ux9CSMLFasXaf5MoWdpZHgkLf8dLqpAajn54R
	 +rGSyf547Xl/b/xM5R7L0InXwC96ywSgujU2oKfzWjPauOThb3GxB0F3bGxei6vDLVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM5Svs06;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF55C606A31F
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 14:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM5Svs06
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84DD01F000D9;
	Thu, 24 Dec 2026 14:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798124043;
	bh=tBWbcQaFFFXUgKOPlgc0SBRMqtN4hQBoogZy85xoZAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fM5Svs06Xvl2+IV/P5kloqHKuXcYZUNfQ178yuA7mU2zuMu3ZWBkiJfDYLHKu8J0d
	 W8d3XOWPO2uUYgmzuONogT9pXNx/9wmq3vLAic6Ju/7xuNuZ2AGbUtsZCa9Z4l2PeB
	 brjPPJIfGIPNRePtrCrW5xIpVVn8/bmulKGENyZl1XoAKJFRbscb9K9dmdwKe5H/3r
	 1pcRnfh+5lWrU0ArZnjC6makru08UszLSb93YKVY0lyohWqJRI8yr4zTe0lvWCQiba
	 6l91espjYKceClGh5Mmj/LCSxbULg/gXYQtsMOyIziVVP5k0xjFcUHVwZX9ZeEt4EH
	 dG3nFQVRnIbfg==
Message-ID: <sashiko-outbox-287452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_printer: return the request to the free
 list on disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261224144037.1312-1-zeroxjacks@gmail.com>
References: <20261224144037.1312-1-zeroxjacks@gmail.com>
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
Date: Thu, 24 Dec 2026 14:54:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: gadget: f_printer: list_add() in printer_write() races
  with unbind
- [Medium] usb: gadget: f_printer: stale tx_reqs entry causes cross-UDC
  type confusion
- [Medium] usb: gadget: f_printer: printer_write() misses tx_wait wakeup
  on requeue
--

commit 8a605122bc8cd5a9005790c941be814e51763e8b
Author: Ibrahim Zain <zeroxjacks@gmail.com>

usb: gadget: f_printer: return the request to the free list on disable

This commit reinserts the detached usb_request back onto dev->tx_reqs in
printer_write() when dev->interface < 0 after copy_from_user(), before
jumping to out_disabled.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 0fa632d5bc948..0d1d1bc32969b 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -685,8 +685,10 @@ printer_write(struct file *fd, const char __user *bu=
f, size_t len, loff_t *ptr)
>  			return -EAGAIN;
>  		}
> =20
> -		if (dev->interface < 0)
> +		if (dev->interface < 0) {
> +			list_add(&req->list, &dev->tx_reqs);
>  			goto out_disabled;
> +		}

[Severity: High]
Can this list_add() corrupt dev->tx_reqs or cause a use-after-free when
the gadget unbinds?

During unbind, usb_remove_function() calls printer_func_disable() to set
dev->interface =3D -1 and immediately calls printer_func_unbind(), which
drains and frees dev->tx_reqs without holding dev->lock or
dev->lock_printer_io.

CPU0                              CPU1
printer_write()                   usb_remove_function()
  list_del_init(&req0->list)        printer_func_disable()
  copy_from_user(...)                 dev->interface =3D -1
                                    printer_func_unbind()
                                      req1 =3D dev->tx_reqs.next
  spin_lock_irqsave(&dev->lock)
  if (dev->interface < 0)
    list_add(&req0->list, ...)
      next =3D tx_reqs.next /* req1 */
                                      list_del(&req1->list)
                                      printer_req_free(ep, req1)
      next->prev =3D &req0->list  <-- use-after-free write

The commit message notes that printer_func_unbind() does not take
dev->lock, but claims this interleaving can only leak the request; in
fact it can corrupt the list, write into freed slab memory, or double
free req1.

[Severity: Medium]
What happens if this list_add() runs after printer_func_unbind() finishes
draining dev->tx_reqs and the configfs gadget is later rebound to a
different UDC?

purge_configs_funcs() keeps the same struct printer_dev for reuse.  On
rebind, printer_func_bind() overwrites dev->in_ep with the new UDC's
endpoint and appends new requests to dev->tx_reqs without clearing any
stale entry.

A later printer_write() or printer_func_unbind() then passes the old UDC's
usb_request to the new UDC's usb_ep_queue() or usb_ep_free_request().

Because UDC drivers downcast struct usb_request via container_of() to
their own wrapper struct (as in dummy_free_request()), this causes type
confusion, out-of-bounds heap access, and an invalid kfree().

[Severity: Medium]
Should this branch also call wake_up_interruptible(&dev->tx_wait) after
reinserting req?

printer_poll() drops dev->lock and dev->lock_printer_io before calling
poll_wait() and checking list_empty(&dev->tx_reqs).  When q_len is 1, a
concurrent printer_write() empties dev->tx_reqs during copy_from_user(),
so poll() sleeps on dev->tx_wait.

If printer_reset_interface() runs while dev->tx_reqs_active is empty,
neither tx_complete() nor printer_reset_interface() wakes dev->tx_wait.
Returning req here without waking dev->tx_wait leaves the poller blocked
indefinitely even after the interface is re-enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224144037.1312=
-1-zeroxjacks@gmail.com?part=3D1
