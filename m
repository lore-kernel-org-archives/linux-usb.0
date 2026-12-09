Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809930;
	b=2Pi33lgKtKt5FUFtdARuKdfjVX6DOYVAQ87P/KCzmDdiyH9CiB6vDn8cZLM+Pb1zW4Ls
	 8sht+tSzUtdu1uAzB861o5JSz8P9uJbg5V7a3AqAqJxVM3uSs/QkgewewMdh6a+50Hwv4
	 cCjcTaGmP0QNWhM68CAoldj1VsT1BVys4nplRy1RAhKmxQlym7VQshoCnOMyBcXH86FD/
	 0spPfZIXR70qKfxufaf54vui9fj89uZTzoCsCunwIxSpc8DRZ5/o6MBaNKA3wubvFCk+7
	 K3kC3Zgf+WRWuBZhp5iHj35aNG8EXpx++MCgAdlzKHOTVlq1dcnohMk3nUA7xVOv7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+Cvc2yx7gHvYVFtNiWArq/IHoxZwcTeCVUB/yEUIMRs=;
	b=orMrIRgLsPqe3JR5rYIuqMu82hsudB12RzQD4fj+k8Ehrnb98O9Bb8LSxGI+B4yhVumT
	 uxtC6eQhBilFBQ307PilxzVffjjnYrn63OuXTGeaprFvEYv9IZKIvf80YXHQRId73Bckb
	 gOpo4Bi59xqQRFBFlBd1d7UDodGxvY/DNLyAJLTWSt+tvCwKWE7cII2XVp2R7A7phTY8k
	 4hSNtwuK7h7HjR0x2pcBvBmvLAosgsNd1ULqCdc3m0txUeNrgoxxyIVcTLe0UaUYQY9iz
	 5ohBQBQsFab2ZSAxFONYA2ZS2GGfJkf5ZPAv++zRnxepFLbSM4PnI3sMmKMev6BnK5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctT2YsBV;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C34606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 09:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C34606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ctT2YsBV
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b51284667cso73648a91.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 01:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809929; x=1797414729; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Cvc2yx7gHvYVFtNiWArq/IHoxZwcTeCVUB/yEUIMRs=;
        b=ctT2YsBVMLNBa6VS1hRUI0Y6mEMOJpzVf5ZWsMkMcmj1AREB+Ns9LceWHqyZIg0YhY
         MEuEBFFlD2w0sSW/zbfYu2RRdY+Z/sJe6qVMUIbzemWq8ChZ1Or44LIy2dgdEXz+9B+K
         4P2fXw0SRwnNxwIc+bi3zlBfwqXHb0RhrXIAQpZ/cRGzXw/KtC68/Jl72hvNCmYYPhkq
         z+xOH4bqT650XUixc99H1I5kIqTLqEAE0pPYG7bwPnKQ/10jdYOmNkGQV/bBefIfGJXE
         URflwUwBXg+PETzHIQ6uZ9oJS9TI9X0u2AS0KjrYsoIcrgrlcSPvvw2/KPSOsu43UEwk
         hXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809929; x=1797414729;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Cvc2yx7gHvYVFtNiWArq/IHoxZwcTeCVUB/yEUIMRs=;
        b=V7sY4LTs256pk+RKp3hgR6MA2WQZyiDgybGstZN/Q/I4AsEMXZGxOjpstgclXDBupi
         KJEQtCwhz47FCMRjNI2gxiwsQ51qziO6MVjPo3E6vejPZKNTVNAPJfWDxAqAW8WKq67V
         NNsAwcKcgi6bY6mRWr6bYV5BaJRmHJo3IgibcgWRFodfKFii4ZznOcw2I6n9Qvt8pD7w
         pO/pArs7yoqLOUHNRqVVtARYyCFURAER+MMEMOElCh/9K/2uXg6CI02SgcM4RmLEyZf3
         iNLqwJ0ZMS8Fiyzawd8K3AjZ4YPj8swG4O1j1quyJSB5EoZNIVOHRYRiDq6Rb2OmXnde
         bK1A==
X-Gm-Message-State: AB4q+uEgcJIbNerBSGNYVJoexx4H+fkDHvw+F1jvGyvxn40phLDNFBzs
	o/pTs6kPrC4TZWGWqiGoFZ/GWb7KWXrsIKHa321iesCyOAoFP2+a2M0KxDZJHPWaQOY=
X-Gm-Gg: AZFdTZfumTp9ognPDt5gYS3N1WimVNVDHp6M1qe4hm9ZjaijQyb+5HBtdw3+MTiLOfp
	iP5LSOTkHpvEhiUoT1LvgwFAthsCKB2ROZfpLzvbQknSdHMbMmtPjIlfWBcIN0X9H7nTjkcSHng
	vPEqnVByny/5t8KT/7yyOCQbgYkIFgknXrAUgSo1glCeZzaYJelFV81YPHrECaASZ8jl8xvytER
	Jog9KNvsnHDFp1C5fWHMR6JcA/tLesCPOU3U6txxIia96tRp7cuQPWjnT4kJfQZD52UGgauPhsz
	BDEwxGQtt57Oo0sYBK5dVqdTjNaejUxt3ZshqWIAX0y0cLxZwYONm9q3UZUydtA0gEBQnxjxc2M
	WNz3n3w9XrSJXAvWARvNaaZnGtcPenAOyd0Q84RfPLfxuAbyiJhVCjK1pmMkIWXk/vlqb8SQ0N8
	KHbc4D6FzBUXGxp3EC2acM9uUWdd+AHberIFZWIKWL3zNR2rl5w5/9xV0Uu37/7lxPJfe9vgZ7P
	ujlQHRuaSd8FWitJoPYU1/IZeM/Q/4Clf1wabPuDJBmiZ2+gCKIiyXYqgpIPP1cfooJikbLbx1y
	AMSZ9+Gm/SEDvAaGI5Qp3qNf3ma+FUK70ZZ6r+feOEC7+bWAjyXOUQvp
X-Received: by 2002:a17:90b:384b:b0:3ac:a11a:7c88 with SMTP id 98e67ed59e1d1-3b88069b542mr1637012a91.3.1796809929029;
        Wed, 09 Dec 2026 01:52:09 -0800 (PST)
Received: from [10.252.142.87] ([101.82.110.217])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc66f242sm1339820b3a.44.2026.12.09.01.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:52:08 -0800 (PST)
From: Anfernee Cao <anferneemelokc5@gmail.com>
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
Subject: [PATCH RESEND] usb: musb: fix double put of gadget device on setup failure
Date: Wed, 09 Dec 2026 17:52:07 +0800
Message-ID: <179680992703.41268.11312580698118089966@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

musb_gadget_setup() calls usb_add_gadget_udc() and, when that fails,
calls device_unregister(&musb->g.dev).  But usb_add_gadget_udc() already
releases the gadget on failure: usb_add_gadget_udc_release() calls
usb_put_gadget(), i.e. put_device(&gadget->dev), in its error path.

The device model documents the same rule in the kerneldoc of
device_register() (drivers/base/core.c):

    NOTE: _Never_ directly free @dev after calling this function, even
    if it returned an error! Always use put_device() to give up the
    reference initialized in this function instead.

The extra device_unregister() therefore runs device_del() on a device
that was never added (or was already deleted) and drops the reference a
second time, causing a refcount underflow.

Drop the redundant cleanup and just return the error; the UDC core has
already released the gadget.

This issue was found by manual code inspection.

Fixes: 3301c215a2bb ("USB: UDC: Expand device model API interface")
Cc: stable@vger.kernel.org # v5.10+
Signed-off-by: Anfernee Cao <anferneemelokc5@gmail.com>
---

Resending as a fresh submission; no changes since the original (sent
Oct 20, fell out of the queue during the merge window).  Sashiko
reviewed it and reported no issues.

Link: https://lore.kernel.org/linux-usb/179250629747.20696.17364135141613638741@gmail.com/

 drivers/usb/musb/musb_gadget.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/usb/musb/musb_gadget.c b/drivers/usb/musb/musb_gadget.c
index 016d3f3fc1e0..4bc4270088bc 100644
--- a/drivers/usb/musb/musb_gadget.c
+++ b/drivers/usb/musb/musb_gadget.c
@@ -1794,13 +1794,9 @@ int musb_gadget_setup(struct musb *musb)
 
 	status = usb_add_gadget_udc(musb->controller, &musb->g);
 	if (status)
-		goto err;
+		return status;
 
 	return 0;
-err:
-	musb->g.dev.parent = NULL;
-	device_unregister(&musb->g.dev);
-	return status;
 }
 
 void musb_gadget_cleanup(struct musb *musb)
-- 
2.54.0.windows.1

