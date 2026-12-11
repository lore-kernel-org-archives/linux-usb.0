Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006838;
	b=tV/Kz2vukWIoQbipINTljmHpzYTwXdwekS5Yhzimp4Tc4zWBe5VsWgu+nmtnozPYcjVR
	 ZPq6vEhiC0sxbevcL4xHS/lvxXxpkyVEETL8361Er3NoBKIQ179ZRM6gzanpnGnt1d/fi
	 Nqctl6u95+CYENzUOSwZZUerFVDYNGSbzk4DlRTvnj58oFjPqzS8xG0VddMTD0FxuRWnh
	 WQiroVvWggACuDHWWy712nxaPkVgXlT88nZKgZ8Y/edGvlaGxn2mfpYMoOS71IB31xYHT
	 dT9Xpz7dlFJK2PrVeYD/JkrhAwSYVbFzMnp2Q5SL0NW9RXi5DD0aDYeEvF4ohLbe9Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jErAyW67cw+w3hEmYdSUebEmJxH73L94/HNLcEjychE=;
	b=f/rCYOK73sgTzn4aqyGxuMNAxjUWbb4XIyOH2YKhb3+nS9RD6yfEY7N51FSkR+PX7L+G
	 q8VknAOLsLnhQ51GbBD5w0ngeWrjp8btBVP4IOf/iQ8mTkSbuFFjMR6mw1WDGdN3ihDEJ
	 a5A13KuSRwcScurZpIH+eW96Fg4QPtow4jDnBDAlSTU3qZQhgj/h5kAYnRD07vtBXhLzp
	 04aq2F9FD2G3Nayp2k6l+u5hwhJz2p4bZzbVQ/569Ge0iDOOIiU/1etRvvfkg4gZ53OEW
	 ICQcg9BE1M4tuQb2euq/E1dMC+8WdfqH89CSFi4lkgaWz64IVXxYmcG3zRuMhyzq+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jO6a0Zzn;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7ADA606A68A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7ADA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jO6a0Zzn
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so668331f8f.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:33:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006836; x=1797611636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jErAyW67cw+w3hEmYdSUebEmJxH73L94/HNLcEjychE=;
        b=jO6a0ZznK5Cy/oNn1HO8bRUnpcUPQKDYGArHLtfufTw7mVhyV7SmCOurfhOuPQ8DYA
         WEHlXqnhvtFiOaR9EFdgTzihnBo/hy9RdMieK2x2QpjjZ7bILg7Fi7nMb9pKYsO5VIVA
         f/11XzCI0RqZ6dx/+cIVjqDtZjdRYIPyHDmnL11UPsTWwYMRWEvPu0dkyhBoJwjo9hl4
         tit3DG1tIvsmEjPfdYo/vMsf8KPsgVTvp0RjloDblVYreYTKn9mO0A2WECuXs8UiHBqB
         1OGXFXq+ppnFJmA3ly9+QgsO4U9bOu66h0BgzZ1FUEXZLQ9yxbD5jGWmJrn7Wo+7IKOX
         qDPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006836; x=1797611636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jErAyW67cw+w3hEmYdSUebEmJxH73L94/HNLcEjychE=;
        b=CYdY5o+J69VmtXaTwEXfGoJ4/egUU5sc8XKXOGh8ZY78fKfUi23s4PjM2EGXkcviBg
         j+STcxN/jnCowjV6yrkLPiK569LuWFbBeIb8CAB7YZhdGtzDVGuYbOLJXuv5muMmVXs5
         7NWbgbDguAakrGnWPiOdSkKAIJBYQhn7XG5bAZEV3PiT9t8t4+TewECNeY1HSt/IuevF
         9neQYrgredti/C+ZC6F8cV1hfikxU/wWuXFqydvRBsSPUf8untFGdkIky2vOPIYPnaAw
         ex142hSfGCY29l9CfRzSPRnLK+2HK6C/fNAi2+dvLnN+JjVuQlzgBCyrsV7HbLQF+GKd
         1gQQ==
X-Forwarded-Encrypted: i=1; AL+hErEdUFoQjfXLQtz3hTnaW1PNCE4ePLBtbqbWGwsTpcPYga51y94y/6/ffIcB2p7MxM7pGQHsh3t0YdA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pE84vBkXhvLJ3UsefoBswE55xPkTCzX3QmCSPcM5NfZocqPC+
	nhk09C+YeF1KI4QcJPsbYJuq5s2P3cIDf00iH2bIfh+0Aj0U2+3Ll8n+
X-Gm-Gg: AZFdTZct70sDcrZSJJvbWqEMrEqxWyLQ8VCC7xy7QLHwg6DUoPLi4pe2P6qEy9RAyUK
	JewIcQMA3rFuiT3PQkYhf2kci+45QF6eHsA5qYbxEWfZztNbtrp/dmIBpEXaVF03MFDRgvn16Zz
	vx/SZlIXJJt5A9ftutgocBNXgrEe3LCXYJiQ05Md6zYb4BU+IzkLLy2BLda2ahMfNH3Ptz9Q1fb
	0FCY1feowhyxUZAQkVpsqajaQXupEHTSyXoE3qtLASnUYtB5O3SJgneJ5gi+4ioI1cugUa35rbw
	RGIhzRSMEv/v0M1LDtkDatus2MaFQAbwCyL+y7qN5bXLPJu8F0aHmre+cP3Wol3ry1rPI/Zt1AM
	Rq1Lf2aavBvTCJthOr643XWwYpg4ug3wSH5J1nNcmNoDT00F7D+Ys8xAc4fv854hT+hDnJCXJ6L
	hMiZ5EoZJP1fbxCEQ+eDzu77VOBUiYs/MuT99NnqG5IxR7s1xOKRbJ8DaP06YxGdnpTxPlsm1or
	bBofcBlDK6P13LGgwFQEqGjFs1ds6oaV5CdBw08J2EBqN3hsjoTBl31S8JeBoB9nbkLYZ/XNxFK
	ZAj3gp8RQNSwhBHYzfdv0w/iRf+/jauw/0K28B9Yc6bK/ASOGFFOn7McZbsaQVHNcfTWryLXVOT
	H/A1HNAxOdwFf0cfcP0eIOQd01Mezbbsqyp30Hah2khvBqaDG9uXi32MkWo266D5zJXINL3wfii
	QDVlheFBDHIX7EBjUTYyhlsnRENUMCFB0ZxxW10kTNr2ghTDtcpz83ec9EsT+u
X-Received: by 2002:a05:600c:3e16:b0:4bb:76d9:f81a with SMTP id 5b1f17b1804b1-4bc27a543dbmr61904755e9.34.1797006836115;
        Fri, 11 Dec 2026 08:33:56 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:55 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v4 2/6] USB: core: add helpers to kill and poison several urbs at once
Date: Fri, 11 Dec 2026 17:33:47 +0100
Message-ID: <20261211163351.63686-3-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211163351.63686-1-ms1qaz@gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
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
usb_poison_urb() wait for the host controller to give back each urb
before the next one is cancelled, so stopping them takes one round
trip per urb, which on OHCI is a 1 ms frame each.

Add usb_kill_urbs() and usb_poison_urbs(), which block all urbs in an
array, unlink them all with -ENOENT as usb_kill_urb() does, and only
then wait for each of them, so that the host controller can give them
back together. Blocking first keeps an urb that completes while the
others are being unlinked from being resubmitted and then waited for on
its own. usb_kill_urbs() unblocks the urbs only once all of them are
idle.

The urbs are unlinked from the last one in the array to the first, as
usb_kill_anchored_urbs() does, so that urbs submitted in array order
are not cancelled while a later one can still transfer data.

The following patches use the helpers in cdc-acm and usb-serial.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Suggested-by: Oliver Neukum <oneukum@suse.com>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 Documentation/driver-api/usb/URB.rst | 11 ++++
 drivers/usb/core/urb.c               | 88 ++++++++++++++++++++++++++++
 include/linux/usb.h                  |  2 +
 3 files changed, 101 insertions(+)

diff --git a/Documentation/driver-api/usb/URB.rst b/Documentation/driver-api/usb/URB.rst
index a182c0f5e..e08c2e66f 100644
--- a/Documentation/driver-api/usb/URB.rst
+++ b/Documentation/driver-api/usb/URB.rst
@@ -185,6 +185,17 @@ that if the completion handler or anyone else tries to resubmit it
 they will get a ``-EPERM`` error.  Thus you can be sure that when
 :c:func:`usb_kill_urb` returns, the URB is totally idle.
 
+To cancel several URBs at once, for example all the bulk-in URBs a driver
+keeps queued, call :c:func:`usb_kill_urbs` on an array of them::
+
+	void usb_kill_urbs(struct urb **urbs, unsigned int count)
+
+It blocks and unlinks all of them before waiting for any, so that the host
+controller can give them back together instead of one after another.  It
+unlinks them from the last one in the array to the first, so URBs submitted
+in array order are cancelled from the back of the queue.
+:c:func:`usb_poison_urbs` does the same for :c:func:`usb_poison_urb`.
+
 There is a lifetime issue to consider.  An URB may complete at any
 time, and the completion handler may free the URB.  If this happens
 while :c:func:`usb_unlink_urb` or :c:func:`usb_kill_urb` is running, it will
diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index ec302a61c..a3d4a4308 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -815,6 +815,94 @@ void usb_block_urb(struct urb *urb)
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
+	/*
+	 * Unlink from the last URB to the first, as usb_kill_anchored_urbs()
+	 * does, so that URBs submitted in array order are not cancelled
+	 * while a later one can still transfer data.
+	 */
+	for (i = count; i > 0; i--) {
+		struct urb *urb = urbs[i - 1];
+
+		if (urb && urb->dev && urb->ep)
+			usb_hcd_unlink_urb(urb, -ENOENT);
+	}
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
+ * and unlinks all of them before waiting for any, so that the host
+ * controller can give them back together instead of one after another.
+ * The URBs are unlinked from the last one in @urbs to the first, so if
+ * they were submitted in array order, none is cancelled while a later
+ * one can still transfer data.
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
+ * and unlinks all of them before waiting for any, so that the host
+ * controller can give them back together instead of one after another.
+ * The URBs are unlinked from the last one in @urbs to the first, so if
+ * they were submitted in array order, none is cancelled while a later
+ * one can still transfer data.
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
-- 
2.54.0 (Apple Git-157)

