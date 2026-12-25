Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231553;
	b=Zmv7S545znIGaLRlX1Af2ndCAKaw7iuWAAhrDKgw0QllpAVImh28qUZ3NH/y4VCnCW+b
	 TiWVVjzL8reLII6oImcXFrqlcghi5vZZw9wa4jfw/rQsl0qI89OcFxhCV/IN97l9zWhxD
	 61MYzqKIJdnP3gW8fu97hU0S/4nzgXmKLWkg/XQQt8u+YuMIrZQbYIT+169zd0/lcTHKC
	 qn9De+xxBTNrbiMfCRFLXm8gLo8COr/UyS78/uqi27qEVm8B5YDMeCNFc3LqT8p2CaCHu
	 alQrkjXsn6uKSrjC3JB67mVfwQ1M9CFMd6CyS6cqRGG4FEuk4LRHkjXLmuJTlO2Pv9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TUukgw6TFHPiaD+kDHRcTpyUxygczweZeOf626h0GSg=;
	b=gA/P+qPB/zcpEZqt4bEjC6hKCP+bFBSDtxzknA0H/kjZvDsw3+3JvmIvED/ZN0jq5SgT
	 nKVDgBdW3lf+1ZoIzuMYl+PO2LdpQTgAp4nAvJREiQEexLSMS521nyu9a5kPWFpma9dZy
	 kWGTFJabhMaO871Cjmx/7OD/VLgOoIG0Dq19upS+5v1+bhMuyHykhHlRTKWQdl3sdE8Wy
	 zm6OkA7f8r0NcTm+O5e1Dr/nF1gM28TbQXTHXqP2vuNTpANoKdTX8odfj0HM1LtRzO/wW
	 mVupkiJKe1oOPq/BKZoc5p6XOKheaEAk8kx7inRHYiWtYcqi2aU7XczWtiFKpK91RYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6oaCmy9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3F5606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6oaCmy9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3AFA1F000D9;
	Fri, 25 Dec 2026 20:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798231553;
	bh=TUukgw6TFHPiaD+kDHRcTpyUxygczweZeOf626h0GSg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d6oaCmy9aMckuz2WNseAPTV/wwPX4bxcYU10jqqwzwG20Br98PojVcrxMjSVZhl3S
	 wdHMNM46OID//PjqhekWjJi7dCoKjYGwGPOTZ4gf3sBpOjPS6IbrgzaI4e9WIaFME7
	 tO++MFNZumf35LMES401eJyDKHqfaUXFOFebpqnraxJKw631yYlE+gkgRmeLDhz/T9
	 WAQE+V3aakAblzYrET+ibT/M6aY+AKLhuqYfnVq7QAldyf8Csb5hCpuwwruqUReMRD
	 /5S6pLyrKigwAcyL1fLQpPpN6jBJ/iDG4YQDKQDeZrpGLwetikISherE+murHC6XyI
	 LwGwEdTdcivGA==
Message-ID: <sashiko-outbox-288449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/4] usb: gadget: f_printer: return the read request
 to the free list on disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798230761.1558-3-zeroxjacks@gmail.com>
References: <1798228699.3530-1-zeroxjacks@gmail.com>
 <1798230761.5755-1-zeroxjacks@gmail.com>
 <1798230761.1558-3-zeroxjacks@gmail.com>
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
Date: Fri, 25 Dec 2026 20:45:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: gadget: f_printer: set_interface() setup_rx_reqs()
  corrupts RX lists
- [Medium] usb: gadget: f_printer: misordered interface state writes in
  set_interface()
--

commit 73dc7d2531f2539781b409ce6ecce40a0edcca10
Author: Ibrahim Zein <zeroxjacks@gmail.com>

usb: gadget: f_printer: return the read request to the free list on disable

This commit returns current_rx_req to dev->rx_reqs in printer_read() when
dev->interface becomes negative while dev->lock is dropped for
copy_to_user(), instead of jumping to out_disabled and leaving the request
unlinked.

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index ffcd705629fda..9a730035a6a19 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -550,8 +550,17 @@ printer_read(struct file *fd, char __user *buf, size=
_t len, loff_t *ptr)
>  			return -EAGAIN;
>  		}
> =20
> -		if (dev->interface < 0)
> -			goto out_disabled;
> +		/*
> +		 * The interface went away while the lock was dropped for the
> +		 * copy, so current_rx_req is on no list.  Hand it back for
> +		 * unbind to free, the way printer_write() does.
> +		 */
> +		if (dev->interface < 0) {
> +			list_add(&current_rx_req->list, &dev->rx_reqs);
> +			spin_unlock_irqrestore(&dev->lock, flags);
> +			mutex_unlock(&dev->lock_printer_io);
> +			return -ENODEV;
> +		}

[Severity: High]
Can current_rx_req already be on dev->rx_reqs_active when list_add() runs
here, corrupting both RX lists?

Commit "usb: gadget: f_printer: keep the io requests reachable across
disable" added a setup_rx_reqs() call in set_interface() without
dev->lock_printer_io after publishing dev->interface >=3D 0.  setup_rx_reqs=
()
drops dev->lock across usb_ep_queue() and relies on list_empty(&req->list).

CPU0 (set_interface)              CPU1 (printer_read)
setup_rx_reqs()
  list_del_init(&req->list)
  spin_unlock(&dev->lock)
  usb_ep_queue(..., req, ...)
  <rx_complete() puts req on
   dev->rx_buffers>
                                  spin_lock_irqsave(&dev->lock, ...)
                                  list_del_init(&req->list)
                                  current_rx_req =3D req
                                  spin_unlock_irqrestore(...)
                                  copy_to_user(...)
  spin_lock(&dev->lock)
  if (list_empty(&req->list))
    list_add(&req->list,
             &dev->rx_reqs_active)
                                  spin_lock_irqsave(&dev->lock, ...)
                                  list_add(&current_rx_req->list,
                                           &dev->rx_reqs)  <-- double add

Adding an already-linked request cross-links dev->rx_reqs_active and
dev->rx_reqs, causing list corruption and use-after-free when
printer_func_unbind() frees requests still on dev->rx_reqs_active.

A concurrent setup_rx_reqs() from printer_read() or printer_poll() can hit
the same race if rx_complete() returns req to dev->rx_reqs while
set_interface() has dev->lock dropped.

Adding req to dev->rx_reqs_active before dropping dev->lock and using
list_move(&req->list, &dev->rx_reqs) on usb_ep_queue() failure, matching
printer_write(), would eliminate the racy list_empty() check.

[Severity: Medium]
In set_interface(), can publishing dev->interface before clearing
dev->interface_gone cause a blocking printer_read() or printer_write() to
return -EAGAIN on host reconnect?

Commit "usb: gadget: f_printer: keep the io requests reachable across
disable" sets dev->interface before clearing dev->interface_gone, and does
both outside dev->lock right before acquiring dev->lock for setup_rx_reqs().

CPU0 (set_interface)              CPU1 (printer_read)
WRITE_ONCE(dev->interface, num)
                                  spin_lock_irqsave(&dev->lock, ...)
                                  /* dev->interface >=3D 0 */
                                  spin_unlock_irqrestore(...)
                                  wait_event_interruptible(...,
                                    READ_ONCE(dev->interface_gone))
                                    /* still true: wakes up */
                                  spin_lock_irqsave(&dev->lock, ...)
                                  /* dev->interface >=3D 0, no data */
                                  return -EAGAIN  <-- spurious EAGAIN
WRITE_ONCE(dev->interface_gone,
           false)

Because usb_ep_enable() sets ep->enabled =3D true without a lock or barrier,
publishing dev->interface outside dev->lock also lacks release ordering on
weakly ordered architectures, allowing concurrent readers or writers to see
dev->interface >=3D 0 before the enabled endpoint state.

Moving both updates inside the dev->lock critical section and clearing
dev->interface_gone before setting dev->interface would serialize them with
readers and establish the required ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798230761.5755-1-z=
eroxjacks@gmail.com?part=3D2
