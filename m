Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083226;
	b=f61ijw76ZWO/p5/OAzGckCUd8ggCxqUiaOJbu+mafAFAXgpOSfM9qcAFAld3zKxfqeoy
	 MYxmT9XJTMJ+ssAD8L+q8e1RY4SO0NOqzvSVJJRBFqp091jSS3XuxbcWW+4KmqlpiOP0j
	 BcLxIj6I6gkZ7mCV2FrwINY4qcVgcVZvGhUte8ikeBdVkSjuPO2HZ8+tDS3er3zzBpVDm
	 tLP1Eb9MaQ17CXh7SLZmO4l1tjfhZJDZGJk0JvjVdCSGAreON2ox74ouz7meDNZHuqVhN
	 DwMbG5beovnhIG8OSxtndkv9OQyh5xsBd0ISH9FmVDNICoKCO8k2dr+B2lxlPQnO8DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083226;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vA2FZr9EC9LDtwyi0DyqkkJVXHqHSRxRGXDQyNYJPpw=;
	b=nxBRS1j/Ld5SvmVLi9086fn8YmcPWaF7AEdXifokkMQyI/F8IHGiprm5+tQaBgO9UNkT
	 eomxAX6IE9PCc+Tn6R4G66TRY7ey7wKYjoNlkIli+86nmjh1m9wrcHAOJiA+mtrqvPNVa
	 KIXULCwcEKtbytEX8R7N2xRQOAYmCBKCWr7rBqUls7Pgy7THZSCbiJq27XSMmlZL/7W2M
	 EC1Sdd+c2M5L8GFWQdcXYdTTZmu6aeDy1dgoev9isRKlDVqIGsYqQ+AlPlpbQPMwR0cBP
	 CB+L6lgqgOAYHnYSGqYhCAAZUL0v5tFOf0gVk3kQt3a4mHpFyASy9UghYYgEEH+A/IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=e8QqdRWi;
	arc=none smtp.remote-ip=109.224.244.26
Received: from mail-24426.protonmail.ch (mail-24426.protonmail.ch [109.224.244.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC04A606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC04A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=e8QqdRWi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797083223; x=1797342423;
	bh=vA2FZr9EC9LDtwyi0DyqkkJVXHqHSRxRGXDQyNYJPpw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=e8QqdRWi8fKyjiCEzkH2Qrbyst3yeUNhNNqw9L4dE3uND4hQY17NVtHv+I6J2/ccr
	 BlrrjZx2vP4GpyrDf9mpWUbDOcc/2F+tRMlKDOy7SMu0xAeInfGqYKSCeJ4LdXuHsX
	 +XR+AL7JGfnBBtNHDFUxVe7M8fb74SkAKO5kOSeoipbViN+p4BCryyNBZQK1lleyEy
	 DaIeQSP6861svCdIxJLkkn33bp5TxNuq/weHzI/88UkWN8EH/gYzahg250dpF5AoVD
	 ZVU7NXBQBAEObFs2cse+8jRn8ps21gKN5+/2SkGwoSJYr5wZAV2tNRZJ2kzRW6wdos
	 6FyOs8vrvbNIw==
Date: Sat, 12 Dec 2026 05:36:40 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Ignat Korchagin <ignat.korchagin@gmail.com>, Suwan Kim <suwan.kim027@gmail.com>, Kelvin Mbogo <addcontent08@gmail.com>, Endre Kollar <taxy443@gmail.com>, Karol Kosik <karo9@interia.eu>, Igor Kotrasinski <i.kotrasinsk@samsung.com>, Krzysztof Opasiak <k.opasiak@samsung.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH v2 2/4] usbip: tighten ISO descriptor checks and pad_iso error handling
Message-ID: <179705376184.2692759.18314132770948104007@proton.me>
In-Reply-To: <179705376184.2692759.3157093445238577862@proton.me>
References: <179705376184.2692759.3157093445238577862@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 391ead7068de036e4a2b17f79a5d1d3d3257ac0c
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Five ISO handling gaps remain after:
- commit 1897852293fa ("usb: usbip: fix integer overflow in
  usbip_recv_iso()")
- commit 591c1d972d8f ("usb: usbip: validate iso frame actual_length in
  usbip_recv_iso()")
- commit 74a2287209a8 ("usb: usbip: fix OOB read/write in
  usbip_pad_iso()"):

1. usbip_recv_iso() sums per-frame actual_length in a 32-bit u32 and
   overwrites urb->iso_frame_desc[] on the client from the server reply.
   On an 8 MiB ISO IN URB (valid via usbfs) with 513 packets, 512 frames
   of 8 MiB plus one 64-byte frame pass the per-frame check and wrap u32
   total_length modulo 2^32 to 64. usbip_pad_iso() then returns void on
   bounds failure without setting urb->status, completing the URB with
   status 0 and out-of-bounds frame descriptors.
2. usbip_pad_iso() runs on ISO OUT completions as well as ISO IN, so a
   partial ISO OUT completion runs memmove() inside the caller's
   outgoing transfer_buffer. It also skips packet 0 when packet 0 has a
   non-zero offset.
3. On USBIP_STUB and USBIP_VUDC CMD_SUBMIT requests, actual_length is 0
   and usbip_pad_iso() does not run, leaving wire iso_frame_desc[]
   offset and length unchecked against transfer_buffer_length (or
   overlapping) before HCD DMA mapping.
4. Early -EPROTO exits in usbip_recv_iso() neither reset the TCP
   connection nor clear urb->actual_length after usbip_recv_xbuff() has
   already succeeded.
5. Error paths in usbip_recv_iso() call dev_err(&urb->dev->dev, ...),
   which computes a non-NULL invalid pointer and crashes in
   __dev_printk() on USBIP_VUDC where alloc_urb_from_cmd() leaves
   urb->dev as NULL.

Use a u64 accumulator and enforce monotonic, in-buffer descriptor ranges
before writing urb->iso_frame_desc[] (advancing prev_end by off + len on
CMD_SUBMIT where actual_length is 0, and by off + act on VHCI replies to
match usbip_pad_iso()), require VHCI replies to match the submitted
frame offsets and lengths, restrict usbip_pad_iso() to ISO IN URBs while
failing the URB with -EPROTO on bounds errors, zero urb->actual_length
on ISO receive failures, and guard all dev_err() calls against a NULL
urb->dev.

Found and fixed with an AI coding assistant.

Fixes: c7af4c221878 ("usbip: vudc: Make usbip_common vudc-aware")
Fixes: aabb5b833872 ("usbip: Fix error path of vhci_recv_ret_submit()")
Fixes: 1897852293fa ("usb: usbip: fix integer overflow in usbip_recv_iso()"=
)
Fixes: 591c1d972d8f ("usb: usbip: validate iso frame actual_length in usbip=
_recv_iso()")
Fixes: 74a2287209a8 ("usb: usbip: fix OOB read/write in usbip_pad_iso()")
---
Changes in v2:
- Guard all dev_err() calls in usbip_recv_iso() and usbip_pad_iso()
  with (urb->dev ? &urb->dev->dev : NULL) to avoid a NULL pointer
  dereference on USBIP_VUDC (caught by sashiko-bot).
- Advance prev_end =3D off + len in the USBIP_STUB / USBIP_VUDC branch of
  usbip_recv_iso() so repeated identical ISO ranges with actual_length 0
  are rejected (caught by sashiko-bot).
- Replace Fixes: f55a3f02ab41 with aabb5b833872 and add c7af4c221878.

Not signed off: I contribute anonymously, and the kernel requires a
known identity for Signed-off-by. If the fix is useful, please take it
over under your own name (see the cover letter).
This patch and email were prepared with an AI coding assistant.

 drivers/usb/usbip/usbip_common.c | 202 ++++++++++++++++++-------------
 drivers/usb/usbip/vhci_rx.c      |   1 +
 2 files changed, 120 insertions(+), 83 deletions(-)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_com=
mon.c
index 3a62c8dc5caa..2031327b130b 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -671,27 +671,29 @@ EXPORT_SYMBOL_GPL(usbip_alloc_iso_desc_pdu);
 /* some members of urb must be substituted before. */
 int usbip_recv_iso(struct usbip_device *ud, struct urb *urb)
 {
+=09struct device *dev =3D urb->dev ? &urb->dev->dev : NULL;
 =09void *buff;
 =09struct usbip_iso_packet_descriptor *iso;
 =09int np =3D urb->number_of_packets;
 =09int size;
 =09int i;
 =09int ret;
-=09u32 total_length =3D 0;
+=09u64 total_length =3D 0;
+=09u32 prev_end =3D 0;
=20
 =09if (!usb_pipeisoc(urb->pipe))
 =09=09return 0;
=20
 =09if (np <=3D 0 || np > USBIP_MAX_ISO_PACKETS) {
-=09=09dev_err(&urb->dev->dev,
-=09=09=09"recv iso: invalid number_of_packets %d\n", np);
+=09=09dev_err(dev, "recv iso: invalid number_of_packets %d\n", np);
 =09=09/*
 =09=09 * usbip_pack_ret_submit() already set urb->number_of_packets
 =09=09 * from the wire.  Zero it so processcompl() does not iterate
 =09=09 * OOB descriptors on the way out.
 =09=09 */
 =09=09urb->number_of_packets =3D 0;
-=09=09return -EPROTO;
+=09=09ret =3D -EPROTO;
+=09=09goto err_event;
 =09}
=20
 =09size =3D np * sizeof(*iso);
@@ -702,49 +704,84 @@ int usbip_recv_iso(struct usbip_device *ud, struct ur=
b *urb)
=20
 =09ret =3D usbip_recv(ud->tcp_socket, buff, size);
 =09if (ret !=3D size) {
-=09=09dev_err(&urb->dev->dev, "recv iso_frame_descriptor, %d\n",
-=09=09=09ret);
+=09=09dev_err(dev, "recv iso_frame_descriptor, %d\n", ret);
 =09=09kfree(buff);
-
-=09=09if (ud->side =3D=3D USBIP_STUB || ud->side =3D=3D USBIP_VUDC)
-=09=09=09usbip_event_add(ud, SDEV_EVENT_ERROR_TCP);
-=09=09else
-=09=09=09usbip_event_add(ud, VDEV_EVENT_ERROR_TCP);
-
-=09=09return -EPIPE;
+=09=09ret =3D -EPIPE;
+=09=09goto err_event;
 =09}
=20
-=09iso =3D (struct usbip_iso_packet_descriptor *) buff;
+=09iso =3D (struct usbip_iso_packet_descriptor *)buff;
 =09for (i =3D 0; i < np; i++) {
+=09=09u32 off, len, act;
+
 =09=09usbip_iso_packet_correct_endian(&iso[i], 0);
-=09=09usbip_pack_iso(&iso[i], &urb->iso_frame_desc[i], 0);
-=09=09if (urb->iso_frame_desc[i].actual_length >
-=09=09=09=09(unsigned int)urb->transfer_buffer_length) {
-=09=09=09dev_err(&urb->dev->dev,
-=09=09=09=09"recv iso: frame actual_length %u exceeds buffer %d\n",
-=09=09=09=09urb->iso_frame_desc[i].actual_length,
-=09=09=09=09urb->transfer_buffer_length);
-=09=09=09kfree(buff);
-=09=09=09return -EPROTO;
+=09=09if (ud->side =3D=3D USBIP_VHCI) {
+=09=09=09off =3D urb->iso_frame_desc[i].offset;
+=09=09=09len =3D urb->iso_frame_desc[i].length;
+=09=09=09act =3D iso[i].actual_length;
+=09=09=09if (iso[i].offset !=3D off || iso[i].length !=3D len ||
+=09=09=09    act > len || off < prev_end ||
+=09=09=09    off > urb->transfer_buffer_length ||
+=09=09=09    act > urb->transfer_buffer_length - off) {
+=09=09=09=09dev_err(dev,
+=09=09=09=09=09"recv iso: bad vhci desc %d (off=3D%u len=3D%u act=3D%u pre=
v=3D%u buf=3D%u)\n",
+=09=09=09=09=09i, iso[i].offset, iso[i].length, act,
+=09=09=09=09=09prev_end, urb->transfer_buffer_length);
+=09=09=09=09kfree(buff);
+=09=09=09=09ret =3D -EPROTO;
+=09=09=09=09goto err_event;
+=09=09=09}
+=09=09=09prev_end =3D off + act;
+=09=09} else {
+=09=09=09off =3D iso[i].offset;
+=09=09=09len =3D iso[i].length;
+=09=09=09act =3D iso[i].actual_length;
+=09=09=09if (off < prev_end ||
+=09=09=09    off > urb->transfer_buffer_length ||
+=09=09=09    len > urb->transfer_buffer_length - off ||
+=09=09=09    act > len) {
+=09=09=09=09dev_err(dev,
+=09=09=09=09=09"recv iso: bad desc %d (off=3D%u len=3D%u act=3D%u prev=3D%=
u buf=3D%u)\n",
+=09=09=09=09=09i, off, len, act, prev_end,
+=09=09=09=09=09urb->transfer_buffer_length);
+=09=09=09=09kfree(buff);
+=09=09=09=09ret =3D -EPROTO;
+=09=09=09=09goto err_event;
+=09=09=09}
+=09=09=09prev_end =3D off + len;
 =09=09}
-=09=09total_length +=3D urb->iso_frame_desc[i].actual_length;
+=09=09total_length +=3D act;
 =09}
=20
-=09kfree(buff);
-
-=09if (total_length !=3D (u32)urb->actual_length) {
-=09=09dev_err(&urb->dev->dev,
-=09=09=09"total length of iso packets %u not equal to actual length of buf=
fer %d\n",
+=09if (total_length !=3D urb->actual_length) {
+=09=09dev_err(dev,
+=09=09=09"total length of iso packets %llu not equal to actual length of b=
uffer %u\n",
 =09=09=09total_length, urb->actual_length);
+=09=09kfree(buff);
+=09=09ret =3D -EPIPE;
+=09=09goto err_event;
+=09}
=20
-=09=09if (ud->side =3D=3D USBIP_STUB || ud->side =3D=3D USBIP_VUDC)
-=09=09=09usbip_event_add(ud, SDEV_EVENT_ERROR_TCP);
-=09=09else
-=09=09=09usbip_event_add(ud, VDEV_EVENT_ERROR_TCP);
-
-=09=09return -EPIPE;
+=09for (i =3D 0; i < np; i++) {
+=09=09if (ud->side =3D=3D USBIP_VHCI) {
+=09=09=09urb->iso_frame_desc[i].status =3D iso[i].status;
+=09=09=09urb->iso_frame_desc[i].actual_length =3D
+=09=09=09=09iso[i].actual_length;
+=09=09} else {
+=09=09=09usbip_pack_iso(&iso[i], &urb->iso_frame_desc[i], 0);
+=09=09}
 =09}
=20
+=09kfree(buff);
+=09return ret;
+
+err_event:
+=09urb->actual_length =3D 0;
+=09if (ud->side =3D=3D USBIP_STUB || ud->side =3D=3D USBIP_VUDC)
+=09=09usbip_event_add(ud, SDEV_EVENT_ERROR_TCP);
+=09else
+=09=09usbip_event_add(ud, VDEV_EVENT_ERROR_TCP);
+
 =09return ret;
 }
 EXPORT_SYMBOL_GPL(usbip_recv_iso);
@@ -760,67 +797,66 @@ void usbip_pad_iso(struct usbip_device *ud, struct ur=
b *urb)
 {
 =09int np =3D urb->number_of_packets;
 =09int i;
-=09int actualoffset =3D urb->actual_length;
+=09u32 actualoffset =3D urb->actual_length;
+=09u32 prev_end =3D 0;
+=09u64 total =3D 0;
=20
-=09if (!usb_pipeisoc(urb->pipe))
+=09if (!usb_pipeisoc(urb->pipe) || !usb_pipein(urb->pipe))
 =09=09return;
=20
 =09/* if no packets or length of data is 0, then nothing to unpack */
-=09if (np =3D=3D 0 || urb->actual_length =3D=3D 0)
+=09if (np <=3D 0 || urb->actual_length =3D=3D 0)
 =09=09return;
=20
-=09/*
-=09 * if actual_length is transfer_buffer_length then no padding is
-=09 * present.
-=09 */
-=09if (urb->actual_length =3D=3D urb->transfer_buffer_length)
+=09if (!urb->transfer_buffer ||
+=09    urb->actual_length > urb->transfer_buffer_length) {
+=09=09urb->actual_length =3D 0;
+=09=09urb->status =3D -EPROTO;
+=09=09usbip_event_add(ud, VDEV_EVENT_ERROR_TCP);
 =09=09return;
+=09}
=20
-=09/*
-=09 * loop over all packets from last to first (to prevent overwriting
-=09 * memory when padding) and move them into the proper place
-=09 */
-=09for (i =3D np-1; i > 0; i--) {
-=09=09actualoffset -=3D urb->iso_frame_desc[i].actual_length;
-
-=09=09/*
-=09=09 * Validate source range: actualoffset can go negative
-=09=09 * via crafted actual_length values from the wire.
-=09=09 */
-=09=09if (actualoffset < 0 ||
-=09=09    (unsigned int)actualoffset >
-=09=09=09=09(unsigned int)urb->transfer_buffer_length ||
-=09=09    urb->iso_frame_desc[i].actual_length >
-=09=09=09=09(unsigned int)urb->transfer_buffer_length -
-=09=09=09=09(unsigned int)actualoffset) {
-=09=09=09dev_err(&urb->dev->dev,
-=09=09=09=09"pad_iso: bad src off=3D%d len=3D%u bufsz=3D%d\n",
-=09=09=09=09actualoffset,
-=09=09=09=09urb->iso_frame_desc[i].actual_length,
+=09for (i =3D 0; i < np; i++) {
+=09=09u32 off =3D urb->iso_frame_desc[i].offset;
+=09=09u32 len =3D urb->iso_frame_desc[i].actual_length;
+
+=09=09if (off < prev_end || off > urb->transfer_buffer_length ||
+=09=09    len > urb->transfer_buffer_length - off) {
+=09=09=09dev_err(urb->dev ? &urb->dev->dev : NULL,
+=09=09=09=09"pad_iso: bad bounds %d (off=3D%u len=3D%u prev=3D%u buf=3D%u)=
\n",
+=09=09=09=09i, off, len, prev_end,
 =09=09=09=09urb->transfer_buffer_length);
+=09=09=09urb->actual_length =3D 0;
+=09=09=09urb->status =3D -EPROTO;
+=09=09=09usbip_event_add(ud, VDEV_EVENT_ERROR_TCP);
 =09=09=09return;
 =09=09}
+=09=09prev_end =3D off + len;
+=09=09total +=3D len;
+=09}
=20
-=09=09/*
-=09=09 * Validate destination range: iso_frame_desc[i].offset
-=09=09 * is wire-supplied and must not exceed the buffer.
-=09=09 */
-=09=09if (urb->iso_frame_desc[i].offset >
-=09=09=09=09(unsigned int)urb->transfer_buffer_length ||
-=09=09    urb->iso_frame_desc[i].actual_length >
-=09=09=09=09(unsigned int)urb->transfer_buffer_length -
-=09=09=09=09urb->iso_frame_desc[i].offset) {
-=09=09=09dev_err(&urb->dev->dev,
-=09=09=09=09"pad_iso: bad dst off=3D%u len=3D%u bufsz=3D%d\n",
-=09=09=09=09urb->iso_frame_desc[i].offset,
-=09=09=09=09urb->iso_frame_desc[i].actual_length,
-=09=09=09=09urb->transfer_buffer_length);
-=09=09=09return;
-=09=09}
+=09if (total !=3D urb->actual_length) {
+=09=09urb->actual_length =3D 0;
+=09=09urb->status =3D -EPROTO;
+=09=09usbip_event_add(ud, VDEV_EVENT_ERROR_TCP);
+=09=09return;
+=09}
+
+=09if (urb->actual_length =3D=3D urb->transfer_buffer_length)
+=09=09return;
=20
-=09=09memmove(urb->transfer_buffer + urb->iso_frame_desc[i].offset,
-=09=09=09urb->transfer_buffer + actualoffset,
-=09=09=09urb->iso_frame_desc[i].actual_length);
+=09/*
+=09 * loop over all packets from last to first (including packet 0 when
+=09 * offset > 0) and move compacted payloads into place.
+=09 */
+=09for (i =3D np - 1; i >=3D 0; i--) {
+=09=09u32 len =3D urb->iso_frame_desc[i].actual_length;
+=09=09u32 off =3D urb->iso_frame_desc[i].offset;
+
+=09=09actualoffset -=3D len;
+=09=09if (len > 0 && off !=3D actualoffset)
+=09=09=09memmove(urb->transfer_buffer + off,
+=09=09=09=09urb->transfer_buffer + actualoffset, len);
 =09}
 }
 EXPORT_SYMBOL_GPL(usbip_pad_iso);
diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
index 741107a96466..b7d5ac5b0402 100644
--- a/drivers/usb/usbip/vhci_rx.c
+++ b/drivers/usb/usbip/vhci_rx.c
@@ -86,6 +86,7 @@ static void vhci_recv_ret_submit(struct vhci_device *vdev=
,
 =09/* recv iso_packet_descriptor */
 =09if (usbip_recv_iso(ud, urb) < 0) {
 =09=09urb->status =3D -EPROTO;
+=09=09urb->actual_length =3D 0;
 =09=09goto error;
 =09}
=20
--=20
2.43.0


