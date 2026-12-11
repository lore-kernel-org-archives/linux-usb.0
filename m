Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.37.171.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965615;
	b=r/aklA4KiH7Lczazs2tRlyNRcyBVH6O6wdQkutAvl2Z64Q8UcNIFikSFXRkuCn34x2yS
	 slJ5R65o0qV9fBBKIW2KMgdXBm1AZNz9VyNpMwF3kIb3o+ZD835BQICz4HTxvwRxuf9Qk
	 jed9ikias3reHwKjvwLm8YYTRQsWCKKpO128Y88idnLYr83lUg2mUCEtIgdSskD1sJaOH
	 jo28sGrhGrMVcxnEtO8AeILuPM13b76QuLICYpajPoKswLEOGhr5w9zGDSjsJskbW1g9n
	 0VrTT9IoqZTLHbHckpzAujAs5F34Y3zOE2AgerGxJYFPaxhHkBhIXjTKPxrv+0B9+2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965615;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:From:To:Subject:Cc:Content-Type:
	 Content-Transfer-Encoding:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=u9WVWAqA1oTd8voQbrVQkQKAfVIHod4LqYO7pqjuWwY=;
	b=SaMGEv/m29KnX/p/2XUaqKGvbuUGJIqSlpn3VBCz4V6GGgcFzVUMmJYagyzHKwsswbMv
	 5MdbhOmGOFoGqDie6/ecVHXoZh0mEHQJjAxFvxNIZMSvf7jF2AMhaU6ExUzb0dsFZiGZj
	 Ik4RSb5v+u6A+90pAPbbyfA37WCj9MtptXYVrub0wElCDSHox7yKauUPqa9h+MTVQ0Apg
	 Cur5QYyZtVI2ZAvC6YXQMZ5nfIk/xsj08g8tDGiroTdNsdNFnRpVW70dEMx+fm72ogB4w
	 6vKoE8jL69DNHwsgPtiDH6zCrAjHr2Nsm6MXnG23ZfUnPaZ4f3ApOKONTlSzZx5Da+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ingenic.com;
	spf=pass smtp.mailfrom=ingenic.com;
	arc=none smtp.remote-ip=106.37.171.196
Received: from spam.ingenic.com (mail.ingenic.cn [106.37.171.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D827606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 05:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D827606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ingenic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ingenic.com
Received: from [10.1.4.54] ([10.1.4.54])
	(authenticated bits=0)
	by spam.ingenic.com with ESMTPA id 6BB56OK9037286;
	Fri, 11 Dec 2026 13:06:27 +0800 (+08)
	(envelope-from kang.zhao@ingenic.com)
Message-ID: <39912d10-5d63-4510-b55e-fbd8d63fb1d1@ingenic.com>
Date: Fri, 11 Dec 2026 13:06:24 +0800
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: "kang.zhao@ingenic.com" <kang.zhao@ingenic.com>
To: linux-usb@vger.kernel.org, Thinh.Nguyen@synopsys.com
Subject: [RFC PATCH] usb: dwc2: reject non-control queueing during reset
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:spam.ingenic.com 6BB56OK9037286

 From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
From: "kang.zhao" <kang.zhao@ingenic.com>
Date: Thu, 10 Dec 2026 19:23:47 +0800
Subject: [RFC PATCH] usb: dwc2: reject non-control queueing during reset

DWC2 accepts non-control endpoint queueing after reset or disconnect has
invalidated the previous bus generation. dwc2_hsotg_disconnect() clears
connected before kill_all_requests() drains the endpoint queues.
dwc2_hsotg_complete_request() drops hsotg->lock around the gadget
completion callback. A function woken by that callback can then call
usb_ep_queue() while the endpoint and controller are being torn down.

Reject non-control queueing while connected is clear. EP0 remains
available so core recovery can enqueue SETUP.

Signed-off-by: "kang.zhao" <kang.zhao@ingenic.com>
---
This is an RFC. The DWC2 object builds on Linux 7.3, but the full
reader/reset reproduction has not been tested on a mainline board.

  drivers/usb/dwc2/gadget.c | 10 ++++++++++
  1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 102169b..d5e3745 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -1426,6 +1426,16 @@ static int dwc2_hsotg_ep_queue(struct usb_ep *ep, 
struct usb_request *req,
          return -EAGAIN;
      }

+    /*
+     * Reset/disconnect tears down the previous bus generation. The
+     * completion callback can drop hs->lock and let a function requeue
+     * work while that teardown is in progress, so reject non-control
+     * submissions until recovery starts a new bus generation. EP0 is
+     * exempt because its setup request is enqueued by core recovery.
+     */
+    if (!hs->connected && hs_ep->index)
+        return -ESHUTDOWN;
+
      /* initialise status of the request */
      INIT_LIST_HEAD(&hs_req->queue);
      req->actual = 0;
      req->status = -EINPROGRESS;
-- 
2.25.1

