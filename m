Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889832;
	b=CLZ+YnAx7fGN6rtMOTd1jlbMBaESn4W6fNj/PmUCbf60aAFROTL8ghfl9Ex2+21NOEbo
	 sZ652jmFoLRwTgU87omWBvDjPohX72OPEJScFrIIrkC2/XbnBr0OSYIf2uuPkuqDmFD9Z
	 9QLUmAaR4h/C+GVtnz0hspMaeWdTis67jFNMtlDYQ0sL7OgD9I430lU+tZC5rF8XNGo5o
	 NUH3v/+7NBYQqi9uuJEYLMXSXcHzmFDmpBm7vsNL2XY9uEGfVZBd5cU/k3/z3mMHb+DVO
	 sF2cDZgq72M1hr4rl2b8keLMERA69bSUJi1Ejp1I94VZCppXbalAQNnrFPzPbIYVXaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889832;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=FZxiTjWoDAwalaMWHxeYeD3V6kLcnlLErroKcewTQDI=;
	b=v5oWwbQ+6hMOTlRHgWZDdKgJmgQTOQy6siOEtvCek6asb1yzg5bbSPLLDDh6I1pzp14F
	 WDT9v7mVU3cQV1qzqm7s6PLRylOVGFx12ZlMmnKcNoy+rvTB5fiV6R26IbMzuwJZLUuz4
	 iVy/wC3v0Ih/E9HFKkTpaucD/HmPuqnLpbdix1MoVAYPHNABB4+vKkBz1AjfwFPqyzVM4
	 GXrOy6sRk/BUwPSHi7wH2B1h8j+iNACyJmrcQbUt3KVKaefELWNnLu/YXru6grO2lg1TS
	 E/quDsrh3GyXLFBysW1qraDVS84j6fEu2hZ0gNUueW47i8jsp3O41u6r++s68CsoYmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bKdUfdUE;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDD6606A31D;
	Thu, 10 Dec 2026 08:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FDD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=bKdUfdUE
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 706d51d6a;
	Thu, 10 Dec 2026 16:03:47 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] usb: r8a66597-hcd: stop the root hub timer after usb_remove_hcd()
Date: Thu, 10 Dec 2026 16:03:45 +0800
Message-ID: <20261210080346.3767-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa25efad8e503a1kunm1c07ac14832f7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH0IfVk0YSU9DSEgeTxhJTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=bKdUfdUEjO4u5vi6XEUmvIqu1LX4Z3OUqaY8B43fx489iivA2bDv2XSM9d7vm9m9RcSS6mEZdIc5+oqF5a37xF0TaeNOqjmRejxiETo/ozvo/Z13gu5Q7v0QVXITrqmn60zJOdC7IEDBUl5UGFJrDiDv0LfTDk5d7cO+0fTs92k=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=FZxiTjWoDAwalaMWHxeYeD3V6kLcnlLErroKcewTQDI=;
	h=date:mime-version:subject:message-id:from;

r8a66597_remove() calls timer_delete_sync(&r8a66597->rh_timer) before
usb_remove_hcd(). usb_remove_hcd() detaches the root hub and frees the
HCD interrupt, but while it runs the driver can still re-arm the timer:
r8a66597_hub_control() re-arms rh_timer on SetPortFeature
(USB_PORT_FEAT_RESET) (r8a66597-hcd.c:2223), and the interrupt path
r8a66597_usb_disconnect() -> start_root_hub_sampling() ->
r8a66597_root_hub_start_polling() (r8a66597-hcd.c:989) re-arms it as
well. Nothing stops these re-arms once timer_delete_sync() has
returned, so an armed timer survives iounmap(r8a66597->reg)
(r8a66597-hcd.c:2389) and usb_put_hcd(hcd) (r8a66597-hcd.c:2392),
which frees the usb_hcd allocation containing the rh_timer node.

When the timer expires afterwards, r8a66597_timer() runs against the
freed hcd and r8a66597_root_hub_control() reads device registers
through r8a66597_read() on the already unmapped MMIO address. In
reproductions this surfaced as a KASAN slab-use-after-free write in
the timer core, in two of three reports followed by a page fault in
ioread16() on the unmapped address and a fatal exception in interrupt
context, in the third by faults on the already unloaded module's code.
It was seen when unloading the r8a66597_hcd module while a root hub
re-arm landed inside the teardown window:

  BUG: KASAN: slab-use-after-free in __run_timers+0x1fc/0x560
  Write of size 8 at addr ffff88800c23e570 by task swapper/1/0
  Freed by task 90:
  kfree+0x324/0x510
  device_release_driver_internal+0x220/0x2f0
  driver_detach+0x80/0xf0
  bus_remove_driver+0xa8/0x110
  __do_sys_delete_module+0x25e/0x3b0
  BUG: unable to handle page fault for address: ffffc90000055004
  RIP: 0010:ioread16+0x36/0x80
  Kernel panic - not syncing: Fatal exception in interrupt

Fix the teardown order: delete the timer after usb_remove_hcd() has
completed, and use timer_shutdown_sync() instead: it also makes any
later re-arm a no-op. By the time usb_remove_hcd() returns, the
interrupt is freed and the root hub is gone, so no driver path re-arms
rh_timer any more; timer_shutdown_sync() covers any re-arm that
happened inside the window. One behaviour does change: the timer is no
longer cancelled at the top of r8a66597_remove(), so a callback that
fires during usb_remove_hcd() now runs while the registers are still
mapped, the same condition the interrupt handler already runs under.

Fixes: 5d3043586db4 ("USB: r8a66597-hcd: host controller driver for R8A66597")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on Linux 7.4.0-rc6 (292ac9b693fa) with a KASAN-enabled debug
kernel under QEMU x86_64. Kernel command line: no_debug_objects
(debugobjects would otherwise cancel the freed timer at kfree and
hide the report), memmap=4K$0x10000000 (reserves the page backing the
stub's fake register block) and usbcore.autosuspend=-1 (keeps the
root hub out of runtime suspend, whose polling path hits an unrelated
driver deadlock in this setup).

The r8a66597 platform device was provided by an out-of-tree stub
module: a MEM resource over the reserved page and a self-allocated
virtual IRQ. A hrtimer bound to CPU1 raises that IRQ every 3 ms with
a disconnect latched, so the driver's interrupt path re-arms rh_timer
continuously until free_irq(). A small static usbreset helper drives
usbfs SetPortFeature(USB_PORT_FEAT_RESET) through
r8a66597_hub_control() as a second re-arm source. The driver module
was built out of tree from the same source, unmodified. Two kprobe
modules widen the teardown window: one delays the first four
timer_delete_sync() calls made by rmmod by 200 ms each, the other
delays the usb_disconnect() return inside usb_remove_hcd() by 30 ms.

Before the patch, four runs of this reproducer were made. The KASAN
report appeared in three of them: in two it was followed by a page
fault in ioread16() and a panic, in the third by an int3 on the
already unloaded module's code. The fourth run had no KASAN report
and ended in a NULL-pointer oops in the rmmod process. All four logs
also show sleeping-function and lockdep reports from
r8a66597_hub_status_data(), a separate code path this patch does not
address. The excerpt below is from one of the runs with both the
KASAN report and the ioread16 page fault.

With the fix applied, in one run with the same procedure and the same
init script, changing only the r8a66597-hcd.ko binary for the patched
build, probe and rmmod completed and the run reached "reboot: Power
down" with none of the signatures below. In that run the re-arming
during the window came from the stub's interrupt stream; the usbfs
RESET ioctl returned -1, so the RESET re-arm path was not exercised
against the fix. checkpatch.pl --strict reports no errors or warnings
on the patch.

A reproducer is available privately on request.

Excerpt from an unpatched run:
[    7.513128] BUG: KASAN: slab-use-after-free in __run_timers+0x1fc/0x560
[    7.513134] Write of size 8 at addr ffff88800c23e570 by task swapper/1/0
	...
[    7.513176]  __run_timers+0x1fc/0x560
[    7.513197]  run_timer_softirq+0xa7/0x120
	...
[    7.513285] Allocated by task 83:
[    7.513297]  __usb_create_hcd+0x44/0x4f0
[    7.513300]  0xffffffffc0014641
[    7.513303]  platform_probe+0x84/0xe0
	...
[    7.513347] Freed by task 90:
[    7.513357]  kfree+0x324/0x510
[    7.513360]  device_release_driver_internal+0x220/0x2f0
[    7.513362]  driver_detach+0x80/0xf0
[    7.513365]  bus_remove_driver+0xa8/0x110
[    7.513367]  __do_sys_delete_module+0x25e/0x3b0
	...
[    7.513461] The buggy address belongs to the object at ffff88800c23e000
[    7.513461]  which belongs to the cache kmalloc-4k of size 4096
[    7.513463] The buggy address is located 1392 bytes inside of
[    7.513463]  freed 4096-byte region [ffff88800c23e000, ffff88800c23f000)
	...
[    7.513509] BUG: unable to handle page fault for address: ffffc90000055004
[    7.554557] #PF: supervisor read access in kernel mode
[    7.554863] #PF: error_code(0x0000) - not-present page
	...
[    7.557352] RIP: 0010:ioread16+0x36/0x80
	...
[    7.570678] Modules linked in: kprobe_widen2(O) kprobe_widen(O) r8a66597_stub(O) [last unloaded: r8a66597_hcd(O)]
[    7.571276] CR2: ffffc90000055004
[    7.571777] Kernel panic - not syncing: Fatal exception in interrupt
---
 drivers/usb/host/r8a66597-hcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/r8a66597-hcd.c b/drivers/usb/host/r8a66597-hcd.c
index 0a26489a40d0..f0c76e15b55b 100644
--- a/drivers/usb/host/r8a66597-hcd.c
+++ b/drivers/usb/host/r8a66597-hcd.c
@@ -2384,8 +2384,8 @@ static void r8a66597_remove(struct platform_device *pdev)
 	struct r8a66597		*r8a66597 = platform_get_drvdata(pdev);
 	struct usb_hcd		*hcd = r8a66597_to_hcd(r8a66597);
 
-	timer_delete_sync(&r8a66597->rh_timer);
 	usb_remove_hcd(hcd);
+	timer_shutdown_sync(&r8a66597->rh_timer);
 	iounmap(r8a66597->reg);
 	if (r8a66597->pdata->on_chip)
 		clk_put(r8a66597->clk);
-- 
2.43.0

