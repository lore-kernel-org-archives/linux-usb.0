Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067940;
	b=pIYdlNdd7wDi9UjqTF6upLymH+py6ebyPqH1v3QLdSRbI5fDICzpQm0s+sirhxwqs8+6
	 yVh+EBzyH6Ui+AM7GOzPXl1LB3+XKLVVVPKV1mIRzlADJrWjeiQDJYFcIJysYRPnaeMQ+
	 DBZpQVjeRkeUKTUYcjgaIYuru91z4R23fDStiQ/FlPdPf+s3enqUGocEzyAsM+aUrcwzJ
	 p3/OjlYFs/b8C+G6O871hbXcJniOThpddFawf849bXu6G1UwMP0d/fe1WwGH6kYMa5Txk
	 FWncrdYiFIZuZQpQ3di97UB0MNJXcJQ+Nm8SVJmVvg886kKhDXm+FBt+6vJ9oS3xzEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067940;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=zO5Vz8xzerVXAhCeSsQQwgfOZEMbrrcBTxSywN+gHw8=;
	b=kpmZ6g0pbBt48hagZJXiHUYDEMMWELWV3qsZ+/LRtLgzxkiAUkn9o7QM3wzcACGHD3DS
	 gtHEAGI+FA8Xv9lNq8rZIzqgr1zBMImDXA4cXbp9q2eL1L3RLA69JzDZLkZH1A/U/U2CP
	 akFFtwnGjtIq3+5NOX45L+Pcxkf5AKqID97TKhTltN0BM+86p+2Sou99s3vR9pNZ10cI6
	 mkeNKJF/TEZY+x480j8Bhmg9H+E0M45cWWa+Ha42fweBt7t4b/L6IVHb6BHSfxUPakg1c
	 2VIibZcEX2OrnQXlEgqjR/wANi1HywAUNxhpl++PFddHVM8CPoqcrfPmLtpdsUJmPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=UisU3QL8;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538C8606A31A;
	Sat, 12 Dec 2026 09:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=UisU3QL8
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9be17;
	Sat, 12 Dec 2026 17:32:16 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: r8a66597-udc: free the IRQ before freeing ep0_req
Date: Sat, 12 Dec 2026 17:32:15 +0800
Message-Id: <20261212093215.2755006-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26998908b03a1kunm799fbfed1113cd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTR4aVkJPSkwYTh1NQ01IH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=UisU3QL8eHCx/lbwISejgiI/3tNXALi0uVCB918dpq9OvBAKqO6oNbeiFKCn/BpgmDX/z/YU+aBe7O++jIq4desM7bv+Uq+XPj2oVAUdkLBmP+IlS86RE+aMlfnm+zNJm78jBFdTybKItMmD7qOEqrq/jAt5au7fis0Fb/gcpFY=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=zO5Vz8xzerVXAhCeSsQQwgfOZEMbrrcBTxSywN+gHw8=;
	h=date:mime-version:subject:message-id:from;

r8a66597_probe() requests the controller IRQ with devm_request_irq()
before it allocates r8a66597->ep0_req and calls usb_add_gadget_udc().
When usb_add_gadget_udc() fails, the error path jumps to clean_up2,
frees ep0_req and returns; the handler registered by devm_request_irq()
is only released later, by devres_release_all() after probe has
returned.  Between r8a66597_free_request() and that free_irq() the
action is still installed, so an interrupt delivered in that window runs
r8a66597_irq() -> irq_control_stage() -> setup_packet() -> get_status(),
which writes r8a66597->ep0_req->buf (drivers/usb/gadget/udc/r8a66597-
udc.c:1193) into the freed request.  The failing registration is
reachable, for example, when a UDC with the same name is already
registered, which makes usb_add_gadget_udc() return -EEXIST.

We observed this in QEMU on Linux 7.4-rc6 (292ac9b693fa) with KASAN
enabled, using the unmodified r8a66597-udc module and a stub platform
device for the controller.  A KASAN report in r8a66597_irq() is included
below: it is an 8-byte write at offset 8 of a freed 128-byte allocation,
the object being ep0_req from r8a66597_alloc_request() and the free
being the kfree() in clean_up2.

Stop the handler before the request is freed.  As the first statement of
clean_up2, remove this driver's interrupt action:

	if (r8a66597->irq)
		devm_free_irq(dev, r8a66597->irq, r8a66597);

The IRQ is requested with IRQF_SHARED, so the line can be shared with
other devices: disable_irq() would mask the whole line and leave the
other devices' interrupts disabled after the failed probe, while
free_irq() detaches only the action registered with this dev_id.  The
free_irq() inside devm_free_irq() also waits for a handler that is
already running, so r8a66597_irq() can no longer write
r8a66597->ep0_req->buf after the request is freed.

The r8a66597->irq check is needed because clean_up2 is also reached from
the error paths before devm_request_irq() succeeds (a sudmac ioremap
failure and a devm_request_irq() failure).  r8a66597->irq is zero until
devm_request_irq() has succeeded, so devm_free_irq() must not be called
on those paths; it would not find the resource and would trigger a
warning in devres_release().

r8a66597_remove() already frees the IRQ before it frees ep0_req, so the
remove path needs no change.  probe runs in process context and the
handler only takes r8a66597->lock, which devm_free_irq() does not hold, so
no new lock order is introduced.

Fixes: 0f91349b89f3 ("usb: gadget: convert all users to the new udc infrastructure")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y and
CONFIG_DEBUG_SHIRQ=y, using the unmodified r8a66597-udc module and a stub
platform device that keeps the window after kfree(ep0_req) open.  Without
this change the report below appears in 3 of 3 runs.  With the change the
action is removed before the request is freed: the same window is widened
and the same fake interrupts are injected (491 in 1 run), but they are
discarded because this driver's action is already gone, the request is
still freed at the same point and no KASAN report or warning appears.  A
reproducer is available privately on request.

[    8.605940] BUG: KASAN: slab-use-after-free in r8a66597_irq+0xdbf/0x1280 [r8a66597_udc]
[    8.605962] Write of size 8 at addr ffff88800b694308 by task reproducer/88
[    8.606121]  r8a66597_irq+0xdbf/0x1280 [r8a66597_udc]
[    8.606180]  __handle_irq_event_percpu+0x110/0x430
[    8.606616] Allocated by task 87:
[    8.606658]  r8a66597_alloc_request+0x50/0x90 [r8a66597_udc]
[    8.606672]  r8a66597_probe+0x56f/0x7e0 [r8a66597_udc]
[    8.606870] Freed by task 87:
[    8.606911]  kfree+0x31f/0x500
[    8.606920]  r8a66597_probe+0x68f/0x7e0 [r8a66597_udc]
[    8.607114]  which belongs to the cache kmalloc-128 of size 128

 drivers/usb/gadget/udc/r8a66597-udc.c |    2 ++
 1 file changed, 2 insertions(+)
diff --git a/drivers/usb/gadget/udc/r8a66597-udc.c b/drivers/usb/gadget/udc/r8a66597-udc.c
index f9afa9812..bab3f39e7 100644
--- a/drivers/usb/gadget/udc/r8a66597-udc.c
+++ b/drivers/usb/gadget/udc/r8a66597-udc.c
@@ -1970,6 +1970,8 @@ static int r8a66597_probe(struct platform_device *pdev)
 
 err_add_udc:
 clean_up2:
+	if (r8a66597->irq)
+		devm_free_irq(dev, r8a66597->irq, r8a66597);
 	if (r8a66597->pdata->on_chip)
 		clk_disable_unprepare(r8a66597->clk);
 
-- 
2.34.1
