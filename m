Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130975;
	b=XDJ9CSWnlED/6bmcvyCOw8q0KPL3pL2sWYvbhuvTjO4/ni+heBKbteSLpbTvfvEwD64z
	 mE9oEKwi//a61Cz0lMdEbKTQt9/vfGl/gjx3SyPLZK8j7BoA6/Bxn+SA/p3GF4McTcsp+
	 pLpZA3DiG7midLAX0ZD5DeUffVAwckTz+0Adx9j1Pu1+ijvHBzdgQke2lANWm3PW6OVOK
	 RiRWdVEWY8JRMSJXd9PHHf76S2KYGXEBKAtInzS9aeVkKNl+6lkyyeoOF3JYZx3sawLM8
	 ccfPmdlLTis7QE8rMZJIhPF6Km5uHmbwA6d/gv6x91OYPWLygh5d/aD2qGJypL/ZptA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130975;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=DrEarzHxEomLPYUzIo5SglixelCFhMOHUrRlWHacnvo=;
	b=Zpi66bz8drTsRXc7GugK7T28tkFfzVMLzKjcn3W1tqd0/DRv3Wa6yX9HRUiPeGPYee+8
	 yAXm6MFAyBmIdluCbwAl14HulcJ8qvoBxmulVNZ3q4wJzeSoq/4FMe37GwZiw5fway16B
	 OEuWScZxw5jPQDe37UoTT7mdvirrPHK79783u7WP/xAcOhfMwORvbsunWRnyqFAgxMb49
	 D8syTF0x9ZH8iamzi4xqrD2zErW7eniSi91xDmgXokaPAQLYyr+8spa4RCqJhA8Fbw/rl
	 h7WzcaAT8gyduoczhCgXnbDxFciK06cBQi4cxqMyEKVJ14XDVWqjpYlopla9BQYXeTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=V+8Sw5mN;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937AA606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 13:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=V+8Sw5mN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Dr
	EarzHxEomLPYUzIo5SglixelCFhMOHUrRlWHacnvo=; b=V+8Sw5mNy3ymQCjidv
	3Pv/O1gXAb6vtozH2I6RT5bXsbeD4MSDXNmEEJdkrSQCMFftkuvpL0q+1vDqrYaZ
	gYOcGvF+WFljUYv25ktgqDWLXEF2SPAgBbPjGa0ROg7Btmhe4RmuE82Ycagbl3w3
	pgFVWW/o+aWz+ewyLSBVSqI7o=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC33z5ayA5rXTmJJQ--.10181S4;
	Tue, 01 Dec 2026 21:15:09 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	johan@kernel.org,
	u.kleine-koenig@baylibre.com,
	balbi@ti.com
Cc: linux-usb@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH 2/3] usb: gadget: fsl_udc: Fix gadget lifetime and probe resource leaks
Date: Tue,  1 Dec 2026 21:15:00 +0800
Message-Id: <20261201131501.3418743-3-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201131501.3418743-1-fuwh1120@163.com>
References: <20261201131501.3418743-1-fuwh1120@163.com>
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
X-CM-TRANSID:PigvCgC33z5ayA5rXTmJJQ--.10181S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxKF4DZr4fuFW5Zr1DZr47Arb_yoWxCr4Upa
	13Ga13JrW8tFs5tF47Ca1kZF1fWw47tr1kGrZrGF4xWw1fZ34DJry8AryFyay8XF97tr13
	AF4ktF4fAFnrAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UG1v-UUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7R2nR2sOyF2h7AAA3t

If dma_pool_create() fails after struct_udc_setup() succeeds,
fsl_udc_probe() returns without freeing the endpoint state, queue heads,
status request or its buffer.

Furthermore, usb_add_gadget_udc_release() may invoke fsl_udc_release()
on registration failure before probe has finished accessing the
controller. A similar lifetime issue exists on removal.

Separate gadget initialization and registration, and retain the initial
gadget reference until the remaining resources have been released.

Introduce struct_udc_cleanup() to release the resources allocated by
struct_udc_setup() on both probe failure and removal. Move DMA pool
creation before hardware initialization and leave the controller
allocation to the gadget release callback.

Found it by a self-developed static analysis tool. Compile-test passed.

Fixes: eab35c4e6d95 ("usb: gadget: fsl_udc_core: let udc-core manage gadget->dev")
Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
 drivers/usb/gadget/udc/fsl_udc_core.c | 77 ++++++++++++++++-----------
 1 file changed, 47 insertions(+), 30 deletions(-)

diff --git a/drivers/usb/gadget/udc/fsl_udc_core.c b/drivers/usb/gadget/udc/fsl_udc_core.c
index ae65ff89e4a7..bf30c64e4983 100644
--- a/drivers/usb/gadget/udc/fsl_udc_core.c
+++ b/drivers/usb/gadget/udc/fsl_udc_core.c
@@ -2217,10 +2217,12 @@ static int fsl_proc_read(struct seq_file *m, void *v)
 /* Release udc structures */
 static void fsl_udc_release(struct device *dev)
 {
-	complete(udc_controller->done);
-	dma_free_coherent(dev->parent, udc_controller->ep_qh_size,
-			udc_controller->ep_qh, udc_controller->ep_qh_dma);
-	kfree(udc_controller);
+	struct fsl_udc *udc = container_of(dev, struct fsl_udc, gadget.dev);
+	struct completion *done = udc->done;
+
+	kfree(udc);
+	if (done)
+		complete(done);
 }
 
 /******************************************************************
@@ -2301,6 +2303,15 @@ eps_alloc_failed:
 
 }
 
+static void struct_udc_cleanup(struct fsl_udc *udc)
+{
+	kfree(udc->status_req->req.buf);
+	kfree(udc->status_req);
+	dma_free_coherent(udc->dev, udc->ep_qh_size,
+			  udc->ep_qh, udc->ep_qh_dma);
+	kfree(udc->eps);
+}
+
 /*----------------------------------------------------------------
  * Setup the fsl_ep struct for eps
  * Link fsl_ep->ep to gadget->ep_list
@@ -2360,12 +2371,15 @@ static int fsl_udc_probe(struct platform_device *pdev)
 	int ret = -ENODEV;
 	unsigned int i;
 	u32 dccparams;
+	DECLARE_COMPLETION_ONSTACK(done);
 
 	udc_controller = kzalloc_obj(struct fsl_udc);
 	if (udc_controller == NULL)
 		return -ENOMEM;
 
 	udc_controller->dev = &pdev->dev;
+	usb_initialize_gadget(&pdev->dev, &udc_controller->gadget,
+			      fsl_udc_release);
 	pdata = dev_get_platdata(&pdev->dev);
 	udc_controller->pdata = pdata;
 	spin_lock_init(&udc_controller->lock);
@@ -2377,7 +2391,7 @@ static int fsl_udc_probe(struct platform_device *pdev)
 		if (IS_ERR_OR_NULL(udc_controller->transceiver)) {
 			dev_err(&pdev->dev, "Can't find OTG driver!\n");
 			ret = -ENODEV;
-			goto err_kfree;
+			goto err_put_gadget;
 		}
 	}
 #endif
@@ -2385,7 +2399,7 @@ static int fsl_udc_probe(struct platform_device *pdev)
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (!res) {
 		ret = -ENXIO;
-		goto err_kfree;
+		goto err_put_gadget;
 	}
 
 	if (pdata->operating_mode == FSL_USB2_DR_DEVICE) {
@@ -2393,7 +2407,7 @@ static int fsl_udc_probe(struct platform_device *pdev)
 					driver_name)) {
 			dev_err(&pdev->dev, "failed to request mem region\n");
 			ret = -EBUSY;
-			goto err_kfree;
+			goto err_put_gadget;
 		}
 	}
 
@@ -2452,6 +2466,16 @@ static int fsl_udc_probe(struct platform_device *pdev)
 		goto err_free_irq;
 	}
 
+	/* Allocate the pool before programming the queue head address. */
+	udc_controller->td_pool = dma_pool_create("udc_td", &pdev->dev,
+						  sizeof(struct ep_td_struct),
+						  DTD_ALIGNMENT,
+						  UDC_DMA_BOUNDARY);
+	if (!udc_controller->td_pool) {
+		ret = -ENOMEM;
+		goto err_free_setup;
+	}
+
 	if (IS_ERR_OR_NULL(udc_controller->transceiver)) {
 		/* initialize usb hw reg except for regs for EP,
 		 * leave usbintr reg untouched */
@@ -2492,25 +2516,18 @@ static int fsl_udc_probe(struct platform_device *pdev)
 		struct_ep_setup(udc_controller, i * 2 + 1, name, 1);
 	}
 
-	/* use dma_pool for TD management */
-	udc_controller->td_pool = dma_pool_create("udc_td", &pdev->dev,
-			sizeof(struct ep_td_struct),
-			DTD_ALIGNMENT, UDC_DMA_BOUNDARY);
-	if (udc_controller->td_pool == NULL) {
-		ret = -ENOMEM;
-		goto err_free_irq;
-	}
-
-	ret = usb_add_gadget_udc_release(&pdev->dev, &udc_controller->gadget,
-			fsl_udc_release);
+	ret = usb_add_gadget(&udc_controller->gadget);
 	if (ret)
-		goto err_del_udc;
+		goto err_free_setup;
 
 	create_proc_file();
 	return 0;
 
-err_del_udc:
+err_free_setup:
+	free_irq(udc_controller->irq, udc_controller);
 	dma_pool_destroy(udc_controller->td_pool);
+	struct_udc_cleanup(udc_controller);
+	goto err_exit;
 err_free_irq:
 	free_irq(udc_controller->irq, udc_controller);
 err_exit:
@@ -2521,8 +2538,10 @@ err_iounmap:
 err_release_mem_region:
 	if (pdata->operating_mode == FSL_USB2_DR_DEVICE)
 		release_mem_region(res->start, resource_size(res));
-err_kfree:
-	kfree(udc_controller);
+err_put_gadget:
+	udc_controller->done = &done;
+	usb_put_gadget(&udc_controller->gadget);
+	wait_for_completion(&done);
 	udc_controller = NULL;
 	return ret;
 }
@@ -2537,25 +2556,23 @@ static void fsl_udc_remove(struct platform_device *pdev)
 
 	DECLARE_COMPLETION_ONSTACK(done);
 
-	udc_controller->done = &done;
-	usb_del_gadget_udc(&udc_controller->gadget);
+	usb_del_gadget(&udc_controller->gadget);
 
 	/* DR has been stopped in usb_gadget_unregister_driver() */
 	remove_proc_file();
 
-	/* Free allocated memory */
-	kfree(udc_controller->status_req->req.buf);
-	kfree(udc_controller->status_req);
-	kfree(udc_controller->eps);
-
-	dma_pool_destroy(udc_controller->td_pool);
 	free_irq(udc_controller->irq, udc_controller);
+	dma_pool_destroy(udc_controller->td_pool);
+	struct_udc_cleanup(udc_controller);
 	iounmap(dr_regs);
 	if (res && (pdata->operating_mode == FSL_USB2_DR_DEVICE))
 		release_mem_region(res->start, resource_size(res));
 
 	/* free udc --wait for the release() finished */
+	udc_controller->done = &done;
+	usb_put_gadget(&udc_controller->gadget);
 	wait_for_completion(&done);
+	udc_controller = NULL;
 
 	/*
 	 * do platform specific un-initialization:
-- 
2.25.1

