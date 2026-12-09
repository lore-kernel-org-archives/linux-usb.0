Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828505;
	b=rifyegMNrXf52U20R0QS4UVckYG0BdmW4eO/klPrjJ4/0T0Zo3n+hghDKFNC7gaai8Fc
	 H8u1Y8X93pOeE2eAXCz8UMzkVuIKcPYpr4e6y/k6mmZF1Ko49YJKmTMRL9agHr5VloUJp
	 HrHKYYRA9xXmwy0v0Vg99bgonS37HI/V8yRGygh0bZ2i5Mw3r4eRZz7CUjTPoQJM+4zEw
	 iHypo+UOyKNbfSY1KKIbsvOXqTwssSmMdZKcuqzgKVoreywsuegfl2z4YDnApcOE6L97A
	 sq2kL1daCmn1ZlhyGDwQxuyWeLeIaiavaoHTi2Q1CXjTq0+9OVVwE0omOegGwpLmfmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=todQ9v0pqu30ljI4YrLs1+mmZF7M/D1R8SakFOW3X4Q=;
	b=22WAC6v0rttY47jEUJkIffHetxE/tePqvbS3wlsNJaB1AgD+gMCNJyAjTQFky/PkXHr/
	 njdQP4CRMSwoSXaK1pbI2LZgAQJ6eVSEXxvLk9T2lm5CLuiA8fS95ckbkw/25kc0FyKwG
	 0PIZHSXDzPV0t7BLk5H7pX78K0goOzQuqqcB9ba3pSC5IpOIlnBYucxxdl8JXmOd49Pti
	 iTAn16k5miyDj2ibpixbp6YIpx81RXfIO6bPiJTwkXb27L2IA/VG1/51yPS26xcYnAaKH
	 Uv85nkGGYrhVtZPyQWD7imTjQ2iOEO23SB7M7vjwSVQibKnYpawXYRbM/TmXB7SSTSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BTBSusLb;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23957606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 15:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23957606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BTBSusLb
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so974357b3a.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 07:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796828503; x=1797433303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=todQ9v0pqu30ljI4YrLs1+mmZF7M/D1R8SakFOW3X4Q=;
        b=BTBSusLbkZj8f/72Bz4RWYnhpu0c+7nz30RCdzZNvgLthPBmXhmZ31kTXXoolxCeg1
         g5qrzBfW3u5IBRD5uc9me7RdD3Z/a2lHdAAK3YqyTTnsRHNmUEvsn/HMN0UZNOfWLdAd
         SjD1aLSQFPgXD8La5bgLMzy8xFYOyUzBSzu3s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828503; x=1797433303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=todQ9v0pqu30ljI4YrLs1+mmZF7M/D1R8SakFOW3X4Q=;
        b=WbR6bRUIra33NzaQ+TI9Vb2+SwLCe0refILzY8WMlOOjTVZn0biH6OJu0bYIqkOwWA
         8b2BKRJQ26CgEPLekXCsMwapVBr6XZlMXlN2S8ghTq2Yg2rqUcyuZLkv8Amx++7jOGt/
         tX+qYvpvmoQ2XO+AKohGhsyki5lf8pEeRLhQuK/Vj+eOV1Ou2e7dS8t9eu2pdmxbLUH1
         MQRgsCwvSgicPtHC2oiE4ZV03IJZfCt7wTlgf1+8OoBgXJ/kShxsaB/JFfL4VpzZVR/P
         HYZi41ublCEzWJhmxJWFtNxaN+6kC+uvshgpiS07w9Fi0qso+jktRkQe4nudGZ+5rnCk
         9bOA==
X-Forwarded-Encrypted: i=1; AL+hErGkdWiw4bZZHTx7MLSrtND+40poQAujZgg/RGLnLR8JYBIFGSYNa4pkCRkFk0MqVhjCTkNRTJ1OI1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJoz6Gm/mlPL0dfafYjWT9yxOl86jKo1pObgksJXueQIf++NQJ
	3O560+ASLM++j5Gh1565h+LAG/zRrnC1I2WF4ye7p5fbbaIQWNc6YRtl6BP2NsuhAp4=
X-Gm-Gg: AZFdTZdqw4efPxFJQg1i1EWNkYSOtZK2BFFamyflaZVeuBDuiSEqRNWPo8NRAXUq1nT
	F7uVI5UquHRQqLjhUbCNSC9LeL+sTj2MjUhdZSP812KaE0mK0aAFsI54mI6h1deKCQB+d59ccCZ
	ZKIJMhaVd01/8vnuYRIGtEquGQtWb9PGj4Eon/pHYwP9G8z6LcztBZLy7+2wqeuckMKnMpVDZ3b
	olARlsaqs5+c/0RVqf+sJ/ns3FbmRkyoQPkuiUJyQD9SQtcUvMmGVqlWEGXfj1rDgMXB9NCm5Yc
	HdKPixDgHumS9WUsNdOvrFreoVtR4O53J/hAW+HJA8ykCIxVXdZLq8o0u6AOzE0sI++3ykBoMfq
	a89GDK40TRhEIrAogKeMqbZmgtReBfY5AM1gAIewxCQM6akEoy/UKnYJ+83JlNz0alx4d99+m1e
	zHLJ3rqccRb6a/WuS16K3bz6tu/aJ7U9pxHbT7o2ls7iOJxPJRTFD5nmlb8eCfFpI7myUe7idrC
	NF7xCbd6qmFiltxEkeXf7Vwlr2xufnR8JQq6p0UniZCh8B/CCc8vuLnBWvJIRM5hNELNB+//uyi
	QIpiR2f7myiMDvp0qntQKPAVRjLjRocBFQPLUve/vCALE+UC/cJtjWh7sSdoqTEgLItIUjuoM91
	D1pkV86KmowxVfjXQlRpQt8Dbxwv6G17VbAQ0/N2lflsqGW3DCLf3yZCUjVCv7rEW
X-Received: by 2002:a17:90b:2d8a:b0:3b3:b0f4:1bf7 with SMTP id 98e67ed59e1d1-3b86f3076c0mr3341898a91.23.1796828503164;
        Wed, 09 Dec 2026 07:01:43 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0d29bsm2446919a91.6.2026.12.09.07.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:01:42 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Hongren Zheng <i@zenithal.me>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] usbip: vhci_hcd: fix use-after-free in vhci_urb_dequeue()
Date: Wed,  9 Dec 2026 20:31:37 +0530
Message-Id: <20261209150137.1451519-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

When a URB is unlinked, vhci_urb_dequeue() takes vhci->lock, reads the
URB's vhci_priv from urb->hcpriv and then uses it.

At the same time the receive thread can get the server's answer to
that URB.  It frees the vhci_priv in pickup_urb_and_free_priv(), but
it holds only vdev->priv_lock there, not vhci->lock.  So the vhci_priv
can be freed while vhci_urb_dequeue() is still using it:

  BUG: KASAN: slab-use-after-free in vhci_urb_dequeue+0x95/0x480
  Read of size 8 at addr ffff888047819198 by task hunt/9509
   vhci_urb_dequeue (drivers/usb/usbip/vhci_hcd.c:924)
   usb_kill_urb (drivers/usb/core/urb.c:724)
   proc_unlinkurb (drivers/usb/core/devio.c:2024)
  Freed by task 9511:
   kfree (mm/slub.c:6930)
   pickup_urb_and_free_priv (drivers/usb/usbip/vhci_rx.c:46)
   vhci_recv_ret_submit (drivers/usb/usbip/vhci_rx.c:65)

A usbip server can trigger this by answering a URB just as the client
unlinks it; we unlinked with the usbfs DISCARDURB ioctl as root.  If
the freed memory is reused, vhci_urb_dequeue() takes a lock and adds
to a list through a pointer it reads from the new object.

Fix it by also holding vhci->lock when the receive thread frees the
vhci_priv, for both RET_SUBMIT and RET_UNLINK.
vhci_cleanup_unlink_list() already does it this way.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 04679b3489e0 ("Staging: USB/IP: add client driver")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on d70570cf8003 with KASAN and lockdep.  A test program attaches
a usbip server over a socketpair and discards bulk IN URBs with usbfs
while the server answers them.  KASAN reported in 15 of 38 runs before
the fix and 0 of 49 after, with no lockdep report.  With a debug-only
mdelay() after the urb->hcpriv read, it reported in every run before
and none of 12 after.  Under this test both kernels sometimes hang in
usb_kill_urb(); that looks like a separate problem.
Reproducer available on request.

 drivers/usb/usbip/vhci_rx.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
index 741107a96466..629e75d64d9d 100644
--- a/drivers/usb/usbip/vhci_rx.c
+++ b/drivers/usb/usbip/vhci_rx.c
@@ -61,9 +61,11 @@ static void vhci_recv_ret_submit(struct vhci_device *vdev,
 	struct urb *urb;
 	unsigned long flags;
 
-	spin_lock_irqsave(&vdev->priv_lock, flags);
+	spin_lock_irqsave(&vhci->lock, flags);
+	spin_lock(&vdev->priv_lock);
 	urb = pickup_urb_and_free_priv(vdev, pdu->base.seqnum);
-	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+	spin_unlock(&vdev->priv_lock);
+	spin_unlock_irqrestore(&vhci->lock, flags);
 
 	if (!urb) {
 		pr_err("cannot find a urb of seqnum %u max seqnum %u\n",
@@ -153,9 +155,11 @@ static void vhci_recv_ret_unlink(struct vhci_device *vdev,
 		return;
 	}
 
-	spin_lock_irqsave(&vdev->priv_lock, flags);
+	spin_lock_irqsave(&vhci->lock, flags);
+	spin_lock(&vdev->priv_lock);
 	urb = pickup_urb_and_free_priv(vdev, unlink->unlink_seqnum);
-	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+	spin_unlock(&vdev->priv_lock);
+	spin_unlock_irqrestore(&vhci->lock, flags);
 
 	if (!urb) {
 		/*
-- 
2.34.1

