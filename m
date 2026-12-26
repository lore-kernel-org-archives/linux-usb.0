Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299699;
	b=PDUyWFLwmb7mTixPXpKtvYAVbQDK4ZH5pesq8EkANrsyRbyt5YR8EV3faTRDtqksZM9U
	 FClshJGfAGSbKSewh5PNCMpJK6SVjgarB8IEPrWyK7ytQHarbSAnjE2mM5o64PQSW9vtd
	 Noe6eDel2pbBBCDxSL3yaF70vo6ct22x1kPDHYFjEGcgqxXjP31EL1RBJKm6qhKRI2IYH
	 bof/2rPqAlhopvqFCKUAt68mrgamehuIWSJwr+FgeHN3yxynuhuaefoOX76A+NIyKUE77
	 nL8dIU7zbLlx2AYWH4uS9sZTgQhwppOb48qHK12EtgP17LZRSHaz6ImaJcU6ZUcPqeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ihYyVPcRLPMAb7sb+qGTO0Tn0eqWOsQgiuxcYt02XgU=;
	b=hFUr9gmV0Z55S9i/rPkxuKD8txUzluTb/LYlIKijnQatviVMQ8sxVMfJq25CvJr8QLPa
	 hXBcXddRUBM0YfQ0ji/2P8ffbkDnnolLMaqArELipIDVsjD5YjSnVLApaQz4vG5BkwpFp
	 HxDhRrUcZt8UEuBF1aPSxv3NmaueWnAZ+6Uo24Cnn3QZDD/13SHBd0ud8IY1CnJqPSHoI
	 +XuKaVfBFRQCxyK51aBhDlkKjU2zfk2/Qn50QhesbGz/p15gu+egy4DNbHBePFQ9DWupk
	 S7dPmco1o+AVv6nYksNLw4MlHD+y4Xldbyz4c0r7qe/mAPzepzqnZiCMo9jTu5Tj8Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHsUeIPw;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922A1606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 15:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 922A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHsUeIPw
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a456f1491so2634506eec.1
        for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 07:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798299698; x=1798904498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ihYyVPcRLPMAb7sb+qGTO0Tn0eqWOsQgiuxcYt02XgU=;
        b=bHsUeIPwh9IVwLRODs+FLCHFlnV51R2F1LQ7dtz0kq58cEzG4vUMLBqVoUP0ah2xZH
         opnmknGV2sFPIkmgACnXpcX6Ge7zq20D8JYxq38zfT7jdSxAHKntszLsSJeodLMSdHRy
         R5DhYRa6Km97sAcetBCCnM827D8a/uyuhsqw5PsKlCKPn50OKSQrYWjUebOeSq3HYH+n
         XLuouiK1G1Q/uxzE9Y9ubFIR+LO9vcGt5M1wuVzsTbqoiksyZYigfVt0Gn1NXpLfjk1M
         l+O9jhoy+1vo/9ZFo6Qs4nHGH8Do5rKyZxY8elPX4NllgXLs9MaEO6kTgkR1yQSROzmY
         KprQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798299698; x=1798904498;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ihYyVPcRLPMAb7sb+qGTO0Tn0eqWOsQgiuxcYt02XgU=;
        b=JMjSKiLmVLuUXXEl5x0qWwP8Bwja+mxYpzvHcxFsawsJVToI7Vw/7AxPExV0Vqy+9i
         e3ORoEs6smasfn1k0IdL9kRawoYUDgGqVqIGlug4bxEXkzms61tKHigs5HLKahN328ub
         d/+lNKEDHcGhxYqC+5N6XpvUEDWzu4keKjHVUeBIT+f/geaR26QzWgmR4skj0HsvAzz9
         gzJvrgWmLexrIad5xd2GLCFj75GMpWOggL9/pYeOP9ofqQeRTx3AoJd+Rduckj2eAzT8
         HlMCFaQsvA/wf3kBS5xvOtjqBC4ZXfmkO+FHfGJwaeN/fo1As0t/JdLFeCInjatDjydq
         xlSg==
X-Gm-Message-State: AB4q+uGw5acZ2GqEpW8grbbuHcf0H3BwtsiJtq1O30tx9qg8oj36ZTED
	syH1p/Wwk/bvrv7K1ZS+x9G0/XV0PWF8U8KFtnR4gl8FJ4L+Wb8aYNzq
X-Gm-Gg: AZFdTZf/v4FMDWRalFwkGel1Hxk8mytmOQ40Aw4vzPnj/oMPzXA6wLoxELcLMZpkNay
	FsnEyzu7s1h3HWlm6mXl/blD7QLOajBlqeKY0lm4oq4s6yo3iKIbFuiFSxqYDbkW8DnsPoI/qux
	pzWrpVKAKClPYk84VASgZvhe+fc4qbRlG/G2XVeJ/7tNg8fMY179XOJsmge17k4oSy0GZx4gLXh
	sQ2bko1LBH3NJrtye9O6Cca3TeAJWZZiI/1rqP8sD5wrC3PFmSAW6gsxAoSh9oaimsvJZJOndpU
	/KyvMZaC1hICwqBFjD1I1+gWcGuneNlKaNDSpR7Z/e7dWhSI/EjqC5iFKCFuap7Su6McaNoHD2p
	eAuAY4rfC+IwsHCM0xEBjCLUmekXvW3hn4RswAvhzDK7fHQ/uooxi2PHQ2ZWxDYO3zbbPf3wd6n
	W8RSNFg5udmugqUby4n0Uw5/FPpjL2dNRA/5PYWQ+fe/aADIJDwuEIRH72fyyb7pjHdSLJOeNwC
	Uq31OjOv10SQNhdPtPVdeo3rjSIsGYq9UMhrQBESyvgW4/JIRV1dZdlWj5ysbuRkNaXQrf9494b
	tlzGx6L/xjLRHFIs0Ct0eP52g0Mrg6K3GW4v+vHOUtvPKdDr/S6TMhtWxhvDaldv+Z7mYnpD8A9
	udOBOni03cleUj+YyrIyAM2c=
X-Received: by 2002:a05:7301:9c81:b0:38d:3a33:7f81 with SMTP id 5a478bee46e88-38d3a3381c2mr4628016eec.12.1798299697614;
        Sat, 26 Dec 2026 07:41:37 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm37629051eec.29.2026.12.26.07.41.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:41:37 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Hongren Zheng <i@zenithal.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+66c3f58096d0bde8@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] usbip: stub: keep URB array state consistent on errors
Date: Sat, 26 Dec 2026 07:41:03 -0800
Message-ID: <20261226154101.1108001-3-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

stub_priv_alloc() links a zeroed stub_priv onto sdev->priv_init before
stub_recv_cmd_submit() allocates the URB array. When an allocation
fails and raises SDEV_EVENT_ERROR_MALLOC, the usbip_event worker runs
stub_shutdown_connection() -> stub_device_cleanup_urbs(), which loops
from 0 to priv->num_urbs - 1 and dereferences priv->urbs[i] before
calling stub_free_priv_and_urb(). Setting priv->num_urbs before
kmalloc_objs() leaves priv->urbs NULL with a non-zero count on
err_urbs, causing a NULL pointer dereference in cleanup:

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  Workqueue: usbip_event event_handler
  RIP: 0010:stub_device_cleanup_urbs (drivers/usb/usbip/stub_main.c:356)
  Call Trace:
   stub_shutdown_connection (drivers/usb/usbip/stub_dev.c:191)
   event_handler (drivers/usb/usbip/usbip_event.c:79)
   process_one_work (kernel/workqueue.c:3522)
   worker_thread (kernel/workqueue.c:3606 kernel/workqueue.c:3687)
   kthread (kernel/kthread.c:436)
   ret_from_fork (arch/x86/kernel/process.c:158)
   ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
  Kernel panic - not syncing: Fatal exception

On later failures, err_urb frees priv->urbs without clearing priv->urbs
or priv->num_urbs (so cleanup reads and double-frees the freed array)
and leaks any URBs already allocated by the !support_sg loop. Set
priv->num_urbs only after kmalloc_objs() succeeds, and on err_urb free
any allocated URBs (clearing transfer_buffer first so URB_FREE_BUFFER
cannot pass sgl_alloc() pages to kfree()) and reset priv->urbs and
priv->num_urbs.

Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub driver")
Cc: stable@vger.kernel.org # 5.4+
Reported-by: co+66c3f58096d0bde8@bugs.sh
Closes: https://lore.kernel.org/all/J3vQPnNHSkQ6YUiFvu1bk8ai3Q8aZ7a9J1Y7%40bugs.sh/
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Expand commit message to explain the cleanup path and reproduction
    details (Shuah Khan).
  - Free any partially allocated URBs in the !support_sg loop on err_urb
    (clearing transfer_buffer first so URB_FREE_BUFFER does not pass
    sgl_alloc() pages to kfree()), and drop the stale comment.
  - Prepared with AI coding assistant help (changelog refinement and
    !support_sg error-unwind review).

v1: https://lore.kernel.org/linux-usb/20260912083925.587987-2-bestswngs@gmail.com/

 drivers/usb/usbip/stub_rx.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/usbip/stub_rx.c b/drivers/usb/usbip/stub_rx.c
index 1e9ae578810d..5f223194d6f9 100644
--- a/drivers/usb/usbip/stub_rx.c
+++ b/drivers/usb/usbip/stub_rx.c
@@ -476,7 +476,7 @@ static void stub_recv_cmd_submit(struct stub_device *sdev,
 	int use_sg = pdu->u.cmd_submit.transfer_flags & USBIP_URB_DMA_MAP_SG;
 	int support_sg = 1;
 	int np = 0;
-	int ret, i;
+	int ret, i = 0;
 	int is_tweaked;
 
 	if (pipe == -1)
@@ -534,10 +534,10 @@ static void stub_recv_cmd_submit(struct stub_device *sdev,
 	}
 
 	/* allocate urb array */
-	priv->num_urbs = num_urbs;
 	priv->urbs = kmalloc_objs(*priv->urbs, num_urbs);
 	if (!priv->urbs)
 		goto err_urbs;
+	priv->num_urbs = num_urbs;
 
 	/* setup a urb */
 	if (support_sg) {
@@ -570,9 +570,6 @@ static void stub_recv_cmd_submit(struct stub_device *sdev,
 	} else {
 		for_each_sg(sgl, sg, nents, i) {
 			priv->urbs[i] = usb_alloc_urb(0, GFP_KERNEL);
-			/* The URBs which is previously allocated will be freed
-			 * in stub_device_cleanup_urbs() if error occurs.
-			 */
 			if (!priv->urbs[i])
 				goto err_urb;
 
@@ -640,7 +637,13 @@ static void stub_recv_cmd_submit(struct stub_device *sdev,
 	return;
 
 err_urb:
+	while (i-- > 0) {
+		priv->urbs[i]->transfer_buffer = NULL;
+		usb_free_urb(priv->urbs[i]);
+	}
 	kfree(priv->urbs);
+	priv->urbs = NULL;
+	priv->num_urbs = 0;
 err_urbs:
 	kfree(buffer);
 	sgl_free(sgl);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

