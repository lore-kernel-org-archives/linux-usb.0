Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100687;
	b=nhpB11fd6DRVr9OAm1P+dKy7hqck0YCXStEQWgWTtji/QYFyhKmrzGtmB+XUY17kPWNr
	 IraQgAieLy4aPb0oJNocXEim38LrivHlB0Rbr3DpyL7bjQFJ6jP6AtvmKMoOgE1mbOsA1
	 4o6oIMW6Lbgqu9Ue1mg+2aWR8JDOUxbC2L+rmICuxWKjDDbfjhNSGV/wiaaD0hdyBK+uP
	 29ZhNYAGoExwwVhMe97heE4WbchSNUySpl6zYbYcJporeX/HbhPJ3fO/rHfM3Gr3p5mbX
	 1Z3INA4P3yMM9ERgfBwVsuQKsw9Hoc23irUEAeF26Q88+K8BTk7LcUqDyxlbzML5zQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100687;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=NmL5IurVbN0RMb55zrGSNTz91eA9nnFelvYG3VEpKnA=;
	b=ag8H7uUU5TWdiPERnRRjRqtRHD2BuJ4aeRUcwPDumU7c9XzlcWhnc/LFxvhIlb7Sjhss
	 053YrnDpNXvhh60Gr/eyQkKHoFKLxFOC0R8y0BzBf6lZ/G3da1zaf7oOFpj3kSccgKmik
	 1NWyK8R910Rg3z8B2H15tDQ5ZdM246sWQmW7segni2VrYXEYroGOv33KtuGt6iJvvh4yg
	 9MCheseRZUp55w1gWYtzLvyacBZr1gKECcoB0W9TOnnqm8ndvUtyJ4/watU814VU/CFez
	 D/ZyzixJKuFf4ZV7bNL5JwDQU2PGWVKIlKhNif/EO5yVYgvjp9+SQY4uBq1Wb8EUi7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=rbm4ufq7cjfhndog65u5vw7w2q.protonmail2 header.b=VVdKpOxk;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C67A606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C67A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=rbm4ufq7cjfhndog65u5vw7w2q.protonmail2 header.b=VVdKpOxk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=rbm4ufq7cjfhndog65u5vw7w2q.protonmail2; t=1797100685;
	x=1797359885; bh=NmL5IurVbN0RMb55zrGSNTz91eA9nnFelvYG3VEpKnA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=VVdKpOxkOTTpwuQTGqWFt3PVzZpdKIJGpIy0O2jT/vdVvyiX/wyUJaS5k5QCLPOZB
	 PTBkFDfEKEYHtVEmblGipsiIvpuiOYGo+xeFUotanG3JrbmEl0vU8q7kuALSNR3xU3
	 /f9FUw9pdtLeHNbcnRxcALeQFbPRHVYG6ZErWSxSLJXUhWrQVR3+l3pqVVfr1FlQuY
	 Fdob7MtX/S43h753BQzqwExTQTDdE20Pl8ZySbj6n7sqIG93TT2cohB/lwX2OEvEsV
	 fbSGOWal18/KSICEFLcWMTMqQzN4JkclggrQA71o18JzVFR2qwLocF7D84sCLgXPyZ
	 ruoG/FQkN9xJQ==
Date: Sat, 12 Dec 2026 10:27:44 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Suwan Kim <suwan.kim027@gmail.com>, Anirudh Rayabharam <mail@anirudhrb.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH 1/4] usbip: stub_rx: do not use stub_priv after dropping the lock in unlink
Message-ID: <179707125195.2941208.3255313071818149587@proton.me>
In-Reply-To: <179707125195.2941208.7396187423049414477@proton.me>
References: <179707125195.2941208.7396187423049414477@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: b7e57d4acb868338acc4c3771337affa379f8fc5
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

stub_recv_cmd_unlink() sets priv->unlinking, drops priv_lock and then
reads priv->completed_urbs, priv->num_urbs, priv->urbs[] and
priv->seqnum while it unlinks the URBs. Once unlinking is set,
stub_complete() frees priv, its urbs[] array and the URBs as soon as
the URB completes. That can happen on another CPU right after the lock
is dropped, or from inside usb_unlink_urb(), so the loop reads freed
memory and can pass a freed URB to usb_unlink_urb().

CMD_UNLINK comes from the usbip client, so the remote side can trigger
this by unlinking a URB that is about to complete.

Take a reference on every URB that still has to be unlinked while
priv_lock is held, and use only those references and the PDU after the
lock is dropped.

Fixes: 4d7b5c7f8ad4 ("Staging: USB/IP: add host driver")
---
Testing: live KASAN/UBSAN kernel at c7e6e95444f8, usbip between two
KVM guests, dummy_hcd and g_zero on the server. The test runs 500
submit, 1 ms wait, unlink loops on g_zero loopback, then 2,000 racing
submit/unlink loops (0-300 us apart) on SourceSink.

Unpatched (7.4.0-rc6-00544-gc7e6e95444f8) server dmesg:
  BUG: KASAN: slab-use-after-free in stub_rx_loop+0x2254/0x2fe0 [usbip_host=
]
  Read of size 4 at addr ffff888009e03930 by task stub_rx/115
  CPU: 1 UID: 0 PID: 115 Comm: stub_rx Not tainted 7.4.0-rc6-00544-gc7e6e95=
444f8 #1 PREEMPT(full)

Patched (7.4.0-rc6-00548-gfa7760d03e5f):
  patch1_loopback summary: target=3D500 submitted=3D500 unlinked=3D500 reap=
ed=3D500 delay_us=3D1000
  patch1_race summary: target=3D2000 submitted=3D2000 discard_ok=3D1999 rea=
ped=3D2000
  (0 KASAN/UBSAN reports in dmesg)

No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The change was prepared with an AI
coding assistant.

 drivers/usb/usbip/stub_rx.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
index 1e9ae578810d..377c2f83677c 100644
--- a/drivers/usb/usbip/stub_rx.c
+++ b/drivers/usb/usbip/stub_rx.c
@@ -213,9 +213,10 @@ static int tweak_special_requests(struct urb *urb)
 static int stub_recv_cmd_unlink(struct stub_device *sdev,
 =09=09=09=09struct usbip_header *pdu)
 {
-=09int ret, i;
+=09int ret, i, first, nr_urbs;
 =09unsigned long flags;
 =09struct stub_priv *priv;
+=09struct urb **urbs;
=20
 =09spin_lock_irqsave(&sdev->priv_lock, flags);
=20
@@ -223,6 +224,22 @@ static int stub_recv_cmd_unlink(struct stub_device *sd=
ev,
 =09=09if (priv->seqnum !=3D pdu->u.cmd_unlink.seqnum)
 =09=09=09continue;
=20
+=09=09/*
+=09=09 * Once priv_lock is dropped, stub_complete() may free priv and
+=09=09 * its URBs at any time. Pin the URBs that still need unlinking
+=09=09 * and do not touch priv after the unlock.
+=09=09 */
+=09=09first =3D priv->completed_urbs;
+=09=09nr_urbs =3D priv->num_urbs - first;
+=09=09urbs =3D kmalloc_objs(*urbs, nr_urbs, GFP_ATOMIC);
+=09=09if (!urbs) {
+=09=09=09spin_unlock_irqrestore(&sdev->priv_lock, flags);
+=09=09=09usbip_event_add(&sdev->ud, SDEV_EVENT_ERROR_MALLOC);
+=09=09=09return -ENOMEM;
+=09=09}
+=09=09for (i =3D 0; i < nr_urbs; i++)
+=09=09=09urbs[i] =3D usb_get_urb(priv->urbs[first + i]);
+
 =09=09/*
 =09=09 * This matched urb is not completed yet (i.e., be in
 =09=09 * flight in usb hcd hardware/driver). Now we are
@@ -258,14 +275,16 @@ static int stub_recv_cmd_unlink(struct stub_device *s=
dev,
 =09=09 * so a driver in a client host will know the failure
 =09=09 * of the unlink request ?
 =09=09 */
-=09=09for (i =3D priv->completed_urbs; i < priv->num_urbs; i++) {
-=09=09=09ret =3D usb_unlink_urb(priv->urbs[i]);
+=09=09for (i =3D 0; i < nr_urbs; i++) {
+=09=09=09ret =3D usb_unlink_urb(urbs[i]);
 =09=09=09if (ret !=3D -EINPROGRESS)
-=09=09=09=09dev_err(&priv->urbs[i]->dev->dev,
-=09=09=09=09=09"failed to unlink %d/%d urb of seqnum %lu, ret %d\n",
-=09=09=09=09=09i + 1, priv->num_urbs,
-=09=09=09=09=09priv->seqnum, ret);
+=09=09=09=09dev_err(&urbs[i]->dev->dev,
+=09=09=09=09=09"failed to unlink %d/%d urb of seqnum %u, ret %d\n",
+=09=09=09=09=09first + i + 1, first + nr_urbs,
+=09=09=09=09=09pdu->base.seqnum, ret);
+=09=09=09usb_put_urb(urbs[i]);
 =09=09}
+=09=09kfree(urbs);
 =09=09return 0;
 =09}
=20

