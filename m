Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084141;
	b=2Sjthv0rtlzDM+jfG3l9cnekXodS0Ad32zqngkn5nblrPW5ymWEWEWZrHIU+hJmIN5uI
	 oEG5dNJ5YqAlYLlSEwq+FFb94xbB7VrCaWgwMuasT0ReNdlQ2R+TPAaROc7+Ua5Ocr2QH
	 54j353px4ZYSn8dupjgLVwbwem+6TvGoFLfwc7h7lxPw3vBJEewPAnIx5EFF76nsjWYpb
	 w87x/b+vOUz7Qk2RXcEszqf7lhStMkMoz9izLSvIYQ6eqmaS4K0fDq2F0Wuzv0UyKYvXd
	 vqvTqc9ECW7zGQW6IqNNaYTwygiB1FHfj0+odA16Je1MoSVligYgOAmh9acA/MoDmuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xPzeG9FAOY960wKsrn7NbjijCu2lWbtqZrk72GzTnkA=;
	b=pIGraNisdkbCN7uVqig7CDVoo//4ts9Mn/1YzBbvUQpYNpImYPaOIRshx2wxEy9Qjgex
	 UoZqhKjhEQf+WSA0WmbUKTQUkHZuncoBhpKZQUl4DZkbs8UElCSina/iCdAR55HtpGUO+
	 pfqztsshCj06LeXlAacd9eYjtsHIBcmfalEvCh+7OJCfpyWEGct8Oh3y3DuCXrEOJqLuI
	 NsmnBuv/9voat4qzdeSPM/XSqy9KU6Wk+WkfI0bsRdKsgN156N4hKYKQu3Cr4vTZOhUj3
	 5D0oehioBN0snH61PIxmDGLWj18hDra8BPpHCR2PsI9UvgNkgeolqWYLfiM6Tq3L5MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UI9jomSk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC011606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 14:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UI9jomSk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FF81F01565;
	Sat, 12 Dec 2026 14:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084140;
	bh=xPzeG9FAOY960wKsrn7NbjijCu2lWbtqZrk72GzTnkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UI9jomSkQGTVA1EBembbi2A0kTX5Q2IeuEhWtIFgSbnZG3MMhxVQFCoiK85S8KLxY
	 CGvtsGehdZdljLaKlQKq84BZIBKyqAPkf4oSh+DbWVCq3m3PPAwF4hKq2JsTGd2PTr
	 0MgH/DwoJDEDa/iCBP2t9sNbPhMYZ6Rv9wAUOcr2r4msfISbg4UvltrdzFRWVqOrcD
	 2jXKrucsMr8UvADVkj4l3ljMGhNMx7TwYmqyjGomkigULtbVIyzKrik+E3orqugfdH
	 0asPfBRGYOHWjYyQeSVmQQ5qwhNWhh7Lxr8Q5hGAeoolYoYot21MWFnzcf0MOoNaMs
	 nv60v3bNaBPUA==
Message-ID: <sashiko-outbox-265620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/4] usbip: tighten ISO descriptor checks and
 pad_iso error handling
Reply-To: sashiko-reviews@lists.linux.dev
To: faycalbaklouti <uugzozefng@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179705376184.2692759.18314132770948104007@proton.me>
References: <179705376184.2692759.3157093445238577862@proton.me>
 <179705376184.2692759.18314132770948104007@proton.me>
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
Date: Sat, 12 Dec 2026 14:02:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usbip: missing mandatory Signed-off-by trailer in commit
  message
- [Low] usbip: commit message cites impossible 513-packet usbfs ISO URB
--

commit d5cde3da157668cff5846a88dc0f71d7634d1a4d
Author: faycalbaklouti <uugzozefng@proton.me>

> usbip: tighten ISO descriptor checks and pad_iso error handling
>
> Five ISO handling gaps remain after:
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

[Severity: Low]
Is the 513-packet usbfs example accurate?  In drivers/usb/core/devio.c,
proc_do_submiturb() rejects ISO URBs with uurb->number_of_packets > 128
with -EINVAL and caps each packet at 98304 bytes, so a usbfs URB cannot
overflow a 32-bit total_length.

The u64 accumulator still applies to kernel-driver ISO URBs up to
USBIP_MAX_ISO_PACKETS or crafted CMD_SUBMIT packets, so the example in
the commit message should be updated accordingly.

> 2. usbip_pad_iso() runs on ISO OUT completions as well as ISO IN, so a
>    partial ISO OUT completion runs memmove() inside the caller's
>    outgoing transfer_buffer. It also skips packet 0 when packet 0 has a
>    non-zero offset.
> 3. On USBIP_STUB and USBIP_VUDC CMD_SUBMIT requests, actual_length is 0
>    and usbip_pad_iso() does not run, leaving wire iso_frame_desc[]
>    offset and length unchecked against transfer_buffer_length (or
>    overlapping) before HCD DMA mapping.
> 4. Early -EPROTO exits in usbip_recv_iso() neither reset the TCP
>    connection nor clear urb->actual_length after usbip_recv_xbuff() has
>    already succeeded.
> 5. Error paths in usbip_recv_iso() call dev_err(&urb->dev->dev, ...),
>    which computes a non-NULL invalid pointer and crashes in
>    __dev_printk() on USBIP_VUDC where alloc_urb_from_cmd() leaves
>    urb->dev as NULL.
>
> Use a u64 accumulator and enforce monotonic, in-buffer descriptor ranges
> before writing urb->iso_frame_desc[] (advancing prev_end by off + len on
> CMD_SUBMIT where actual_length is 0, and by off + act on VHCI replies to
> match usbip_pad_iso()), require VHCI replies to match the submitted
> frame offsets and lengths, restrict usbip_pad_iso() to ISO IN URBs while
> failing the URB with -EPROTO on bounds errors, zero urb->actual_length
> on ISO receive failures, and guard all dev_err() calls against a NULL
> urb->dev.
>
> Found and fixed with an AI coding assistant.
>
> Fixes: c7af4c221878 ("usbip: vudc: Make usbip_common vudc-aware")
> Fixes: aabb5b833872 ("usbip: Fix error path of vhci_recv_ret_submit()")
> Fixes: 1897852293fa ("usb: usbip: fix integer overflow in usbip_recv_iso(=
)")
> Fixes: 591c1d972d8f ("usb: usbip: validate iso frame actual_length in usb=
ip_recv_iso()")
> Fixes: 74a2287209a8 ("usb: usbip: fix OOB read/write in usbip_pad_iso()")

[Severity: High]
This commit is missing a Signed-off-by trailer.  Per the Developer's
Certificate of Origin in Documentation/process/submitting-patches.rst,
patches cannot be merged upstream without a valid Signed-off-by from an
identifiable contributor or maintainer adopting the patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179705376184.269275=
9.3157093445238577862@proton.me?part=3D2
