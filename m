Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052331;
	b=JB6A/j9XCh/e3lZKsM9als4xWkqfmXTR6otYxFRV7Ewx/RF/oBzSDB6iK+6US3KlfZKx
	 K2LZqM2rU4TiYir4gwoIoTTIyevkZFOqWPCGL5BD1jt2/H5mwFPQENKwl6stRzSh1J+2Y
	 58Ff0e3k8gSr5DsrzZcNd2o9szA2oYz13lh0bJr4B2R115KlhdpeTD5eUNgxhN2EyVDa3
	 LkrqwXkPmvNT1FcV60ZRzrz9Z76HU1GXq/jw3BL1xl4bU1+Oba0EjxI5i5Tocrh4c+4Mz
	 a4547O4xGKaxddJlQbxAVU8cLTLJi5cNYV080ROkfQiebIIJf+UsB9SepOiSkDrLm0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052331;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aToX5FVbsjAzrHKHxnmvnjerYUR35/VO5jIvqXThgws=;
	b=ChAe0gxM0d6P/N6/jlUe+gafj7H+Iopqit9aptgBJwnFLdzW71NtTjtX5KKsCEoqRnbo
	 fH8vln1CDwKQ8qmNvb2ZKpXZ6GQMowD6UtP//XKTnQPnKBpQoQaWP5IpeLwaFgy8PO5Dl
	 +G+5vaynR3DNekVX49JmeizHP4xYotDCqTBf9G5lEyhtdBSaYpUby2PQVl49tR/1D9TZA
	 5FZGE/RVQtB2Q9dtL8dZ9PLwh+fTBiEshOnDD+PRDvag4CKn3Pel0ZW4QS7SUm5ZqJU6T
	 pBJEZ8PS9hImMWqNpriFT8h1hUy/Lk4NB83qXX4+bVimYEWTPGmOtBAZ49A4Tgoc6QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJeIQgXI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2698A606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 05:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJeIQgXI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59331F00936;
	Sat, 12 Dec 2026 05:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797052330;
	bh=aToX5FVbsjAzrHKHxnmvnjerYUR35/VO5jIvqXThgws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CJeIQgXIzaWG6Kvqd1SL7/7m8ekwCe4UWdeUoiHPB0szcg1i3Al5dZy3P+LTUVBHA
	 k5KK8fuyUYUXI6d1cqmI5YHwh+UmGQMMICDoAWuiHoQnT5YKFLaj24+oxaIy4Zh9wX
	 HSCgc1d1kjvbcKN26zRiNpErE8pOiOqUSWgq0XepSdjLdxc+GFOEEbCl4vRdkMdilI
	 8zMUDjL36QoZI2X3FF0Tvfe6VP1YrvnLIZiiOU/A/WKphkOOD35bjHwOh0CkXZAOe+
	 Wo+/rDoHYyjlwlG1QDAxzsUJObDH7z5jUdGquq8DijmoowAc6s4abCBrYDmRMFb806
	 JUzwqaq0t743A==
Message-ID: <sashiko-outbox-265055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/4] usbip: tighten ISO descriptor checks and
 pad_iso error handling
Reply-To: sashiko-reviews@lists.linux.dev
To: faycalbaklouti <uugzozefng@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179702178326.2144882.7518484581531716783@proton.me>
References: <179702178325.2144882.12541772547559263173@proton.me>
 <179702178326.2144882.7518484581531716783@proton.me>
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
Date: Sat, 12 Dec 2026 05:12:10 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] usbip: missing mandatory Signed-off-by trailer in commit
  message
- [High] usbip: NULL pointer dereference in usbip_recv_iso() on
  USBIP_VUDC
- [High] usbip: usbip_recv_iso() uses act instead of len for prev_end on
  CMD_SUBMIT
- [Low] usbip: wrong Fixes trailer citing f55a3f02ab41 instead of
  aabb5b833872
--

commit b36ac350531986002173397d92e783a09cfc9e75
Author: faycalbaklouti <uugzozefng@proton.me>

> usbip: tighten ISO descriptor checks and pad_iso error handling
>
> Four ISO validation gaps remain after:
> - commit 1897852293fa ("usb: usbip: fix integer overflow in
>   usbip_recv_iso()")
> - commit 591c1d972d8f ("usb: usbip: validate iso frame actual_length in
>   usbip_recv_iso()")
> - commit 74a2287209a8 ("usb: usbip: fix OOB read/write in
>   usbip_pad_iso()"):
>
> 1. usbip_recv_iso() sums per-frame actual_length in a 32-bit u32 and
>    overwrites urb->iso_frame_desc[] on the client from the server reply.
>    On an 8 MiB ISO IN URB (valid via usbfs) with 513 packets, 512 frames
>    of 8 MiB plus one 64-byte frame pass the per-frame check and wrap u32
>    total_length modulo 2^32 to 64. usbip_pad_iso() then returns void on
>    bounds failure without setting urb->status, completing the URB with
>    status 0 and out-of-bounds frame descriptors.
> 2. usbip_pad_iso() runs on ISO OUT completions as well as ISO IN, so a
>    partial ISO OUT completion runs memmove() inside the caller's
>    outgoing transfer_buffer. It also skips packet 0 when packet 0 has a
>    non-zero offset.
> 3. On USBIP_STUB and USBIP_VUDC CMD_SUBMIT requests, actual_length is 0
>    and usbip_pad_iso() does not run, leaving wire iso_frame_desc[]
>    offset and length unchecked against transfer_buffer_length before HCD
>    DMA mapping.
> 4. Early -EPROTO exits in usbip_recv_iso() neither reset the TCP
>    connection nor clear urb->actual_length after usbip_recv_xbuff() has
>    already succeeded.
>
> Use a u64 accumulator and enforce monotonic, in-buffer descriptor ranges
> before writing urb->iso_frame_desc[], require VHCI replies to match the
> submitted frame offsets and lengths, restrict usbip_pad_iso() to ISO IN
> URBs while failing the URB with -EPROTO on bounds errors, and zero
> urb->actual_length on ISO receive failures.
>
> Found and fixed with an AI coding assistant.
>
> Fixes: 1897852293fa ("usb: usbip: fix integer overflow in usbip_recv_iso(=
)")
> Fixes: 591c1d972d8f ("usb: usbip: validate iso frame actual_length in usb=
ip_recv_iso()")
> Fixes: 74a2287209a8 ("usb: usbip: fix OOB read/write in usbip_pad_iso()")
> Fixes: f55a3f02ab41 ("usbip: clear actual_length after a failed receive")

[Severity: High]
This patch is missing a Signed-off-by trailer, which is required by the
kernel's Developer's Certificate of Origin before it can be merged.

[Severity: Low]
The last Fixes tag cites f55a3f02ab41 ("usbip: clear actual_length after a
failed receive"), which only updated the usbip_recv_xbuff() failure branch.
The usbip_recv_iso() error path in vhci_recv_ret_submit() was introduced by
aabb5b833872 ("usbip: Fix error path of vhci_recv_ret_submit()"), so should
this instead be:

  Fixes: aabb5b833872 ("usbip: Fix error path of vhci_recv_ret_submit()")

> diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_c=
ommon.c
> index 1e648dbc6d07e..e6ea53c6e4191 100644
> --- a/drivers/usb/usbip/usbip_common.c
> +++ b/drivers/usb/usbip/usbip_common.c

[ ... ]

> +		} else {
> +			off =3D iso[i].offset;
> +			len =3D iso[i].length;
> +			act =3D iso[i].actual_length;
> +			if (off < prev_end ||
> +			    off > urb->transfer_buffer_length ||
> +			    len > urb->transfer_buffer_length - off ||
> +			    act > len) {
> +				dev_err(&urb->dev->dev,
> +					"recv iso: bad stub desc %d (off=3D%u len=3D%u act=3D%u prev=3D%u b=
uf=3D%u)\n",
> +					i, off, len, act, prev_end,
> +					urb->transfer_buffer_length);
> +				kfree(buff);
> +				ret =3D -EPROTO;
> +				goto err_event;
> +			}
>  		}

[Severity: High]
Can this dev_err() call cause a NULL pointer dereference on USBIP_VUDC?

On USBIP_VUDC, v_recv_cmd_submit() allocates the URB through
alloc_urb_from_cmd() -> usb_alloc_urb() and leaves urb->dev as NULL.  Becau=
se
struct device dev is at a non-zero offset within struct usb_device,
&urb->dev->dev evaluates to a non-NULL invalid address that __dev_printk()
immediately dereferences, causing an Oops in the tcp_rx kthread when a remo=
te
peer sends a malformed ISO descriptor.

Passing urb->dev ? &urb->dev->dev : NULL (or using pr_err() when urb->dev is
NULL) would avoid the fault.

> -		total_length +=3D urb->iso_frame_desc[i].actual_length;
> +		prev_end =3D off + act;
> +		total_length +=3D act;
>  	}

[Severity: High]
Does advancing prev_end by off + act still allow overlapping ISO descriptors
on USBIP_STUB and USBIP_VUDC?

On CMD_SUBMIT requests, urb->actual_length is 0, and the subsequent
total_length !=3D urb->actual_length check forces act to be 0 for every fra=
me.
That reduces prev_end =3D off + act to prev_end =3D off, so off < prev_end =
allows
up to USBIP_MAX_ISO_PACKETS identical overlapping [off, off + len) ranges.

On an EHCI-attached High-Speed ISO device, submitting overlapping
page-crossing frames with interval 1 makes itd_patch() increment itd->pg pa=
st
the 7-element hw_bufp[] and hw_bufp_hi[] arrays, overwriting itd->itd_dma
(and itd->itd_next on 32-bit hosts).  On ISO IN transfers across HCDs,
identical overlapping frames also cause stub_send_ret_submit() to send up to
USBIP_MAX_ISO_PACKETS copies of transfer_buffer over TCP.

The else branch should advance prev_end =3D off + len, which cannot overflow
u32 after the len <=3D urb->transfer_buffer_length - off check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179702178325.214488=
2.12541772547559263173@proton.me?part=3D2
