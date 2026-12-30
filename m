Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657870;
	b=L0uLO9lmhP1C+dFzPSRlWRVbH4nLivtAUCG87FviZEyyo2L0KE1tvTESZg5SZbzH3Aab
	 qqeFLQKVsyowDkrKCOHw03GNaHer5CCsLF0I+RQuQo5zNm80GQNuFRG0jZYIMMxuBOS0Z
	 BJbFduWofOflQFGLdEyduefi8rZNXGyzkrqXNUylKv58r71vZPSolEKDLxDuf21G02ODh
	 lTj1Ur105CjnuKNQdAUNdXFesTu9lRC+0uy58h/AEwTSPo6BXuffa/GMR9RUTf+PqHe95
	 9SihNFamaCMTQPp7qPklFs0zii3Jj4HUw0xQxxPmmVoAkQQlnF7tz4l74bSFVHG+8PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+X9uH6C8FJDzo1BHWJgpVz5VDHWBQ7ZaaQyNrp7EaBo=;
	b=m19ji/a1RQs0Fd8FAFBxO/mNBxOwHcpo27Dy+dnns2fWh9NhjeZj36B/gypBis3Jm4k5
	 gaxLsr7LkoGimtcMcTzO2XPBiepVLwgAU4PTN9VaOsUO2NMMbHZ/RrIla9VMGctRxrHsv
	 HCofDP18K7L3vRcwndPsxzO6b1YCDWUKVQdxL1YOWkk4/OWNtknPWVNXL1OimzyUEshqq
	 k0g2+tXbEQBTp9gE908XnWfOAWK2dhD7GVWgk2coCSoECQVUUbf5Vg3O8atsa2cMo4Ar2
	 u/4FOl79/rMWTIDQ4ZpeJFM1S1YmbG7R8IGcShL5GPQmic2evnmJaYR9C4t8PiMtocQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrGgn+dP;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 434DB606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 19:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 434DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrGgn+dP
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso16452434eec.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 11:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798657869; x=1799262669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+X9uH6C8FJDzo1BHWJgpVz5VDHWBQ7ZaaQyNrp7EaBo=;
        b=yrGgn+dP/c/CDyuH1KblnJdcnVFhEQ19brEuFza6zJY/M8RuVrG3UtB5IlIvTDoja8
         vYSqMbacbYEQP/w+H968C554xiIgsRPO/NtrgJkgi+qX2ENAjCexP6HsIJGGeAp9mXz2
         +jmKV+vDs3VPiOZPH9J1GVoUxoYjOT1E9J8g4laXj6CXueZYFgOvxGnPjF9jkibbfK0H
         bsdW+fq/PlFXehP/bwrtsAlJYiVITMN6cHbt8Gqfa4wUA0l8y1xk+pe4edD8dErUzXd3
         RaiOwg0GFw5Cw16SEhVGEwOdHbeHqIRpxy3A4PG+3B7i3eKcye0d9+JrcLDUoQQSliJk
         T0Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657869; x=1799262669;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+X9uH6C8FJDzo1BHWJgpVz5VDHWBQ7ZaaQyNrp7EaBo=;
        b=eP75m0U1vTZ/VUUFNFSuiumshYvN+tRYrvbwlGbdNlYGm+Jp8PZZ3MJgr5XTW5pVmA
         QPgqmBNab7Qwc+C1/cUpllz3CgUjp9VcGWILNFT84Bw7Om8t4gKPvxYONRhyyVCW8NQU
         Thc4EmVfQs7pxNOOUCdV6uDAjD2L+NegnK2xkE5lBFHCPps6MtF1MiybltgdDWd85Drr
         I0vUwDAh5mC0HIPvK809i7JCFflGRspXQOAjgBiEsTNhVgIx5Gv0M0bqC0bLt6nOkdYP
         dsZNYddtzR7hp2IFsvmXBVFJdnfwNeGBatHRjn/j4qJkGQY+yLsL2CBRjNPZlbSjsLqY
         IESw==
X-Gm-Message-State: AB4q+uG54+GznBHuU5rietaeI1axO+eWKldygN6ZLGqUXBKZzELTDc5Z
	mwqOiZC9/C1Nmcw0HviJE0+cYRbJc6JVdcCVBM8MR3jiwGRhOFk8qmnP
X-Gm-Gg: AZFdTZe2LynoqUuWS+ti8V8FIgYDfLoOPQLXSyc2afLGadhgqHkEpvEYqqZLpXxsGMo
	3JY5vWQ+CUJlyv2DdcHsQ0uUZAC1HIYJWL8SemlnJ0DtGpn3zAqLz+2EpGpHzCPAjQ9P/4bXKAh
	a9b/jgVN2mSnh1aN+aId7hVI+7k4+4espEpNF543YOKgJesnFjkiA95zJzPkjnnll2fShFj0ebA
	N5zTQJVbVsXQ5vECMx3ZCcILVtrx+rK4oFQYJFHYUH0fopFSxlEJKqTnS8Pe3g/feI2tRFFRQUm
	9dgc5sau7bSuklLsJNNlyTGfoEvThdLyzRFjgNvTY2PFlNBVCHx5ETXwGjOVXzGD512YTSm2FQI
	oH468yq35+WOYMadw3ykvTIyazTZdsWtQpdSCYMBWR8lZKtjAl+PkgIa3zvBcX32UHspJ+Lin1h
	u1a+0Y3G+caMyscxDE4KI7G5POaogZdnm0lVK5fFoyInN4HrAZJENuB5UYbfO+aeDD5wSYp368Z
	Qw925zTGNqn9KB8bvqTPS5bCrc83srZwOTRw8isFnSBamDxxD1hK/6y27NFG6Q/Lh0FchjXHl2f
	4VJlIZ9VDp9GAYPD2rTaw9CjGjXE/w9bEKZFrrSCIpue1uHAVLbXdsfbN3xqY+mPvVtFI5VLdqK
	F5MLnXpEBCrJeeCi5Had3tbwTAPq4k26jNcyVQKI+Ar+qpfIhvkh5/m+ceiAVyCYYoCsRU1O17L
	XKpV1PTBzrC2Q=
X-Received: by 2002:a05:693c:37cb:b0:38d:6a0e:32d4 with SMTP id 5a478bee46e88-38d6a0e3492mr8710145eec.31.1798657869084;
        Wed, 30 Dec 2026 11:11:09 -0800 (PST)
Received: from fedora ([187.120.159.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm86724903eec.3.2026.12.30.11.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:11:08 -0800 (PST)
From: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
To: shivam.deolankar@gmail.com,
	nkapron@google.com,
	gregkh@linuxfoundation.org,
	tiwai@suse.de,
	trintaeoitogc@gmail.com,
	nogikh@google.com,
	aichao@kylinos.cn,
	x-professor@outlook.com,
	skunkolee@gmail.com
Cc: linux-usb@vger.kernel.org
Subject: [PATCH] usb: gadget: f_midi2: add lock to transmit
Date: Wed, 30 Dec 2026 16:10:53 -0300
Message-ID: <20261230191053.303256-1-trintaeoitogc@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

the set_alt/disable/unbind can compete with transmit. This will
invariably lead to a use-after-free once that any information can be
freed and subsequently in a concurrent thread attempted used.

create a new lock inside f_midi2, initialize this lock in
f_midi2_alloc(), create a stopped flag to indicate that transmit is
current stopped and create a transmit_pending to storage a transmit
schedule to future.

SCENERY 1:
CPU 0                      			        CPU 1
/* START TRANSMISION */
f_midi2_ump_trigger()
=> f_midi2_transmit()
==> f_midi2_begin_transmit()
    transmit_pending = 1
===> spin_trylock_irq_save()
   /* aquire transmit lock              	/* START UNBIND */
    * if acquired success:                  f_midi2_unbind()
    *    if transmit stopped:               /* Aquire transmit lock.
    *        spinunlock, return false        * waiting transmit end
    *    else
    *         transmit_pending = 0
    *	      return true                    * ...
    * else:
    *     return false */
====> process_*_transmit()
=====> spin_unlock                           * transmit end:
                                             * stopped = true
					 	 * ...

/* TRY TO START NEW TRANSMISION */
f_midi2_ump_trigger()
=> f_midi2_transmit()
==> f_midi2_begin_transmit()
    transmit_pending = 1
    /* spin_trylock_irq_save
     * transmit is stopped by cpu 1.
     * spin_unlock
     * return false.
     * transmit not occur */
                                             /* unbind occur */

SCENERY 2:
/* START set_alt */
f_midi2_set_alt()
=> f_midi2_set_stopped()
   /* here the transmit is stopped */
											/* START TRANSMISION */
											...
											=> f_midi2_begin_transmit()
											transmit_pending = 1
											if stopped
					   						spin_unlock
					   						/* here the transmit_pending
					   						 * keep 1 to do a transmit in
					   						 * future */
					   						return false
=> f_midi2_set_stopped(false)
   if transmit_pending == 1
        f_midi2_transmit_pending()
	/* if any pending transmition,
	 * DO THE TRANSMITION */

Fixes: 8b645922b223 ("usb: gadget: Add support for USB MIDI 2.0 function driver")
Signed-off-by: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
---
The f_midi2_usb_ep_disable() function was introduced at this patch:
https://lore.kernel.org/all/20261214214605.33307-1-trintaeoitogc@gmail.com/
still not in main tree
---
 drivers/usb/gadget/function/f_midi2.c | 154 +++++++++++++++++++++++---
 1 file changed, 141 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/gadget/function/f_midi2.c b/drivers/usb/gadget/function/f_midi2.c
index 295f8cb5c012..b5a9b0a92c2d 100644
--- a/drivers/usb/gadget/function/f_midi2.c
+++ b/drivers/usb/gadget/function/f_midi2.c
@@ -3,6 +3,7 @@
  * f_midi2.c -- USB MIDI 2.0 class function driver
  */
 
+#include <linux/atomic.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
@@ -137,6 +138,9 @@ struct f_midi2 {
 	int operation_mode;		/* current operation mode */
 
 	spinlock_t queue_lock;
+	spinlock_t transmit_lock;	/* protects stopped and transmit requests */
+	bool stopped;			/* transmit is stopped during teardown */
+	atomic_t transmit_pending;	/* a transmit was deferred */
 
 	struct f_midi2_card_info info;	/* card info, copied from configfs */
 
@@ -438,6 +442,30 @@ static void put_empty_request(struct usb_request *req)
 	spin_unlock_irqrestore(&ctx->usb_ep->card->queue_lock, flags);
 }
 
+static void f_midi2_transmit_pending(struct f_midi2 *midi2);
+
+/* stop or allow transmission; waits for an in-progress transmit to finish */
+static void f_midi2_set_stopped(struct f_midi2 *midi2, bool stopped)
+{
+	unsigned long flags;
+	bool pending;
+
+	spin_lock_irqsave(&midi2->transmit_lock, flags);
+	WRITE_ONCE(midi2->stopped, stopped);
+	spin_unlock_irqrestore(&midi2->transmit_lock, flags);
+
+	if (!stopped) {
+		pending = atomic_xchg(&midi2->transmit_pending, 0);
+		if (pending)
+			f_midi2_transmit_pending(midi2);
+	}
+}
+
+static bool f_midi2_is_stopped(struct f_midi2 *midi2)
+{
+	return READ_ONCE(midi2->stopped);
+}
+
 /*
  * UMP v1.1 Stream message handling
  */
@@ -471,6 +499,9 @@ static int reply_ep_in(struct f_midi2_ep *ep, const void *buf, int len)
 	struct f_midi2_usb_ep *usb_ep = &ep->ep_in;
 	struct usb_request *req;
 
+	if (f_midi2_is_stopped(ep->card))
+		return -ESHUTDOWN;
+
 	req = get_empty_request(usb_ep);
 	if (!req)
 		return -ENOSPC;
@@ -529,7 +560,7 @@ static void reply_ump_stream_string(struct f_midi2_ep *ep, const u8 *name,
 	unsigned int pos;
 	u32 *buf;
 
-	if (!*name)
+	if (!*name || f_midi2_is_stopped(midi2))
 		return;
 	req = get_empty_request(usb_ep);
 	if (!req)
@@ -740,7 +771,7 @@ static void f_midi2_ep_out_complete(struct usb_ep *usb_ep,
 }
 
 /* Transmit UMP packets received from user-space to the gadget */
-static void process_ump_transmit(struct f_midi2_ep *ep)
+static void process_ump_transmit_locked(struct f_midi2_ep *ep)
 {
 	struct f_midi2_usb_ep *usb_ep = &ep->ep_in;
 	struct f_midi2 *midi2 = ep->card;
@@ -767,6 +798,90 @@ static void process_ump_transmit(struct f_midi2_ep *ep)
 	}
 }
 
+static void process_midi1_transmit_locked(struct f_midi2 *midi2);
+
+/*
+ * Try to start a transmit.  A pending flag is set before the trylock so
+ * that the current owner cannot miss a request that failed to take the
+ * lock before it unlocks and checks the flag.
+ */
+static bool f_midi2_begin_transmit(struct f_midi2 *midi2,
+				   unsigned long *flags)
+{
+	/*
+	 * transmit_pending keep 1 if any transmit/set_alt/unbind/disable is
+	 * running, until set_stopped(false) is called
+	 */
+	atomic_set(&midi2->transmit_pending, 1);
+	if (!spin_trylock_irqsave(&midi2->transmit_lock, *flags))
+		return false;
+
+	if (READ_ONCE(midi2->stopped)) {
+		spin_unlock_irqrestore(&midi2->transmit_lock, *flags);
+		return false;
+	}
+
+	atomic_set(&midi2->transmit_pending, 0);
+	return true;
+}
+
+static void f_midi2_process_pending_transmit(struct f_midi2 *midi2)
+{
+	struct f_midi2_ep *ep;
+	int i;
+
+	switch (READ_ONCE(midi2->operation_mode)) {
+	case MIDI_OP_MODE_MIDI1:
+		process_midi1_transmit_locked(midi2);
+		break;
+	case MIDI_OP_MODE_MIDI2:
+		for (i = 0; i < midi2->num_eps; i++) {
+			ep = &midi2->midi2_eps[i];
+			process_ump_transmit_locked(ep);
+		}
+		break;
+	}
+}
+
+static void f_midi2_transmit_pending(struct f_midi2 *midi2)
+{
+	unsigned long flags;
+
+	do {
+		if (!f_midi2_begin_transmit(midi2, &flags))
+			return;
+		f_midi2_process_pending_transmit(midi2);
+		spin_unlock_irqrestore(&midi2->transmit_lock, flags);
+	} while (atomic_xchg(&midi2->transmit_pending, 0));
+}
+
+static void f_midi2_transmit(struct f_midi2 *midi2,
+			     struct f_midi2_ep *ep, bool midi1)
+{
+	unsigned long flags;
+	bool first = true;
+
+	for (;;) {
+		if (!f_midi2_begin_transmit(midi2, &flags))
+			return;
+
+		if (first) {
+			if (midi1)
+				process_midi1_transmit_locked(midi2);
+			else
+				process_ump_transmit_locked(ep);
+			first = false;
+		} else {
+			f_midi2_process_pending_transmit(midi2);
+		}
+
+		spin_unlock_irqrestore(&midi2->transmit_lock, flags);
+
+		if (!atomic_xchg(&midi2->transmit_pending, 0))
+			return;
+	}
+}
+
 /* Complete handler for UMP EP-in requests */
 static void f_midi2_ep_in_complete(struct usb_ep *usb_ep,
 				   struct usb_request *req)
@@ -784,7 +899,7 @@ static void f_midi2_ep_in_complete(struct usb_ep *usb_ep,
 		return;
 	}
 
-	process_ump_transmit(ep);
+	f_midi2_transmit(ep->card, ep, false);
 }
 
 /*
@@ -1004,7 +1119,7 @@ static void fill_midi1_pending_buf(struct f_midi2 *midi2, u8 cable, u8 *buf,
 }
 
 /* try to process data given from the associated UMP stream */
-static void process_midi1_transmit(struct f_midi2 *midi2)
+static void process_midi1_transmit_locked(struct f_midi2 *midi2)
 {
 	struct f_midi2_usb_ep *usb_ep = &midi2->midi1_ep_in;
 	struct f_midi2_ep *ep = &midi2->midi2_eps[0];
@@ -1068,7 +1183,7 @@ static void f_midi2_midi1_ep_in_complete(struct usb_ep *usb_ep,
 		return;
 	}
 
-	process_midi1_transmit(midi2);
+	f_midi2_transmit(midi2, NULL, true);
 }
 
 /* complete handler for MIDI1 EP-out requests */
@@ -1311,9 +1426,10 @@ static int f_midi2_set_alt(struct usb_function *fn, unsigned int intf,
 	else
 		op_mode = MIDI_OP_MODE_MIDI2;
 
-	if (midi2->operation_mode == op_mode)
+	if (midi2->operation_mode == op_mode && !f_midi2_is_stopped(midi2))
 		return 0;
 
+	f_midi2_set_stopped(midi2, true);
 	midi2->operation_mode = op_mode;
 
 	if (op_mode != MIDI_OP_MODE_MIDI1)
@@ -1326,11 +1442,15 @@ static int f_midi2_set_alt(struct usb_function *fn, unsigned int intf,
 		}
 	}
 
-	if (op_mode == MIDI_OP_MODE_MIDI1)
-		return f_midi2_start_eps(&midi2->midi1_ep_in,
-					 &midi2->midi1_ep_out, fn);
-
-	if (op_mode == MIDI_OP_MODE_MIDI2) {
+	if (op_mode == MIDI_OP_MODE_MIDI1) {
+		err = f_midi2_start_eps(&midi2->midi1_ep_in,
+					&midi2->midi1_ep_out, fn);
+		/* if start ep failed, the midi2 is not available to transmit.
+		 * Return without set stopped false
+		 */
+		if (err)
+			return err;
+	} else if (op_mode == MIDI_OP_MODE_MIDI2) {
 		for (i = 0; i < midi2->num_eps; i++) {
 			ep = &midi2->midi2_eps[i];
 
@@ -1340,6 +1460,7 @@ static int f_midi2_set_alt(struct usb_function *fn, unsigned int intf,
 		}
 	}
 
+	f_midi2_set_stopped(midi2, false);
 	return 0;
 }
 
@@ -1465,6 +1586,7 @@ static void f_midi2_disable(struct usb_function *fn)
 	struct f_midi2 *midi2 = func_to_midi2(fn);
 	int i;
 
+	f_midi2_set_stopped(midi2, true);
 	midi2->operation_mode = MIDI_OP_MODE_UNSET;
 
 	f_midi2_usb_ep_disable(&midi2->midi1_ep_in);
@@ -1495,10 +1617,10 @@ static void f_midi2_ump_trigger(struct snd_ump_endpoint *ump, int dir, int up)
 	if (up && dir == SNDRV_RAWMIDI_STREAM_OUTPUT) {
 		switch (midi2->operation_mode) {
 		case MIDI_OP_MODE_MIDI1:
-			process_midi1_transmit(midi2);
+			f_midi2_transmit(midi2, NULL, true);
 			break;
 		case MIDI_OP_MODE_MIDI2:
-			process_ump_transmit(ep);
+			f_midi2_transmit(ep->card, ep, false);
 			break;
 		}
 	}
@@ -1982,6 +2104,7 @@ static int f_midi2_bind(struct usb_configuration *c, struct usb_function *f)
 
 	midi2->gadget = cdev->gadget;
 	midi2->operation_mode = MIDI_OP_MODE_UNSET;
+	f_midi2_set_stopped(midi2, true);
 
 	status = f_midi2_create_card(midi2);
 	if (status < 0)
@@ -2098,6 +2221,7 @@ static void f_midi2_unbind(struct usb_configuration *c, struct usb_function *f)
 	struct f_midi2 *midi2 = func_to_midi2(f);
 	int i;
 
+	f_midi2_set_stopped(midi2, true);
 	f_midi2_free_card(midi2);
 
 	f_midi2_free_ep(&midi2->midi1_ep_in);
@@ -2868,6 +2992,10 @@ static struct usb_function *f_midi2_alloc(struct usb_function_instance *fi)
 	++opts->refcnt;
 
 	spin_lock_init(&midi2->queue_lock);
+	spin_lock_init(&midi2->transmit_lock);
+	/* still no exists ep active to transmit */
+	midi2->stopped = true;
+	atomic_set(&midi2->transmit_pending, 0);
 
 	midi2->func.name = "midi2_func";
 	midi2->func.bind = f_midi2_bind;
-- 
2.98.0

