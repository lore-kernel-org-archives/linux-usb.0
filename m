Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051251;
	b=svkD7WJqNwumtzxS9+Qzo+L4q6qwot3s/ny1mN+PAN4kscaf4MYDDrMYMuM3hRxRyvRC
	 YpdPtLVROGVaM69D5Z35Ks60IehvGD9nt+KgFdB9A8TCnn5wYd+TIqYs9HhpYVtBCx9EN
	 UUkiOcVW/kkwpG00JMXiqnJogh/Revz32cobNXhVYVBVthZJQFqZphT+IaplfpXlDnfdM
	 EDW+t4slNJDeTr7kJ0bQ7y/d3I6ZdnTlkbNULFGd9wXvT37x7hMTA6/xqWEjbTP9tcTAy
	 SRA79WDyRmfgegbpkyis+15SPyrhWrfIUTjl7UNcC+dV4HvyvpW+zkXhAg4cUqghtOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051251;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0tMzRgX5ONDYVJoDthfD0PsqCCSoNQRum31I/hfNCxw=;
	b=KHPOgzLiS3s4shuoH6IuuYsyWozsUzcaBXDXZtA8BaqocF90aPbu7NZZ15vc/ii0Qnrx
	 NdTEmQZdGckKaOKSC36EYcHGKhdKrgZ5pBMxLMbHvN/iBAUnqKv7a2f4QlY0a7qQzXYV3
	 KuYmUj72qlU8bUdPCmzMQOrBMXqGO+cyIFA7/52MUb5FSwevYUExsvipupqCqhXPFbUD5
	 4yJohf9ZRY1a1VINagCHzE2EP1Ld/T/8sgzJYun3/2KKTgsc3dFwYYu6Q7y9vORGgMBMo
	 A26OYcObnBbvMqdw0VqnUI6nYA9aFqXqJFQm27eRWdOUfhRQ6Ui84DYcsng/BsNH+xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="W/umL4NY";
	arc=none smtp.remote-ip=109.224.244.30
Received: from mail-24430.protonmail.ch (mail-24430.protonmail.ch [109.224.244.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8266606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 04:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8266606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=W/umL4NY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797051248; x=1797310448;
	bh=0tMzRgX5ONDYVJoDthfD0PsqCCSoNQRum31I/hfNCxw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=W/umL4NYrztGLZUFfmguTm3RCpTOu6YOxyZaSIWDuMknKiHE8XxSgoBQqBFgNg9iE
	 0D1K8fLIPpTKPhqrM9M1QWalRf6JAoS2+3+zBNfDxXqzGUgLOa0yjaoF09IImOYOWj
	 sD0pnbsOCR+23sY2Jp9HYxdBw8MT9YX5/EAtdPpkMsmrOVM+PH+a1Qyz3e75zJkEm9
	 ZUOB/mATstkHqfxLFjxAH4rtsvuYQpcgDmwbAYOV9vVDgDJfVQv+WznKJOLvdmOzKc
	 t5yv9uCF53VHXZZRCm447qDlGhJk2ZMCc2DO4+H8+MTJESY5tNr7YmT47pNghcK72Y
	 PYquQSDxQ3NxQ==
Date: Fri, 11 Dec 2026 20:43:40 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Ignat Korchagin <ignat.korchagin@gmail.com>, Cheng Yongkang <teel4res@gmail.com>, Kelvin Mbogo <addcontent08@gmail.com>, Endre Kollar <taxy443@gmail.com>, Suwan Kim <suwan.kim027@gmail.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH 2/4] usbip: tighten ISO descriptor checks and pad_iso error handling
Message-ID: <179702178326.2144882.7518484581531716783@proton.me>
In-Reply-To: <179702178325.2144882.12541772547559263173@proton.me>
References: <179702178325.2144882.12541772547559263173@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 3d598054ae21758fb934c07cb5cdbea4c62c0ede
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

Four ISO validation gaps remain after:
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
   offset and length unchecked against transfer_buffer_length before HCD
   DMA mapping.
4. Early -EPROTO exits in usbip_recv_iso() neither reset the TCP
   connection nor clear urb->actual_length after usbip_recv_xbuff() has
   already succeeded.

Use a u64 accumulator and enforce monotonic, in-buffer descriptor ranges
before writing urb->iso_frame_desc[], require VHCI replies to match the
submitted frame offsets and lengths, restrict usbip_pad_iso() to ISO IN
URBs while failing the URB with -EPROTO on bounds errors, and zero
urb->actual_length on ISO receive failures.

Found and fixed with an AI coding assistant.

Fixes: 1897852293fa ("usb: usbip: fix integer overflow in usbip_recv_iso()"=
)
Fixes: 591c1d972d8f ("usb: usbip: validate iso frame actual_length in usbip=
_recv_iso()")
Fixes: 74a2287209a8 ("usb: usbip: fix OOB read/write in usbip_pad_iso()")
Fixes: f55a3f02ab41 ("usbip: clear actual_length after a failed receive")
---
Not signed off: I contribute anonymously, and the kernel requires a
known identity for Signed-off-by. If the fix is useful, please take it
over under your own name (see the cover letter).
This patch and email were prepared with an AI coding assistant.

 drivers/usb/usbip/usbip_common.c | 188 ++++++++++++++++++-------------
 drivers/usb/usbip/vhci_rx.c      |   1 +
 2 files changed, 113 insertions(+), 76 deletions(-)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_com=
mon.c
index 1e648dbc6d07..e6ea53c6e419 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -677,7 +677,8 @@ int usbip_recv_iso(struct usbip_device *ud, struct urb =
*urb)
 =09int size;
 =09int i;
 =09int ret;
-=09u32 total_length =3D 0;
+=09u64 total_length =3D 0;
+=09u32 prev_end =3D 0;
=20
 =09if (!usb_pipeisoc(urb->pipe))
 =09=09return 0;
@@ -691,7 +692,8 @@ int usbip_recv_iso(struct usbip_device *ud, struct urb =
*urb)
 =09=09 * OOB descriptors on the way out.
 =09=09 */
 =09=09urb->number_of_packets =3D 0;
-=09=09return -EPROTO;
+=09=09ret =3D -EPROTO;
+=09=09goto err_event;
 =09}
=20
 =09size =3D np * sizeof(*iso);
@@ -705,46 +707,81 @@ int usbip_recv_iso(struct usbip_device *ud, struct ur=
b *urb)
 =09=09dev_err(&urb->dev->dev, "recv iso_frame_descriptor, %d\n",
 =09=09=09ret);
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
+=09=09=09=09dev_err(&urb->dev->dev,
+=09=09=09=09=09"recv iso: bad vhci desc %d (off=3D%u len=3D%u act=3D%u pre=
v=3D%u buf=3D%u)\n",
+=09=09=09=09=09i, iso[i].offset, iso[i].length, act,
+=09=09=09=09=09prev_end, urb->transfer_buffer_length);
+=09=09=09=09kfree(buff);
+=09=09=09=09ret =3D -EPROTO;
+=09=09=09=09goto err_event;
+=09=09=09}
+=09=09} else {
+=09=09=09off =3D iso[i].offset;
+=09=09=09len =3D iso[i].length;
+=09=09=09act =3D iso[i].actual_length;
+=09=09=09if (off < prev_end ||
+=09=09=09    off > urb->transfer_buffer_length ||
+=09=09=09    len > urb->transfer_buffer_length - off ||
+=09=09=09    act > len) {
+=09=09=09=09dev_err(&urb->dev->dev,
+=09=09=09=09=09"recv iso: bad stub desc %d (off=3D%u len=3D%u act=3D%u pre=
v=3D%u buf=3D%u)\n",
+=09=09=09=09=09i, off, len, act, prev_end,
+=09=09=09=09=09urb->transfer_buffer_length);
+=09=09=09=09kfree(buff);
+=09=09=09=09ret =3D -EPROTO;
+=09=09=09=09goto err_event;
+=09=09=09}
 =09=09}
-=09=09total_length +=3D urb->iso_frame_desc[i].actual_length;
+=09=09prev_end =3D off + act;
+=09=09total_length +=3D act;
 =09}
=20
-=09kfree(buff);
-
-=09if (total_length !=3D (u32)urb->actual_length) {
+=09if (total_length !=3D urb->actual_length) {
 =09=09dev_err(&urb->dev->dev,
-=09=09=09"total length of iso packets %u not equal to actual length of buf=
fer %d\n",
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
+=09for (i =3D 0; i < np; i++) {
+=09=09u32 off =3D urb->iso_frame_desc[i].offset;
+=09=09u32 len =3D urb->iso_frame_desc[i].actual_length;
=20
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
+=09=09if (off < prev_end || off > urb->transfer_buffer_length ||
+=09=09    len > urb->transfer_buffer_length - off) {
 =09=09=09dev_err(&urb->dev->dev,
-=09=09=09=09"pad_iso: bad src off=3D%d len=3D%u bufsz=3D%d\n",
-=09=09=09=09actualoffset,
-=09=09=09=09urb->iso_frame_desc[i].actual_length,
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


