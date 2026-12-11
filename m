Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051273;
	b=yx9FovpSHsWhafJsGZW/raugmw59B9L23nOZdE1O1L9wDuqsRA3mG3SosArxxfkac7z/
	 fAAC2LY72wvYB2KQ/9V0wpoOoF1g1nUZLGJklhkVVur/eA0yrmb3RXYdqqjYd6Qx8wWWx
	 /7iwOcY5gxtuVHgWmrWS+EYVCazZxIQHNV3fAjEOZ1V7ZGqL4MutznHTCrsgAxgirCbna
	 mtErQMPuzlqPzQAdqP419i6G3h5jhd4d6IoRphg7IkraclafuFrH6xxKa0QQgNtdVG4Eo
	 fTyY7MH9REX2vXSZ77vxcMrne7aZVOdL3dYbULpTMA110P+12vszff9PqEXN3PtqAuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051273;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zE4ZpkmWpXXXn7vfJRNqyRBlQGIXqjqklgMtzQ2jWd0=;
	b=lEysj3vxXQ5r/VNLg8R2D2cUtj4nGEZf+zomlk1FRJNp5jP7/jbcCWiWEl7m6RQO1Pjl
	 3KjtoE7QhXcqf1n4lIQKI4+BLlYpk88UbjdgBG+jDW37CDw10FPbnAqh8NI4b/PZqPKVG
	 VHEe8tP4aV4l3iU3mebVMI9sgLVo5KqF99dPZs+cEQw5/ym2R4U6GB9wr7Ua4sChaiBoR
	 vPQeJQWlJ0MeKbzyV3juwV9+Q2vv90fgR6Fd+fAvJEBWY685r0wuDT+KhZhbg/UUKpUo9
	 1YSFcYPM2CXiow8TASq0Pml1MOK479bCs8pfYCipZkc/0Vd7EmF6m/vInr5ua1Ws07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=mc6s3jvvljcc5ijk4jwoqjsxpm.protonmail2 header.b=kgqztigj;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC664606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 04:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC664606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=mc6s3jvvljcc5ijk4jwoqjsxpm.protonmail2 header.b=kgqztigj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=mc6s3jvvljcc5ijk4jwoqjsxpm.protonmail2; t=1797051269;
	x=1797310469; bh=zE4ZpkmWpXXXn7vfJRNqyRBlQGIXqjqklgMtzQ2jWd0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=kgqztigjNpX3OPK41xtt+3UXMLZXdsxn4S2xLRec1AWGEj8K9dozO14H5X8Xn6DIV
	 KBvu/i43nz2wNB/DnI/FGI9nvDaNdR1Y5NAJ5Rk/t24gaC5QQgAuMN1xZWGUVdUSNe
	 WNkxMx+D3KNZyKTr+GbgOLLETgkV04h3WInP5tq4K7ynMABQn0K0EvaM2Nm+YmB2JA
	 2TqAIoZhmVR3cKAYbtAnAJRz1PhXuWtW2/7A642picunBwe/yp8o2bL8RKBrco4w+Y
	 5OpXnVtwChl3SqbLxS9/VcGMope18e6wuB+wgxKH75tbxZCw2DugSjr1iXf8gYB4gp
	 QCPHl6sIDKJbg==
Date: Fri, 11 Dec 2026 20:44:06 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Ignat Korchagin <ignat.korchagin@gmail.com>, Cheng Yongkang <teel4res@gmail.com>, Kelvin Mbogo <addcontent08@gmail.com>, Endre Kollar <taxy443@gmail.com>, Suwan Kim <suwan.kim027@gmail.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH 4/4] usbip: stub_rx: reject negative lengths and SG on control or ISO pipes
Message-ID: <179702178326.2144882.5048274601340289637@proton.me>
In-Reply-To: <179702178325.2144882.12541772547559263173@proton.me>
References: <179702178325.2144882.12541772547559263173@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 7454ccf9c8a13856ff9d6e86ce8d30a60b212699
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

stub_recv_cmd_submit() trusts two peer-controlled CMD_SUBMIT properties:

1. transfer_buffer_length is a signed 32-bit wire field cast to unsigned
   long long. A negative value becomes a multi-exabyte allocation
   request and triggers WARN_ON_ONCE(order > MAX_PAGE_ORDER) in the page
   allocator.
2. USBIP_URB_DMA_MAP_SG is accepted for every endpoint type, whereas the
   USB core supports scatterlists only for bulk and interrupt pipes. On
   isochronous pipes usb_hcd_map_urb_for_dma() hits WARN_ON(1), and on a
   host controller without SG support the SG-split fallback allocates
   URBs with zero ISO descriptors before usbip_recv_iso() writes
   number_of_packets descriptors past the end of urb->iso_frame_desc[].
   On control pipes xhci_queue_ctrl_tx() ignores urb->sg and programs
   the data stage with the uninitialized urb->transfer_dma (0).

Reject negative buffer lengths and non-bulk/interrupt scatterlists
before allocating stub_priv, and pass __GFP_NOWARN for the peer-sized
buffer allocations whose failures are already handled.

Found and fixed with an AI coding assistant.

Fixes: c6688ef9f297 ("usbip: fix stub_rx: harden CMD_SUBMIT path to handle =
malicious input")
Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub driv=
er")
---
Not signed off: I contribute anonymously, and the kernel requires a
known identity for Signed-off-by. If the fix is useful, please take it
over under your own name (see the cover letter).
This patch and email were prepared with an AI coding assistant.

 drivers/usb/usbip/stub_rx.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
index c3f8baede516..2086eaab08f1 100644
--- a/drivers/usb/usbip/stub_rx.c
+++ b/drivers/usb/usbip/stub_rx.c
@@ -485,6 +485,20 @@ static void stub_recv_cmd_submit(struct stub_device *s=
dev,
 =09if (pipe =3D=3D -1)
 =09=09return;
=20
+=09/*
+=09 * transfer_buffer_length is signed on the wire, and the USB core
+=09 * supports scatterlists only for bulk and interrupt transfers.
+=09 */
+=09if (pdu->u.cmd_submit.transfer_buffer_length < 0 ||
+=09    (use_sg && !usb_pipebulk(pipe) && !usb_pipeint(pipe))) {
+=09=09dev_err(&udev->dev,
+=09=09=09"CMD_SUBMIT: invalid buffer (len %d, sg %d, pipe type %d)\n",
+=09=09=09pdu->u.cmd_submit.transfer_buffer_length, !!use_sg,
+=09=09=09usb_pipetype(pipe));
+=09=09usbip_event_add(ud, SDEV_EVENT_ERROR_TCP);
+=09=09return;
+=09}
+
 =09/*
 =09 * Smatch reported the error case where use_sg is true and buf_len is 0=
.
 =09 * In this case, It adds SDEV_EVENT_ERROR_MALLOC and stub_priv will be
@@ -504,7 +518,8 @@ static void stub_recv_cmd_submit(struct stub_device *sd=
ev,
 =09/* allocate urb transfer buffer, if needed */
 =09if (buf_len) {
 =09=09if (use_sg) {
-=09=09=09sgl =3D sgl_alloc(buf_len, GFP_KERNEL, &nents);
+=09=09=09sgl =3D sgl_alloc(buf_len, GFP_KERNEL | __GFP_NOWARN,
+=09=09=09=09=09&nents);
 =09=09=09if (!sgl)
 =09=09=09=09goto err_malloc;
=20
@@ -530,7 +545,7 @@ static void stub_recv_cmd_submit(struct stub_device *sd=
ev,
 =09=09=09=09=09=09=09=09~USBIP_URB_DMA_MAP_SG;
 =09=09=09}
 =09=09} else {
-=09=09=09buffer =3D kzalloc(buf_len, GFP_KERNEL);
+=09=09=09buffer =3D kzalloc(buf_len, GFP_KERNEL | __GFP_NOWARN);
 =09=09=09if (!buffer)
 =09=09=09=09goto err_malloc;
 =09=09}
--=20
2.43.0


