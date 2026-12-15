Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348134;
	b=oJsk69kO6IPM3K7UQ+eQfOsa8V/lvj0etC2t7NFrqL0R5zBdm8PUd3r3p8+6XvGyEdEx
	 BjnjYPMmHTDnGf4l6WBwDebpgQA7izr7LdtTYd7YiD3AUMbz2keMCTxI17V7jt20o0cT1
	 zwcILk9fdT7Ilpso11Ij3aAqQvoKD0gtkSeYS99ibbRCgHdCljhipIKI5ofZlV3TOoDIc
	 Kw3L/6RTmyWcxh05M5Q5138chEcmo6igbaYbOjK+fNpQ9id+cp9fy7SwT9yJPYlN2CTy2
	 uk7WWDwlbASyVmPTXG799mFOO3whYzaF8xmjUsXCjQ2BxDgLM5MgBHzNlpFrJ3Ou8bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k7q3Yb523P3aoNJW/heXhk31pr/F33d78QyCu/3sP9Q=;
	b=v7foHohV1ooLhglElkEGnDuI7rRP/3BaWAng6RLMqTfI2RLagBrU699egz7WWQyvhcOv
	 RZeZcmHINPJ7qEJdOKqDUL5sR/Qq4Kx+Fgyk8FrmEmotqKVda3EJ3pon/WgLXCAhAjvxT
	 ICWvR0mHllx6J5OF/kH0z5UTmg3du64j4fqx1N/khS9GBFvVeBzQyh1ASfPATaK7kM+9u
	 c+WfI0AhSgaFrDKE8tAkfmEGHRRaW3Ithy3toC6cBvgTgPSYqT5XIG1jyUrBEUqALmX2N
	 hIjmubszoL2ByJ7XcsPb2Q2Q5G14di5mOMIWszY9lj5CyfqnjgnBPvSn6GI49jg6G7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZrBK1oM;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6872606A331
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6872606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZrBK1oM
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-865e37abe77so432316a34.2
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348133; x=1797952933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7q3Yb523P3aoNJW/heXhk31pr/F33d78QyCu/3sP9Q=;
        b=cZrBK1oMoNZL79U8jrAqz3FQFdVIinTZghGazNp+/MYifv+XyU/bumst/rxuWobOey
         q8jesu9IBMoLP4LwPX37aLIZPCbe6zB65cGfgiPng12il2A5NEapF0Nq83da7GwqrYde
         G/9QGwM7Fm956ZHvwqWPGayUZjPaU4fNUTG5A8fnjXHObIw76laQ7Iw6FpIZbOJT+xuH
         Jgf8zUngYkOBQbVMuAz0GRKtzeJjPYobD4UxMY0syhNi1SlM3xKDQvJTiIa2CmSbbHSv
         D558lHDncA+uR0JGpu1v6tvdv19mfx/mOYSUHdho2mH+fvo2HuxSxP3JnCqoDqWgcjFS
         bm6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348133; x=1797952933;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7q3Yb523P3aoNJW/heXhk31pr/F33d78QyCu/3sP9Q=;
        b=NM3OZmWgZRSMdW6+R9GbNHm2rNDTIq/q1L56rjtb59o2DAvYE5LYujNrSRaeQYNfI3
         t4eMgEgIWa0okY26xhME003ShJlhoObbpnmTVgubEfOeF24wAXuLFRbIAxholOagQ0YP
         GEkgfMRN07E3nV/IgLzqnf5puWSpKhAIFWQrrfFWx1HBb6MTnjcz25HyZuI0NVHQmamw
         yIW8okyff9RAT9DdCXHk8aSxdzBe2KHD/n8I/VCredpO0/1lmarc8SHERH3+Adax98W9
         L9hbuHHxT9rW3B2Gn7gy75EUJY9ESSWWR23OpoWAhK3cRBJgfNssIWu8r9OQ15yxNdQX
         jQ0w==
X-Gm-Message-State: AB4q+uFzSITVO/EM8ei3dSGT5djcvkTAH3RnwDvvuLGh3nM+o4OgiOh/
	KuKY0B/uZGxsnvPgBb0kS/dna+rNQhMosOxhxkJTI0oFSOWt39+ksCFYkdX+m0Cc
X-Gm-Gg: AZFdTZdnp1/APbiurufbx0prvE7HHHRY6vEiKO+7jSAfTToUKJZUxUCeNsOE1gfK+UX
	WGetsZHJJThn3+X2qWYiCfgN36a9dn/arzcNESp8nW5FHXwx3OEAwjRlm6cBVeUh4c71i6G5s79
	zipAchyJtaZieDDSAOgbmdepucNNwRSW3AnR06b1WLdeB7Lfz3btFF/bRBMyIBMkahqpHWpdxRB
	o/gVAtwHjN4VXumMJZpbj9t5MfG5EZaqib5c96OUUHovLZk31B2SJUgSTSstB2FcHMHTps4qNHQ
	hPnKUM38ippgGq5i2G8cZP+zUCHzB6Ke/YEVQ7PsTCAj0zXBQIfrm5+l5ObaBIghPU5UV6pGVq8
	sJJRX86BMPR4mivysY+HFyX59j/uy30XyoYXmi45+1LZ3JoygKE5aVMxXSXLs1OWdiMLDn06lMK
	Z1TMoP5WgUKnDOPlR75vPAoFlYROeokluPw9AVpNNvXpH97P0ki1x147p0ZcnFIjXEm6Tmfq0d4
	CNOerQflYcsNcJ4Gb/37nySE4VHt57D4q0AYry4nLCoNzI6vzWquL5T2e8psqpqoYaMCH/j2UvJ
	MXCS1bl9dZs+W9gZJW0H52sdjQGDCTCxtd+8n4pVJvcuZhNlMxFhtM3hx6ozRSIxLnbP0FIS6o8
	pl1dSLbuoAvpVhgHt00broC/AUYxZOD+Isn7+CWtYt925cUHQyYt3JUfVYwHni1OU3CCQHIII1o
	dzh+0AtzRZEuedR+twk80DkjpdLw==
X-Received: by 2002:a05:6830:2b23:b0:864:52bf:5810 with SMTP id 46e09a7af769-8657994da1amr2025002a34.21.1797348132611;
        Tue, 15 Dec 2026 07:22:12 -0800 (PST)
Received: from localhost.localdomain ([68.38.193.185])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961473cfsm2133205a34.8.2026.12.15.07.22.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 07:22:12 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Chinmay Singhania <chinmay.singhania@gmail.com>
Subject: [PATCH v4] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Tue, 15 Dec 2026 10:22:10 -0500
Message-Id: <20261215152210.31489-1-chinmay.singhania@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Commit 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism") merged
acm->work into the single delayed work acm->dwork so that RX stall
recovery, RX error cooldown (HZ / 2), and TX TTY wakeups all share
acm->dwork.

When a bulk-IN URB completes with -EPROTO or -EOVERFLOW,
acm_read_bulk_callback() schedules acm->dwork with a delay of HZ / 2
(500 ms).  If a bulk-OUT URB completes while that cooldown timer is
pending, acm_write_bulk() sets EVENT_TTY_WAKEUP and calls
schedule_delayed_work(&acm->dwork, 0).  Because WORK_STRUCT_PENDING_BIT
is already set on acm->dwork, queue_delayed_work_on() is a no-op and
leaves the 500 ms timer unchanged, stalling tty_port_tty_wakeup() for up
to 500 ms.

Because acm_tty_chars_in_buffer() returns
(ACM_NW - acm_wb_is_avail(acm)) * acm->writesize (typically >=
WAKEUP_CHARS while even a single write URB is in flight, e.g. 1280 bytes
on 64-byte full-speed bulk endpoints), a userspace writer already asleep
on tty->write_wait (such as pyserial with a write timeout shorter than
500 ms) can miss its deadline even after the URB has completed.  Sharing
acm->dwork also stalls TX wakeups behind synchronous usb_clear_halt()
calls during EVENT_RX_STALL recovery.

Move tty_port_tty_wakeup() onto a dedicated struct work_struct
(acm->wakeup_work), matching usb_serial_port_work() in usb-serial, and
keep EVENT_RX_STALL and ACM_ERROR_DELAY serialized on acm->dwork.

Keep EVENT_TTY_WAKEUP in acm->flags and transfer one write URB's
autopm reference to it on the 0 -> 1 transition so that suspend and
disconnect never lose a wakeup event or wedge runtime PM:
- In acm_write_bulk(), mark wb unused and decrement acm->transmitting
  under acm->write_lock, keeping the URB's autopm reference when
  test_and_set_bit(EVENT_TTY_WAKEUP, &acm->flags) transitions 0 -> 1
  (and dropping it immediately if EVENT_TTY_WAKEUP was already set).
- In acm_wakeup_work(), clear EVENT_TTY_WAKEUP via test_and_clear_bit(),
  call tty_port_tty_wakeup(), and drop the transferred autopm reference
  via usb_autopm_put_interface_async(), cleanly re-arming autosuspend
  even when autosuspend_delay_ms is 0.
- In acm_suspend(), cancel acm->wakeup_work while leaving
  EVENT_TTY_WAKEUP and its autopm reference intact across suspend; the
  held autopm reference prevents autosuspend (and guarantees a resume if
  autosuspend_check() raced an async write).
- In acm_resume(), reschedule acm->wakeup_work if tty_port_initialized()
  and EVENT_TTY_WAKEUP is still set; otherwise clear EVENT_TTY_WAKEUP
  and drop its autopm reference.
- In acm_disconnect(), after cancelling acm->wakeup_work, clear any
  pending EVENT_TTY_WAKEUP and drop its autopm reference via
  usb_autopm_put_interface_no_suspend().

Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>
---
Changes in v4:
- Drop the EVENT_TTY_WAKEUP check from acm_suspend()'s PMSG_IS_AUTO()
  path so runtime PM protection relies solely on the transferred autopm
  reference (requested by Oliver Neukum).
- Clarify the commit description for waiters already asleep on
  tty->write_wait and align the acm_write_bulk() comment.
- Link to v3: https://lore.kernel.org/r/20261210164524.16269-1-chinmay.singhania@gmail.com

Changes in v3:
- Transfer one write URB's autopm reference to EVENT_TTY_WAKEUP on the
  0 -> 1 transition in acm_write_bulk() and release it in
  acm_wakeup_work() (after tty_port_tty_wakeup()), acm_resume() (when
  the port is not initialized), and acm_disconnect() (after
  cancel_work_sync()). This avoids wedging zero-delay runtime PM
  (autosuspend_delay_ms == 0) if acm_suspend(PMSG_IS_AUTO) returns
  -EBUSY while EVENT_TTY_WAKEUP is pending (reported by Sashiko review).
- Link to v2: https://lore.kernel.org/r/20261210154209.78149-1-chinmay.singhania@gmail.com

Changes in v2:
- Keep EVENT_TTY_WAKEUP in acm->flags and reschedule acm->wakeup_work in
  acm_resume() across suspend/resume (reported by Oliver Neukum).
- Link to v1: https://lore.kernel.org/r/20261209220405.68881-1-chinmay.singhania@gmail.com

 drivers/usb/class/cdc-acm.c | 38 +++++++++++++++++++++++++++++++------
 drivers/usb/class/cdc-acm.h |  3 ++-
 2 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 6281b18..51f642a 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -606,10 +606,27 @@ static void acm_write_bulk(struct urb *urb)
 			status);
 
 	spin_lock_irqsave(&acm->write_lock, flags);
-	acm_write_done(acm, wb);
+	wb->use = false;
+	acm->transmitting--;
+	/*
+	 * Transfer the write URB's autopm reference to EVENT_TTY_WAKEUP so
+	 * runtime PM keeps the device active (or resumes it) until
+	 * acm_wakeup_work() runs.
+	 */
+	if (test_and_set_bit(EVENT_TTY_WAKEUP, &acm->flags))
+		usb_autopm_put_interface_async(acm->control);
 	spin_unlock_irqrestore(&acm->write_lock, flags);
-	set_bit(EVENT_TTY_WAKEUP, &acm->flags);
-	schedule_delayed_work(&acm->dwork, 0);
+	schedule_work(&acm->wakeup_work);
+}
+
+static void acm_wakeup_work(struct work_struct *work)
+{
+	struct acm *acm = container_of(work, struct acm, wakeup_work);
+
+	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags)) {
+		tty_port_tty_wakeup(&acm->port);
+		usb_autopm_put_interface_async(acm->control);
+	}
 }
 
 static void acm_softint(struct work_struct *work)
@@ -633,9 +650,6 @@ static void acm_softint(struct work_struct *work)
 			if (test_and_clear_bit(i, &acm->urbs_in_error_delay))
 				acm_submit_read_urb(acm, i, GFP_KERNEL);
 	}
-
-	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
-		tty_port_tty_wakeup(&acm->port);
 }
 
 /*
@@ -1418,6 +1432,7 @@ made_compressed_probe:
 	acm->ctrlsize = ctrlsize;
 	acm->readsize = readsize;
 	acm->rx_buflimit = num_rx_buf;
+	INIT_WORK(&acm->wakeup_work, acm_wakeup_work);
 	INIT_DELAYED_WORK(&acm->dwork, acm_softint);
 	init_waitqueue_head(&acm->wioctl);
 	spin_lock_init(&acm->write_lock);
@@ -1650,6 +1665,9 @@ static void acm_disconnect(struct usb_interface *intf)
 	tty_port_tty_vhangup(&acm->port);
 
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
+	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
+		usb_autopm_put_interface_no_suspend(acm->control);
 
 	tty_unregister_device(acm_tty_driver, acm->minor);
 
@@ -1692,6 +1710,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
 
 	acm_poison_urbs(acm);
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 	acm->urbs_in_error_delay = 0;
 
 	return 0;
@@ -1710,6 +1729,13 @@ static int acm_resume(struct usb_interface *intf)
 
 	acm_unpoison_urbs(acm);
 
+	if (tty_port_initialized(&acm->port)) {
+		if (test_bit(EVENT_TTY_WAKEUP, &acm->flags))
+			schedule_work(&acm->wakeup_work);
+	} else if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags)) {
+		usb_autopm_put_interface_async(acm->control);
+	}
+
 	if (tty_port_initialized(&acm->port) || (acm->quirks & ALWAYS_POLL_CTRL)) {
 		rv = usb_submit_urb(acm->ctrlurb, GFP_ATOMIC);
 
diff --git a/drivers/usb/class/cdc-acm.h b/drivers/usb/class/cdc-acm.h
index d245e60..6291c61 100644
--- a/drivers/usb/class/cdc-acm.h
+++ b/drivers/usb/class/cdc-acm.h
@@ -86,7 +86,8 @@ struct acm {
 #		define ACM_ERROR_DELAY	3
 	unsigned long urbs_in_error_delay;		/* these need to be restarted after a delay */
 	struct usb_cdc_line_coding line;		/* bits, stop, parity */
-	struct delayed_work dwork;		        /* work queue entry for various purposes */
+	struct work_struct wakeup_work;			/* work queue entry for tty wakeups */
+	struct delayed_work dwork;			/* work queue entry for error recovery */
 	unsigned int ctrlin;				/* input control lines (DCD, DSR, RI, break, overruns) */
 	unsigned int ctrlout;				/* output control lines (DTR, RTS) */
 	struct async_icount iocount;			/* counters for control line changes */
-- 
2.39.5 (Apple Git-154)

