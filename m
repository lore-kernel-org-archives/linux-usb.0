Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100711;
	b=RkuijZpFZyKm06grxBIiwUTz0lv9IsX0Ua66esW/cYxRKd6jgsQ7vdr+aYtKdVWThUKp
	 UiCgWQGgpGHRcGgSkvnwSY/NVPfsHpBKaqXzltf1gDECIfBjo5ysemm3tD6qkORnkzbaa
	 TTQQ3EtSFQ2p3cQ07sfjQn0LiMJrnBJeleG4914QsfarQqQsb+gzX6ou/EK8uPBBFcT5n
	 s+Mkl6LmHOPcncL/pBzms8VBCauzQ93RejMU/pBsdKHk8RQOQWx0zrcIZzOpU9EuZp2MC
	 5hTeQ7gmoeeZxKhUZa17fAmVZITvTd05tbIHjkopiEjnCzTzZILtWDqICru1l/0PbzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100711;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vdJjvlplRSq1XavHqtz5kjlAVZVCtrmgN1AN11pfzNk=;
	b=Cq1XirsI2NglvW+FyLEBv0n3L69AGP2agkDI5HGxu+IkTPZsu14GMvqSQAkKIt5KqIhl
	 kzMknJwF8EYvexuRlghZcvNMHUTVyIVJeijazsbwXUqL0MXE9irfoTBzj/dmqSfcntIcU
	 huDNSMnFldY4zgJ6LWuluRNS3I2S/B8QpPixFt30ZVsajlbyC6ZFcnj8RNF9cbodk7QNp
	 qXKniGfsIpAvAH/ZdrOOSgi0z6PasFbnWY8Y0duEML0kAvtgsLFcO+a5RN/tcjbCJsFI+
	 pDuziVPtEPp2yiNePJD2V+9CbpCcDqTSvYZvfm96GsAIn1CBFygaKWJvC0B0dx0RCRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Haf4BgCA;
	arc=none smtp.remote-ip=109.224.244.25
Received: from mail-24425.protonmail.ch (mail-24425.protonmail.ch [109.224.244.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A51606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Haf4BgCA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797100708; x=1797359908;
	bh=vdJjvlplRSq1XavHqtz5kjlAVZVCtrmgN1AN11pfzNk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Haf4BgCAEe3klvs6/JjmJs9UPAu+kvXxejp+cG0R0vR/fbCpG2a9FsxWhV8WIjkST
	 rSCtqMGHTSejBD/IT8pjS13ik8EMecEN2V+/mmaJOKOV57LdA1WPfS8zk/QjyCHilU
	 ewJnE2T11iI/jZzpwvAxBK6B3+kXDwUIsEfuyc2cOxoABUWCHkmhyVu0VIFa95c/7C
	 vIBCUhFyQEKb6Irr8zrzPNcNYtj21xmPvP1JglzZmRRhBDMXIcyOprFdfmyLzji8fK
	 moM7URfbcuL5EBCDjKnAvQMGLzwURttPsqJKyNkDJfprlYsXe/uK/E6dvKXYbj44Nm
	 Z3wGUyBe5/VQg==
Date: Sat, 12 Dec 2026 10:28:05 +0000
To: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Hongren Zheng <i@zenithal.me>, Suwan Kim <suwan.kim027@gmail.com>, Anirudh Rayabharam <mail@anirudhrb.com>, linux-usb@vger.kernel.org
Subject: [RFC PATCH 4/4] usbip: vhci_hcd: give back unlinked URBs that were never sent
Message-ID: <179707125195.2941208.5144445708645206790@proton.me>
In-Reply-To: <179707125195.2941208.7396187423049414477@proton.me>
References: <179707125195.2941208.7396187423049414477@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 9535c9b4d1e1c58fd3557bf81274870fe1b626a9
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

When a driver unlinks a URB while the connection is up,
vhci_urb_dequeue() marks it with usb_hcd_check_unlink_urb() and queues
a CMD_UNLINK. If the connection goes down before vhci_tx has sent the
URB, vhci_cleanup_unlink_list() does not find it, because
pickup_urb_and_free_priv() only looks at priv_rx. The unlink entry is
freed and the URB stays on priv_tx.

Nothing gives that URB back later. The USB core flushes the endpoint
on disconnect and calls vhci_urb_dequeue() again, which now fails with
-EBUSY in usb_hcd_check_unlink_urb(). usb_kill_urb() in the driver and
usb_hcd_flush_endpoint() then wait forever. The same happens when the
GFP_ATOMIC allocation of the unlink request fails after the URB was
marked.

This can happen on a normal detach. A server that stops reading from
the socket makes it easy to hit, because vhci_tx then blocks with URBs
still queued.

After the unlink lists were processed, give back every URB on priv_tx
and priv_rx that is already marked as unlinked. URBs that are not
unlinked are still given back by vhci_urb_dequeue() when the USB core
flushes them.

Fixes: 258c81b341c8 ("usbip: give back URBs for unsent unlink requests duri=
ng cleanup")
---
Testing: live KASAN/UBSAN kernel with DETECT_HUNG_TASK at
c7e6e95444f8, usbip between two KVM guests. With the server link down,
the client queues 8 x 16 KiB bulk OUT URBs until vhci_tx blocks in
kernel_sendmsg(), submits a ninth URB onto priv_tx, unlinks it with
USBDEVFS_DISCARDURB, and detaches port 0 via sysfs.

Unpatched (7.4.0-rc6-00544-gc7e6e95444f8) client dmesg:
  INFO: task kworker/1:1:32 blocked for more than 5 seconds.
  Workqueue: usb_hub_wq hub_event
   usb_disconnect+0xdd/0x950
  INFO: task e2e_usbip_tests:116 blocked for more than 5 seconds.
   usb_kill_urb.part.0+0x18c/0x220
   usbdev_ioctl+0x8c9/0x3c40

Patched (7.4.0-rc6-00548-gfa7760d03e5f):
  patch4_unsent_unlink summary: total_urbs=3D9 reaped=3D9 unsent_reaped=3D1=
 unsent_status=3D-2 discard_child_done=3D1 discard_child_rc=3D0 elapsed_ms=
=3D22 task_stuck_in_usb_kill_urb=3D0 (none)
  (0 hung-task warnings; subsequent re-attach + 64 KiB loopback_verify PASS=
)

No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The change was prepared with an AI
coding assistant.

 drivers/usb/usbip/vhci_hcd.c | 47 ++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/drivers/usb/usbip/vhci_hcd.c b/drivers/usb/usbip/vhci_hcd.c
index 39e8faf4c18c..ab6c66c588af 100644
--- a/drivers/usb/usbip/vhci_hcd.c
+++ b/drivers/usb/usbip/vhci_hcd.c
@@ -1022,6 +1022,49 @@ static void vhci_cleanup_unlink_list(struct vhci_dev=
ice *vdev,
 =09spin_unlock_irqrestore(&vhci->lock, flags);
 }
=20
+/*
+ * An unlinked URB cannot be dequeued again: usb_hcd_check_unlink_urb()
+ * returns -EBUSY. vhci_cleanup_unlink_list() only finds URBs on priv_rx
+ * that have an unlink request, so give back all other unlinked URBs here.
+ */
+static void vhci_giveback_unlinked_urbs(struct vhci_device *vdev,
+=09=09=09=09=09struct list_head *priv_list)
+{
+=09struct vhci_hcd *vhci_hcd =3D vdev_to_vhci_hcd(vdev);
+=09struct usb_hcd *hcd =3D vhci_hcd_to_hcd(vhci_hcd);
+=09struct vhci *vhci =3D vhci_hcd->vhci;
+=09struct vhci_priv *priv;
+=09unsigned long flags;
+=09struct urb *urb;
+
+=09spin_lock_irqsave(&vhci->lock, flags);
+=09spin_lock(&vdev->priv_lock);
+restart:
+=09list_for_each_entry(priv, priv_list, list) {
+=09=09urb =3D priv->urb;
+=09=09if (!urb->unlinked)
+=09=09=09continue;
+
+=09=09list_del(&priv->list);
+=09=09kfree(priv);
+=09=09urb->hcpriv =3D NULL;
+
+=09=09urb->status =3D -ENODEV;
+=09=09usb_hcd_unlink_urb_from_ep(hcd, urb);
+
+=09=09spin_unlock(&vdev->priv_lock);
+=09=09spin_unlock_irqrestore(&vhci->lock, flags);
+
+=09=09usb_hcd_giveback_urb(hcd, urb, urb->status);
+
+=09=09spin_lock_irqsave(&vhci->lock, flags);
+=09=09spin_lock(&vdev->priv_lock);
+=09=09goto restart;
+=09}
+=09spin_unlock(&vdev->priv_lock);
+=09spin_unlock_irqrestore(&vhci->lock, flags);
+}
+
 static void vhci_device_unlink_cleanup(struct vhci_device *vdev)
 {
 =09/* give back URB of unsent unlink request */
@@ -1029,6 +1072,10 @@ static void vhci_device_unlink_cleanup(struct vhci_d=
evice *vdev)
=20
 =09/* give back URB of unanswered unlink request */
 =09vhci_cleanup_unlink_list(vdev, &vdev->unlink_rx);
+
+=09/* give back unlinked URBs that were not sent or have no unlink */
+=09vhci_giveback_unlinked_urbs(vdev, &vdev->priv_tx);
+=09vhci_giveback_unlinked_urbs(vdev, &vdev->priv_rx);
 }
=20
 /*

