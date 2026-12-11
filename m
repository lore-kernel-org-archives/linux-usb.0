Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006837;
	b=v15m34XaP4tj9dfsFAamAaWZ5ljHdCOIaGKy8eYFpsT/yMn565CeonP+4zkXTzxLrbY1
	 zhUTVNTEqU0vsedcWJrT7ytuaD9XnapVLpJuH1Hbd3GTyw6jIILVSmFbpuureEGNywWZ1
	 q678aq0nCzLa+xx4rQjIvxb5CXaTn2/oKAkdOEsbkrV8wWHywFnQba7z0wdGakTmJFzf5
	 dZzJLlUAqPm8vst+HOJogbqqIXZ6jppQz3L6NlfU0XndCPDcXbD9m+M/wiNWJAonOZ9xn
	 Ni8MkCnTya15j63OUWvFJcVBXQbKIBJplD0cqPRZznwwGiYWMgLzBPiUdTJIZlKpScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvBH2yEP0zpwRBzLkCb1qFqFswAPmUXUR7V8FSl41f0=;
	b=MhKIr5keKl4BO0ykUtizsrFPTgQyY0aFMZMX2vysINZWF8XfpQJjHQ33fHMVc8hpucI8
	 SCybkUr0uUIwLb7sTdJHEq7VUWKfClCQ1UzxChSUWXyfQ8Mlh2y7iehXnJNwHYZ9DCHFG
	 hCaUd7alptrByN81Iy0r6LA5zkk2Er5in5c75j8E/+T8VYvXilyFDJJBBLKxzt3SN3wEZ
	 rdPpMwltuoFuU5hHIstyFiCxQKji87aEaYZ777aibVcorBnRxo5oi3aotRlzROxWE/3IF
	 2p+tEhTFXK7KBvK4MNUQ1LproHyEUAf49+bAkVh8nXgv30oA4dFTTrDOSrjKug+yEDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESWc4gzE;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A24606A336
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A24606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESWc4gzE
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc309cb7afso1684625e9.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006835; x=1797611635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvBH2yEP0zpwRBzLkCb1qFqFswAPmUXUR7V8FSl41f0=;
        b=ESWc4gzEasfbuTp5Mik+9vBBOUuPan2AoKTNrNfbiAuYfU/MB9Xz0qEPsMjEapYmHE
         bGnySKGOaYqxbdrDK72xfW1SkWPlIpz/liZtBD4KJbNfmQxg01QexyfnUrkj6WrFPGVG
         Kuyii99sROBIGCie0mfpkp7XY6UhrUnNTnlItAOFZ/oyZZCCgEEWpU6h7IyTRGqLIRm2
         HJgVJ6IlF/TmTVISUszjEaKAy/9DZ+uSD5ZSjFKgXDppFw04HmSCNKOJAfwduL+uFhoy
         CDTWYVhPUldhOJWjhMyGcu4FGXLxeHrGSNnOZ1pZNGmT/UFUa+WRkTJFAn07dmrivppB
         D++A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006835; x=1797611635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvBH2yEP0zpwRBzLkCb1qFqFswAPmUXUR7V8FSl41f0=;
        b=B6gr1u1eTSZn4BZQyW3JESCeZXWTifYQ8Ix0l3EDS//osb/PnQ7QZWpBCZESlrUWwE
         R5LcsIzwItzQldi2uIypjdBRRDTGWcPi3LmFzA7ceMxKKSo7EIlU1ZLs4qjWXaa4STbW
         T66YXJctaR2nfqUOZSDTbCAPT6VsVvZ22OclXfb66E1Z6Wpntyn1lVrKf8gYmWZtn1w2
         g5gDodTUGnAzx2SziAItMzrFCZUIJPd4LwMjiVUJq7QURG6jgRWxTYvbR/qWpWLVMT4f
         5MkHZsfRNYuvy940QOwUq/Skhz5O9DQ7ms3BCj1IKnfNNDMk+Kn/HcQ0emUFyewfUP62
         iF4g==
X-Forwarded-Encrypted: i=1; AL+hErES/CJIFO0fWVaK3csoSy6NmLaBjgXrJ8i8uoXJm+wKGxcGo4ZvVwaizoyqSUgYj7II9YWmloGyxA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/guGroq/Izy4k5DhpdXfzfBny+cTxFx/4v2ofCeYIIa+/y7sQt
	naZ7+85hE7er4+gOD/5Wy2abaFvO+TRbstBoDOcoe0I9fQRIAvhXmwy4
X-Gm-Gg: AZFdTZffFMf3SqsOt+2x+aEYdgDbBgDxh3HIcPetJrcbGmdplhdqiGeng/UoBtPpzkt
	ivZfCE90NgDOCi2VfKpgdTJnyt4kPurYxxncjo3M4JIu2NTg1Zwj9Op//o7lQ9im7Rjb0Tajuu/
	fWkcfmZCBXM9Sr2dH4D4K6MNm9w/IpTsl6WN6VN9MnCeZJyVCtizL+6i2a2icZ7Z7+wt9OQvMfN
	QYuQ2j/0CsdyHxaHEHnhSS2DYQUFyA2dd9CaaD8ttYJoeVGLDjpl0aTDtqwXL2lB4q66T9hTfyS
	emT3MmiqCfmjP8HOWS85Bu/0uPj6xr0Jh5McpcLz1QuDanWa3BOakoztKOoyrudzHuEOK9lzVUe
	JEoBeXKqlzlW2UslxEZ8UAVHHzrkgbx4Cay1UEZYqrG2GVWQSSFfhxvh7wFx+W7KdqZGTuD0Xul
	gVwgnpf9UlS6ytBg92/UkTskjy+7ohgP129UcUesQt34wEuTOucrKTKn9LXYCacwgbCtdGsDL4G
	gaxu5R2sKpCyZGH+u00ILwqLtCuJ9d6eHYYb6ZQDS9IBs14D24TZlI6WTloBNr8YQMWB7KkBjOj
	tqa50YbJRWuvjLuiQ4OY0gl3lyJ/HrpgEjRIVHNAwURWomFZPPCUEiCgwCw5qGjOemBnRpz26+q
	lrKyYKa9vbJU0FWOSbRxt1VREqhHNZnHn49HqpZf2TV47cUfoXsaxWkw4swhm9XSERiiybJ2afL
	nL9mxUWTLhe2Ah3GiMdPd+6Ue3zHlXDfjFuXVHzNlO
X-Received: by 2002:a05:600c:a204:b0:4bc:e61:2011 with SMTP id 5b1f17b1804b1-4bc279a10eemr46073445e9.2.1797006835103;
        Fri, 11 Dec 2026 08:33:55 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:54 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v4 1/6] USB: core: factor out waiting for an urb to become idle
Date: Fri, 11 Dec 2026 17:33:46 +0100
Message-ID: <20261211163351.63686-2-ms1qaz@gmail.com>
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

usb_kill_urb() and usb_poison_urb() both wait on usb_kill_urb_queue
until the urb's use_count drops to zero, that is until the urb has been
given back and its completion handler has returned. Move that wait into
a helper, so that the next patch can wait for several urbs without
open-coding it.

No functional change.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Suggested-by: Oliver Neukum <oneukum@suse.com>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/core/urb.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index ae0d61b50..ec302a61c 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -681,6 +681,15 @@ int usb_unlink_urb(struct urb *urb)
 }
 EXPORT_SYMBOL_GPL(usb_unlink_urb);
 
+/*
+ * Wait until an URB that has been blocked and unlinked is idle, that is
+ * until it has been given back and its completion handler has returned.
+ */
+static void usb_wait_urb_idle(struct urb *urb)
+{
+	wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count) == 0);
+}
+
 /**
  * usb_kill_urb - cancel a transfer request and wait for it to finish
  * @urb: pointer to URB describing a previously submitted request,
@@ -722,7 +731,7 @@ void usb_kill_urb(struct urb *urb)
 	smp_mb__after_atomic();
 
 	usb_hcd_unlink_urb(urb, -ENOENT);
-	wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count) == 0);
+	usb_wait_urb_idle(urb);
 
 	atomic_dec(&urb->reject);
 }
@@ -772,7 +781,7 @@ void usb_poison_urb(struct urb *urb)
 		return;
 
 	usb_hcd_unlink_urb(urb, -ENOENT);
-	wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count) == 0);
+	usb_wait_urb_idle(urb);
 }
 EXPORT_SYMBOL_GPL(usb_poison_urb);
 
-- 
2.54.0 (Apple Git-157)

