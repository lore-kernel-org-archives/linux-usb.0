Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258938;
	b=NvdTTj53LlecJP+24e2D8UOqZSl8lzgafTEIrk8IR7g+W9nMpzuVx16zFJHMA+oWIlJZ
	 0g24u3lWNYzppDrmJNM+dPIbDrE4ofuT4akugTqM04rOnrfH19oU1RQtgezqaZkaOLRKB
	 TsBx2MElfnRF872x+gLS5RUeB9BLEj31JnV+TQQT8GW416vdJGF9RQDHzhe37fDoJ6MRG
	 lKkhYbH/66ONEznDZ2W5Bvmo0JRuV0Qk2ufYIsVCwBKQ85qG5R1tmydPDLFdXRsV0wnhl
	 ydE8h+fSJWUugvRkhi/RCQzO0KxOKimsVN4R0md6AHfmyVPwVxV4Q+RwZ31O8xpoj0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258938;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2iThbcoiX2rWYnFbnmqXnOAC1BXi3uiApyqKYhzrBEo=;
	b=e1o/+CtBTMqwjaXn+TGvDdbBryNRVQmnuW2kxRGczCSc5f6F5sZdfbCvwkbMZdTqcFep
	 9/FBa3WpDksnPRAtDg4Mwz4tw65QFAN3gBxYqOBE9ojHdNxzTytUmgVUhVXaTAQJXnmMg
	 W3O4Ak24zjyvpdTAsYwSrNcdcf68ZM+JUZvPDKEqySwOvete4ssC42W2Sf7cespuQzHVe
	 4orU0EW6v8jMiaKXbFKQs/SFP5tuzodd2qz/zLWDI33wY3ecdBsPKm0eRoUdjoijVpyNt
	 mDTC9bqWYPbIMln3oiPXH8QkUwTu9wpHj/cegcX0xwjxiBiDOt4anWW5OF3pOjrXO0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF33E606A32D
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 00:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF33E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b589050416so7382715c88.0
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 16:48:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258937; x=1796863737;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2iThbcoiX2rWYnFbnmqXnOAC1BXi3uiApyqKYhzrBEo=;
        b=quYUbjStphInqXu38upFtWs8Q3GM/Pjp/4NZj5Tbq6CIB8TD1MyDGig0YK+FAW5qY/
         756GM0w/J3+yddrUbBfDp5oZAsUdKHheAmA4i1v65XZF3F3NpxJ+IAuVpnyeT42860QE
         kquJYy/0dIngpgb/Oc8HdI/cDYl1yZZ44GAzzm2ZBE8vnCF38siwIXdzHljdcTSQ7GU0
         gFNFnxVow/aYiG8987K6wKT76BMjCPF0RFm1CKyC2GbFS3NZEYCA9kiVrNpHv9TS8r0k
         MqUMw66AgYC9Yp8zEYS9q0C39AKpbLSOlczEHMIcVEsENFNPMGddF9d8nN7ZgZHFekDB
         tuFQ==
X-Forwarded-Encrypted: i=1; AL+hErG8a6fyBxYw+XD95DWBMAC+uhvOi4NZhny+BoHRNtxo9O+0XKKY34PJU/pR5KKu1u7s+UTEsA9fSCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qn87ThS9zcoDD3OfUP3NKrFdrDdPoTgA6qSSYL38Z0eXTvPUJ
	TSQscMlaSpomcr6CUeBXMp67uQM8P+niBJ0ocQk7Iowx1eJ+uRyHjtM7
X-Gm-Gg: AZFdTZfDakF4LpsDXj8ykBY96V/w4VT7A5fOWpCqbfP4HUt/Ao8hROP5GEY8+XiSlpt
	UGXqIFaPM7Kf2eB6QjaVcTNfTS1qyFUOQ4aMZSmafgQ5Hr5qxcrN0Ch2yo5+R2AfG1TdEMkvXjq
	wbXLxBtjmfMOpy2Jx5al+ho/w6b9/4RYWINR9d5VpW2xjs+IqETVPDcJBm66GCSpLAUY/hOuI2n
	HDLeqnxO6Lila54XajMD4eJ/aBB3XdvTQaWeKOyJ88pntdnaAD910KzweHK+g8lmsQ/6tHpdjqB
	prJn9g/u6hpgILLzUgyQSPAUYT9+ZauPoWosQh19wCbjuJwXsHN0XlMnvY6vmQ7ynO8FRTt1R42
	a6s1YrqXQgRwFRUd0eplNOwT1GKa7Fa1lpTumpMXdIe3KO5Xa1uDjGvSPJ3VvEqhPuOrxzqCLC9
	2XVVdqZTGTBBITUKM3Vo1irivDta2oZ7oO2N6WQi15d6Var1gAkoGKPUnjOr2N/tYkPzmowptSY
	MyY0eaDrlAFvOaPV6ho62vmtZj1bYW4QY4K+jEcCljcsMBw0HuSHIxxKen0A3spHB6xJ79/O570
	OHh3jJrFXvSwNl2Sjrs7k4Ku3V3yh9AOoS2D/vheULJ1DVM0wA==
X-Received: by 2002:a05:7022:7f12:b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b55692891bmr37870161c88.36.1796258936591;
        Wed, 02 Dec 2026 16:48:56 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([2602:feda:f390:d9f:513b:a385:56d0:4afb])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm95288870c88.1.2026.12.02.16.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:48:56 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To:
 Greg KH <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>
Cc: Oliver Neukum <oneukum@suse.com>, oliver@neukum.org,
 Hans de Goede <hansg@kernel.org>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH v4 3/3] usb: core: Close residual anchor read-to-lock window with RCU
Date: Thu, 03 Dec 2026 08:48:53 +0800
Message-ID: <179625893375.5518.11371151746366941112@kylinos.cn>
In-Reply-To: <179625891568.5518.7782041808979544421@kylinos.cn>
References: <179625891568.5518.7782041808979544421@kylinos.cn>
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

usb_unanchor_urb() and usb_unanchor_urb_and_suspend_wakeups() read
urb->anchor before acquiring anchor->lock. A concurrent unanchor of
the last URB can empty the anchor and let a waiter return and free it
before spin_lock_irqsave(&anchor->lock) runs.

A reference count on the anchor cannot protect the first dereference
of the freshly read pointer, while an unconditional synchronize_rcu()
on every wait or drain would stall uncontended runtime I/O paths.

Use contention-gated RCU protection for urb->anchor:

- Lockless readers (usb_unanchor_urb() and
  usb_unanchor_urb_and_suspend_wakeups()) take an RCU read lock,
  increment urb->anchor_readers, and order it with
  smp_mb__after_atomic() before rcu_dereference(urb->anchor), with an
  early rcu_access_pointer() exit when unanchored. usb_anchor_urb()
  publishes urb->anchor with rcu_assign_pointer().

- Under anchor->lock, __usb_unanchor_urb() clears urb->anchor, orders
  the clear against urb->anchor_readers, and only when another reader
  is still in flight records get_state_synchronize_rcu() in
  anchor->rcu_gp_seq and sets anchor->need_rcu_gp.

- usb_wait_anchor_empty_timeout(), usb_kill_anchored_urbs(),
  usb_poison_anchored_urbs(), and usb_scuttle_anchored_urbs() check
  anchor->need_rcu_gp under anchor->lock when the anchor becomes
  unused, clear it if poll_state_synchronize_rcu() has already
  elapsed, and otherwise call cond_synchronize_rcu() after unlocking
  without touching the anchor again.

Replace the cpu_relax() busy-wait in kill/poison/scuttle with
wait_event() on anchor->wait (woken by usb_anchor_urb() when
waitqueue_active() is true so late-anchored URBs are still drained).
Busy-waiting prevents !PREEMPT_RCU CPUs from reporting quiescent
states and can stall grace periods. Add might_sleep() to all three
drain functions; all in-tree callers already sleep.

Uncontended waits pay no grace period and preserve remaining-jiffies
returns in usb_wait_anchor_empty_timeout(). A contended wait may
overrun its timeout by up to one grace period and clamps a non-zero
return to at least 1. Update Documentation/driver-api/usb/anchors.rst
to match.

Fixes: 51a2f077c44e ("USB: introduce usb_anchor")
Cc: stable@vger.kernel.org
Cc: Alan Stern <stern@rowland.harvard.edu>
Cc: Oliver Neukum <oliver@neukum.org>
Cc: Hans de Goede <hansg@kernel.org>
Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 Documentation/driver-api/usb/anchors.rst |  14 +-
 drivers/usb/core/urb.c                   | 271 ++++++++++++++++++-----
 include/linux/usb.h                      |   8 +-
 3 files changed, 237 insertions(+), 56 deletions(-)

diff --git a/Documentation/driver-api/usb/anchors.rst b/Documentation/driver-=
api/usb/anchors.rst
index 5a93d171e76c..e6aa7e7ebc3f 100644
--- a/Documentation/driver-api/usb/anchors.rst
+++ b/Documentation/driver-api/usb/anchors.rst
@@ -22,8 +22,12 @@ initialise the data structure.
 Deallocation
 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
=20
-Once it has no more URBs associated with it, the anchor can be
-freed with normal memory management operations.
+Once it has no more URBs associated with it, and one of
+usb_wait_anchor_empty_timeout(), usb_kill_anchored_urbs(),
+usb_poison_anchored_urbs(), or usb_scuttle_anchored_urbs() has returned
+successfully, the anchor can be freed with normal memory management
+operations, provided no new URBs are anchored and no other teardown
+call on it is still in flight.
=20
 Association and disassociation of URBs with anchors
 =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
@@ -48,14 +52,16 @@ This way no data can be reordered.
 :c:func:`usb_scuttle_anchored_urbs`
 -----------------------------------
=20
-All URBs of an anchor are unanchored en masse.
+All URBs of an anchor are unanchored en masse. This function may sleep.
=20
 :c:func:`usb_wait_anchor_empty_timeout`
 ---------------------------------------
=20
 This function waits for all URBs associated with an anchor to finish
 or a timeout, whichever comes first. Its return value will tell you
-whether the timeout was reached.
+whether the timeout was reached (0 on timeout, remaining jiffies or 1
+otherwise). If a concurrent unanchor raced on the anchor, a successful
+wait may sleep for one RCU grace period and overrun the timeout.
=20
 :c:func:`usb_anchor_empty`
 --------------------------
diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index d1d7ed6e9950..f4800f7f3f41 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -10,6 +10,7 @@
 #include <linux/slab.h>
 #include <linux/log2.h>
 #include <linux/kmsan.h>
+#include <linux/rcupdate.h>
 #include <linux/usb.h>
 #include <linux/wait.h>
 #include <linux/usb/hcd.h>
@@ -133,11 +134,18 @@ void usb_anchor_urb(struct urb *urb, struct usb_anchor =
*anchor)
 	spin_lock_irqsave(&anchor->lock, flags);
 	usb_get_urb(urb);
 	list_add_tail(&urb->anchor_list, &anchor->urb_list);
-	urb->anchor =3D anchor;
+	rcu_assign_pointer(urb->anchor, anchor);
=20
 	if (unlikely(anchor->poisoned))
 		atomic_inc(&urb->reject);
=20
+	/*
+	 * Wake any sleeping teardown drain for this late URB; anchor->lock
+	 * orders list_add_tail() with waitqueue_active() against the waiter.
+	 */
+	if (waitqueue_active(&anchor->wait))
+		wake_up(&anchor->wait);
+
 	spin_unlock_irqrestore(&anchor->lock, flags);
 }
 EXPORT_SYMBOL_GPL(usb_anchor_urb);
@@ -151,18 +159,87 @@ static int __usb_anchor_check_wakeup(struct usb_anchor =
*anchor)
 		list_empty(&anchor->urb_list);
 }
=20
-static int usb_anchor_check_wakeup(struct usb_anchor *anchor)
+static bool __usb_anchor_prepare_rcu_gp(struct usb_anchor *anchor,
+					unsigned long *gp_seq)
+	__must_hold(&anchor->lock)
+{
+	lockdep_assert_held(&anchor->lock);
+
+	if (likely(!anchor->need_rcu_gp))
+		return false;
+
+	if (poll_state_synchronize_rcu(anchor->rcu_gp_seq)) {
+		anchor->need_rcu_gp =3D 0;
+		return false;
+	}
+
+	*gp_seq =3D anchor->rcu_gp_seq;
+	return true;
+}
+
+static int usb_anchor_check_wakeup(struct usb_anchor *anchor,
+				   bool *need_gp, unsigned long *gp_seq)
+{
+	int wakeup;
+
+	guard(spinlock_irqsave)(&anchor->lock);
+	wakeup =3D __usb_anchor_check_wakeup(anchor);
+	if (wakeup)
+		*need_gp =3D __usb_anchor_prepare_rcu_gp(anchor, gp_seq);
+
+	return wakeup;
+}
+
+/*
+ * Wait condition for teardown drains: return true when the anchor is unused
+ * (*unused =3D true, with any pending RCU cookie captured) or when a late U=
RB
+ * arrived (*unused =3D false, so the caller restarts the drain).
+ */
+static bool usb_anchor_teardown_progress(struct usb_anchor *anchor,
+					 bool *unused, bool *need_gp,
+					 unsigned long *gp_seq)
 {
+	if (!list_empty_careful(&anchor->urb_list)) {
+		*unused =3D false;
+		return true;
+	}
+
 	guard(spinlock_irqsave)(&anchor->lock);
-	return __usb_anchor_check_wakeup(anchor);
+	if (!list_empty(&anchor->urb_list)) {
+		*unused =3D false;
+		return true;
+	}
+
+	*unused =3D __usb_anchor_check_wakeup(anchor);
+	if (*unused)
+		*need_gp =3D __usb_anchor_prepare_rcu_gp(anchor, gp_seq);
+
+	return *unused;
 }
=20
-static void __usb_unanchor_urb(struct urb *urb, struct usb_anchor *anchor)
+static void __usb_unanchor_urb(struct urb *urb, struct usb_anchor *anchor,
+			       bool from_reader)
 	__must_hold(&anchor->lock)
 {
+	int remaining;
+
 	lockdep_assert_held(&anchor->lock);
=20
-	urb->anchor =3D NULL;
+	rcu_assign_pointer(urb->anchor, NULL);
+	if (from_reader) {
+		/* Pairs with smp_mb__after_atomic() in lockless readers. */
+		remaining =3D atomic_dec_return(&urb->anchor_readers);
+	} else {
+		/* Pairs with smp_mb__after_atomic() in lockless readers. */
+		smp_mb();
+		remaining =3D atomic_read(&urb->anchor_readers);
+	}
+
+	if (unlikely(remaining > 0)) {
+		anchor->rcu_gp_seq =3D get_state_synchronize_rcu();
+		anchor->need_rcu_gp =3D 1;
+	}
+
 	list_del(&urb->anchor_list);
 	usb_put_urb(urb);
 	if (__usb_anchor_check_wakeup(anchor))
@@ -177,25 +254,31 @@ static void __usb_unanchor_urb(struct urb *urb, struct =
usb_anchor *anchor)
  */
 void usb_unanchor_urb(struct urb *urb)
 {
-	unsigned long flags;
 	struct usb_anchor *anchor;
=20
-	if (!urb)
+	if (!urb || !rcu_access_pointer(urb->anchor))
 		return;
=20
-	anchor =3D urb->anchor;
-	if (!anchor)
+	guard(rcu)();
+	atomic_inc(&urb->anchor_readers);
+	/* Pairs with __usb_unanchor_urb() */
+	smp_mb__after_atomic();
+	anchor =3D rcu_dereference(urb->anchor);
+	if (!anchor) {
+		atomic_dec(&urb->anchor_readers);
 		return;
+	}
=20
-	spin_lock_irqsave(&anchor->lock, flags);
+	guard(spinlock_irqsave)(&anchor->lock);
 	/*
 	 * At this point, we could be competing with another thread which
 	 * has the same intention. To protect the urb from being unanchored
 	 * twice, only the winner of the race gets the job.
 	 */
-	if (likely(anchor =3D=3D urb->anchor))
-		__usb_unanchor_urb(urb, anchor);
-	spin_unlock_irqrestore(&anchor->lock, flags);
+	if (likely(anchor =3D=3D rcu_dereference(urb->anchor)))
+		__usb_unanchor_urb(urb, anchor, true);
+	else
+		atomic_dec(&urb->anchor_readers);
 }
 EXPORT_SYMBOL_GPL(usb_unanchor_urb);
=20
@@ -208,17 +291,27 @@ struct usb_anchor *usb_unanchor_urb_and_suspend_wakeups=
(struct urb *urb)
 {
 	struct usb_anchor *anchor;
=20
-	anchor =3D urb->anchor;
-	if (!anchor)
+	if (!rcu_access_pointer(urb->anchor))
+		return NULL;
+
+	guard(rcu)();
+	atomic_inc(&urb->anchor_readers);
+	/* Pairs with __usb_unanchor_urb() */
+	smp_mb__after_atomic();
+	anchor =3D rcu_dereference(urb->anchor);
+	if (!anchor) {
+		atomic_dec(&urb->anchor_readers);
 		return NULL;
+	}
=20
 	guard(spinlock_irqsave)(&anchor->lock);
-	if (likely(anchor =3D=3D urb->anchor)) {
+	if (likely(anchor =3D=3D rcu_dereference(urb->anchor))) {
 		atomic_inc(&anchor->suspend_wakeups);
-		__usb_unanchor_urb(urb, anchor);
+		__usb_unanchor_urb(urb, anchor, true);
 		return anchor;
 	}
=20
+	atomic_dec(&urb->anchor_readers);
 	return NULL;
 }
=20
@@ -851,15 +944,23 @@ EXPORT_SYMBOL_GPL(usb_block_urb);
  * with guarantee that no completer callbacks will take place from the
  * anchor after this function returns.
  *
+ * This function may sleep. Once it returns, the anchor may be freed if no
+ * new URBs are anchored and no other teardown call on it is in flight.
+ * It must not be called from a completion callback of an URB on @anchor.
+ *
  * This routine should not be called by a driver after its disconnect
  * method has returned.
  */
 void usb_kill_anchored_urbs(struct usb_anchor *anchor)
 {
+	unsigned long gp_seq =3D 0;
+	bool need_gp =3D false;
 	struct urb *victim;
-	int surely_empty;
+	bool unused;
=20
-	do {
+	might_sleep();
+
+	for (;;) {
 		spin_lock_irq(&anchor->lock);
 		while (!list_empty(&anchor->urb_list)) {
 			victim =3D list_entry(anchor->urb_list.prev,
@@ -872,11 +973,22 @@ void usb_kill_anchored_urbs(struct usb_anchor *anchor)
 			usb_put_urb(victim);
 			spin_lock_irq(&anchor->lock);
 		}
-		surely_empty =3D __usb_anchor_check_wakeup(anchor);
=20
+		unused =3D __usb_anchor_check_wakeup(anchor);
+		if (unused)
+			need_gp =3D __usb_anchor_prepare_rcu_gp(anchor, &gp_seq);
 		spin_unlock_irq(&anchor->lock);
-		cpu_relax();
-	} while (!surely_empty);
+
+		if (!unused)
+			wait_event(anchor->wait,
+				   usb_anchor_teardown_progress(anchor, &unused,
+								&need_gp, &gp_seq));
+		if (unused) {
+			if (unlikely(need_gp))
+				cond_synchronize_rcu(gp_seq);
+			return;
+		}
+	}
 }
 EXPORT_SYMBOL_GPL(usb_kill_anchored_urbs);
=20
@@ -889,15 +1001,22 @@ EXPORT_SYMBOL_GPL(usb_kill_anchored_urbs);
  * from the back of the queue. Newly added URBs will also be
  * poisoned
  *
+ * This function may sleep. Once it returns, the anchor may be freed under
+ * the same conditions as usb_kill_anchored_urbs().
+ *
  * This routine should not be called by a driver after its disconnect
  * method has returned.
  */
 void usb_poison_anchored_urbs(struct usb_anchor *anchor)
 {
+	unsigned long gp_seq =3D 0;
+	bool need_gp =3D false;
 	struct urb *victim;
-	int surely_empty;
+	bool unused;
+
+	might_sleep();
=20
-	do {
+	for (;;) {
 		spin_lock_irq(&anchor->lock);
 		anchor->poisoned =3D 1;
 		while (!list_empty(&anchor->urb_list)) {
@@ -911,11 +1030,22 @@ void usb_poison_anchored_urbs(struct usb_anchor *ancho=
r)
 			usb_put_urb(victim);
 			spin_lock_irq(&anchor->lock);
 		}
-		surely_empty =3D __usb_anchor_check_wakeup(anchor);
=20
+		unused =3D __usb_anchor_check_wakeup(anchor);
+		if (unused)
+			need_gp =3D __usb_anchor_prepare_rcu_gp(anchor, &gp_seq);
 		spin_unlock_irq(&anchor->lock);
-		cpu_relax();
-	} while (!surely_empty);
+
+		if (!unused)
+			wait_event(anchor->wait,
+				   usb_anchor_teardown_progress(anchor, &unused,
+								&need_gp, &gp_seq));
+		if (unused) {
+			if (unlikely(need_gp))
+				cond_synchronize_rcu(gp_seq);
+			return;
+		}
+	}
 }
 EXPORT_SYMBOL_GPL(usb_poison_anchored_urbs);
=20
@@ -945,8 +1075,8 @@ EXPORT_SYMBOL_GPL(usb_unpoison_anchored_urbs);
  * @anchor: the anchor you want to suspend wakeups on
  *
  * Call this to stop the last urb being unanchored from waking up any
- * usb_wait_anchor_empty_timeout waiters. This is used in the hcd urb give-
- * back path to delay waking up until after the completion handler has run.
+ * usb_wait_anchor_empty_timeout waiters. The hcd urb give-back path uses
+ * usb_unanchor_urb_and_suspend_wakeups() instead.
  */
 void usb_anchor_suspend_wakeups(struct usb_anchor *anchor)
 {
@@ -975,21 +1105,41 @@ void usb_anchor_resume_wakeups(struct usb_anchor *anch=
or)
 EXPORT_SYMBOL_GPL(usb_anchor_resume_wakeups);
=20
 /**
- * usb_wait_anchor_empty_timeout - wait for an anchor to be unused
+ * usb_wait_anchor_empty_timeout - wait for an anchor to become unused
  * @anchor: the anchor you want to become unused
  * @timeout: how long you are willing to wait in milliseconds
  *
- * Call this is you want to be sure all an anchor's
- * URBs have finished
+ * Call this if you want to be sure all an anchor's URBs have finished.
+ * A non-zero return allows freeing the anchor if no new URBs are anchored
+ * and no other teardown call on it is in flight. If a concurrent unanchor
+ * raced on @anchor, a successful wait may sleep for one RCU grace period
+ * and overrun @timeout.
  *
- * Return: Non-zero if the anchor became unused. Zero on timeout.
+ * Return: Non-zero (remaining jiffies, or 1 if none remain) if the
+ * anchor became unused. Zero on timeout.
  */
 int usb_wait_anchor_empty_timeout(struct usb_anchor *anchor,
 				  unsigned int timeout)
 {
-	return wait_event_timeout(anchor->wait,
-				  usb_anchor_check_wakeup(anchor),
-				  msecs_to_jiffies(timeout));
+	unsigned long expire =3D msecs_to_jiffies(timeout);
+	unsigned long deadline =3D jiffies + expire;
+	unsigned long gp_seq =3D 0;
+	bool need_gp =3D false;
+	long ret;
+
+	ret =3D wait_event_timeout(anchor->wait,
+				 usb_anchor_check_wakeup(anchor, &need_gp,
+							 &gp_seq),
+				 expire);
+	if (!ret)
+		return 0;
+
+	if (unlikely(need_gp)) {
+		cond_synchronize_rcu(gp_seq);
+		ret =3D max_t(long, (long)(deadline - jiffies), 1);
+	}
+
+	return min_t(long, ret, INT_MAX);
 }
 EXPORT_SYMBOL_GPL(usb_wait_anchor_empty_timeout);
=20
@@ -998,7 +1148,8 @@ EXPORT_SYMBOL_GPL(usb_wait_anchor_empty_timeout);
  * @anchor: the anchor whose urb you want
  *
  * This will take the oldest urb from an anchor, unanchor and return it with
- * a reference held.
+ * a reference held. A %NULL return does not guarantee that in-flight
+ * givebacks have finished with @anchor.
  *
  * Return: The oldest urb from @anchor, or %NULL if @anchor has no
  * urbs associated with it.
@@ -1013,7 +1164,7 @@ struct urb *usb_get_from_anchor(struct usb_anchor *anch=
or)
 		victim =3D list_entry(anchor->urb_list.next, struct urb,
 				    anchor_list);
 		usb_get_urb(victim);
-		__usb_unanchor_urb(victim, anchor);
+		__usb_unanchor_urb(victim, anchor, false);
 	} else {
 		victim =3D NULL;
 	}
@@ -1029,25 +1180,43 @@ EXPORT_SYMBOL_GPL(usb_get_from_anchor);
  * @anchor: the anchor whose urbs you want to unanchor
  *
  * use this to get rid of all an anchor's urbs
+ *
+ * This function may sleep. Once it returns, the anchor may be freed under
+ * the same conditions as usb_kill_anchored_urbs().
  */
 void usb_scuttle_anchored_urbs(struct usb_anchor *anchor)
 {
+	unsigned long gp_seq =3D 0;
+	bool need_gp =3D false;
 	struct urb *victim;
-	unsigned long flags;
-	int surely_empty;
+	bool unused;
=20
-	do {
-		spin_lock_irqsave(&anchor->lock, flags);
-		while (!list_empty(&anchor->urb_list)) {
-			victim =3D list_entry(anchor->urb_list.prev,
-					    struct urb, anchor_list);
-			__usb_unanchor_urb(victim, anchor);
+	might_sleep();
+
+	for (;;) {
+		scoped_guard(spinlock_irqsave, &anchor->lock) {
+			while (!list_empty(&anchor->urb_list)) {
+				victim =3D list_entry(anchor->urb_list.prev,
+						    struct urb, anchor_list);
+				__usb_unanchor_urb(victim, anchor, false);
+			}
+
+			unused =3D __usb_anchor_check_wakeup(anchor);
+			if (unused)
+				need_gp =3D __usb_anchor_prepare_rcu_gp(anchor,
+								      &gp_seq);
 		}
-		surely_empty =3D __usb_anchor_check_wakeup(anchor);
=20
-		spin_unlock_irqrestore(&anchor->lock, flags);
-		cpu_relax();
-	} while (!surely_empty);
+		if (!unused)
+			wait_event(anchor->wait,
+				   usb_anchor_teardown_progress(anchor, &unused,
+								&need_gp, &gp_seq));
+		if (unused) {
+			if (unlikely(need_gp))
+				cond_synchronize_rcu(gp_seq);
+			return;
+		}
+	}
 }
=20
 EXPORT_SYMBOL_GPL(usb_scuttle_anchored_urbs);
@@ -1056,6 +1225,8 @@ EXPORT_SYMBOL_GPL(usb_scuttle_anchored_urbs);
  * usb_anchor_empty - is an anchor empty
  * @anchor: the anchor you want to query
  *
+ * This check is unsynchronized and gives no lifetime guarantee.
+ *
  * Return: 1 if the anchor has no urbs associated with it.
  */
 int usb_anchor_empty(struct usb_anchor *anchor)
diff --git a/include/linux/usb.h b/include/linux/usb.h
index 825f03b29067..8500e44d592a 100644
--- a/include/linux/usb.h
+++ b/include/linux/usb.h
@@ -1431,6 +1431,8 @@ struct usb_anchor {
 	spinlock_t lock;
 	atomic_t suspend_wakeups;
 	unsigned int poisoned:1;
+	unsigned int need_rcu_gp:1;
+	unsigned long rcu_gp_seq;
 };
=20
 static inline void init_usb_anchor(struct usb_anchor *anchor)
@@ -1447,7 +1449,8 @@ typedef void (*usb_complete_t)(struct urb *);
  * struct urb - USB Request Block
  * @urb_list: For use by current owner of the URB.
  * @anchor_list: membership in the list of an anchor
- * @anchor: to anchor URBs to a common mooring
+ * @anchor: to anchor URBs to a common mooring (RCU-protected for
+ *	lockless unanchor)
  * @ep: Points to the endpoint's data structure.  Will eventually
  *	replace @pipe.
  * @pipe: Holds endpoint number, direction, type, and more.
@@ -1642,12 +1645,13 @@ struct urb {
 	void *hcpriv;			/* private data for host controller */
 	atomic_t use_count;		/* concurrent submissions counter */
 	atomic_t reject;		/* submissions will fail */
+	atomic_t anchor_readers;	/* lockless urb->anchor readers */
=20
 	/* public: documented fields in the urb that can be used by drivers */
 	struct list_head urb_list;	/* list head for use by the urb's
 					 * current owner */
 	struct list_head anchor_list;	/* the URB may be anchored */
-	struct usb_anchor *anchor;
+	struct usb_anchor __rcu *anchor;
 	struct usb_device *dev;		/* (in) pointer to associated device */
 	struct usb_host_endpoint *ep;	/* (internal) pointer to endpoint */
 	unsigned int pipe;		/* (in) pipe information */
--=20
2.32.0

