Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081419;
	b=mwUKBWYZ+DmH5HOJVMPce/FF+WYxXFTAMFQBXelGonmWxgRrKouwbHOi+jnJTdq8W0zq
	 uCh2QAjkBHi0Ta7T2lGo+Ej7Hn6lPc1PnQ4fQ+F967JPjhAS6KQEsN/NvsNO86MJ5wCps
	 5icZxHUwKzma+OrGdCWBZNUYUpXh2w8xQntr5V5Hbp9/Akc10DDlapwDfAb5lbERJm1mF
	 C38x+6RNTtONzK50FiMq9kTTcQhXQrv+MAvEKp/e1VNqckmCqT7GCYnbRfBQCO8E8aaoE
	 9x3d8SfrPCPa9TMYpq8Pa/5bVlgRIiU8LQ7WBzCpxhj5MHbY+qprW9mooQ68/X8a6sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081419;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mmGbyo9vrtLCVBlYyUF9TAgNvDcKGA4VeWcm9X1WmA4=;
	b=mj1uxIVhdmwsSMdOSH7leZm1FVwUCSSDXmpQM8JUz31T3DYnZbeWg9mV3VrWE3/XnlaL
	 RDqDY5v7ZcLcc8Wh0BJt+hbjtZFqw4atJ3KNEqUpnma6ryzBOCI8y2DYEnUc6p2V/8/Z0
	 1un2a0Wcp0ort59nddpZiIDSm9ObH3K1lKwZGl74mtdOGzQGPB78KH24kJOHtr88aKEBf
	 FAip9Lczcsr+4KXwARHi/8qxiit21NBiCLBIFSDFNYHNXHUvHQpIiAxuLW4fa9oaFfX6x
	 4EVMk16bE5MwxEP9aolXfTPkiS9Q8UI20m8JDvk0xdJMiCgCmkx2FBxjEG8M7GjHzFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=pjwTeH66;
	arc=none smtp.remote-ip=203.205.221.210
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com [203.205.221.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9636606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9636606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=pjwTeH66
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797081413;
	bh=mmGbyo9vrtLCVBlYyUF9TAgNvDcKGA4VeWcm9X1WmA4=;
	h=From:To:Cc:Subject:Date;
	b=pjwTeH66m6e1sxfQ0+JKNCSM77qcbwrB9JfyznDTAEzmfuxLTLzLgBt1giKaRZxwT
	 7zlx75pSB0dKokpCSMgGHtCj1OL7NuVD8eD+pkPBIt4QFg1C491XSTop+JpfF1FHBH
	 TY6Q2XpKNRpcfBTgcuHUw/19VtdTauqJuhgeeFj4=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 43380669; Sat, 12 Dec 2026 21:16:51 +0800
X-QQ-mid: xmsmtpt1797081411tkf852kcw
Message-ID: <tencent_E871791CE3147F7820FDC18474844511B009@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLWk6MC0Hai/h1yb/XvhRJd4fGKvGTlQjW7BPdIdIjh8SF3+vOv8
	 sFDlK0E+Oj1zJ0kKfTPIRYTpG5TzkCp8VMWEJ+172bSFfplgcoA96E6VJugtMvz5AWmGkuN08Ucn
	 A6a4vkWkQTI/O462EJoDCH1+45bRSwXtxOgx9pI1LqVuFzvtuEX40Psfx9qCDYD8pk2AldZ3HexJ
	 zcc1/2flD4uhMvmyb4HbWso87gWZYgDGvgkRT46fSQ8B6py2riGr5qabFNhCszsFawLbduk8CGNv
	 TnxRjN2CE0LarL8R1seuCVy++GSPLRbXITfckBuponcviHoZ1MFFsFSNSvGUVHzmEv06/SDvp8aF
	 BWTSAdqnAV0mBXKv/qzr/9Zy/tJykkhRj8o3BzM59eslFc4iUrwbL4mWzW/YLndcxqALNms3pByy
	 6ZJgFML4NnQvZyDTyQCEAghAvBP2nXyrZHBA4uUlaHVp0NEBjW/Zc808n6YN5A8GEA5XTlgEez49
	 HTSDuA6GDMMQdyBmAgSq9t0S9+Y1JoiCxYxvK/6MsP8qaI263XEOP1/m0hxC+v+bqROhpV/D2Jbh
	 ZPr7npP5Rw3E4IhTZyetxgsV+OIgFv2Bxx9QTcz3XZZa28I8wUKe+sVFVf9DASZmQdKECFlpqnVI
	 5uo91CdlEUUomduBIcWaIfjyDUvZldaIk98pBysqmymvE3ZNXt8FHWVA245x6XbBPcfy5ZwLEMNU
	 Jy0Mnhy8yNyF7lDfxz6XhKRPGJcCYy4gT8psT+V6L0RL1rzKn/LqTnKXw7Qie/+DwtLiOsGLIKE9
	 g278F6rEf109pkPEd27NfXS4KWbC0Tnh9lwOt/P/ir5vbThYrMtsU6L4KkPle/9DiocizWqIqIxb
	 YQWaGQok+LDgr7JP0qm2nktoqOY8UoAm4/O1OF8qTyVBiG0oWfqsppC5keAnlHU9o08hRJ5tn4Qb
	 ad2BHGWv4rPguuB0tC0Ifx95w54Y1ncxiQRPYRuEeTWO4uImHRrb6G44pgBhH01SYQEmuWfAho6j
	 vRreqp18ggjZ8gCYKgtEHSq4nmaUIr2ePpPY5WotasfjxXi1eC5EgavtYXypIFwXoYpJQ+aqniCy
	 ba0aCWGLex8jv7BemeKGzt3FqpPAm6dlUCKi2fT7Oyk4H3wFDy8LoOlpGqGw==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	linux-usb@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>
Subject: [PATCH] usb: gadget: udc: renesas_usb3: free IRQ before EP0 and PRD cleanup
Date: Sat, 12 Dec 2026 13:16:50 +0000
X-OQ-MSGID: <20261212131650.2457685-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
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

renesas_usb3_remove() frees the DMA PRDs and the internal EP0 request
before devres releases the primary IRQ. An IRQ handler that was already
running when the gadget was unregistered can still access the freed
request. The probe error paths have the same ordering problem, including
when renesas_usb3_dma_alloc_prd() frees PRDs after a partial allocation
failure.

KASAN reported the following during an instrumented bind/unbind test
(abridged):

  BUG: KASAN: slab-use-after-free in usb3_read_pipe+0x3b/0x240 [renesas_usb3]
  Read of size 4
  Call Trace:
   usb3_read_pipe
   usb3_p0_xfer
   renesas_usb3_ep_queue
   usb3_irq_epc_pipe0_setup
   ...
   usb3_irq_epc_int_2
   renesas_usb3_irq

  Allocated by:
   __renesas_usb3_ep_alloc_request
   renesas_usb3_probe

  Freed by:
   renesas_usb3_remove

Call devm_free_irq() on removal and on probe failure to wait for the
primary IRQ handler to finish before freeing the PRDs and the internal
EP0 request. Move cleanup of partially allocated PRDs to the common
probe error path so it follows the same ordering.

Fixes: 746bfe63bba3 ("usb: gadget: renesas_usb3: add support for Renesas USB3.0 peripheral controller")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Tested on Linux 7.4.0-rc6, built from local tree commit
292ac9b693fa0ccb541abb54c60a8507507ce364, with KASAN enabled.

Both unpatched bind/unbind runs reproduced the EP0 use-after-free.
It did not recur in the patched run. On unbind and on partial PRD
allocation failure, the patched driver waited for the active IRQ
handler to finish before freeing the PRDs.

Tests used a synthetic platform device and IRQ as root. Real hardware,
unprivileged execution and natural timing without probes were not tested.
A reproducer is available privately on request.

 drivers/usb/gadget/udc/renesas_usb3.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/gadget/udc/renesas_usb3.c b/drivers/usb/gadget/udc/renesas_usb3.c
index 0ebea52cbf2f..562a87c2ae83 100644
--- a/drivers/usb/gadget/udc/renesas_usb3.c
+++ b/drivers/usb/gadget/udc/renesas_usb3.c
@@ -1532,10 +1532,8 @@ static int renesas_usb3_dma_alloc_prd(struct renesas_usb3 *usb3,
 	usb3_for_each_dma(usb3, dma, i) {
 		dma->prd = dma_alloc_coherent(dev, USB3_DMA_PRD_SIZE,
 					      &dma->prd_dma, GFP_KERNEL);
-		if (!dma->prd) {
-			renesas_usb3_dma_free_prd(usb3, dev);
+		if (!dma->prd)
 			return -ENOMEM;
-		}
 		dma->num = i + 1;
 	}
 
@@ -2669,6 +2667,7 @@ static void renesas_usb3_remove(struct platform_device *pdev)
 	usb_role_switch_unregister(usb3->role_sw);
 
 	usb_del_gadget_udc(&usb3->gadget);
+	devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), usb3);
 	reset_control_assert(usb3->usbp_rstc);
 	renesas_usb3_dma_free_prd(usb3, &pdev->dev);
 
@@ -2903,7 +2902,7 @@ static int renesas_usb3_probe(struct platform_device *pdev)
 
 	ret = renesas_usb3_dma_alloc_prd(usb3, &pdev->dev);
 	if (ret < 0)
-		goto err_alloc_prd;
+		goto err_add_udc;
 
 	/*
 	 * This is optional. So, if this driver cannot get a phy,
@@ -2969,9 +2968,9 @@ err_reset:
 	reset_control_assert(usb3->usbp_rstc);
 
 err_add_udc:
+	devm_free_irq(&pdev->dev, irq, usb3);
 	renesas_usb3_dma_free_prd(usb3, &pdev->dev);
 
-err_alloc_prd:
 	__renesas_usb3_ep_free_request(usb3->ep0_req);
 
 	return ret;

