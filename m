Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100700;
	b=LJuTxsHrMC71/x/XjEcg0734xbEfMw+a+iGrjoAG+/iJf3ytgiUVK9dnQWbqITX2+zlB
	 2oPLk5rO9JUuRJq48Wv/kHO2vHkHLV3h5e9qcV4hYn++LKdb1DoNnQLU6GeLCBRfb6GSt
	 T7glQHCbKvuJOFmzn/EsD5Qe3+qSzileE3qj0ydP1F1T/tuwIR0UXatxokGMQfKNGtL3s
	 zp0Ef7wKQnab9uGrPyDPdMoYzHY4e9erif4MTazwvuV0zbSfDU7YAE3L8ORw4TaaBCIBH
	 0287IPRreUwboGcYZHyKOdYMXF1aJ75NeILGIEbPsGEGc6liMxUPJEQXNkZFTmNIscQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100700;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rGrTTo6kh/3D4Iim9Xrd7o1TZPGVHlbwy8vSKJVbwiw=;
	b=1CkJznwSE8HNxXQJRkyaBITJRoa4v80bfJ58wS3roOofstHJGm/UHXFYB3d25yaSJCME
	 p4Ld0QVQhXSC5AIivK39FI5j2W0WyJ0FDn8THRzQ89UCd0Mhvs1YTYrorVtJ1lGY2kpdt
	 +vnw8GN57k5M/3/7SZ25CBwF9LIXOBCEeJeSiqQqgJRgHUTz0KYWt+I3ZZa2FUbAEOD03
	 iCRB8yrh38z7QutpDLweV4nbkIpVN9A4Swzr3ei9npsPq1HZx/iZZC4L/DV2Tm4/UwXgO
	 QOXEkXEmJFrq+P/nyAdeHX44jrswqPVaY2rx1U+1A9NC95eFGMtgeMPCbAhGMldta2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gHO1NkDx;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D421606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D421606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gHO1NkDx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797100697; x=1797359897;
	bh=rGrTTo6kh/3D4Iim9Xrd7o1TZPGVHlbwy8vSKJVbwiw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=gHO1NkDxoucOwepPna+4LUIzc0jgehy23fL6JfH/DIW6x9wDOd6TbxZ8DYQHkni8k
	 zQwgcDNu0L5EiNSdNhIEe6xCep72x96SmgUYAXvv7OWZYGE97Nz5A4BRJn95SnbclR
	 m1n3ucNoZPPZDwolhUsVZr1QXF9EAS7tiM1Hp+tJvvPaAsc2X06mG18pA5NwhsAk3A
	 e82fzB6xUumwkO+1BiBNgCk5PZknLSnG0E4jYJfe3NnkwaWvPfCFx0bOuXPfafcp6p
	 JdbCVOewCkaw7GZQpiuFBH84rhFsxn+yUpUH/p3c7fHIYz2tVSlTkPkfVFbiytXqlt
	 BNAbKfjViXtCA==
Date: Sat, 12 Dec 2026 10:27:57 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Suwan Kim <suwan.kim027@gmail.com>, Anirudh Rayabharam <mail@anirudhrb.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH 3/4] usbip: stub_rx: clear the URB array on allocation failure
Message-ID: <179707125195.2941208.12646978353263371214@proton.me>
In-Reply-To: <179707125195.2941208.7396187423049414477@proton.me>
References: <179707125195.2941208.7396187423049414477@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 97b5dec070feca8f84b8e65dd28518d3c813cef4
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

When usb_alloc_urb() fails in stub_recv_cmd_submit(), the error path
frees priv->urbs but leaves the pointer and priv->num_urbs in place.
When kmalloc_objs() for the array fails, priv->num_urbs is already set
while priv->urbs is NULL. priv stays on priv_init, and the event
handler later runs stub_device_cleanup_urbs(), which calls
usb_kill_urb(priv->urbs[i]) for every URB and then
stub_free_priv_and_urb(). That reads the freed array (or dereferences
NULL), and can free it again. The URBs that the SG split path had
already allocated are never freed.

Set priv->num_urbs only after the array exists. On failure, free the
URBs allocated so far and reset priv->urbs and priv->num_urbs, so the
cleanup code sees an empty request.

Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub driv=
er")
---
Testing: live KASAN/UBSAN kernel at c7e6e95444f8, usbip between two
KVM guests. Allocation failures were injected in the server with Linux
failslab, using a stacktrace filter and fail-nth on the stub_rx task.

Unpatched (7.4.0-rc6-00544-gc7e6e95444f8) server dmesg:
  [usb_alloc_urb fail-nth=3D1]
  BUG: KASAN: slab-use-after-free in stub_device_cleanup_urbs+0x3b3/0x570 [=
usbip_host]
  Read of size 8 at addr ffff888007c1a000 by task kworker/u8:6/69
  Workqueue: usbip_event event_handler [usbip_core]
  [priv->urbs kmalloc_objs fail-nth=3D2]
  Oops: general protection fault, probably for non-canonical address 0xdfff=
fc0000000000: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  RIP: 0010:stub_device_cleanup_urbs+0x191/0x570 [usbip_host]

Patched (7.4.0-rc6-00548-gfa7760d03e5f):
  Both injected failures shut down cleanly via SDEV_EVENT_ERROR_MALLOC
  with 0 KASAN/oops messages; after resetting failslab and re-attaching:
  loopback_verify PASS: 16 x 4096-byte blocks (65536 bytes) matched byte-fo=
r-byte

No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The change was prepared with an AI
coding assistant.

 drivers/usb/usbip/stub_rx.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
index d2981f17d838..429da941a1f4 100644
--- a/drivers/usb/usbip/stub_rx.c
+++ b/drivers/usb/usbip/stub_rx.c
@@ -495,7 +495,7 @@ static void stub_recv_cmd_submit(struct stub_device *sd=
ev,
 =09int use_sg =3D pdu->u.cmd_submit.transfer_flags & USBIP_URB_DMA_MAP_SG;
 =09int support_sg =3D 1;
 =09int np =3D 0;
-=09int ret, i;
+=09int ret, i =3D 0;
 =09int is_tweaked;
=20
 =09if (pipe =3D=3D -1)
@@ -553,10 +553,10 @@ static void stub_recv_cmd_submit(struct stub_device *=
sdev,
 =09}
=20
 =09/* allocate urb array */
-=09priv->num_urbs =3D num_urbs;
 =09priv->urbs =3D kmalloc_objs(*priv->urbs, num_urbs);
 =09if (!priv->urbs)
 =09=09goto err_urbs;
+=09priv->num_urbs =3D num_urbs;
=20
 =09/* setup a urb */
 =09if (support_sg) {
@@ -589,9 +589,6 @@ static void stub_recv_cmd_submit(struct stub_device *sd=
ev,
 =09} else {
 =09=09for_each_sg(sgl, sg, nents, i) {
 =09=09=09priv->urbs[i] =3D usb_alloc_urb(0, GFP_KERNEL);
-=09=09=09/* The URBs which is previously allocated will be freed
-=09=09=09 * in stub_device_cleanup_urbs() if error occurs.
-=09=09=09 */
 =09=09=09if (!priv->urbs[i])
 =09=09=09=09goto err_urb;
=20
@@ -663,7 +660,12 @@ static void stub_recv_cmd_submit(struct stub_device *s=
dev,
 =09return;
=20
 err_urb:
+=09/* priv stays on priv_init, so it must not point to freed memory */
+=09while (i-- > 0)
+=09=09usb_free_urb(priv->urbs[i]);
 =09kfree(priv->urbs);
+=09priv->urbs =3D NULL;
+=09priv->num_urbs =3D 0;
 err_urbs:
 =09kfree(buffer);
 =09sgl_free(sgl);

