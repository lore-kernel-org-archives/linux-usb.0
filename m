Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930489;
	b=eI4c7yPGcLt1/OZhRBjQHOwIBZ+cmNkBeiqwvRDmpx0ZF4mhFyCjc2DvsJsSkT7/lM1J
	 H9tTN6PRSo8g7MN6+Bp6XnsRsasSpVD1pSopg9ofi4WQRtSQebxnLW3VTQ6862AdseQFQ
	 ravUasSvYLmsgFQErHGG5B6J9hnpDkExGNmVPIf5KwOxykacv6tSkPEXU4euOUGE1AhFZ
	 BQsr2pKC14fD1Y+SRVJbhZyuVBcmvezbOebrQb6g4kE2CN29gSTCPoWLqbnQOxlze4lWx
	 oQJszpucYGO7sCfXVzhDksnXDC6S6P8f16IZeRrBIbs+dXWp1+FipSMCFShdjbw0FKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930489;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gl0wNUlKzqvK7jg0Fi5fb0coRVb22s9nEuuqE0gBjao=;
	b=O5MyLsPkjG4G2eR1KcuIm2XupLmJ9p4fVHm6DXtewmnD2nrVHHamA/NbdNtrx7RerY8R
	 +g5rw5ysYHT8F8vtiy9bg0YnO6gm23Z3I59eXEMWtZTcsjD7B+zj/hK5mR99llqCIKu3j
	 g5bfWJKME2rIAiKTAryNL5GxEgJQpvwS4Pds59sZmFtVB96n1JuyWiiGWbOR3grPX3zQZ
	 sA2j2SqCqzv3p9YDLpHSZukwMBZst7FlxiB0e6BSKQvC9kTdm1Z+BqakBASJJlggib/m+
	 pPRxxoqUOp/Dn30tQjG+0gRp1bsBwaFrqzq2mMCAMznIB1DJQPp84dFnnGuSHDAJLEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALShSs+w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01410606A336
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALShSs+w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8841F000D9;
	Tue, 22 Dec 2026 09:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930488;
	bh=Gl0wNUlKzqvK7jg0Fi5fb0coRVb22s9nEuuqE0gBjao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ALShSs+wR2J0ZHFf7c+OfJprB5LpShZPsuiiUBcTfBatAzDSck/zusy8BwK/q/f4o
	 7Lhzh0eqh1anX9AlWJ4fdCYFzBYbXgaeVIo+ce1+ju7N0lLTijfGXVmrAs7cFM1muI
	 2FyLgAqowEmhs2TERmpw2ntmv58wdRu+q9jct27SRjIBbJWM8QIaCpESJEpVPM5zEo
	 mE4bpWsg5ZEH/EJtPffT9y6Y7koJR8oZkDjd+jrflL1cg4vORPU5N9E3/C/UWxMJa6
	 U9rs3FKavvyMBwF7RPqVXkSqU1fXm8GHbQsMa0bIGVhhN5ZBY3k/JCr7I19vMAOJRD
	 pbhTvV9a2cpsg==
Message-ID: <sashiko-outbox-284045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_printer: fix cdev lifetime and rebind
 use-after-free
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261222085538.494-1-luob87709@gmail.com>
References: <20261222085538.494-1-luob87709@gmail.com>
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
Date: Tue, 22 Dec 2026 09:08:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: gadget: f_printer: stale current_rx_bytes/buf on unbind
  causes UAF/NULL
- [Low] usb: gadget: f_printer: inaccurate Fixes trailer 30adce93d5c4
--

commit 7e92b374608b66e447d9d59696ce7c24c9e562a0
Author: Bin Luo <luob87709@gmail.com>

> usb: gadget: f_printer: fix cdev lifetime and rebind use-after-free
>
> struct printer_dev embeds struct cdev printer_cdev directly and manages i=
ts
> lifetime via an independent dev->kref that is dropped in printer_close()
> (f_op->release) and gprinter_free().
>
> This violates two VFS/cdev lifetime invariants and causes deterministic
> use-after-free bugs:
>
> 1. Close after gadget removal (slab-use-after-free in cdev_put()):
>    When userspace holds /dev/g_printerN open while the gadget is unbound
>    and removed, gprinter_free() drops dev->kref from 2 to 1. On the final
>    close(fd), __fput() invokes printer_close() first, which drops
>    dev->kref to 0 and calls kfree(dev) -- freeing the embedded
>    dev->printer_cdev -- before __fput() subsequently calls cdev_put() on
>    that embedded cdev:
>
>      BUG: KASAN: slab-use-after-free in cdev_put+0x49/0x50
>      Read of size 8 at addr ffff88800f3ca290 by task fprinter_qa_tes/100
>      Call Trace:
>       cdev_put+0x49/0x50
>       __fput+0x718/0xa80
>       fput_close_sync+0xe2/0x190
>       __x64_sys_close+0x78/0xd0
>      Allocated by task 100:
>       gprinter_alloc+0x8f/0x850
>      Freed by task 100:
>       kfree+0x303/0x530
>       printer_close+0xff/0x170
>       __fput+0x35e/0xa80
>       __x64_sys_close+0x78/0xd0
>
>    Similarly, a concurrent chrdev_open() holds a reference on
>    printer_cdev.kobj without pinning dev->kref before printer_open() runs.
>
> 2. Rebinding while /dev/g_printerN is still open (live cdev_init()):
>    If the gadget is unbound and bound again while an existing file
>    descriptor still holds a reference to printer_cdev, printer_func_bind()
>    calls cdev_init(&dev->printer_cdev, ...) on the live cdev, resetting
>    its kobject refcount and list head and causing a refcount underflow /
>    use-after-free when the original fd is closed:
>
>      refcount_t: underflow; use-after-free.
>      WARNING: lib/refcount.c:37 at refcount_warn_saturate+0xad/0xe0
>
> Fix this by tying struct printer_dev lifetime to an embedded struct kobje=
ct
> set as the parent of a dynamically allocated struct cdev (via cdev_alloc()
> and cdev_set_parent() per bind):
>
> - cdev_add() pins &dev->kobj until cdev_dynamic_release() frees the cdev
>   after all open file descriptors have completed cdev_put(), guaranteeing
>   struct printer_dev outlives printer_close(), cdev_put(), and concurrent
>   chrdev_open() calls.
> - Each bind allocates a fresh struct cdev, so rebinding while an old file
>   descriptor remains open never reinitializes an in-use cdev.
> - Clear dev->current_rx_req to NULL after freeing it in
>   printer_func_unbind() to avoid a stale pointer on rebind.
>
> Fixes: e8d5f92b8d30 ("usb: gadget: function: printer: fix use-after-free =
in __lock_acquire")
> Fixes: 30adce93d5c4 ("usb: gadget: f_printer: take kref only for successf=
ul open")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

[Severity: Low]
Is the second Fixes: tag accurate?  Commit 30adce93d5c4 ("usb: gadget:
f_printer: take kref only for successful open") only moved kref_get() into
the successful-open branch to fix an -EBUSY leak; it did not introduce the
cdev lifetime or rebind bugs.

Commit b26394bd567e ("usb: gadget: f_printer: convert to new function
interface with backward compatibility") split allocation from bind/unbind so
struct printer_dev persists across rebind.  Should the second tag be:

  Fixes: b26394bd567e ("usb: gadget: f_printer: convert to new function int=
erface with backward compatibility")

> diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget=
/function/f_printer.c
> index 0fa632d5bc948..1f323d822f015 100644
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c

[ ... ]

> @@ -1469,8 +1482,10 @@ static void printer_func_unbind(struct usb_configu=
ration *c,
>  		printer_req_free(dev->in_ep, req);
>  	}
> =20
> -	if (dev->current_rx_req !=3D NULL)
> +	if (dev->current_rx_req) {
>  		printer_req_free(dev->out_ep, dev->current_rx_req);
> +		dev->current_rx_req =3D NULL;
> +	}

[Severity: High]
Should printer_func_unbind() also clear dev->current_rx_bytes and
dev->current_rx_buf here?

If printer_read() performed a partial read before unbind, those two fields
remain non-zero and point into the freed req->buf.  After rebind,
printer_read() sees non-zero current_rx_bytes and passes the dangling
current_rx_buf to copy_to_user(), causing a slab-use-after-free read.

Once the stale byte count is consumed, printer_read() calls
list_add(&current_rx_req->list, &dev->rx_reqs) with current_rx_req =3D=3D N=
ULL,
causing a NULL pointer dereference.  printer_poll() also falsely reports
EPOLLIN | EPOLLRDNORM while dev->current_rx_bytes is non-zero.

Resetting dev->current_rx_bytes =3D 0 and dev->current_rx_buf =3D NULL alon=
gside
dev->current_rx_req =3D NULL, as printer_soft_reset() does, would avoid thi=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222085538.494-=
1-luob87709@gmail.com?part=3D1
