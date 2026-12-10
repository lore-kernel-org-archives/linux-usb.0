Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917333;
	b=k914bz5DG41rTYW9NKsq+TN1Rrlm+3xSpEWF3XPFLDiS8vl9LF5DZeR5sceDaLnn14aj
	 Jc92/8LD0exB1fa0ld1Y5lGfcjVjL4blam5UQhzIXbxJ02SebD+zycCyFGrZP9CuXBjGH
	 MdPpagIe7mcPWOIUQuYr7bl8cp56wTUO/GhiCITg6fYiycVq9E7xJs61kqox7wuC82g7i
	 Uk7FTYT3VFAoXO/xAXCLpjvj/RsMyADf2/R3S2NLpeQpek9UjekvQ69bOykVT99po0CHR
	 3YI4uMnUaGklUpMnikkopMJ3yHS2gUZiaJDELobQ4WtYJ6B+4waaELi8VvdREdr6tMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pGNjIAE4MeltHiNuZg2cJcqgzNVQKntu1zMScGf2vLQ=;
	b=reJWU2hf2qOvwqIp9oQmGRak0OIGSI80nVKmy2/175H1k6N+sVTwIpUZrfQ5W4XYDhUs
	 cIbHWDtkJFJxP1WAi/Daj7yuy5CXb/gMInBMhLLxA/HnIcm9oRFYVc1s0n75Q+lY7yAYR
	 oN07PbuoQxDfAa1/LUOX2Win3QMzGCf67XVHfaG121NY95o7M7xda32lBAe5W04zVpO6/
	 rFfLL+SE0vrVWEvfStdbUANtWDyTuU1n/xbOTQLg+l37ZgDEt3y9FMozqoyxr8BDnykGf
	 cGniKoeEsW0TeaMm6QpMHl/iZ/RgHVh3z3w3+Ii9qKtLxfjMJL7tbr8b62aTFTCAUQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbPj7bJ0;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D20606A329
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 15:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D20606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbPj7bJ0
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86428dfb8a9so16523a34.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 07:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796917332; x=1797522132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pGNjIAE4MeltHiNuZg2cJcqgzNVQKntu1zMScGf2vLQ=;
        b=jbPj7bJ03J/XdVbkPBjBRKHYuPzsxr7dMIpfjLBYyrJTKJyflvFz5VmeFPfpbjRI0l
         Yo5fZGPVK+rlZD9xvlX4aZUPGwX4gIof9plRGg+CaRtm7Cxezl4cJTqtdDZCyREm8kMI
         /fA9JYprGSs64+R0k1O/3IKJzSWLwYj2ESNdiGtsiHUzCwLuvL7da5y4EHqhDzpJTRyZ
         cRkq3jsFKiMkdBvw3+lD5/a1NXyrS1jE/4LXBkmSmNHgi+0xFhwoIq2VvG3/GOkgtulq
         tHB5XAPASMip/wRheH8pYGG+LsGJhJFa2apR/THdhfKQDxoEufRjYjymLwMKxtNmJVU0
         5I6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917332; x=1797522132;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pGNjIAE4MeltHiNuZg2cJcqgzNVQKntu1zMScGf2vLQ=;
        b=t0QAvG77C31SgEFedweERze7clSxAelxO0QvlhhwIsiOGGK9yRLyNvrGoITxiHm5/5
         y654OUzRdn1ktTKSAPHnXrmhPq2ii1gH8Ha8ibhH98841R1u9dMqKef5YtoUjnf7nBCX
         i0t1dFM0j7boYx9VZfKlaj1EEXvL3AQzQu5Bg9FDKhbkRkLrXjB63FYvN5ZNqrIu4std
         QD/I6B72YpbphVTG/NZKUyNzXkGRJqNA3pd32O19KCL2aj9zJs4vMrbadrUCwIX4nHWc
         6Im3g55FiZzRzQze80hpH2fm2uP2GEeV/OVz1c+hOBDnKX8zAlD0iVPQbAxRNpFwXFPo
         4K0g==
X-Gm-Message-State: APuU4Z9dpegfl1CgasgpavqKg3DFo20bO7nsshRzPWbMr0OOpWLnA327
	jXgGrqWsXSXm78vPMYU3LQyH9xsk5cBFRuM9hGa8M5sSIZhJVTBoeQoN
X-Gm-Gg: AZFdTZdu//G0J6vctSSS46bXjGKW0e62BddK4Dg2miaYYPLL6Y2h11LY9hY14lb/0i4
	sszMCNpRPQtsWcYIB50n4QFIzn8p/BbSE2PgxMXB9Q4cJm1ZWLUEStwlMdKqcoMvIJKxfMULBN8
	t2ii9evMtE6kChDgXRIVTxLlgTEGeh/CAggBHY19eV36RBqD4mN/8CMTJQL42kbD6r6oi1BBlR2
	bu8Hl4g1s9Kl7JaywUd/YYlTjvzNKdHs6t2Ro7c0ynHlnYsgIYVqjLYvfPVOBNLvQPcXRn4lS6f
	xgM9uHjDupSnRgktEsZEsRwTwJQJBhBSfa0HpHm9qS8lBgVydBaIbxQfjW7/FCsmtfRxkhYMZZA
	SAIpTDfzQbI6Y1XahDpqOX+gUw9Tr4fGOL6avmt3UfSst+kVsbhzRT+N3du5HmT+gDf+bhQM/1u
	jFszzUHFkYr3YuJj1/byu2DveFvcSCHco1zD4HqGMNIOtQsnwIzwK5fruMD2CPgaEtPxxeds32o
	TeC2gnVeP7JuvFK0Qufa7baX6tk1veM7YEzcgpF28VZPSpKSo++EQHjKIwL5gcYZarh5IgoT78e
	H7X41CAv+/w/SobTwwzuPGfhbcdlqWcTdHDjkKnmIk34HFMd8w9qjY+7NSeVo2/DuBe+UvLN9V9
	yixWTU0uZyU0b63EJ1p6zFA62EtV44SdhDKvMSsQob8F7tDBdfLfi1j6wq1sdbG6LkA6OlX1Ptw
	8=
X-Received: by 2002:a05:6830:25d3:b0:806:d79a:c932 with SMTP id 46e09a7af769-8643c55b92amr4941855a34.20.1796917332226;
        Thu, 10 Dec 2026 07:42:12 -0800 (PST)
Received: from localhost.localdomain ([66.244.70.40])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55d5b2sm5985731a34.1.2026.12.10.07.42.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:42:11 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Thu, 10 Dec 2026 10:42:09 -0500
Message-Id: <20261210154209.78149-1-chinmay.singhania@gmail.com>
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
on 64-byte full-speed bulk endpoints), any userspace writer polling for
EPOLLOUT (such as pyserial with a write timeout shorter than 500 ms)
sleeps on tty->write_wait and suffers a spurious write timeout even
after the URB has completed.  Sharing acm->dwork also stalls TX wakeups
behind synchronous usb_clear_halt() calls during EVENT_RX_STALL
recovery.

Move tty_port_tty_wakeup() onto a dedicated struct work_struct
(acm->wakeup_work), matching usb_serial_port_work() in usb-serial, and
keep EVENT_RX_STALL and ACM_ERROR_DELAY serialized on acm->dwork.

Keep EVENT_TTY_WAKEUP in acm->flags so that cancelling acm->wakeup_work
in acm_suspend() does not lose a pending wakeup event:
- Set EVENT_TTY_WAKEUP under acm->write_lock in acm_write_bulk() and
  return -EBUSY on autosuspend while EVENT_TTY_WAKEUP is pending so
  runtime PM does not strand a waiting writer before wakeup_work runs.
- Clear EVENT_TTY_WAKEUP via test_and_clear_bit() in acm_wakeup_work()
  before calling tty_port_tty_wakeup().
- In acm_resume(), reschedule acm->wakeup_work if tty_port_initialized()
  and EVENT_TTY_WAKEUP is still set (after system sleep), or clear
  EVENT_TTY_WAKEUP if the port is not initialized.

Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>
---
Changes in v2:
- Keep EVENT_TTY_WAKEUP in acm->flags (set under acm->write_lock in
  acm_write_bulk(), cleared via test_and_clear_bit() in
  acm_wakeup_work()) and close both PM races spotted during review:
  * Return -EBUSY on autosuspend (PMSG_IS_AUTO) while EVENT_TTY_WAKEUP
    is pending so runtime PM cannot strand a writer waiting for wakeup.
  * On acm_resume(), reschedule acm->wakeup_work if tty_port_initialized()
    and EVENT_TTY_WAKEUP is still set (after system suspend), or clear
    EVENT_TTY_WAKEUP if the port is closed (including ALWAYS_POLL_CTRL).
- Link to v1: https://lore.kernel.org/r/20261209220405.68881-1-chinmay.singhania@gmail.com

 drivers/usb/class/cdc-acm.c | 27 +++++++++++++++++++++------
 drivers/usb/class/cdc-acm.h |  3 ++-
 2 files changed, 23 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 6281b18..054fc98 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -607,9 +607,17 @@ static void acm_write_bulk(struct urb *urb)
 
 	spin_lock_irqsave(&acm->write_lock, flags);
 	acm_write_done(acm, wb);
-	spin_unlock_irqrestore(&acm->write_lock, flags);
 	set_bit(EVENT_TTY_WAKEUP, &acm->flags);
-	schedule_delayed_work(&acm->dwork, 0);
+	spin_unlock_irqrestore(&acm->write_lock, flags);
+	schedule_work(&acm->wakeup_work);
+}
+
+static void acm_wakeup_work(struct work_struct *work)
+{
+	struct acm *acm = container_of(work, struct acm, wakeup_work);
+
+	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
+		tty_port_tty_wakeup(&acm->port);
 }
 
 static void acm_softint(struct work_struct *work)
@@ -633,9 +641,6 @@ static void acm_softint(struct work_struct *work)
 			if (test_and_clear_bit(i, &acm->urbs_in_error_delay))
 				acm_submit_read_urb(acm, i, GFP_KERNEL);
 	}
-
-	if (test_and_clear_bit(EVENT_TTY_WAKEUP, &acm->flags))
-		tty_port_tty_wakeup(&acm->port);
 }
 
 /*
@@ -1418,6 +1423,7 @@ made_compressed_probe:
 	acm->ctrlsize = ctrlsize;
 	acm->readsize = readsize;
 	acm->rx_buflimit = num_rx_buf;
+	INIT_WORK(&acm->wakeup_work, acm_wakeup_work);
 	INIT_DELAYED_WORK(&acm->dwork, acm_softint);
 	init_waitqueue_head(&acm->wioctl);
 	spin_lock_init(&acm->write_lock);
@@ -1650,6 +1656,7 @@ static void acm_disconnect(struct usb_interface *intf)
 	tty_port_tty_vhangup(&acm->port);
 
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 
 	tty_unregister_device(acm_tty_driver, acm->minor);
 
@@ -1679,7 +1686,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
 
 	spin_lock_irq(&acm->write_lock);
 	if (PMSG_IS_AUTO(message)) {
-		if (acm->transmitting) {
+		if (acm->transmitting || test_bit(EVENT_TTY_WAKEUP, &acm->flags)) {
 			spin_unlock_irq(&acm->write_lock);
 			return -EBUSY;
 		}
@@ -1692,6 +1699,7 @@ static int acm_suspend(struct usb_interface *intf, pm_message_t message)
 
 	acm_poison_urbs(acm);
 	cancel_delayed_work_sync(&acm->dwork);
+	cancel_work_sync(&acm->wakeup_work);
 	acm->urbs_in_error_delay = 0;
 
 	return 0;
@@ -1710,6 +1718,13 @@ static int acm_resume(struct usb_interface *intf)
 
 	acm_unpoison_urbs(acm);
 
+	if (tty_port_initialized(&acm->port)) {
+		if (test_bit(EVENT_TTY_WAKEUP, &acm->flags))
+			schedule_work(&acm->wakeup_work);
+	} else {
+		clear_bit(EVENT_TTY_WAKEUP, &acm->flags);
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

