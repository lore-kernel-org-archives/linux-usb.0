Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806512;
	b=apsC/Y3d04YNquVrFJ99HSGA3h65aylK8sdr7wB4pzjYuiQ+AnbWTG+JFWl5Plh1aKPu
	 US79rsu4bxfPRZNsx82Biyq3uDOx1VJC6DGisFTI+8K+m/3PDZTKTmNCed3ov2Y05I065
	 FpIENz8zZFJdho/TApMufBVPN1UAtWtSY3XFxWISJ5zMxbnUGyyCXoqPiQd5mqK9xyT/6
	 609M2+gNfTEJEnpKc3xwR1GxdQqCjVxDbzKR2221wMHuRLOjmuQi5kw22wWSPrHBLoTbX
	 7J+ddNkfV+1GEcWluxnARCEggbktWKR3Vo8qX550YnJgyDpZ2VKtb1s452QfujMGF3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806512;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=3S+VGxALPfLsxkCCy4p2G7NTQguKAuD4nZebW8ldw/4=;
	b=S75XFDF+1Nz2ZgPTw/67kuzJDLrAH+M8/OzG6TdK6RonzQAPT/lpuH0IYpFBMAXT5x5a
	 NKEi4S47/LMNiO5MNiHWKFsUxxnwjsZGlaI9FV8qCp54CmKBX/21LjTpdWpTvSxh4nzFl
	 gIrmdNEoASQYIEOhTaKBxoWyoLzS4YsudXdqcc/ZVHv5JqfhJuHAB7cmYV2ey2CsCma+M
	 l4dUWaqjXUi7KkSmihiYsiGXIGJLsFj7eZF5Q5WQBo84N3q3tGdBAuMPi2CJ4/FqIlcOM
	 8hzaWYssjoaB8quQKUZxm5URZ0mNHgh56xbzjvf3FD5V7Ma6fqWh43VH6nN/RUj8OcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CF89ZMWn;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F19606A32D;
	Wed,  9 Dec 2026 08:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F19606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=CF89ZMWn
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7049aaad3;
	Wed, 9 Dec 2026 16:55:05 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] usb: gadget: fsl_udc: release the IRQ before dropping the
 gadget reference
Message-Id: <2A01D6B8-CC32-440D-92D9-478B73705373@stu.pku.edu.cn>
Date: Wed, 9 Dec 2026 16:54:55 +0800
Cc: linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org,
 Alan Stern <stern@rowland.harvard.edu>,
 Felipe Balbi <balbi@kernel.org>,
 Peter Chen <peter.chen@nxp.com>
To: Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>,
 linux-usb@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25a0374aa03a1kunma0935c713b10a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHkMfVhpPSh8YSE9OSB1JSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=CF89ZMWnjelK532UBGUyCLe6AS8jzt369HalJuaitz95IhOWxiHai4B53OSBCf3Tdk6bhdbn32vJN2BBn8//Lq7uEUc+OsWlBSJGEyggg1i4oc14qObkh80Du3h8n3deS5miyRSIf3QOC14CUU2VjiO4SRFcBefyiFGd8n8i97E=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=3S+VGxALPfLsxkCCy4p2G7NTQguKAuD4nZebW8ldw/4=;
	h=date:mime-version:subject:message-id:from;

fsl_udc_remove() calls usb_del_gadget_udc() as its first action.  Since
commit 3301c215a2bb ("USB: UDC: Expand device model API interface") that
helper calls usb_del_gadget() followed by usb_put_gadget(), and the =
latter
drops the last reference on gadget->dev, so the gadget release callback
fsl_udc_release() runs immediately and frees udc_controller.  remove() =
then
keeps using that memory: it frees status_req and eps, destroys the DMA
pool, passes udc_controller to free_irq() and unregisters the memory
region.  The request_irq() handler is still installed at that point and
reads udc->stopped, so an interrupt can reach the freed object as well.

KASAN reports a slab-use-after-free read in fsl_udc_remove() when the
driver is unbound.  An excerpt is included below the --- line.  It was
reproduced by unbinding the driver in a QEMU VM running 7.4-rc6 with
CONFIG_KASAN=3Dy; the object is freed by fsl_udc_remove() itself, =
through
kobject_put() -> device_release().

Split the teardown: call usb_del_gadget() to unpublish the gadget, stop
the interrupt and release it with free_irq(), release the remaining
resources, and only then drop the gadget reference with usb_put_gadget()
and wait for fsl_udc_release() to run.  This keeps udc_controller alive
for the whole of remove() and makes the IRQ go away before the object it
uses is freed.

Fixes: 3301c215a2bb ("USB: UDC: Expand device model API interface")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (CONFIG_KASAN=3Dy) with the fsl_usb2_udc =
module
built out-of-tree from the 7.4-rc6 source and a stub platform device
providing the register page and one private interrupt line.  Unbinding
the driver gives the report below in 3 of 3 boots of the unmodified
driver; with this patch applied, the same unbind produces no warning or
KASAN report (1 boot).

A reproducer is available privately on request.

[    6.178337] =
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[    6.178340] BUG: KASAN: slab-use-after-free in =
fsl_udc_remove+0xf2/0x260 [fsl_usb2_udc]
[    6.178345] Read of size 8 at addr ffff888008f96658 by task =
init.sh/75
[    6.178348]=20
[    6.178350] CPU: 0 UID: 0 PID: 75 Comm: init.sh Tainted: G           =
O        7.4.0-rc6 #2 PREEMPT(lazy)=20
[    6.178354] Tainted: [O]=3DOOT_MODULE
[    6.178355] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, =
arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[    6.178357] Call Trace:
[    6.178358]  <TASK>
[    6.178359]  dump_stack_lvl+0x68/0xa0
[    6.178373]  print_report+0xcb/0x5f0
[    6.178377]  ? __virt_addr_valid+0x19b/0x300
[    6.178382]  ? fsl_udc_remove+0xf2/0x260 [fsl_usb2_udc]
[    6.178385]  kasan_report+0x96/0xd0
[    6.178389]  ? fsl_udc_remove+0xf2/0x260 [fsl_usb2_udc]
[    6.178394]  fsl_udc_remove+0xf2/0x260 [fsl_usb2_udc]
[    6.178398]  ? __pfx_fsl_udc_remove+0x10/0x10 [fsl_usb2_udc]
[    6.178404]  ? kernfs_remove_by_name_ns+0xbd/0xe0
[    6.178409]  device_release_driver_internal+0x220/0x2f0
	...
[    6.178481] Allocated by task 78:
[    6.178482]  kasan_save_stack+0x24/0x50
[    6.178484]  kasan_save_track+0x14/0x40
[    6.178486]  __kasan_kmalloc+0x7f/0x90
[    6.178488]  __kmalloc_cache_noprof+0x23a/0x5f0
[    6.178491]  fsl_udc_probe+0x96/0xaa0 [fsl_usb2_udc]
[    6.178494]  platform_probe+0x84/0xe0
[    6.178496]  really_probe+0x13f/0x3d0
[    6.178499]  __driver_probe_device+0xf0/0x1f0
[    6.178501]  driver_probe_device+0x49/0xd0
[    6.178503]  __driver_attach+0xe1/0x220
[    6.178505]  bus_for_each_dev+0xd6/0x140
	...
[    6.178535] Freed by task 75:
[    6.178536]  kasan_save_stack+0x24/0x50
[    6.178538]  kasan_save_track+0x14/0x40
[    6.178540]  kasan_save_free_info+0x3b/0x60
[    6.178542]  __kasan_slab_free+0x57/0x80
[    6.178544]  kfree+0x324/0x510
[    6.178546]  device_release+0x75/0x100
[    6.178549]  kobject_put+0xad/0x120
[    6.178552]  fsl_udc_remove+0xde/0x260 [fsl_usb2_udc]
[    6.178555]  device_release_driver_internal+0x220/0x2f0
[    6.178557]  unbind_store+0xb1/0xc0
	...
[    6.178635] The buggy address belongs to the object at =
ffff888008f96000
[    6.178635]  which belongs to the cache kmalloc-2k of size 2048
[    6.178637] The buggy address is located 1624 bytes inside of
[    6.178637]  freed 2048-byte region [ffff888008f96000, =
ffff888008f96800)
---
 drivers/usb/gadget/udc/fsl_udc_core.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/udc/fsl_udc_core.c =
b/drivers/usb/gadget/udc/fsl_udc_core.c
index 878d70b55530..af84ad5e10c1 100644
--- a/drivers/usb/gadget/udc/fsl_udc_core.c
+++ b/drivers/usb/gadget/udc/fsl_udc_core.c
@@ -2537,7 +2537,10 @@ static void fsl_udc_remove(struct platform_device =
*pdev)
 	DECLARE_COMPLETION_ONSTACK(done);
=20
 	udc_controller->done =3D &done;
-	usb_del_gadget_udc(&udc_controller->gadget);
+	usb_del_gadget(&udc_controller->gadget);
+
+	udc_controller->stopped =3D 1;
+	free_irq(udc_controller->irq, udc_controller);
=20
 	/* DR has been stopped in usb_gadget_unregister_driver() */
 	remove_proc_file();
@@ -2548,12 +2551,12 @@ static void fsl_udc_remove(struct =
platform_device *pdev)
 	kfree(udc_controller->eps);
=20
 	dma_pool_destroy(udc_controller->td_pool);
-	free_irq(udc_controller->irq, udc_controller);
 	iounmap(dr_regs);
 	if (res && (pdata->operating_mode =3D=3D FSL_USB2_DR_DEVICE))
 		release_mem_region(res->start, resource_size(res));
=20
 	/* free udc --wait for the release() finished */
+	usb_put_gadget(&udc_controller->gadget);
 	wait_for_completion(&done);
=20
 	/*
--=20
2.43.0

