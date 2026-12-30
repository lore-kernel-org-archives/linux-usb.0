Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798674214;
	b=oKJS/+T2Ah2QMnwdSRdnEeNi54cTAUGy+hiDF1RDok3KLsVM9JiYuJY1E0/FhfCBo2Ih
	 FVwWdjYezUc+sw75xBIg3l7Oql34hdWkuyfLvWVIk35pH/NUmmpEFBRyziI3wGMGOS+I5
	 UsXFXYGztn/B0rBUkTgN6VnYzd1NIJ4kpQ4/FiArsW2Vevg5zDD5qUBQfx099Nbl85fg3
	 mtlnyftmG1AKwrpTJwopbUfwEbo2X1lV4Y57i/HX//3VgFuX9iE0tM126zE9+PlCg3Qi0
	 xVm7OCCmjj1dqFMioJ/6TXmzl6eENdMWZURg5GX5Ip7RfWF51D7lYY4PhNilMSg1RGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798674214;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=dF5JfSSF1sPPDGAwX4xrWhewrSXTKClyCUf6omdw/JM=;
	b=Pi8evQWW6hFyMO8co0xyBAjRaf4k5GhyWaa/jiq9rHMnPBLsCNvBAkKHRv91xEwxTGgq
	 8VE3nZWYmbPDXLQSj8Tcwps5ur1B/23uyWW1PDJIoVwv09lulUh/HZK4ePjnrWme73xZw
	 hVUDvBXnbc6y7VPX5+8LSOIgfOe+mLXJa542FsY5EfEuVqas49Qr5UBPU8WJmKIJEWlQk
	 Gnnoh0H2Sx5mG601vdoT1RtNZc6Jly348yqGyX0cXJDI4bZvOvyyYO4YHlk8GuBonIkLM
	 Ox/6/J8YBiIThPaZwfXDTvQVhjVOulQ1KFLo/cztJFqYv2kWYsIJXn/M3DJPt7K8LNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E7F606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 23:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-59848c8e814so357557b6e.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 15:43:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798674213; x=1799279013;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dF5JfSSF1sPPDGAwX4xrWhewrSXTKClyCUf6omdw/JM=;
        b=KLTz3a5sC73WT6SdilrJllBQlvscX/IDCAw5guLWVnIjJ6VJkn3fTAX/JquA+JbEgu
         K/qQYmRGRksA/y4VJL4Dua4M/nY7QPZwJuuI0uqaWpcbtpyh/LpAYngGZpUU6dmjVaVv
         Zokkwfsu20xMl0BQLeYwPWu8uKdle5fZdC2QtjqZcPXa5z7r1PjCzWn2wICik5Fqra+W
         C8wxkTIqkRy0MOEd+JHZZXWCenThP3gpnlUw5hgxxfbl2b0LtjOtQpWvUXRJGaMvPhqb
         Qwc9+K63CwJ2Gh4PEXNPVeuCFa7he8GLQQ+IKpZPoONUp8/mKPGhCBy/bQm5nUgv0/ey
         Aphw==
X-Forwarded-Encrypted: i=1; AL+hErEl+ku6ug7GEPACePwlnAlxHxw10KbDnqRd5ynp2YmV+3/uxGggt2EALDfHv2jQ0tJBYEB/YKuoF74=@vger.kernel.org
X-Gm-Message-State: AB4q+uE504ZJKZsf7qHccdezSnJd7wU6sC2i+W4fDw5JJbaCVBA3ARJG
	QcgtvpbAqORxtZtSRkZDh/VSH+fHYFPUhFZzkfrs0xaeV6NoD6EneTKD7LkwG+yerurK2A9l2X/
	5SyJmR4yUK1pZvGgImmcwOt0gnkoUI548o9Up5HOyX9/SbcWJaPHk27eFQ4A=
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:509f:b0:589:6f1d:c3dd with SMTP id
 5614622812f47-5899e5aed6fmr23981299b6e.42.1798674213053; Wed, 30 Dec 2026
 15:43:33 -0800 (PST)
Date: Wed, 30 Dec 2026 15:43:33 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b359725.6a70fc7c.20349.000f.GAE@google.com>
Subject: [syzbot] [usb?] KMSAN: kernel-usb-infoleak in sisusb_send_bulk_msg
From: syzbot <syzbot+9f724f45b5822c0ed4c7@syzkaller.appspotmail.com>
To: gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org, 
	linux-usb@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	thomas@winischhofer.net
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    a79543c10b20 Merge tag 'gfs2-for-7.5' of git://git.kernel...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=15e4c87b580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=460eede322bee63d
dashboard link: https://syzkaller.appspot.com/bug?extid=9f724f45b5822c0ed4c7
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: i386

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/299566f4ffac/disk-a79543c1.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/28298482c882/vmlinux-a79543c1.xz
kernel image: https://storage.googleapis.com/syzbot-assets/75e07973354a/bzImage-a79543c1.xz

AI-generated root cause summary:
In `drivers/usb/misc/sisusbvga/sisusbvga.c`, `sisusb_send_bridge_packet()`
declares an uninitialized stack variable `__le32 tmp` and unconditionally
assigns `packet->data = le32_to_cpu(tmp)` even when `sisusb_recv_bulk_msg()`
fails without populating all 4 bytes, overwriting the `packet->data = 0`
initialization. Its caller `sisusb_do_init_gfxdevice()` does not check the
return value of the 6-byte read call before doing `packet.data |= 0x17` and
sending the 10-byte `struct sisusb_packet` back out via
`sisusb_send_bridge_packet(sisusb, 10, &packet, 0)`. This copies the
uninitialized stack bytes into the USB output buffer and submits them in a
bulk-OUT URB, leaking kernel stack data to the USB device. The sibling function
`sisusb_send_packet()` contains the exact same unchecked
`sisusb_recv_bulk_msg()` / uninitialized `tmp` assignment bug.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=9f724f45b5822c0ed4c7

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+9f724f45b5822c0ed4c7@syzkaller.appspotmail.com

usb 4-1: Product: syz
usb 4-1: Manufacturer: syz
usb 4-1: SerialNumber: syz
usb 4-1: USB2VGA dongle found at address 41
usb 4-1: Allocated 8 output buffers
=====================================================
BUG: KMSAN: kernel-usb-infoleak in usb_submit_urb+0x532/0x24a0 drivers/usb/core/urb.c:438
 usb_submit_urb+0x532/0x24a0 drivers/usb/core/urb.c:438
 sisusb_bulkout_msg drivers/usb/misc/sisusbvga/sisusbvga.c:224 [inline]
 sisusb_send_bulk_msg+0xf9a/0x1de0 drivers/usb/misc/sisusbvga/sisusbvga.c:379
 sisusb_send_bridge_packet drivers/usb/misc/sisusbvga/sisusbvga.c:567 [inline]
 sisusb_do_init_gfxdevice drivers/usb/misc/sisusbvga/sisusbvga.c:2098 [inline]
 sisusb_init_gfxdevice+0xaa8/0xcd60 drivers/usb/misc/sisusbvga/sisusbvga.c:2177
 sisusb_probe+0x1740/0x19b0 drivers/usb/misc/sisusbvga/sisusbvga.c:2883
 usb_probe_interface+0xd4b/0x13f0 drivers/usb/core/driver.c:399
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_set_configuration+0x35bf/0x3cc0 drivers/usb/core/message.c:2280
 usb_generic_driver_probe+0xfc/0x290 drivers/usb/core/generic.c:250
 usb_probe_device+0x395/0x670 drivers/usb/core/driver.c:293
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_new_device+0x1052/0x2120 drivers/usb/core/hub.c:2713
 hub_port_connect drivers/usb/core/hub.c:5585 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5725 [inline]
 port_event drivers/usb/core/hub.c:5889 [inline]
 hub_event+0x55f9/0x7580 drivers/usb/core/hub.c:5971
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Uninit was stored to memory at:
 sisusb_send_bulk_msg+0xc30/0x1de0 drivers/usb/misc/sisusbvga/sisusbvga.c:368
 sisusb_send_bridge_packet drivers/usb/misc/sisusbvga/sisusbvga.c:567 [inline]
 sisusb_do_init_gfxdevice drivers/usb/misc/sisusbvga/sisusbvga.c:2098 [inline]
 sisusb_init_gfxdevice+0xaa8/0xcd60 drivers/usb/misc/sisusbvga/sisusbvga.c:2177
 sisusb_probe+0x1740/0x19b0 drivers/usb/misc/sisusbvga/sisusbvga.c:2883
 usb_probe_interface+0xd4b/0x13f0 drivers/usb/core/driver.c:399
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_set_configuration+0x35bf/0x3cc0 drivers/usb/core/message.c:2280
 usb_generic_driver_probe+0xfc/0x290 drivers/usb/core/generic.c:250
 usb_probe_device+0x395/0x670 drivers/usb/core/driver.c:293
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_new_device+0x1052/0x2120 drivers/usb/core/hub.c:2713
 hub_port_connect drivers/usb/core/hub.c:5585 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5725 [inline]
 port_event drivers/usb/core/hub.c:5889 [inline]
 hub_event+0x55f9/0x7580 drivers/usb/core/hub.c:5971
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Uninit was stored to memory at:
 sisusb_do_init_gfxdevice drivers/usb/misc/sisusbvga/sisusbvga.c:2097 [inline]
 sisusb_init_gfxdevice+0xc95/0xcd60 drivers/usb/misc/sisusbvga/sisusbvga.c:2177
 sisusb_probe+0x1740/0x19b0 drivers/usb/misc/sisusbvga/sisusbvga.c:2883
 usb_probe_interface+0xd4b/0x13f0 drivers/usb/core/driver.c:399
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_set_configuration+0x35bf/0x3cc0 drivers/usb/core/message.c:2280
 usb_generic_driver_probe+0xfc/0x290 drivers/usb/core/generic.c:250
 usb_probe_device+0x395/0x670 drivers/usb/core/driver.c:293
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_new_device+0x1052/0x2120 drivers/usb/core/hub.c:2713
 hub_port_connect drivers/usb/core/hub.c:5585 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5725 [inline]
 port_event drivers/usb/core/hub.c:5889 [inline]
 hub_event+0x55f9/0x7580 drivers/usb/core/hub.c:5971
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Uninit was stored to memory at:
 sisusb_send_bridge_packet drivers/usb/misc/sisusbvga/sisusbvga.c:578 [inline]
 sisusb_do_init_gfxdevice drivers/usb/misc/sisusbvga/sisusbvga.c:2096 [inline]
 sisusb_init_gfxdevice+0xbad4/0xcd60 drivers/usb/misc/sisusbvga/sisusbvga.c:2177
 sisusb_probe+0x1740/0x19b0 drivers/usb/misc/sisusbvga/sisusbvga.c:2883
 usb_probe_interface+0xd4b/0x13f0 drivers/usb/core/driver.c:399
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_set_configuration+0x35bf/0x3cc0 drivers/usb/core/message.c:2280
 usb_generic_driver_probe+0xfc/0x290 drivers/usb/core/generic.c:250
 usb_probe_device+0x395/0x670 drivers/usb/core/driver.c:293
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x4c5/0xc60 drivers/base/dd.c:715
 __driver_probe_device+0x2d1/0x3d0 drivers/base/dd.c:877
 driver_probe_device+0x70/0x8f0 drivers/base/dd.c:907
 __device_attach_driver+0x54d/0x980 drivers/base/dd.c:1038
 bus_for_each_drv+0x3e3/0x680 drivers/base/bus.c:500
 __device_attach+0x2ec/0x620 drivers/base/dd.c:1142
 device_initial_probe+0x123/0x1e0 drivers/base/dd.c:1201
 __bus_probe_device+0x282/0x530 drivers/base/bus.c:666
 bus_probe_device+0x1e/0x30 drivers/base/bus.c:684
 device_add+0x1653/0x1cd0 drivers/base/core.c:3800
 usb_new_device+0x1052/0x2120 drivers/usb/core/hub.c:2713
 hub_port_connect drivers/usb/core/hub.c:5585 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5725 [inline]
 port_event drivers/usb/core/hub.c:5889 [inline]
 hub_event+0x55f9/0x7580 drivers/usb/core/hub.c:5971
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xed0/0x1f00 kernel/workqueue.c:3606
 worker_thread+0xee0/0x1580 kernel/workqueue.c:3687
 kthread+0x54b/0x600 kernel/kthread.c:436
 ret_from_fork+0x202/0x8c0 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Local variable tmp.i131.i created at:
 sisusb_send_bridge_packet drivers/usb/misc/sisusbvga/sisusbvga.c:553 [inline]
 sisusb_do_init_gfxdevice drivers/usb/misc/sisusbvga/sisusbvga.c:2096 [inline]
 sisusb_init_gfxdevice+0x788/0xcd60 drivers/usb/misc/sisusbvga/sisusbvga.c:2177
 sisusb_probe+0x1740/0x19b0 drivers/usb/misc/sisusbvga/sisusbvga.c:2883

Bytes 6-7 of 10 are uninitialized
Memory access of size 10 starts at ffff888091030000

CPU: 1 UID: 0 PID: 5700 Comm: kworker/1:6 Tainted: G        W            syzkaller #0 PREEMPT(lazy) 
Tainted: [W]=WARN
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Workqueue: usb_hub_wq hub_event
=====================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
