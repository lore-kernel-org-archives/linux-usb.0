Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978575;
	b=lxr7rhjIPdE94KglsPi8Izv2TAGgz+w8MqPrUIH6gv+BPFWoanlVDdp371OQK+PnKDKH
	 dhLz9tlebEHQTthVFqkk/QX2gn7fXQRWm9byxLUL78/7CYW/L4KkMMvqFybMcx/1ZDjNU
	 FjkllYY+xzBI7FObdMq0E33mMkPDjVx76iVb1rC2kqpi0SqqVNHWiR9rrTOCVOMncByc4
	 L6S3DugJOmIgWik7BT6kfxuht/oHfBtSETIrVPhGyN6IdWwfm7yoZlrgvdGj9l+wLN5cY
	 AL5mbQL4ZFWmBoAHcwOR9EQuEu9GBEFaWWe2+hamJlBxhEKMO1ORqWlVXi2V4I9aBsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=8b94UyUtCJyAwa0bp8jVdNNLGmjqhSVbSQjQUtl16pM=;
	b=uzY6kvAPgTnc91zVK7P47Xuj4zeZOZQRqNR2NZTqGQnj4LQFBjNFRIX9TGmYoeSCxdPa
	 E5dRzphaorzkel8z5XCWvJvRZRgYrjRcptD1mBvs/c9kP6VIjnRJhMfasOAtmUxFuYBqW
	 /Afe3sxXisWdO5Hb5gYc9kN4Wab2J+63RS1Z9+yl/F+NPNK9tZwUUChuobhYMoP5p/GIl
	 m/cqykCkdGk8I6bNM1dwzwBz5JiSHmXREZVr9jqTd/CDFgivku8XweJGe6iLDv+K8N3JH
	 C2mJa+kSmjL8qRuN6Y2y4OKd4SwJXIQoV8eVgJ8B5/xXZji+TgL7ZhZW2eMU3eqJwYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CrCSdqMo;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C0B606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 22:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CrCSdqMo
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-588b3b686f7so1374515b6e.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797978574; x=1798583374; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8b94UyUtCJyAwa0bp8jVdNNLGmjqhSVbSQjQUtl16pM=;
        b=CrCSdqMo64fxCu9wIPNoqypIbmiRL8OCf7mqV1Eyjdjm328OIlTq4Vb5TErJYldNM5
         fd/CZ0aXis73G+kZMMO6i/qoRY1uWksSDS1qkTitFIutHCy8ynINKJvd8P7ZMF+uazpE
         QQulJ7G30df3VwZ5OYZyesLn2UtakfLPwCCxPFkVeEiLA1OLNZFWlhNMeKmplKi1JVUW
         JIDs/ebP2ShCe2Ik8jk0TnoXlBwRzTu1+Wo57EysLL+CLde6lggxgCSRalqL6m6+Ajp2
         rirca+oassJVoHOxLjwRgeI1iL/kT6loeexGmmMcuFKu3N/3AfRJVNyliPzCTNY2bnOM
         KFDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797978574; x=1798583374;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b94UyUtCJyAwa0bp8jVdNNLGmjqhSVbSQjQUtl16pM=;
        b=1omrWyh5YqaOEIW6+ieEcDURMSfCWqXD7UwYe/GH8UxJzdEOx/o/vkzK09mshIlWZ9
         HBXKQtdOQLkbDysbisKoPwRhsEyWE/2U3ESjrO7mRj/ciIjpuyTKEErMABt12VSKSm+s
         m2jwJI0qmHFPiN8cZuruxAwGiacvhp6OAVAK5OMMLEgLJMV949bxr5rd4yON9z7qG7xu
         KVa+b8GUv62G2uf6iL0aZDyavioAo9XPjnDQedlaRWL1qihMwwGQl+JEZNp4CYODh1ol
         bdbZ1W0mlra6dD36g257pdbjLBhwIZ/IZrz2bQ/6Zf7TbbMLdUMZ7LDMeAoUxx0eGTjc
         KYzA==
X-Gm-Message-State: AB4q+uFTiAn8+428Iw612r19SRBdP2JbrzeurItVfLM4Xrt6KB8uajKR
	E+//f9SBA8yOg1kgSxJuMCh/eYdGuXTpPdPfaW8AHDVXTShI/JA6o6DtTlzwmuvv+DK6nhmPS9p
	sVk1ngYhpigrlsUbP0vFRopKsuhzHzSuf35KR0h+N/8gKYxoR7UbhngRyFck75TmmTkrBMFb4eA
	hIQT5havy3WVKWM0EhBjt5siX3rPZv0wT4J3oCpxsD7AFums+BN96LKukoeY0swKB3FJGEVbw7
X-Received: from ilob7.prod.google.com ([2002:a92:ce07:0:b0:555:8624:4bd7])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1905:b0:57f:446f:836d with SMTP id 5614622812f47-589a2d3c51bmr3107736b6e.27.1797978573800;
 Tue, 22 Dec 2026 14:29:33 -0800 (PST)
Date: Tue, 22 Dec 2026 22:29:32 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222222932.3525213-1-zhenwenliang@google.com>
Subject: [PATCH] USB: ldusb: fix hang on disconnect with a blocked reader
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Johan Hovold <johan@kernel.org>
Content-Type: text/plain; charset="UTF-8"

ld_usb_read() sleeps with dev->mutex held and goes back to sleep while
the ring buffer is empty, without checking dev->disconnected, so the
wake-up from the terminated interrupt-in URB does not end it. So a
read() blocked in ld_usb_read() holds dev->mutex, and disconnect()
blocks hub_wq until the reader is signalled.

Set dev->disconnected and wake up the reader before taking the mutex,
and return -ENODEV from the read loop when it is set, as "HID: hidraw:
wake sleeping readers on HIDIOCREVOKE" (7cbf63b54471 in linux-next)
does for hidraw.

Reproduced on next-20261210 with a CASSY device emulated by a HID gadget
on dummy_hcd: unplugging it during a blocked read() hung hub_wq in 7 of
7 runs; with this patch, read() returns -ENODEV and the disconnect
completes (3 of 3). Not tested on hardware.

This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.

Fixes: 7a6f22d7479b ("USB: ldusb: fix read info leaks")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/usb/misc/ldusb.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/misc/ldusb.c b/drivers/usb/misc/ldusb.c
index 1072abab9659..ee88fea25841 100644
--- a/drivers/usb/misc/ldusb.c
+++ b/drivers/usb/misc/ldusb.c
@@ -466,9 +466,15 @@ static ssize_t ld_usb_read(struct file *file, char __user *buffer, size_t count,
 			retval = -EAGAIN;
 			goto unlock_exit;
 		}
-		retval = wait_event_interruptible(dev->read_wait, dev->interrupt_in_done);
+		retval = wait_event_interruptible(dev->read_wait,
+						  dev->interrupt_in_done ||
+						  dev->disconnected);
 		if (retval < 0)
 			goto unlock_exit;
+		if (dev->disconnected) {
+			retval = -ENODEV;
+			goto unlock_exit;
+		}
 
 		spin_lock_irq(&dev->rbsl);
 	}
@@ -761,13 +767,18 @@ static void ld_usb_disconnect(struct usb_interface *intf)
 	/* give back our minor */
 	usb_deregister_dev(intf, &ld_usb_class);
 
+	/*
+	 * A blocked reader sleeps with dev->mutex held until it sees this,
+	 * so set it and wake the reader up before taking the mutex.
+	 */
+	dev->disconnected = 1;
+	wake_up_interruptible_all(&dev->read_wait);
+
 	usb_poison_urb(dev->interrupt_in_urb);
 	usb_poison_urb(dev->interrupt_out_urb);
 
 	mutex_lock(&dev->mutex);
 
-	dev->disconnected = 1;
-
 	if (dev->open_count) {
 		/* wake up pollers */
 		wake_up_interruptible_all(&dev->read_wait);
-- 
2.98.0.rc2.307.g244b56dba8-goog

