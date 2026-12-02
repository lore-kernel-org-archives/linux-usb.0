Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184738;
	b=anyIC6iQIVDKxYBPMDLc2Amr9OL74rALdXRPF5YMzUEyKsKsHZJ+Ud1COELz2GT03mZK
	 B1bYrWMJ2gomYQNxrblIOFbxXlBGYA66luzEB16cytUT+4g0HaGisVaoeQ1gZBr2PQvPr
	 TsOhkIJrVRi5+JESMsl26OnWbtZLQIxP+lpfx/rQVwlJGoLH8jJscyrdGKDs6XpRYewLu
	 k5JRxh/1jszat5L+7InXfJxbSnI7CovRR/KwdGGHVprWczeFl3gIJemvwZuj+sUcbmRNa
	 rzWUrcBSJ0raHccFWrX0bQ8AjB5unFWZzJbONMSsVFDeGhIQCc4v8rDadd8pv45u6HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Q0GFK8rfIXU+o1PHKrJs4lLxyXSU0gluSM+vM82gl00=;
	b=jYJYGrovGmT0XElQijBdy/PnxQQaNc29MbUQs1U1dc0chKcTF7Kig0eG8bbzloImqyrP
	 fbw/w3G/Mzk7bumaj0PkqCiMi4WdLZc/45et6r021RXjaiKg9Jlw4gHmMdBtBO2LsTs5r
	 wqfZP2ZlNlauB1gNaqmMryPFF/1gBmBUvN8XHyFyxWO4zyO1XCgIKlAfxnOImLY7bHuvE
	 qeacWfJnRumvPPAy5kqY7MSI/bnuzumvhe87srp6A8aN1SaZu+yobwgQCPV9frbN//xRY
	 2gIorI6pcEGi5gORQRkCwBLZm5tmYIztsceZ/dioa0nJc3KURKCx+OHS3oIiVdXQLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=XEUR4gIU;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D668A606A31A
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 04:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D668A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=XEUR4gIU
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so6146796c88.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 20:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796184737; x=1796789537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q0GFK8rfIXU+o1PHKrJs4lLxyXSU0gluSM+vM82gl00=;
        b=XEUR4gIUmvlX/hL7gTZwqb2z4+Cxk0Ose/50lV4f7C4Jp5CnCzewsQHSCRWElbg7wb
         GbWE7b73iUadBYXvmPkqyED8LoiV8VE8gl2ZXVGWBQkU+haF0OSEkR4Ya3loBWGRb6Jd
         XQa7xBz981s34k7sk3zHAT358mR0RN4X4JYRQxfwrUEGkX09wO0ySR/jBZzy0KNK3Sry
         HU5Wb+vgulVpJpFDy6T9A/OizdYMdeY/ELSXDOfabYwy0/j2JThymyQLWDH7GA1NOQT+
         mjYG+oL2TnVbGQqcB4yjXu9ajka5vtFRHi5QMDJ3ELAIrsN58XNvZ3huULE1VmS/5x+y
         1LYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184737; x=1796789537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0GFK8rfIXU+o1PHKrJs4lLxyXSU0gluSM+vM82gl00=;
        b=egFpDQELkT0rbDiXyboqJWPE0fIHdATJRYPcBYG1oG7v38aqOLX+MRmhZY9vR2l0+z
         VXCEYA3AOxpCSQY4TyUc33vg1NlxDfDtDLzToOTnc+HU5opSNam/we6tr8C1EFuTJOht
         3Pl/E/IuILFzycfBrp4DvOa2c2Lx3Rsg5HDbf2Kf4tpBOEVODCBPycp2z6NyJtNxB+EQ
         jAIOU2+VcYnvSDliwLe5lTZgYEbVzTl9FudlZFGMY9H/Cx81q3XvqmkfdPgtvIHDZQtt
         t16g0mHX4DddbGVXbpv9SKBoDWePz0XpD8uO7bLkSf7cWcjgLDtPuh8WSs3bMHKYjXCk
         WvQA==
X-Gm-Message-State: APuU4Z8q5QDwG1WXcf28avzneSHeyCFuyIVjBon11QI23iRRSBBSFPtu
	NmkcG1Sfp0AMTgv9mGv0Qi7Mi8hyBawABs0xplSywoNX4Y+F02ChkDjPccXPtyeAHD0=
X-Gm-Gg: AZFdTZfSWuiCPn9Pk003BTzW26nGR3voZUhGciCjTdXjOHGUxlHZSqjnIy+wn8i7BUj
	A/9pme70dFiyLxmPU2+/4LqijJ7Dtn4pXZtXQdewPrUId1l7kGkBmr+N6UThQPmAN/9SlLEe5sg
	vUjgENt0wB1KX+JasCUmR13IVIhtCefvSuqGON5l0fRJuLtvc526b7Pumej5+w0zN8h5Pvc0dKM
	glHsw5KORnztbIc/cfMkN80kHYrYf09eQ3Ge9VHoQ/6cmjKL2bQw1TjQjKxFQxS2qLeGdP74p2f
	tsVZ0saNJtetlsEYIyazdbembA3G87gpbo1BBWQS2GOyseZ7PM3oDI/NJ2Ec/LIgupWgOrewtHe
	FHJBbDtlu/QOZyEKpE1Caozg4ukkaGEZrYsJOfjsTeUg0UpjyqF3avetAmcEmGISu7lYfe9gm0b
	OdasZmYlslpApXWbsxAN/LwO0ALk+zIDWRjsP5EpI0d4STmSofhEbVevOjbYhuXydCBF0KlmiiZ
	QrNNb3ib6+hWSTKdVw34IYU617ri4MFdzzSThVFOGeQLHaIm1fhAeyCW2l+tFaKJFbaYIWEgE5Z
	KtC+sv1JjIwDzCHGW1P0dCMoElLj1L82v5kq0+b7yGLvhz6KsLqU5ofv5/f6Y5F8yI0+8nHVgU0
	vYnMQEfFjTW6fmmAX+gRSWYGLPp36bq9/plE4CM5YwtXglQ==
X-Received: by 2002:a05:7022:3b8e:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5568f3283mr46615718c88.30.1796184736851;
        Tue, 01 Dec 2026 20:12:16 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:64d9:8f5c:3d5:8f62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm110752962c88.5.2026.12.01.20.12.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 20:12:16 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: gregkh@linuxfoundation.org,
	stern@rowland.harvard.edu,
	mathias.nyman@intel.com
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: core: reject SG URBs longer than their scatterlist
Date: Tue,  1 Dec 2026 23:12:14 -0500
Message-ID: <20261202041214.97186-1-artem@trailofbits.com>
X-Mailer: git-send-email 2.55.0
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

A bulk or interrupt URB that uses a scatterlist can request more bytes
than the scatterlist covers. usb_sg_init() copies its caller's length
into transfer_buffer_length without comparing it to the scatterlist,
and usb_submit_urb() does not check it either. xhci-hcd queues TRBs
until the requested length is reached; after the final entry it
continues from the last DMA address and length, so the controller
transfers data outside the mapping. A USB device can cause this
mismatch.

Reject such URBs in usb_submit_urb() so that every HCD is covered. The
existing scatter-gather check is skipped when the bus has no SG
constraint, as is the case for xHCI, so sum the entry lengths for every
SG URB and keep the maxpacket check conditional.

Found and fixed with AI assistance.

Suggested-by: Alan Stern <stern@rowland.harvard.edu>
Fixes: 86065c2719a5 ("xhci: don't rely on precalculated value of needed trbs in the enqueue loop")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
v2: Move the check from xhci-hcd into usb_submit_urb(), as suggested
by Alan Stern.
v1: https://lore.kernel.org/r/20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com

Tested on mainline 19cc08c1a6a6 in QEMU (q35, KASAN): an emulated
storage device that makes the driver submit an SG URB longer than its
scatterlist now gets -EINVAL from usb_submit_urb(). 1 GiB direct I/O
over usb-storage and UAS on xHCI, usb-storage on EHCI, and xHCI with an
Intel vIOMMU showed no regressions. Built with W=1 on mainline and
usb-next.

 drivers/usb/core/urb.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index ae0d61b5081f..2a3b317f2de8 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -493,13 +493,24 @@ int usb_submit_urb(struct urb *urb, gfp_t mem_flags)
 			urb->iso_frame_desc[n].status = -EXDEV;
 			urb->iso_frame_desc[n].actual_length = 0;
 		}
-	} else if (urb->num_sgs && !urb->dev->bus->no_sg_constraint) {
+	} else if (urb->num_sgs) {
 		struct scatterlist *sg;
+		u64 sg_len = 0;
 		int i;
 
-		for_each_sg(urb->sg, sg, urb->num_sgs - 1, i)
+		for_each_sg(urb->sg, sg, urb->num_sgs, i) {
+			sg_len += sg->length;
+
+			/* Some HCDs need whole packets in every entry but the last */
+			if (urb->dev->bus->no_sg_constraint || i == urb->num_sgs - 1)
+				continue;
 			if (sg->length % max)
 				return -EINVAL;
+		}
+
+		/* Don't let the HCD transfer past the end of the scatterlist */
+		if (urb->transfer_buffer_length > sg_len)
+			return -EINVAL;
 	}
 
 	/* the I/O buffer must be mapped/unmapped, except when length=0 */
-- 
2.55.0

