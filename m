Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962259;
	b=CecMYlLCKEMm+ojijrbOTM8sTvHWM8xB73X4RJUxdkx2f8jja8BKeTbRYM/WY9NSKBHE
	 jBuUmmisLeREDb5J3IHMNTQ2hm9yNhoE+2Nqpah5+rN1JXdlFtIX4+x8RL1qbu8Eqtf62
	 wl5ea4p7jDrUVVuC/1mQ0uYWuUTvK6ZbJErjjcXnEbEx2EUSEDPg9OBkFVWTJh+EDbfZs
	 ToOiHz31ynQc64JQxxrHmMOEO5xZBHFvTKYKucZV0SEfv+aYt1Z5iqnwvNXb+EwwzUCeK
	 kqXIrtUiNIK6XlCYyCU7hG2lmOpPuJPie8XsDWK9EqnvsUXybMeOZjE9GacK8E4TTVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cs3p4k2yCyJmBSIlGFaUXvKZ40k/ZIKl3HYPGfwe6BM=;
	b=BfVv5tNUrqqBbFRXCPdW0NCaCCDb4SdzRcR5YYdjU5XN789dsbnoKn9T0046kTTFSzsQ
	 kpMnowQ5AxziRlz+rrxzzb70w3CxrTA5cIr6qcsT4RqOtn7LTfl8rVGTScpq56NNrlkSu
	 hRE6ENzTfJa7Hgq7KueMc7Gz2rtQ8EgW8O84n6IkofricQ9PzWFgsqp1ttidY+OTnVNfH
	 MAMbiguEskxuOwI5SWKn6BeGDTLiVkeJD40a1ChIqFmdiNHRehQMfhZ0M4lM2cZcPl6oA
	 wkpCngVBnt1E8sX55jYeZKfYj0M6lZ4jBRV7y8NEnSBGi2o5q4XH76T5GUzTj4L4cMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cTLeSZ8;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A38606A689
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 17:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A38606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cTLeSZ8
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so9941715e9.1
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962257; x=1798567057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cs3p4k2yCyJmBSIlGFaUXvKZ40k/ZIKl3HYPGfwe6BM=;
        b=0cTLeSZ87jtF193JHBmskFeMUpdCQE9ncQIArj3/f7VjLeaY15ngb2hcc3JKmkqsCL
         L7kbs9bCLgn25Cl1CfumWo7PuVlSOUlKpSdIBa2lup6OKza9WbKscqhBIgqKjm2a/AYH
         5aJ/A/Oa4BYgBkx2qavUHHpJ7DZZ1I0ipCDoFIaxwIJ4+YxG9B79xM4k2//EzWgrDL/B
         gEaoiLJrN3+K8lkqsjPFlv5yhVp7ZTrjlfPrxEUrvnY9hnNhRmO2pC0nfx+sY6GnacmH
         3YR1hZ2siRyZW9ZIIkV4tu/ysjTCxkwmYI45PNiGAw/LoBeet8u4rEYEoF6RlQ8O8k/b
         kkoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962257; x=1798567057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cs3p4k2yCyJmBSIlGFaUXvKZ40k/ZIKl3HYPGfwe6BM=;
        b=WJAToSN+nbgbohOaWBjEWcQOr4G0g060PBMKNhXSOn6erZH2Xaj6DsFJuU5XR9Axa7
         pS4miFbsYviJBwn05XxWZAWc0JLh3ybIYxqk2tFiLEOHLax0+NnCA4khkqNpjo/PIuez
         8VtWpWn5jNliiMWhljA7C51vkXm6j8/b8kwTpi66n0Q7XLbg1YHi003V7jZZQ0R+geCX
         3vcMgE38at1suO5qRwW0t4gyx/ZRleJT5RpaxnIzGZu5QQRLVNJucGbrxYBLFg04fQvQ
         47nsnaz8gTzt4gGYxE+o04fM8/1+0DjHLcVTfvXWeXXm2dgVd/tSb0/Eca0+SZib04jI
         08mQ==
X-Forwarded-Encrypted: i=1; AL+hErEplGTfzInYilMJphwv2IzzrOwwvWq+5Jy+Vc4PPq0oevZEq+/5PoqqVev7ondpClGoiXNpt9NauSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPmw8JrgJcaB77Z4/S1VPP5dWUPfnUb2a/91MkryB1tC1o+GeR
	T0JnSMePry2hd2YvJoRhuLKQhI1NjOc7cGPTmum+/UC0cGr9ltYvbHCo
X-Gm-Gg: AZFdTZc3/qnTb+HHTsgmt9ljs+XNwOclEI5YHe730fiJj5RKUCLLjbphEkZfE4c9rnl
	5SDo9/fe329HfqCfxcQS4M424I4wrorrXcPEH3EOdbvYDDI8mcxTpvtfg9LVSObxgQalO9NB0wf
	RO5RhQTC+dqV7GeDX5cQduVyttBBnGbOdaVcJLQ2CSYXWLwwcQE333I1UCnZ6n9he39f1t7tft2
	4BV7/qfUvntEpVon0UXfv3Kc8RepQHt/y2i7BPUEqYHGvS4Fi19+AQpLMMWb6BN4DSiYyefQBcg
	dwv944g9EfjkTNVuZg0DGusLNiE7liPwi+ZjeYEWqLmXg1dX+VTU0x+vknAWlYHbiAU0ZLu/pEK
	DIvN5Kx0/H/6yOGyVClLDIcSWIgUF+W27ibi9L5/mr0GKCnFBJjl4u36jCBFytD4M900DhJkhl2
	vv8CuOl1DW+9W8ic3gcmHwkbH4jIlmmUDOTOPZaGM/JjJyWylEhTxM0ACjKsSilD/c9TgBAZ7Wf
	FJ2sWtg/qZ90+tMSvfxC7R8Vt0le4mjdP1mPPnaZRbIvkeoByu0JVptyUUJ2cQqiJvN6K6vr/iO
	5eSDBym6kxwp1KMx9gE8A/MHW1/vt03HzuLazl9l1m0Li5pV8GtrLFj298Tups38UCuL9HjIdUb
	/xHlonH/xr/F1GoanM7Owz5S4WfBVAAL9AklO13hFt6Qsqbgul853gd5YL1uSg0bWTDVbC1FWJU
	i8lxfcYclVnz3CLznkxWF1upVoSDFAxwwzm9L++Y8Nmlu+HsDj5jK8UWfcFPp3
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr52342655e9.0.1797962256391;
        Tue, 22 Dec 2026 09:57:36 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:36 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v5 2/7] USB: core: add helpers to kill and poison several urbs at once
Date: Tue, 22 Dec 2026 18:57:27 +0100
Message-ID: <20261222175732.58496-3-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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

Drivers that keep several urbs queued, such as cdc-acm with its 16
read urbs, kill or poison them one at a time. usb_kill_urb() and
usb_poison_urb() wait for the host controller driver to give back each
urb before the next one is cancelled, so stopping them takes one round
trip per urb, which on OHCI is a 1 ms frame each.

Add usb_kill_urbs() and usb_poison_urbs(), which block all urbs in an
array, unlink them all with -ENOENT as usb_kill_urb() does, and only
then wait for each of them, so that all unlinks can be handled together
efficiently. Blocking first keeps an urb that completes while the
others are being unlinked from being resubmitted and then waited for on
its own. usb_kill_urbs() unblocks the urbs only once all of them are
idle.

On each endpoint the urbs are unlinked starting from the one submitted
last, so that none is cancelled while one submitted after it can still
transfer data. A new usbcore function, usb_hcd_unlink_urbs(), takes
that order from the endpoint's urb_list, so callers need not keep track
of it. hcd_urb_list_lock is not held while an urb is unlinked, so the
queue is searched again for each urb. The urbs of host controller
drivers that do not use that list, xen-hcd and oxu210hp-hcd, would
never be found there, so the helpers would wait for them until they
completed, maybe forever, although usb_kill_urb() unlinks them today.
They are unlinked first, from the last one in the array to the first,
as is any urb that has already left its queue to be given back; doing
this first means that an urb found on its queue and unlinked afterwards
is not unlinked again once it has left the queue.

vhci_hcd returns -EIDRM, without marking the urb as unlinked, for an
urb whose data it is still receiving before it takes the urb off the
queue and gives it back, so the next search would find it again.
usb_hcd_unlink_urbs() waits for such an urb before it searches the
queue again; this is the only case in which the helpers wait before
all urbs have been unlinked. For this, usb_wait_urb_idle() is no
longer static and is declared in hcd.h for use within usbcore; it is
not exported.

The following patches use the helpers in cdc-acm and usb-serial.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Suggested-by: Oliver Neukum <oneukum@suse.com>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 Documentation/driver-api/usb/URB.rst |  13 +++
 drivers/usb/core/hcd.c               | 150 +++++++++++++++++++++++++++
 drivers/usb/core/urb.c               |  91 +++++++++++++++-
 include/linux/usb.h                  |   2 +
 include/linux/usb/hcd.h              |   3 +
 5 files changed, 256 insertions(+), 3 deletions(-)

diff --git a/Documentation/driver-api/usb/URB.rst b/Documentation/driver-api/usb/URB.rst
index a182c0f5e..fda98f3dc 100644
--- a/Documentation/driver-api/usb/URB.rst
+++ b/Documentation/driver-api/usb/URB.rst
@@ -185,6 +185,19 @@ that if the completion handler or anyone else tries to resubmit it
 they will get a ``-EPERM`` error.  Thus you can be sure that when
 :c:func:`usb_kill_urb` returns, the URB is totally idle.
 
+To cancel several URBs at once, for example all the bulk-in URBs a driver
+keeps queued, call :c:func:`usb_kill_urbs` on an array of them::
+
+	void usb_kill_urbs(struct urb **urbs, unsigned int count)
+
+It blocks and unlinks all of them before waiting for any, so that all
+unlinks can be handled together instead of one after another.  On each
+endpoint it unlinks them starting from the one submitted last, so none is
+cancelled while one submitted after it can still transfer data.  With host
+controller drivers that keep no endpoint queue, it unlinks them from the
+last one in the array to the first.
+:c:func:`usb_poison_urbs` does the same for :c:func:`usb_poison_urb`.
+
 There is a lifetime issue to consider.  An URB may complete at any
 time, and the completion handler may free the URB.  If this happens
 while :c:func:`usb_unlink_urb` or :c:func:`usb_kill_urb` is running, it will
diff --git a/drivers/usb/core/hcd.c b/drivers/usb/core/hcd.c
index 8e8a5f59b..03aab06df 100644
--- a/drivers/usb/core/hcd.c
+++ b/drivers/usb/core/hcd.c
@@ -1625,6 +1625,156 @@ int usb_hcd_unlink_urb (struct urb *urb, int status)
 	return retval;
 }
 
+static bool usb_urb_in_array(struct urb *urb, struct urb **urbs,
+		unsigned int count)
+{
+	unsigned int i;
+
+	for (i = 0; i < count; i++) {
+		if (urbs[i] == urb)
+			return true;
+	}
+	return false;
+}
+
+/*
+ * Find the URB of @urbs that was submitted last on its endpoint and has
+ * not been unlinked yet.  URBs on different endpoints are not ordered
+ * with respect to each other, so the endpoints are searched in the order
+ * of their first URB in @urbs that is in use.
+ */
+static struct urb *usb_hcd_last_urb_to_unlink(struct urb **urbs,
+		unsigned int count)
+{
+	struct urb *victim = NULL;
+	unsigned int i;
+
+	spin_lock_irq(&hcd_urb_list_lock);
+	for (i = 0; i < count && !victim; i++) {
+		struct usb_host_endpoint *ep;
+		struct urb *urb;
+
+		/*
+		 * An URB not in use has nothing to unlink.  The endpoint of
+		 * every URB in use is searched, even if an earlier URB is on
+		 * it: a failing submission can raise the use_count of a
+		 * blocked URB for a moment, so use_count cannot tell which
+		 * endpoints have been searched already.  urb->ep of an URB
+		 * whose first submission is still under way may not be
+		 * visible yet.
+		 */
+		if (!urbs[i] || !atomic_read(&urbs[i]->use_count))
+			continue;
+		ep = READ_ONCE(urbs[i]->ep);
+		if (!ep)
+			continue;
+
+		list_for_each_entry_reverse(urb, &ep->urb_list, urb_list) {
+			if (urb->unlinked ||
+			    !usb_urb_in_array(urb, urbs, count))
+				continue;
+			victim = urb;
+			break;
+		}
+	}
+	spin_unlock_irq(&hcd_urb_list_lock);
+
+	return victim;
+}
+
+/*
+ * Whether @urb is on its endpoint's queue.  While it is not, urb->urb_list
+ * belongs to the URB's current owner, so it cannot be tested with
+ * list_empty().
+ */
+static bool usb_urb_on_ep_queue(struct urb *urb)
+{
+	struct urb *u;
+	bool queued = false;
+
+	spin_lock_irq(&hcd_urb_list_lock);
+	list_for_each_entry(u, &urb->ep->urb_list, urb_list) {
+		if (u == urb) {
+			queued = true;
+			break;
+		}
+	}
+	spin_unlock_irq(&hcd_urb_list_lock);
+
+	return queued;
+}
+
+/**
+ * usb_hcd_unlink_urbs - unlink several URBs, the last one submitted first
+ * @urbs: array of URBs, entries may be NULL
+ * @count: number of entries in @urbs
+ * @status: status for the unlinked URBs
+ *
+ * The URBs must all be blocked, so that none of them can be added to an
+ * endpoint queue while this routine runs.  On each endpoint the URBs are
+ * unlinked starting from the one submitted last, so that none is
+ * cancelled while one submitted after it can still transfer data.  The
+ * order is taken from the endpoint's queue.  hcd_urb_list_lock must not
+ * be held while an URB is unlinked, and URBs leave the queue as they are
+ * given back, so the queue is searched again for each URB.
+ *
+ * URBs that are not on an endpoint queue, as with host controller drivers
+ * that do not call usb_hcd_link_urb_to_ep(), are unlinked first, from the
+ * last one in @urbs to the first.  An URB for which the host controller
+ * driver returns -EIDRM although it is still on its queue, as vhci_hcd
+ * does while it receives the data of an URB it is about to give back, is
+ * waited for before the next one is unlinked.
+ *
+ * Context: task context, might sleep.
+ */
+void usb_hcd_unlink_urbs(struct urb **urbs, unsigned int count, int status)
+{
+	unsigned int i;
+
+	might_sleep();
+
+	/*
+	 * First the URBs still in use that are not on their endpoint's queue,
+	 * as with host controller drivers that do not keep one.  Doing this
+	 * first means that an URB unlinked below is not unlinked again once
+	 * it has left its queue to be given back.  urb->unlinked cannot be
+	 * used to skip them, as it may still hold the status of the last
+	 * giveback.
+	 */
+	for (i = count; i > 0; i--) {
+		struct urb *urb = urbs[i - 1];
+
+		if (urb && urb->dev && urb->ep &&
+		    atomic_read(&urb->use_count) &&
+		    !usb_urb_on_ep_queue(urb))
+			usb_hcd_unlink_urb(urb, status);
+	}
+
+	/*
+	 * Then the URBs on endpoint queues.  Each pass deals with a
+	 * different URB: it is unlinked, found unlinked or given back
+	 * already, or waited for until it is idle, so @count passes are
+	 * enough.
+	 */
+	for (i = 0; i < count; i++) {
+		struct urb *victim = usb_hcd_last_urb_to_unlink(urbs, count);
+
+		if (!victim)
+			break;
+		/*
+		 * -EIDRM for an URB still on its queue: the host controller
+		 * driver returned without marking it as unlinked, as vhci_hcd
+		 * does while it receives the data of an URB it is about to
+		 * give back.  Wait until it is idle, so that the next pass
+		 * does not pick it again.  An URB that has left its queue
+		 * cannot be picked again, and the caller waits for it.
+		 */
+		if (usb_hcd_unlink_urb(victim, status) == -EIDRM &&
+		    usb_urb_on_ep_queue(victim))
+			usb_wait_urb_idle(victim);
+	}
+}
+
 /*-------------------------------------------------------------------------*/
 
 static void __usb_hcd_giveback_urb(struct urb *urb)
diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index ec302a61c..39544a533 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -682,10 +682,11 @@ int usb_unlink_urb(struct urb *urb)
 EXPORT_SYMBOL_GPL(usb_unlink_urb);
 
 /*
- * Wait until an URB that has been blocked and unlinked is idle, that is
- * until it has been given back and its completion handler has returned.
+ * Wait until a blocked URB is idle, that is until it has been given back
+ * and its completion handler has returned.  usb_kill_urb_queue is woken
+ * only for URBs with urb->reject set.
  */
-static void usb_wait_urb_idle(struct urb *urb)
+void usb_wait_urb_idle(struct urb *urb)
 {
 	wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count) == 0);
 }
@@ -815,6 +816,90 @@ void usb_block_urb(struct urb *urb)
 }
 EXPORT_SYMBOL_GPL(usb_block_urb);
 
+static void usb_stop_urbs(struct urb **urbs, unsigned int count, bool poison)
+{
+	unsigned int i;
+
+	might_sleep();
+
+	for (i = 0; i < count; i++)
+		usb_block_urb(urbs[i]);
+	/*
+	 * Order the writes of urb->reject above before the reads of
+	 * urb->use_count below, as in usb_kill_urb().
+	 */
+	smp_mb__after_atomic();
+
+	usb_hcd_unlink_urbs(urbs, count, -ENOENT);
+
+	for (i = 0; i < count; i++) {
+		struct urb *urb = urbs[i];
+
+		if (urb && urb->dev && urb->ep)
+			usb_wait_urb_idle(urb);
+	}
+
+	if (!poison) {
+		for (i = 0; i < count; i++)
+			usb_unblock_urb(urbs[i]);
+	}
+}
+
+/**
+ * usb_kill_urbs - cancel several transfer requests and wait for them to finish
+ * @urbs: array of pointers to URBs describing previously submitted requests,
+ *	entries may be NULL
+ * @count: number of entries in @urbs
+ *
+ * This routine does what usb_kill_urb() does for each URB, but it blocks
+ * and unlinks all of them before waiting for any, so that all unlinks
+ * can be handled together.  On each endpoint the URBs are unlinked
+ * starting from the one submitted last, so that none is cancelled while
+ * one submitted after it can still transfer data.  With host controller
+ * drivers that keep no endpoint queue, they are unlinked from the last
+ * one in @urbs to the first.  Only an URB for which the host controller
+ * driver returns -EIDRM while it is still on its queue is waited for
+ * before the next one is unlinked.
+ *
+ * When the routine returns, all completion handlers will have finished
+ * and the URBs will be totally idle and available for reuse.
+ *
+ * The same restrictions apply as for usb_kill_urb().
+ */
+void usb_kill_urbs(struct urb **urbs, unsigned int count)
+{
+	usb_stop_urbs(urbs, count, false);
+}
+EXPORT_SYMBOL_GPL(usb_kill_urbs);
+
+/**
+ * usb_poison_urbs - reliably kill several transfer requests
+ * @urbs: array of pointers to URBs describing previously submitted requests,
+ *	entries may be NULL
+ * @count: number of entries in @urbs
+ *
+ * This routine does what usb_poison_urb() does for each URB, but it blocks
+ * and unlinks all of them before waiting for any, so that all unlinks
+ * can be handled together.  On each endpoint the URBs are unlinked
+ * starting from the one submitted last, so that none is cancelled while
+ * one submitted after it can still transfer data.  With host controller
+ * drivers that keep no endpoint queue, they are unlinked from the last
+ * one in @urbs to the first.  Only an URB for which the host controller
+ * driver returns -EIDRM while it is still on its queue is waited for
+ * before the next one is unlinked.
+ *
+ * When the routine returns, all completion handlers will have finished
+ * and the URBs will be totally idle, and attempts to resubmit them will
+ * fail with error -EPERM until usb_unpoison_urb() is called for each.
+ *
+ * The same restrictions apply as for usb_poison_urb().
+ */
+void usb_poison_urbs(struct urb **urbs, unsigned int count)
+{
+	usb_stop_urbs(urbs, count, true);
+}
+EXPORT_SYMBOL_GPL(usb_poison_urbs);
+
 /**
  * usb_kill_anchored_urbs - kill all URBs associated with an anchor
  * @anchor: anchor the requests are bound to
diff --git a/include/linux/usb.h b/include/linux/usb.h
index 825f03b29..98d701d07 100644
--- a/include/linux/usb.h
+++ b/include/linux/usb.h
@@ -1816,6 +1816,8 @@ extern void usb_kill_urb(struct urb *urb);
 extern void usb_poison_urb(struct urb *urb);
 extern void usb_unpoison_urb(struct urb *urb);
 extern void usb_block_urb(struct urb *urb);
+extern void usb_kill_urbs(struct urb **urbs, unsigned int count);
+extern void usb_poison_urbs(struct urb **urbs, unsigned int count);
 extern void usb_kill_anchored_urbs(struct usb_anchor *anchor);
 extern void usb_poison_anchored_urbs(struct usb_anchor *anchor);
 extern void usb_unpoison_anchored_urbs(struct usb_anchor *anchor);
diff --git a/include/linux/usb/hcd.h b/include/linux/usb/hcd.h
index 181db044c..db7cbf817 100644
--- a/include/linux/usb/hcd.h
+++ b/include/linux/usb/hcd.h
@@ -429,6 +429,8 @@ extern void usb_hcd_unlink_urb_from_ep(struct usb_hcd *hcd, struct urb *urb);
 
 extern int usb_hcd_submit_urb(struct urb *urb, gfp_t mem_flags);
 extern int usb_hcd_unlink_urb(struct urb *urb, int status);
+extern void usb_hcd_unlink_urbs(struct urb **urbs, unsigned int count,
+		int status);
 extern void usb_hcd_giveback_urb(struct usb_hcd *hcd, struct urb *urb,
 		int status);
 extern int usb_hcd_map_urb_for_dma(struct usb_hcd *hcd, struct urb *urb,
@@ -684,6 +686,7 @@ extern void usb_set_device_state(struct usb_device *udev,
 extern struct idr usb_bus_idr;
 extern struct mutex usb_bus_idr_lock;
 extern wait_queue_head_t usb_kill_urb_queue;
+extern void usb_wait_urb_idle(struct urb *urb);
 
 
 #define usb_endpoint_out(ep_dir)	(!((ep_dir) & USB_DIR_IN))
-- 
2.54.0 (Apple Git-157)

