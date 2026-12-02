Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182535;
	b=FnIiRCYXNaVxukwl+BUC394Fec3jtHW7sbP4+283tgX8FuFeWHJib9+USK5Nnn84SzYY
	 z5JTtdEXWy2tFNADyCyfHa5fQ2Jl2BlCFJ/hVlaLZwrihGEyL64KjpbfRdcnhwxsfS//A
	 rtV/jvje9fNFT1q5lzm2M8hEKnJ+uj8UqCpl39CHAcctzm2Mx2ngvjgG7TfMdXH/Pz+B3
	 6XJO1J0DLxkDWQAC4a3JwXhnZKW7avF8TiTzNmsRud4g3lFMejdLgWPBF3UScd2NUI3fv
	 jkK8Irp/XNRZfvdgyjDNFhIvwqZwYTiNrZm9/HRTdDzDoErFGrccTUXO63vmmDpuu2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182535;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=62BlqcrArhUDLgJOtobf4YoYO2dlT6IRE4tmeUPbpAI=;
	b=Lxswh2fNYtwmf2I8H4RqSmpSdJ1v2GraTvm4RsHMszRzj63MNMH0iAt7ggk0UMxFPMvs
	 /nv/c/XWIu9n5lEuQ1/dq+yrpbWBfgfuqHmHI/wC4EXCikrEbg6vmAVZbT+MyEoOZuUQ7
	 fGqhzjhPujAC2be0rZdyZi8ojPKsV+okKSdmUA5aqJYI8EUhaJ/54R1e0tgKQKNb2ChwZ
	 0CnGOSH9QeuNIcRCipTKVTYdWZ4HEhT7nCVXCkL2aiwkivUbeFIUAgwwW6dHbkRkQ1QDh
	 5UREyzHwbvUpe76u8D95/j7dkXdevKCg/md20STU1alooWGJZV/4sBMBAxklM3JzVdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3739E606A31A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 03:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3739E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385d8a00598so21665186eec.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 19:35:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182533; x=1796787333;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=62BlqcrArhUDLgJOtobf4YoYO2dlT6IRE4tmeUPbpAI=;
        b=cPFu97Y6Bne/LlQ85Z1Z5T4TkxlU3zYVXFFEZG8LzLtdZ+ypmGLIscgTQFXWTiP37m
         OnfOs5Ky3tT991TJr/M18Z4y3ElLD/GzBSKR1xgb4DMj05oAsPEW6W6v6BIpdpjDWrx8
         usGuNAxWZEFEa6ymLazIU87mipE3vxEJQAA7kz1Jyvvhwj26waZpKzsfJKZRmThCzZGp
         hpJjWM/TisAjBr3eNB6wI7VUiqp3oyIeQK5Uh+BgB51/a/csvkK08ypESmrjhnlpAuVu
         p+ErXUWcgcR8bov0vKOUTbCKKQHixh6LXa3A7agA/pKJ8TTLwpxg77Eic/bopfuziOp7
         44ew==
X-Forwarded-Encrypted: i=1; AL+hErEk2B5ngk5OUde9Xd4L2V/Gqked3O6WkzQdcsAoM04CkdzrlCNn6pguM8+KN6MFr37x226wQ813+B8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NdmA6HHpLTDyIFFgJY/Ld7fPcwtAIun2XZjXH5uNDbkWpBkki
	HC7ItIyuEyblY3uANCpItVyCO74rR11oUR93oNgEU1SQnavKXKE6P+Mx
X-Gm-Gg: AZFdTZdsmiCN9oJFOb9hdJ4ALWCyAEcrmFCEDmmxyYjRb8e9EQbWLL7ENRpgIS9TI1K
	RqqjK2QiIg20YYNQEzDQVsMldcDYbm8Xe8SeW7U8sxHT+hrgi0VeXRX/Foz1IDSkOsY6uM4WKod
	skToGg3fScctcsRh/C2tkNEcAdBRsE7LWS3mUHGdDXFDSRFlRgJnP/pzGaPs0XGZ+/w0Ju0Hx9X
	cwsCGmSg+cvtsqfy7W/wWlUl/hE/9BN1FkPCNeld9zjMQoo/udJXB942+GtmeeA5ZTkJfaoC3Ga
	EVkGfbp7e5jpQ9sUrQ7EQ+/lmv5xv1a7r3gcuuppSs30EeEgAUJPN1FI/xCa6/h9AAfL5Kr8J5/
	TA4vmBJ0oYX4u/row7PSoUmwkhqChA7Js7FUZthwkRcPjCEuGaCmVA6CtOknmp47L6/ZWs5GBgj
	Rf6l1LOT+saM1gcHf+q7VNHrvdca61GoKkn1xb9/wT72h/zB2aac0F4b8Lqgz15Qd5Wq+jIfvBl
	lKkQoNqavTOB3zhIW7qlNNzBtiNtZzKmgrqJu8437cYS1UGF/HOjP0n4JXpHe65hz0I9LpdyAmK
	KqxcMmgyur836n/oHe67hHn9WFLBPSX2ZRLTtpHdXmMmDLjC2+tNWlSvfrGEC9rPlFKRmZNfRBa
	HbdwLZI4Egb8EqNaYVjcgD3W/IelUObI+/dkzHibCNA==
X-Received: by 2002:a05:7301:1402:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-3856fe564admr43014177eec.22.1796182532938;
        Tue, 01 Dec 2026 19:35:32 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2602:feda:f396:ed8a:f338:df8e:3c22:7d62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672ce402sm107256702eec.16.2026.12.01.19.35.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:35:32 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Shuah Khan <skhan@linuxfoundation.org>, shuah@kernel.org,
 valentina.manea.m@gmail.com, gregkh@linuxfoundation.org
Cc: i@zenithal.me, bgmerrell@novell.com, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+b6f11035e572f08bc20f@syzkaller.appspotmail.com,
 syzbot+a7edecbf389d11a369d4@syzkaller.appspotmail.com,
 syzbot+bfa320b67fcbe2583c6f@syzkaller.appspotmail.com
Subject: [PATCH v4] usbip: vhci_hcd: time out unanswered unlink requests
Date: Wed, 02 Dec 2026 11:35:26 +0800
Message-ID: <179618252653.6035.16935625331395123264@kylinos.cn>
Content-Type: text/plain; charset="utf-8"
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

When the TCP connection stays open, vhci_urb_dequeue() queues a
CMD_UNLINK PDU and waits for the peer to send RET_UNLINK (or
RET_SUBMIT) before giving the URB back.  If the peer stops replying,
usb_kill_urb() hangs forever.  When that happens in hub_event() or
hub_port_init(), the hub holds address0_mutex and device locks,
wedging the rest of the USB stack (second attach, usbfs, udev).

syzbot reports this in three bugs:
  INFO: task hung in hub_port_init
  INFO: task hung in hub_event
  INFO: task hung in usbdev_release

Record a per-request deadline (5 s) on struct vhci_unlink and arm a
per-device watchdog timer with timer_reduce() so newer unlinks cannot
postpone an older deadline.  Re-arm or cancel the timer as unlinks
complete via RET_UNLINK or RET_SUBMIT, and tear down the connection via
VDEV_EVENT_ERROR_TCP if any request expires.  Stop the timer with
timer_delete_sync() on connection cleanup and timer_shutdown_sync()
before VDEV_EVENT_REMOVED on controller stop.

Close three races on the same paths:
- Search both priv_rx and priv_tx in pickup_urb_and_free_priv() so
  vhci_cleanup_unlink_list() and vhci_recv_ret_unlink() reclaim URBs
  whose CMD_SUBMIT is still on priv_tx.
- In vhci_recv_ret_submit(), leave priv on priv_rx and keep the
  watchdog armed across blocking payload reads, freeing priv and
  unlinking the URB under vhci->lock -> vdev->priv_lock right before
  giveback (and use the same locking in vhci_recv_ret_unlink()).
- Copy seqnum/unlink_seqnum under vdev->priv_lock in
  dequeue_from_unlink_tx() so vhci_complete_unlink_locked() can free
  completed unlink entries immediately.

Reproduced and verified with usbipd exporting g_serial on usbip-vudc
and usbip attach through a SIGSTOP'd TCP relay: deauthorizing the
device hangs indefinitely in usb_kill_urb() without this patch, and
returns cleanly after the 5 s watchdog tears down the link with it.

Fixes: 04679b3489e0 ("Staging: USB/IP: add client driver")
Reported-by: syzbot+b6f11035e572f08bc20f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspotmail.com/bug?id=3D58aef18c1ad93d87652f24a0bc=
7a74b6d98ac710
Reported-by: syzbot+a7edecbf389d11a369d4@syzkaller.appspotmail.com
Closes: https://syzkaller.appspotmail.com/bug?id=3D7ff8ae4abed51ff2354c1addb6=
64143ec26ca588
Reported-by: syzbot+bfa320b67fcbe2583c6f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspotmail.com/bug?id=3D048da78aba1a3a6139509492b2=
be505b2d223762
Link: https://lore.kernel.org/all/1d6db53d-07ab-46ad-adc4-d09c95b2c83f@mail.k=
ernel.org/
Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
Changes in v4:
- Search priv_tx as well as priv_rx in pickup_urb_and_free_priv().
- Keep priv and unlink_timer live across blocking payload reads in
  vhci_recv_ret_submit(), and hold vhci->lock -> vdev->priv_lock around
  priv removal and urb unlink in both RET_SUBMIT and RET_UNLINK paths.
- Copy seqnum fields under priv_lock in dequeue_from_unlink_tx(), drop
  vhci_unlink::completed, and free completed unlinks immediately.
- Link to v3: https://lore.kernel.org/r/179579060266.47199.145527074732926831=
59@kylinos.cn

Changes in v3:
- Use timer_reduce() and re-arm to the earliest remaining deadline.
- Clear matching unlinks when RET_SUBMIT completes the URB first.
- Use timer_delete_sync() on cleanup and timer_shutdown_sync() before
  VDEV_EVENT_REMOVED in vhci_stop().
- Link to v2: https://lore.kernel.org/r/179577001740.23588.175989404245058093=
86@kylinos.cn

Changes in v2:
- Add regular-setup reproducer and test details to the commit message.
- Link to v1: https://lore.kernel.org/r/20261006125652.10296-1-xiehongyu1@kyl=
inos.cn

 drivers/usb/usbip/vhci.h     |   9 +++
 drivers/usb/usbip/vhci_hcd.c | 102 ++++++++++++++++++++++++++++++++
 drivers/usb/usbip/vhci_rx.c  | 111 +++++++++++++++++++++++++----------
 drivers/usb/usbip/vhci_tx.c  |  26 ++++----
 4 files changed, 205 insertions(+), 43 deletions(-)

diff --git a/drivers/usb/usbip/vhci.h b/drivers/usb/usbip/vhci.h
index 5659dce1526e..56383469736d 100644
--- a/drivers/usb/usbip/vhci.h
+++ b/drivers/usb/usbip/vhci.h
@@ -11,6 +11,7 @@
 #include <linux/list.h>
 #include <linux/spinlock.h>
 #include <linux/sysfs.h>
+#include <linux/timer.h>
 #include <linux/types.h>
 #include <linux/usb.h>
 #include <linux/usb/hcd.h>
@@ -44,6 +45,9 @@ struct vhci_device {
 	struct list_head unlink_tx;
 	struct list_head unlink_rx;
=20
+	/* watchdog for unanswered unlink requests */
+	struct timer_list unlink_timer;
+
 	/* vhci_tx thread sleeps for this queue */
 	wait_queue_head_t waitq_tx;
 };
@@ -65,6 +69,9 @@ struct vhci_unlink {
=20
 	/* seqnum of the unlink target */
 	unsigned long unlink_seqnum;
+
+	/* timeout deadline in jiffies */
+	unsigned long expires;
 };
=20
 enum hub_speed {
@@ -124,6 +131,8 @@ extern struct attribute_group vhci_attr_group;
=20
 /* vhci_hcd.c */
 void rh_port_connect(struct vhci_device *vdev, enum usb_device_speed speed);
+void vhci_rearm_unlink_timer_locked(struct vhci_device *vdev);
+void vhci_complete_unlink_locked(struct vhci_device *vdev, __u32 seqnum);
=20
 /* vhci_sysfs.c */
 int vhci_init_attr_group(void);
diff --git a/drivers/usb/usbip/vhci_hcd.c b/drivers/usb/usbip/vhci_hcd.c
index 39e8faf4c18c..0c6859bbbecb 100644
--- a/drivers/usb/usbip/vhci_hcd.c
+++ b/drivers/usb/usbip/vhci_hcd.c
@@ -19,6 +19,9 @@
 #define DRIVER_AUTHOR "Takahiro Hirofuchi"
 #define DRIVER_DESC "USB/IP 'Virtual' Host Controller (VHCI) Driver"
=20
+/* Timeout waiting for RET_UNLINK before tearing down the connection. */
+#define VHCI_UNLINK_TIMEOUT_MS	5000
+
 /*
  * TODO
  *	- update root hub emulation
@@ -846,6 +849,95 @@ static int vhci_urb_enqueue(struct usb_hcd *hcd, struct =
urb *urb, gfp_t mem_flag
 	return ret;
 }
=20
+static bool vhci_unlink_next_deadline(struct vhci_device *vdev,
+				      unsigned long *expires)
+{
+	struct vhci_unlink *unlink;
+	bool found =3D false;
+
+	lockdep_assert_held(&vdev->priv_lock);
+
+	list_for_each_entry(unlink, &vdev->unlink_rx, list) {
+		if (!found || time_before(unlink->expires, *expires)) {
+			*expires =3D unlink->expires;
+			found =3D true;
+		}
+	}
+	list_for_each_entry(unlink, &vdev->unlink_tx, list) {
+		if (!found || time_before(unlink->expires, *expires)) {
+			*expires =3D unlink->expires;
+			found =3D true;
+		}
+	}
+
+	return found;
+}
+
+void vhci_rearm_unlink_timer_locked(struct vhci_device *vdev)
+{
+	unsigned long expires =3D 0;
+
+	if (vhci_unlink_next_deadline(vdev, &expires))
+		mod_timer(&vdev->unlink_timer, expires);
+	else
+		timer_delete(&vdev->unlink_timer);
+}
+
+void vhci_complete_unlink_locked(struct vhci_device *vdev, __u32 seqnum)
+{
+	struct vhci_unlink *unlink, *tmp;
+	bool changed =3D false;
+
+	lockdep_assert_held(&vdev->priv_lock);
+
+	if (list_empty(&vdev->unlink_rx) && list_empty(&vdev->unlink_tx))
+		return;
+
+	list_for_each_entry_safe(unlink, tmp, &vdev->unlink_rx, list) {
+		if (unlink->unlink_seqnum =3D=3D seqnum) {
+			list_del(&unlink->list);
+			kfree(unlink);
+			changed =3D true;
+		}
+	}
+	list_for_each_entry_safe(unlink, tmp, &vdev->unlink_tx, list) {
+		if (unlink->unlink_seqnum =3D=3D seqnum) {
+			list_del(&unlink->list);
+			kfree(unlink);
+			changed =3D true;
+		}
+	}
+
+	if (changed)
+		vhci_rearm_unlink_timer_locked(vdev);
+}
+
+static void vhci_unlink_timeout(struct timer_list *t)
+{
+	struct vhci_device *vdev =3D timer_container_of(vdev, t, unlink_timer);
+	unsigned long expires =3D 0;
+	unsigned long flags;
+	bool expired =3D false;
+
+	spin_lock_irqsave(&vdev->priv_lock, flags);
+	if (vhci_unlink_next_deadline(vdev, &expires)) {
+		if (time_after_eq(jiffies, expires))
+			expired =3D true;
+		else
+			mod_timer(&vdev->unlink_timer, expires);
+	}
+	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+
+	if (!expired)
+		return;
+
+	dev_info(hcd_dev(vhci_hcd_to_hcd(vdev_to_vhci_hcd(vdev))),
+		 "peer did not reply to an unlink request within %d msecs\n",
+		 VHCI_UNLINK_TIMEOUT_MS);
+
+	usbip_event_add(&vdev->ud, VDEV_EVENT_ERROR_TCP);
+}
+
 /*
  * vhci_rx gives back the urb after receiving the reply of the urb.  If an
  * unlink pdu is sent or not, vhci_rx receives a normal return pdu and gives
@@ -968,6 +1060,11 @@ static int vhci_urb_dequeue(struct usb_hcd *hcd, struct=
 urb *urb, int status)
 		/* send cmd_unlink and try to cancel the pending URB in the
 		 * peer */
 		list_add_tail(&unlink->list, &vdev->unlink_tx);
+
+		unlink->expires =3D
+			jiffies + msecs_to_jiffies(VHCI_UNLINK_TIMEOUT_MS);
+		timer_reduce(&vdev->unlink_timer, unlink->expires);
+
 		wake_up(&vdev->waitq_tx);
=20
 		spin_unlock(&vdev->priv_lock);
@@ -1029,6 +1126,8 @@ static void vhci_device_unlink_cleanup(struct vhci_devi=
ce *vdev)
=20
 	/* give back URB of unanswered unlink request */
 	vhci_cleanup_unlink_list(vdev, &vdev->unlink_rx);
+
+	timer_delete_sync(&vdev->unlink_timer);
 }
=20
 /*
@@ -1143,6 +1242,8 @@ static void vhci_device_init(struct vhci_device *vdev)
=20
 	init_waitqueue_head(&vdev->waitq_tx);
=20
+	timer_setup(&vdev->unlink_timer, vhci_unlink_timeout, 0);
+
 	vdev->ud.eh_ops.shutdown =3D vhci_shutdown_connection;
 	vdev->ud.eh_ops.reset =3D vhci_device_reset;
 	vdev->ud.eh_ops.unusable =3D vhci_device_unusable;
@@ -1267,6 +1368,7 @@ static void vhci_stop(struct usb_hcd *hcd)
 	for (rhport =3D 0; rhport < VHCI_HC_PORTS; rhport++) {
 		struct vhci_device *vdev =3D &vhci_hcd->vdev[rhport];
=20
+		timer_shutdown_sync(&vdev->unlink_timer);
 		usbip_event_add(&vdev->ud, VDEV_EVENT_REMOVED);
 		usbip_stop_eh(&vdev->ud);
 	}
diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
index a678e7c89837..1c1066b5115b 100644
--- a/drivers/usb/usbip/vhci_rx.c
+++ b/drivers/usb/usbip/vhci_rx.c
@@ -9,38 +9,48 @@
 #include "usbip_common.h"
 #include "vhci.h"
=20
-/* get URB from transmitted urb queue. caller must hold vdev->priv_lock */
-struct urb *pickup_urb_and_free_priv(struct vhci_device *vdev, __u32 seqnum)
+static void vhci_log_urb_status(struct urb *urb, __u32 seqnum)
+{
+	int status =3D urb->status;
+
+	usbip_dbg_vhci_rx("find urb seqnum %u\n", seqnum);
+
+	switch (status) {
+	case -ENOENT:
+		fallthrough;
+	case -ECONNRESET:
+		dev_dbg(&urb->dev->dev,
+			"urb seq# %u was unlinked %ssynchronously\n",
+			seqnum, status =3D=3D -ENOENT ? "" : "a");
+		break;
+	case -EINPROGRESS:
+		/* no info output */
+		break;
+	default:
+		dev_dbg(&urb->dev->dev,
+			"urb seq# %u may be in a error, status %d\n",
+			seqnum, status);
+	}
+}
+
+/* Caller must hold vhci->lock and vdev->priv_lock. */
+static struct urb *pickup_urb_and_free_priv_from_list(struct vhci_device *vd=
ev,
+						      struct list_head *head,
+						      __u32 seqnum,
+						      bool log_status)
 {
 	struct vhci_priv *priv, *tmp;
 	struct urb *urb =3D NULL;
-	int status;
=20
-	list_for_each_entry_safe(priv, tmp, &vdev->priv_rx, list) {
+	lockdep_assert_held(&vdev->priv_lock);
+
+	list_for_each_entry_safe(priv, tmp, head, list) {
 		if (priv->seqnum !=3D seqnum)
 			continue;
=20
 		urb =3D priv->urb;
-		status =3D urb->status;
-
-		usbip_dbg_vhci_rx("find urb seqnum %u\n", seqnum);
-
-		switch (status) {
-		case -ENOENT:
-			fallthrough;
-		case -ECONNRESET:
-			dev_dbg(&urb->dev->dev,
-				 "urb seq# %u was unlinked %ssynchronously\n",
-				 seqnum, status =3D=3D -ENOENT ? "" : "a");
-			break;
-		case -EINPROGRESS:
-			/* no info output */
-			break;
-		default:
-			dev_dbg(&urb->dev->dev,
-				 "urb seq# %u may be in a error, status %d\n",
-				 seqnum, status);
-		}
+		if (log_status)
+			vhci_log_urb_status(urb, seqnum);
=20
 		list_del(&priv->list);
 		kfree(priv);
@@ -52,6 +62,36 @@ struct urb *pickup_urb_and_free_priv(struct vhci_device *v=
dev, __u32 seqnum)
 	return urb;
 }
=20
+/* Search priv_rx and priv_tx; caller must hold vhci->lock & priv_lock. */
+struct urb *pickup_urb_and_free_priv(struct vhci_device *vdev, __u32 seqnum)
+{
+	struct urb *urb;
+
+	urb =3D pickup_urb_and_free_priv_from_list(vdev, &vdev->priv_rx, seqnum,
+						 true);
+	if (urb)
+		return urb;
+
+	return pickup_urb_and_free_priv_from_list(vdev, &vdev->priv_tx, seqnum,
+						  true);
+}
+
+static struct urb *find_urb_by_seqnum(struct vhci_device *vdev, __u32 seqnum)
+{
+	struct vhci_priv *priv;
+
+	lockdep_assert_held(&vdev->priv_lock);
+
+	list_for_each_entry(priv, &vdev->priv_rx, list) {
+		if (priv->seqnum =3D=3D seqnum) {
+			vhci_log_urb_status(priv->urb, seqnum);
+			return priv->urb;
+		}
+	}
+
+	return NULL;
+}
+
 static void vhci_recv_ret_submit(struct vhci_device *vdev,
 				 struct usbip_header *pdu)
 {
@@ -61,8 +101,9 @@ static void vhci_recv_ret_submit(struct vhci_device *vdev,
 	struct urb *urb;
 	unsigned long flags;
=20
+	/* Keep priv and unlink_timer live across blocking payload reads. */
 	spin_lock_irqsave(&vdev->priv_lock, flags);
-	urb =3D pickup_urb_and_free_priv(vdev, pdu->base.seqnum);
+	urb =3D find_urb_by_seqnum(vdev, pdu->base.seqnum);
 	spin_unlock_irqrestore(&vdev->priv_lock, flags);
=20
 	if (!urb) {
@@ -101,6 +142,11 @@ static void vhci_recv_ret_submit(struct vhci_device *vde=
v,
 	usbip_dbg_vhci_rx("now giveback urb %u\n", pdu->base.seqnum);
=20
 	spin_lock_irqsave(&vhci->lock, flags);
+	spin_lock(&vdev->priv_lock);
+	pickup_urb_and_free_priv_from_list(vdev, &vdev->priv_rx,
+					   pdu->base.seqnum, false);
+	vhci_complete_unlink_locked(vdev, pdu->base.seqnum);
+	spin_unlock(&vdev->priv_lock);
 	usb_hcd_unlink_urb_from_ep(vhci_hcd_to_hcd(vhci_hcd), urb);
 	spin_unlock_irqrestore(&vhci->lock, flags);
=20
@@ -123,6 +169,7 @@ static struct vhci_unlink *dequeue_pending_unlink(struct =
vhci_device *vdev,
 			usbip_dbg_vhci_rx("found pending unlink, %lu\n",
 					  unlink->seqnum);
 			list_del(&unlink->list);
+			vhci_rearm_unlink_timer_locked(vdev);
=20
 			spin_unlock_irqrestore(&vdev->priv_lock, flags);
 			return unlink;
@@ -152,11 +199,13 @@ static void vhci_recv_ret_unlink(struct vhci_device *vd=
ev,
 		return;
 	}
=20
-	spin_lock_irqsave(&vdev->priv_lock, flags);
+	spin_lock_irqsave(&vhci->lock, flags);
+	spin_lock(&vdev->priv_lock);
 	urb =3D pickup_urb_and_free_priv(vdev, unlink->unlink_seqnum);
-	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+	spin_unlock(&vdev->priv_lock);
=20
 	if (!urb) {
+		spin_unlock_irqrestore(&vhci->lock, flags);
 		/*
 		 * I get the result of a unlink request. But, it seems that I
 		 * already received the result of its submit result and gave
@@ -165,16 +214,14 @@ static void vhci_recv_ret_unlink(struct vhci_device *vd=
ev,
 		pr_info("the urb (seqnum %u) was already given back\n",
 			pdu->base.seqnum);
 	} else {
-		usbip_dbg_vhci_rx("now giveback urb %u\n", pdu->base.seqnum);
-
 		/* If unlink is successful, status is -ECONNRESET */
 		urb->status =3D pdu->u.ret_unlink.status;
-		pr_info("urb->status %d\n", urb->status);
-
-		spin_lock_irqsave(&vhci->lock, flags);
 		usb_hcd_unlink_urb_from_ep(vhci_hcd_to_hcd(vhci_hcd), urb);
 		spin_unlock_irqrestore(&vhci->lock, flags);
=20
+		usbip_dbg_vhci_rx("now giveback urb %u\n", pdu->base.seqnum);
+		pr_info("urb->status %d\n", urb->status);
+
 		usb_hcd_giveback_urb(vhci_hcd_to_hcd(vhci_hcd), urb, urb->status);
 	}
=20
diff --git a/drivers/usb/usbip/vhci_tx.c b/drivers/usb/usbip/vhci_tx.c
index 32e6fabccf72..17e53b1137cb 100644
--- a/drivers/usb/usbip/vhci_tx.c
+++ b/drivers/usb/usbip/vhci_tx.c
@@ -166,34 +166,38 @@ static int vhci_send_cmd_submit(struct vhci_device *vde=
v)
 	return err;
 }
=20
-static struct vhci_unlink *dequeue_from_unlink_tx(struct vhci_device *vdev)
+static bool dequeue_from_unlink_tx(struct vhci_device *vdev,
+				   unsigned long *seqnum,
+				   unsigned long *unlink_seqnum)
 {
-	struct vhci_unlink *unlink, *tmp;
+	struct vhci_unlink *unlink;
 	unsigned long flags;
=20
 	spin_lock_irqsave(&vdev->priv_lock, flags);
=20
-	list_for_each_entry_safe(unlink, tmp, &vdev->unlink_tx, list) {
+	unlink =3D list_first_entry_or_null(&vdev->unlink_tx,
+					  struct vhci_unlink, list);
+	if (unlink) {
+		*seqnum =3D unlink->seqnum;
+		*unlink_seqnum =3D unlink->unlink_seqnum;
 		list_move_tail(&unlink->list, &vdev->unlink_rx);
-		spin_unlock_irqrestore(&vdev->priv_lock, flags);
-		return unlink;
 	}
=20
 	spin_unlock_irqrestore(&vdev->priv_lock, flags);
=20
-	return NULL;
+	return unlink;
 }
=20
 static int vhci_send_cmd_unlink(struct vhci_device *vdev)
 {
-	struct vhci_unlink *unlink =3D NULL;
+	unsigned long seqnum, unlink_seqnum;
=20
 	struct msghdr msg;
 	struct kvec iov;
 	size_t txsize;
 	size_t total_size =3D 0;
=20
-	while ((unlink =3D dequeue_from_unlink_tx(vdev)) !=3D NULL) {
+	while (dequeue_from_unlink_tx(vdev, &seqnum, &unlink_seqnum)) {
 		int ret;
 		struct usbip_header pdu_header;
=20
@@ -201,14 +205,14 @@ static int vhci_send_cmd_unlink(struct vhci_device *vde=
v)
 		memset(&msg, 0, sizeof(msg));
 		memset(&iov, 0, sizeof(iov));
=20
-		usbip_dbg_vhci_tx("setup cmd unlink, %lu\n", unlink->seqnum);
+		usbip_dbg_vhci_tx("setup cmd unlink, %lu\n", seqnum);
=20
 		/* 1. setup usbip_header */
 		pdu_header.base.command =3D USBIP_CMD_UNLINK;
-		pdu_header.base.seqnum  =3D unlink->seqnum;
+		pdu_header.base.seqnum  =3D seqnum;
 		pdu_header.base.devid	=3D vdev->devid;
 		pdu_header.base.ep	=3D 0;
-		pdu_header.u.cmd_unlink.seqnum =3D unlink->unlink_seqnum;
+		pdu_header.u.cmd_unlink.seqnum =3D unlink_seqnum;
=20
 		usbip_header_correct_endian(&pdu_header, 1);
=20
--=20
2.32.0

