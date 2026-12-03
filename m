Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258932;
	b=u/H8I8bxWBTLa6/vxbMnRP5uohdoZjBOx4qN5TCZLgt802uJDB5ilAeBewTfFV1wur+m
	 cimc2IfUNgIq7xpe8NoworlMTy0ixOL5LvnwBx6tgq1dunZWDdqQH96F6/ZdfsCgxt1lB
	 VsH1pEWTmtn4bjG8Phs6HJ6B3UY1yZdQbALHp8J6HNvTpkQg1A0oHH4fH6bBT5lyfZsgO
	 nAz9/xn/nMu5yqRf9JbDNjtnWoQAt7A1qCkrWyndneIGB0wQfeO7vJ0OYDwkgOhpsYSyn
	 g2/VLUCgGsZE+nUrHUuM1SrdeotfRUgsqZAkdW6VHsg2pxEipRA09eEBm1HL9fqg0Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258932;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=acsD355jsPdh8TdTQBNiKgt8e1YQHwJi6awBi0snayU=;
	b=bW8EKOZjVnGjfYD+o9xOMBpAgbz/EZIUVQLONFYLqugF2hie7rW4olumUkPvgofUJIz5
	 nZCpR+PR+9lISdM7rUgcvfhqoxR7itinny1l3hgwihThvlxoI8w6CK5McVYEzQgzlGvk2
	 +cWvG63MZ88CD7wdTtuUDe04uvZPKchocr+WsXKaMZqA+kXozPf/D0xIFgr08OXRZk3Io
	 uVdxLJV/U1/gudipFyBiAXBVQe8QIHJdboTIAaNSzEAAhmwhI4EGq8f7p8h28fgH5olvd
	 M/WDPLxYrHbB34tv0T23QDUluKqCP+zj+WUFjWXXNrech/C4bf3mRByEwVG3YKHl+0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF50F606A32D
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 00:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF50F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5adf7eacdso3684443c88.1
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 16:48:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258931; x=1796863731;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=acsD355jsPdh8TdTQBNiKgt8e1YQHwJi6awBi0snayU=;
        b=JC1DokLXcDXSBPLbx4FxamE8kB+PyKTHLqwHuEBP8kHhKvG8rIb5nVCKpmc75tTp4k
         COeZMJrAGgFsruySkhy0PNO7IY0jH0/FRLhtgQfwJl/hSlpKR4+3ssMQ2YFgT4kvySid
         ZBESayHoMAM0/GouSL/S129s4t9L/9dcI3EAa6m/sQo4owYyamq/wk+SNfR/0bLJudu4
         LEFyY1ABwNuRJ33NAPlQh261CQ7AnMQC7CZ+WXdH8tOwpQNVQO7ijp6IAHjYbS5h601z
         1oT+rC4FsbaSp9PwCZmWXIcpGo6WqgdkfFv1CjhzzSAPwjqgXMs+aeBzb7SB0DFiPj3h
         Phog==
X-Forwarded-Encrypted: i=1; AL+hErERJmy0AHSJLNnjm0E4/5+UTDHFsy6IIOEHXY6iFCnFx5vjEYXUIt3ScbsoQFPj2pB51jl0zA3PgUM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0bUGk6E5ORt9T82eeBdR4Q/guFU2WMqoIMXB6Bz5hPJQNCu+M
	T3xYOBjLD8CSTWd9E2LXPw6Jov63S69rLxQlYXY3kv+kXJYvOrUW6aFX
X-Gm-Gg: AZFdTZeV6g3vau06EUZHqRWR8e4KS93q3lTihZaoUl3/U031o5J+e9fWd/BzsqazG9E
	JJDSYVH9qmwB9jnBWB1fP0SUjVOA54fWy7S1PXUryFYXTOIPvFMGCyOB0f5xUzDxMz+bO7CgZuu
	wPBBQdgMQsNitWMlz74oNt/J4Rc3X3AQk2gh3IPf0Ulrap95pcRVr0Xf4ue/+3Kq6IkYZ5KQhRU
	SvwZG4na+u3cL2mozmmoblWMPqEIAWtm5/pFGagbb9ZGExpbr4EMJVhJy9RSVLPjbDOreh/zAZ6
	IWV0L/fsELsif5ZL6uilQPYNw0F2PyWXr26DqmIBFhQ3Q5QOEAZiSWW8nhjGsJ7rk9PcDiYO/TY
	TrL+rIjcFkrFWIMliKDej/voVW5qbDQIHzFr80pieFd/GcjiQJlPclNnesseh3a4rN9tvRCfcXV
	opn5/+QdtJxSzup05TjO9WtQxlm0eA97KXLYWbeplEEwQvL5hUHcntoUJAMz70JUMVt+P8+avbt
	qTBbt4Y4b1AyDNg/tR7SZqgtMBDa0JyeuFRzl5WnSD6nKdjGivT48tKIntn9VOZLsdwR+WN1iHG
	1R/LAF2h6ZIZ5ufgaIIt36RVqt5HhMdxxhWH/rBRbT1gB/G/i0w=
X-Received: by 2002:a05:7022:b051:20b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b556912ca9mr45889424c88.40.1796258930682;
        Wed, 02 Dec 2026 16:48:50 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([2602:feda:f390:d9f:513b:a385:56d0:4afb])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm95288870c88.1.2026.12.02.16.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:48:50 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To:
 Greg KH <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>
Cc: Oliver Neukum <oneukum@suse.com>, oliver@neukum.org,
 Hans de Goede <hansg@kernel.org>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/3] usb: core: Close anchor capture-to-increment race in
 URB giveback
Date: Thu, 03 Dec 2026 08:48:47 +0800
Message-ID: <179625892787.5518.125698105951512215@kylinos.cn>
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

__usb_hcd_giveback_urb() reads urb->anchor at entry but only calls
usb_anchor_suspend_wakeups() after DMA unmapping and usbmon hooks.
If another thread unanchors the URB during that window, the anchor
can become empty with suspend_wakeups =3D=3D 0, allowing a waiter to
return and free the anchor before the giveback increments
suspend_wakeups and later calls usb_anchor_resume_wakeups().

Add usb_unanchor_urb_and_suspend_wakeups() to re-check urb->anchor,
increment suspend_wakeups, and unanchor the URB under a single
anchor->lock critical section. If a concurrent unanchor won the race,
return NULL so the giveback does not touch the anchor.

Fixes: 6ec4147e7bdb ("usb-anchor: Delay usb_wait_anchor_empty_timeout wake up=
 till completion is done")
Cc: stable@vger.kernel.org
Cc: Alan Stern <stern@rowland.harvard.edu>
Cc: Oliver Neukum <oliver@neukum.org>
Cc: Hans de Goede <hansg@kernel.org>
Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 drivers/usb/core/hcd.c |  5 ++---
 drivers/usb/core/urb.c | 25 +++++++++++++++++++++++++
 drivers/usb/core/usb.h |  1 +
 3 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/core/hcd.c b/drivers/usb/core/hcd.c
index 8e8a5f59b319..0d7ee6b625bc 100644
--- a/drivers/usb/core/hcd.c
+++ b/drivers/usb/core/hcd.c
@@ -1630,7 +1630,7 @@ int usb_hcd_unlink_urb (struct urb *urb, int status)
 static void __usb_hcd_giveback_urb(struct urb *urb)
 {
 	struct usb_hcd *hcd =3D bus_to_hcd(urb->dev->bus);
-	struct usb_anchor *anchor =3D urb->anchor;
+	struct usb_anchor *anchor;
 	int status =3D urb->unlinked;
=20
 	urb->hcpriv =3D NULL;
@@ -1641,8 +1641,7 @@ static void __usb_hcd_giveback_urb(struct urb *urb)
=20
 	unmap_urb_for_dma(hcd, urb);
 	usbmon_urb_complete(&hcd->self, urb, status);
-	usb_anchor_suspend_wakeups(anchor);
-	usb_unanchor_urb(urb);
+	anchor =3D usb_unanchor_urb_and_suspend_wakeups(urb);
 	if (likely(status =3D=3D 0))
 		usb_led_activity(USB_LED_EVENT_HOST);
=20
diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index 5ecde5dc613e..d1d7ed6e9950 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -15,6 +15,8 @@
 #include <linux/usb/hcd.h>
 #include <linux/scatterlist.h>
=20
+#include "usb.h"
+
 #define to_urb(d) container_of(d, struct urb, kref)
=20
=20
@@ -197,6 +199,29 @@ void usb_unanchor_urb(struct urb *urb)
 }
 EXPORT_SYMBOL_GPL(usb_unanchor_urb);
=20
+/*
+ * Atomically unanchor @urb and increment anchor->suspend_wakeups.
+ * Returns the anchor to pass to usb_anchor_resume_wakeups(), or NULL
+ * if @urb was already unanchored concurrently.
+ */
+struct usb_anchor *usb_unanchor_urb_and_suspend_wakeups(struct urb *urb)
+{
+	struct usb_anchor *anchor;
+
+	anchor =3D urb->anchor;
+	if (!anchor)
+		return NULL;
+
+	guard(spinlock_irqsave)(&anchor->lock);
+	if (likely(anchor =3D=3D urb->anchor)) {
+		atomic_inc(&anchor->suspend_wakeups);
+		__usb_unanchor_urb(urb, anchor);
+		return anchor;
+	}
+
+	return NULL;
+}
+
 /*-------------------------------------------------------------------*/
=20
 static const int pipetypes[4] =3D {
diff --git a/drivers/usb/core/usb.h b/drivers/usb/core/usb.h
index a9b37aeb515b..362bfda497cc 100644
--- a/drivers/usb/core/usb.h
+++ b/drivers/usb/core/usb.h
@@ -20,6 +20,7 @@ extern int usb_create_ep_devs(struct device *parent,
 				struct usb_host_endpoint *endpoint,
 				struct usb_device *udev);
 extern void usb_remove_ep_devs(struct usb_host_endpoint *endpoint);
+extern struct usb_anchor *usb_unanchor_urb_and_suspend_wakeups(struct urb *u=
rb);
=20
 extern void usb_enable_endpoint(struct usb_device *dev,
 		struct usb_host_endpoint *ep, bool reset_toggle);
--=20
2.32.0

