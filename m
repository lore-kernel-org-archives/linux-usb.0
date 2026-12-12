Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083249;
	b=rG4krbnVvcnu02qN+vvuyGTOe1abKxbb9j0Pn4wImUFby/rKWEvaWKxRK8V/gvrPAdz4
	 JlCJkoTK9AgrU/SQACiJNLdtwViuk4IfVHelVPnOx58sJmE83Hz1w4lTBBaKMPe8wUYHH
	 jeTShBKlDQUaTBosjw01sMmpIGg9jmepVvwsiauRTaQYTL9IdwBlflCgDpskLlD2HMdBu
	 wHCGUn8ZBm4eyv+rsBdMFvD+5JJtSOg/liI2caeCMTgVa3rndzTMmwXAB3NiFVbcDTrOm
	 KGB0VRyTzzwnTaE11XuVxl/yk8cOh+5qLQUgVcKj5Knz/CBZK56RfQET+/jyTlirQsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083249;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ynqzsm2mR/vRta1jLZX5LHAYnSsqlJ2HXkV0OWzx4Xo=;
	b=NiZ8KKjQHnsPGPsIEOHbH/W9ol1Q0tA6X5cOBoKQgGmIrEkSGm2J6JFpjjt2wiRtH8dg
	 vUdB8PjVHH1dEF2fQK5RmVWXbwRtgAi00HkofSBY1S70Cgyk6bXDPod3iR7oBqe6WwhGK
	 Ud0VSEbDSNZgnMveMry17VucDcOYMIveZo0Mf4O0ULVp5xS0hrEzmB+iZdLrgROPYchgs
	 Acyq4di4g2zOO+I8616CYjp+YyleTk81JcF3LNSp9aJW2+ZlBxvXnNxgBUUtEIzHYK5DI
	 xeWRUtKUroiSYAmxgxY0DI0Ib6s9jwAQM3xzIDon1QUG3Nb3+qEgSNKm+FtdUYbn2Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=sxvdCao0;
	arc=none smtp.remote-ip=109.224.244.26
Received: from mail-24426.protonmail.ch (mail-24426.protonmail.ch [109.224.244.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD4B606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=sxvdCao0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797083246; x=1797342446;
	bh=ynqzsm2mR/vRta1jLZX5LHAYnSsqlJ2HXkV0OWzx4Xo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=sxvdCao0boAxndkXdwt5Kq89vajihvqdbS2jBfMfkdH4U/bsbM8qAmTnvQEifUAo+
	 uEHmAbU2fKc8fRMjv21E31sey/+m+2kXrODklD8SS2N9VevTwfnw/v7jzJasMJUjQb
	 8dLT6q84BTBE3LUVtgsRtAsr+I+zkD4aYwrkLwJE/SWhH7ekBkfFEN2xqJNm0lTF5O
	 4bDkWRUW+B/P5/hZtJvX4zFpnMsVe203iKWWF8hessbw1E/ass7b4M1Xy2C29ByHyb
	 Fz2Fs/e5/g5R75ayEnisRPcSwE8GtvkdTXV7bakVS0gBpzLSGmduP02pQ3cnmS2AeK
	 hwsm8DoCeb74g==
Date: Sat, 12 Dec 2026 05:37:08 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Ignat Korchagin <ignat.korchagin@gmail.com>, Suwan Kim <suwan.kim027@gmail.com>, Kelvin Mbogo <addcontent08@gmail.com>, Endre Kollar <taxy443@gmail.com>, Karol Kosik <karo9@interia.eu>, Igor Kotrasinski <i.kotrasinsk@samsung.com>, Krzysztof Opasiak <k.opasiak@samsung.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH v2 4/4] usbip: stub_rx: reject negative lengths and SG on control or ISO pipes
Message-ID: <179705376185.2692759.6061876429070642471@proton.me>
In-Reply-To: <179705376184.2692759.3157093445238577862@proton.me>
References: <179705376184.2692759.3157093445238577862@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 4de6428eba6b730ac8f29f1fdfbe0ccacbaaae3f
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

Fixes: 4d7b5c7f8ad4 ("Staging: USB/IP: add host driver")
Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub driv=
er")
---
Changes in v2:
- Replace Fixes: c6688ef9f297 with 4d7b5c7f8ad4 (caught by sashiko-bot).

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


