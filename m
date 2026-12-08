Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745991;
	b=u+y6nb/gKFbDskKRgVy4aMv8A+3GAOhXkaf2Gr4D6bBWY8S3rEeR0AtilHnv03yBexKH
	 8U2OVr2+TIt+QfZ5Xa8IUho73t9lQxtwYo3yWCN6WKfwwBT12xLa7ikyhFJJlJTa6AwcP
	 DF4Y2VosfN1gDtSzfgU8U4sYyqQYMXbhmrNyVoZAEGN8sqhrDHMb47VzciZZQTe/uIba+
	 0yZ2h30NMevF9xkijZKoxwI6Sa7TDw2UTbGtCKgQyecXCGu3zPZwg+wi16dTfuqN6wqnH
	 VUfkBV4lLHd8qpSRkX3NZUwQhwH2v3C3j88rA7F2F1ZlBx9OJMFajRDmGi5FxVOr37g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JaJ42Hugw5gmjDBZVCnb9e6NFDtsmpX0rapngF9KxhU=;
	b=r8JppK0SGsQll8Ra9Ubsi8w4n2l1Ps+8L94VZ+tFrTQJ7pY/ii4E3Z1XPyzIz/GGAjtQ
	 iHgq+tP5wecYK2CGx1YzASs4a8PHTASQJoS51VOvpxbW6xf3UdTip6TiwFZei14lxKf4M
	 9F5E1H6rEk8HFju6aMwP+sNbycrJuXZJO2cTWTp5fVdcVMKM8PyPRKlntDinVRn3b9cHb
	 YG2cmUcVkfROsDp2NEXLonnaiNkWho58Ia8CTm6GdlGLBoghTA//Y363WC9UnoOery0Uu
	 Sa2MhXCKv3JZJW/K6LO9pohKaZprEQwiTtKRDx1TQTCZfBa/+m9ANhasi+BvsdYOdVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6a64QVA;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FA4606A689
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FA4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6a64QVA
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so21396f8f.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:06:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745989; x=1797350789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JaJ42Hugw5gmjDBZVCnb9e6NFDtsmpX0rapngF9KxhU=;
        b=L6a64QVAmw8ukVG8uLgr0wdg0ceIS/t+DBp10z8ZsRgcPNlPwphhKtjsEa6u2DBYKS
         cP5Xn0k8Sj0dONPIS7ith8cNFF54Dl7CUdFQsSfHoWVetm6BuJnuU8WHWYvZtdQ609Nm
         hKCdtsQfdiT2kBa4R1DnZWtpHUBoXw/mLeCSf6bVjUyGgCuXmeN8Tea22V/k94vQlpIE
         iuzHs+LRWuHeqx+Ebb89KS/KK2JYu9h/XojFBIkIt6/uGq5Tr8vOH1Hhw+iCTahXF9DF
         AnfBhPJ1I6vd4NbdOWd9KP7MJweETwbJhyz7RSrvdALZsFbcXl52r6t+1QmZAybR2VMr
         s2RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745989; x=1797350789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JaJ42Hugw5gmjDBZVCnb9e6NFDtsmpX0rapngF9KxhU=;
        b=UhAtHD7my/UO7aKOZCikIkZYw+isFSNrtozlHyIRCsqhiXUK84mlZpMOjOzNoJKETa
         NsIn7SP06sWkpeNDKa6hLflTGludPfnyqMBUV0sUOg38LhATWDnWHh6dJwJLQ63VpSkt
         9NrayKu/Fu0NAUmttocAmw+ufWmUPqgH84A6xSGRrMabSDMrQs9GpZwUuf3y3JTZFn6k
         rhdRKKYGtdTuBlRp9ZmIAENma9++ZbySs2yzpnyREr5BxlGoqV9E4sAvUk6GHPqncFIo
         MCVDZ5tLqaOOxp/JihzivjXWe1kqe+wDXhwUQqYx8+mQsVTY3/csW19FM1JFykRSol7k
         uq7A==
X-Forwarded-Encrypted: i=1; AL+hErH83oRjA1zI2KAn4l7GOimmDOeNTwWQLtnnk+UNJ/FmUcHLce/Kc/tftGbVjTzqdjBVwD0Em8sBUKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFy9xFFsbx3VObHjEPEHsJlNyj91lBE5DVgl/0AX4pA/DnBtON1
	jUZGyDH0NADyscemq7IWGAdomQouoSVXze2Lzd1CCaN0GD+3oPg2PuR7
X-Gm-Gg: AZFdTZfXBG3d6k/wNFTAzQy1gxE7IVJHpwj7Su+EZ/UehQykvqHbRsHIRODuS/xSUIb
	HbVJ/XaZOJtvJMHvDpe87LagKEd1IAe54MuPJbXsnYFKpDY+6tJQcpLX6Vq5fF3qmQucbSf0q/1
	DLKoTX8LHlOUaj547ZTFtD7ODePc/10oYchyuD/WnInYjD/oBXrAayMFnybUray/FkVWPZMCKED
	Z/oefWhX/wMQDHqXIjddw8FDc1fYIhv8T2LZGKpIFzNdSCobte65Ntl6TLc3N+1ijZo+uOavvVe
	Q4bvxLeP4LPXb0bIg8cLuqK4UV8JB0Pe0aBe2oGaCJp1PYWrtOCSDqcWb1eBqu7zECwfr/qUoYI
	Inb7dEzoaLdxUemMzRllruW8lUsW307k3TROhfYr4+/Iwfskalup3t+cYl4ER0ZdcgWEp9//KY1
	8MLRXMkKUkHyig7MU2Kmx+achIEa5OdbYCHsppxSaeDGhKWZJIj69/DY66ujnL8uE66+fZ6LUPv
	ab1bYmLNYfff0nXwgiNea0IuFSe6iYwffy5LcoeUj7b4Yhp4wqJc/nOTW3Pf2z7iU9UQa2jvTo3
	CoH7b3FkMs81PV50pvG7uMOoOspkCslaOrLY2kyMuaqmBYojF/kqf+Tw+/Mexs59zROS9CfF+DV
	Lmi4PUqgeU/Rcmo6WeZlMAr/l2GGT4YP1oJnvuFldRpYl8fg9JfPkT4ASe0gQQvRTW1cNndcCNe
	NcmfEq44SVGGs2Iwxku7m2mAe4P9RUqzP7shhTpnI=
X-Received: by 2002:a5d:5e8a:0:b0:4a5:26ff:13d0 with SMTP id ffacd0b85a97d-4dc77566438mr9787603f8f.14.1796745989236;
        Tue, 08 Dec 2026 08:06:29 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm32739960f8f.11.2026.12.08.08.06.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:06:28 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v3 1/5] USB: core: add helpers to kill and poison several urbs at once
Date: Tue,  8 Dec 2026 17:06:22 +0100
Message-ID: <20261208160626.17200-2-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208160626.17200-1-ms1qaz@gmail.com>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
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

The following patches use the helpers in cdc-acm and usb-serial.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Suggested-by: Oliver Neukum <oneukum@suse.com>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 Documentation/driver-api/usb/URB.rst |  9 ++++
 drivers/usb/core/urb.c               | 73 ++++++++++++++++++++++++++++
 include/linux/usb.h                  |  2 +
 3 files changed, 84 insertions(+)

diff --git a/Documentation/driver-api/usb/URB.rst b/Documentation/driver-api/usb/URB.rst
index a182c0f5e..f4c306652 100644
--- a/Documentation/driver-api/usb/URB.rst
+++ b/Documentation/driver-api/usb/URB.rst
@@ -185,6 +185,15 @@ that if the completion handler or anyone else tries to resubmit it
 they will get a ``-EPERM`` error.  Thus you can be sure that when
 :c:func:`usb_kill_urb` returns, the URB is totally idle.
 
+To cancel several URBs at once, for example all the bulk-in URBs a driver
+keeps queued, call :c:func:`usb_kill_urbs` on an array of them::
+
+	void usb_kill_urbs(struct urb **urbs, unsigned int count)
+
+It blocks and unlinks all of them before waiting for any, so that the host
+controller can give them back together instead of one after another.
+:c:func:`usb_poison_urbs` does the same for :c:func:`usb_poison_urb`.
+
 There is a lifetime issue to consider.  An URB may complete at any
 time, and the completion handler may free the URB.  If this happens
 while :c:func:`usb_unlink_urb` or :c:func:`usb_kill_urb` is running, it will
diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index ae0d61b50..5cb31a7bd 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -806,6 +806,79 @@ void usb_block_urb(struct urb *urb)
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
+	for (i = 0; i < count; i++) {
+		struct urb *urb = urbs[i];
+
+		if (urb && urb->dev && urb->ep)
+			usb_hcd_unlink_urb(urb, -ENOENT);
+	}
+
+	for (i = 0; i < count; i++)
+		usb_kill_urb(urbs[i]);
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

