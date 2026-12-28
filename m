Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457500;
	b=DtkOV+NMZ3n0wedaHcgGQ4AZncVWOQoQKhuokcr6AZ8/wx1Op9EIQK3TvYLZdOCt4jrE
	 zPrVWf84TNBRXJJXpLWXzVLuArhPT98xcaGVpwjr57Tg9t4JW3zHkfdfJv0VRA/OYN6cy
	 brIvih3iCUWMMC686XKZShZcvcCkAQSVVvWYr+k7/ThHUxuHTHc3LSBAWV/VHXY6uE50C
	 rkCqLjtJ/FVtTDAh/rAI7vgRwxsjW6QMqpr4hJ8aPgHzPh9z+Z6Z3NvUrU9PRfe7JeLki
	 GWtXDBJqjbw9+hkJueLRBZ8L2xKKihniVXZYf+AoNuj62p0W14xvm8g6sG5PJeXiP2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457500;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=McmdDkKIfzQ0mb617T3ZXDrUStJRCpGwTbwl+TL7XQY=;
	b=DSup53vR7OdfmzV7fFtyezv2Z7esesJRlHbwMzwJIOqTeFEI/lcX9f6mKsHQzIfFDYcZ
	 fnsEQmGIGbAqTqV4E8yTAMBputTvlftTcLrOzUDZHF3gKn3yoVAW8jsQE/hCdidZk6TVF
	 pg5rWg0odBaJ8cgAdRvWIa5fAYJrhXrdPdA4sT2m3wvOPd8PWENFBMU297zeSY2VKhZYO
	 EzZoUv48IbE79gUT3/L6PUySpbNfNviZyNjeyf82VwmTNrt9xIF8CSxfmpSuPIxL43iwM
	 VZwCCz6k520IUWrGKDJ8NITmb0Te06rAxjLxAErkWePu2Xx2ynJxYDUkqQGdDTqu/mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD60606A693
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 11:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD60606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-49e379ab077so5695837fac.3
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 03:31:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457498; x=1799062298;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=McmdDkKIfzQ0mb617T3ZXDrUStJRCpGwTbwl+TL7XQY=;
        b=1oA9uWhG9HD6algtkPDckXcZ3+DPbkPNtGkFRjksI/VjnPgPETdeeM1v+CrukVYr4L
         g5hwTqNdNvP8VMUdZDFHhFQITzCGKn0RM0TzhOYpKWsSzejpKPBtEomr4e0/8g56sSI8
         paBZxHGCxGKy8g4GLYGJPcClsG+BCnxsGcY/b/d9+nhZky/TP3ZMXS4skcafO9ovPj3V
         wfFtYrVUxWZBa74cHpRJVOMjv/FuetyQhZgN7St7t5UxbWjVlVt2AE0dj2lswtREeRFq
         qfwVkWiNvs27VugXhe2uflcKV4muYTLKTSV1NHz6NW3SdGrdFTPQm1QISwjbxsQPw2jg
         IyIA==
X-Forwarded-Encrypted: i=1; AL+hErF10D7yZaZLl/kcgdfIFniEdII1zEV3Xk/gco0k73raJ7EpjKZYbevFq5Qt/YUUn+k1Pw7KYFhlr5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCV5n35M2hOhiKnnPjsQIxQwXYgXG0gkxVX2ZalC4+hOWAf6I7
	N0TW5BYyUJCeuJ3hG6SCJc04+ZbqfgvH3FeVnwjn9hrp/cfuOGR4pt3g2M1tX18Sj69AYDfLO82
	FJ2AGYGKVDrpWkf9Ao2qRs1+deyboQ4i7FYh9chpoPGdHu/o/8Wci5nHag80=
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3a19:b0:55b:fcf7:61f8 with SMTP id
 5614622812f47-589a376ae9bmr16227184b6e.40.1798457498733; Mon, 28 Dec 2026
 03:31:38 -0800 (PST)
Date: Mon, 28 Dec 2026 03:31:38 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b32489a.c835f8c0.2fdb71.0028.GAE@google.com>
Subject: [syzbot] [atm?] [usb?] KASAN: slab-use-after-free Read in atm_dev_ioctl
From: syzbot <syzbot+ced2ff35c2533da6f8e2@syzkaller.appspotmail.com>
To: 3chas3@gmail.com, baldrick@free.fr, davem@davemloft.net, 
	duncan.sands@math.u-psud.fr, edumazet@kernel.org, gregkh@suse.de, 
	horms@kernel.org, kuba@kernel.org, linux-atm-general@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org, 
	netdev@vger.kernel.org, pabeni@redhat.com, syzkaller-bugs@googlegroups.com, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    742bc5bf1c12 Add linux-next specific files for 20261221
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
console output: https://syzkaller.appspot.com/x/log.txt?x=14144f73580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=6f08896d5db00402
dashboard link: https://syzkaller.appspot.com/bug?extid=ced2ff35c2533da6f8e2
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=11310d83580000

The issue was bisected by AI to:

commit c59bba75fa500f13ef14215d599ee0d7faa1b954
Author: Duncan Sands <duncan.sands@math.u-psud.fr>
Date:   Wed May 11 18:24:03 2005 +0000

    [PATCH] USB ATM: new usbatm core

reasoning:      https://syzkaller.appspot.com/ai_job?id=8077e34b-cf97-4d48-98e5-b5a0ccd7fd7b

AI-generated root cause summary:
In drivers/usb/atm/usbatm.c, usbatm_atm_init() registers an atm_dev via
atm_dev_register() passing the heap-allocated inline string
instance->driver_name (offset 16 of struct usbatm_data), which
net/atm/resources.c:__alloc_atm_dev() stores as a raw pointer in dev->type
without copying. Because atm_dev_register() exposes the device on the global
atm_devs list before instance->driver->atm_start() runs, a concurrent
atm_dev_ioctl() call can look up and hold a reference to atm_dev while
atm_start() fails. Upon failure, usbatm_atm_init() calls atm_dev_deregister()
without waiting for external references to drop, and usbatm_usb_probe()
immediately frees instance with kfree(), leaving dev->type dangling and causing
a slab-use-after-free in strlen(dev->type) inside atm_dev_ioctl(ATM_GETTYPE).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=ced2ff35c2533da6f8e2

AI patch candidate, your feedback is welcome:
atm: duplicate type string when allocating atm_dev
https://lore.kernel.org/all/5ddbf1c8-c76d-4d30-a26d-abef7e2201f7@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+ced2ff35c2533da6f8e2@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: c59bba75fa50 ("[PATCH] USB ATM: new usbatm core")

==================================================================
BUG: KASAN: slab-use-after-free in strlen+0x57/0x70 lib/string.c:403
Read of size 1 at addr ffff88807c57a010 by task syz-executor187/6039

CPU: 1 UID: 0 PID: 6039 Comm: syz-executor187 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 print_address_description+0x55/0x1e0 mm/kasan/report.c:378
 print_report+0x58/0x70 mm/kasan/report.c:482
 kasan_report+0x117/0x150 mm/kasan/report.c:595
 strlen+0x57/0x70 lib/string.c:403
 __fortify_strlen include/linux/fortify-string.h:218 [inline]
 atm_dev_ioctl+0x36f/0x1390 net/atm/resources.c:236
 sock_do_ioctl+0x101/0x320 net/socket.c:1326
 sock_ioctl+0x57a/0x7e0 net/socket.c:1447
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x00007f798bf2884b
Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
RSP: 002b:00007f79896ec100 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007f79896ec160 RCX: 00007f798bf2884b
RDX: 00007f79896ec160 RSI: 0000000040106184 RDI: 0000000000000008
RBP: 0000000000000007 R08: 0000000000000000 R09: 0000000000000000
R10: 00007f79896ec160 R11: 0000000000000246 R12: 0000000000000008
R13: 00007f798bfc8ba8 R14: 0000000000000006 R15: 00007ffdcf300278
 </TASK>

Allocated by task 10:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 poison_kmalloc_redzone mm/kasan/common.c:412 [inline]
 __kasan_kmalloc+0x93/0xb0 mm/kasan/common.c:429
 kasan_kmalloc include/linux/kasan.h:268 [inline]
 __do_kmalloc_node mm/slub.c:5601 [inline]
 __kmalloc_noprof+0x366/0x720 mm/slub.c:5626
 _kmalloc_noprof include/linux/slab.h:988 [inline]
 _kzalloc_noprof include/linux/slab.h:1305 [inline]
 usbatm_usb_probe+0x75/0x1db0 drivers/usb/atm/usbatm.c:1024
 cxacru_usb_probe+0x17f/0x220 drivers/usb/atm/cxacru.c:1364
 usb_probe_interface+0x751/0xe00 drivers/usb/core/driver.c:400
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x277/0x9c0 drivers/base/dd.c:715
 __driver_probe_device+0x1e8/0x360 drivers/base/dd.c:877
 driver_probe_device+0x4f/0x220 drivers/base/dd.c:907
 __device_attach_driver+0x270/0x410 drivers/base/dd.c:1038
 bus_for_each_drv+0x258/0x2f0 drivers/base/bus.c:500
 __device_attach+0x2bd/0x430 drivers/base/dd.c:1142
 device_initial_probe+0x9c/0x100 drivers/base/dd.c:1201
 __bus_probe_device+0x126/0x220 drivers/base/bus.c:666
 device_add+0x7d7/0xb80 drivers/base/core.c:3800
 usb_set_configuration+0x1bad/0x24c0 drivers/usb/core/message.c:2314
 usb_generic_driver_probe+0x8d/0x150 drivers/usb/core/generic.c:250
 usb_probe_device+0x1c3/0x3b0 drivers/usb/core/driver.c:294
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x277/0x9c0 drivers/base/dd.c:715
 __driver_probe_device+0x1e8/0x360 drivers/base/dd.c:877
 driver_probe_device+0x4f/0x220 drivers/base/dd.c:907
 __device_attach_driver+0x270/0x410 drivers/base/dd.c:1038
 bus_for_each_drv+0x258/0x2f0 drivers/base/bus.c:500
 __device_attach+0x2bd/0x430 drivers/base/dd.c:1142
 device_initial_probe+0x9c/0x100 drivers/base/dd.c:1201
 __bus_probe_device+0x126/0x220 drivers/base/bus.c:666
 device_add+0x7d7/0xb80 drivers/base/core.c:3800
 usb_new_device+0x9aa/0x1690 drivers/usb/core/hub.c:2714
 hub_port_connect drivers/usb/core/hub.c:5586 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5739 [inline]
 port_event drivers/usb/core/hub.c:5903 [inline]
 hub_event+0x290f/0x4d80 drivers/usb/core/hub.c:5985
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Freed by task 10:
 kasan_save_stack mm/kasan/common.c:57 [inline]
 kasan_save_track+0x3f/0x90 mm/kasan/common.c:79
 kasan_save_free_info+0x40/0x50 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x70/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:240 [inline]
 slab_free_hook mm/slub.c:2807 [inline]
 slab_free mm/slub.c:6704 [inline]
 kfree+0x1c7/0x650 mm/slub.c:7014
 usbatm_usb_probe+0x17e4/0x1db0 drivers/usb/atm/usbatm.c:1202
 cxacru_usb_probe+0x17f/0x220 drivers/usb/atm/cxacru.c:1364
 usb_probe_interface+0x751/0xe00 drivers/usb/core/driver.c:400
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x277/0x9c0 drivers/base/dd.c:715
 __driver_probe_device+0x1e8/0x360 drivers/base/dd.c:877
 driver_probe_device+0x4f/0x220 drivers/base/dd.c:907
 __device_attach_driver+0x270/0x410 drivers/base/dd.c:1038
 bus_for_each_drv+0x258/0x2f0 drivers/base/bus.c:500
 __device_attach+0x2bd/0x430 drivers/base/dd.c:1142
 device_initial_probe+0x9c/0x100 drivers/base/dd.c:1201
 __bus_probe_device+0x126/0x220 drivers/base/bus.c:666
 device_add+0x7d7/0xb80 drivers/base/core.c:3800
 usb_set_configuration+0x1bad/0x24c0 drivers/usb/core/message.c:2314
 usb_generic_driver_probe+0x8d/0x150 drivers/usb/core/generic.c:250
 usb_probe_device+0x1c3/0x3b0 drivers/usb/core/driver.c:294
 call_driver_probe drivers/base/dd.c:-1 [inline]
 really_probe+0x277/0x9c0 drivers/base/dd.c:715
 __driver_probe_device+0x1e8/0x360 drivers/base/dd.c:877
 driver_probe_device+0x4f/0x220 drivers/base/dd.c:907
 __device_attach_driver+0x270/0x410 drivers/base/dd.c:1038
 bus_for_each_drv+0x258/0x2f0 drivers/base/bus.c:500
 __device_attach+0x2bd/0x430 drivers/base/dd.c:1142
 device_initial_probe+0x9c/0x100 drivers/base/dd.c:1201
 __bus_probe_device+0x126/0x220 drivers/base/bus.c:666
 device_add+0x7d7/0xb80 drivers/base/core.c:3800
 usb_new_device+0x9aa/0x1690 drivers/usb/core/hub.c:2714
 hub_port_connect drivers/usb/core/hub.c:5586 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5739 [inline]
 port_event drivers/usb/core/hub.c:5903 [inline]
 hub_event+0x290f/0x4d80 drivers/usb/core/hub.c:5985
 process_one_work kernel/workqueue.c:3522 [inline]
 process_scheduled_works+0xc54/0x16c0 kernel/workqueue.c:3606
 worker_thread+0xa47/0xfb0 kernel/workqueue.c:3687
 kthread+0x38c/0x480 kernel/kthread.c:436
 ret_from_fork+0x514/0xb70 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

The buggy address belongs to the object at ffff88807c57a000
 which belongs to the cache kmalloc-2k of size 2048
The buggy address is located 16 bytes inside of
 freed 2048-byte region [ffff88807c57a000, ffff88807c57a800)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xffff88807c57b000 pfn:0x7c578
head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0xfff00000000240(workingset|head|node=0|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 00fff00000000240 ffff88801cc42000 ffffea000094e810 ffffea0000bf2010
raw: ffff88807c57b000 0000000000080005 00000000f5000000 0000000000000000
head: 00fff00000000240 ffff88801cc42000 ffffea000094e810 ffffea0000bf2010
head: ffff88807c57b000 0000000000080005 00000000f5000000 0000000000000000
head: 00fff00000000003 fffffffffffffe01 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000008
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 3, migratetype Unmovable, gfp_mask 0xd20c0(__GFP_IO|__GFP_FS|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 5671, tgid 5671 (syz-executor), ts 83952089257
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0x1f9/0x250 mm/page_alloc.c:1893
 prep_new_page+0x22/0xb0 mm/page_alloc.c:1901
 get_page_from_freelist+0x2529/0x2570 mm/page_alloc.c:4030
 __alloc_frozen_pages_noprof+0x211/0x450 mm/page_alloc.c:5577
 alloc_slab_page mm/slub.c:3432 [inline]
 allocate_slab+0x7d/0x5e0 mm/slub.c:3547
 new_slab mm/slub.c:3598 [inline]
 refill_objects+0x339/0x3e0 mm/slub.c:7632
 refill_sheaf mm/slub.c:2962 [inline]
 __pcs_replace_empty_main+0x2d2/0x6c0 mm/slub.c:4871
 alloc_from_pcs mm/slub.c:4947 [inline]
 slab_alloc_node mm/slub.c:5081 [inline]
 __kmalloc_cache_noprof+0x39e/0x610 mm/slub.c:5746
 _kmalloc_noprof include/linux/slab.h:984 [inline]
 rtnl_newlink+0x147/0x1c30 net/core/rtnetlink.c:4150
 rtnetlink_rcv_msg+0x802/0xc00 net/core/rtnetlink.c:7208
 netlink_rcv_skb+0x226/0x4a0 net/netlink/af_netlink.c:2591
 netlink_unicast_kernel net/netlink/af_netlink.c:1342 [inline]
 netlink_unicast+0x8ef/0xa80 net/netlink/af_netlink.c:1368
 netlink_sendmsg+0x7f0/0xb20 net/netlink/af_netlink.c:1927
 sock_sendmsg_nosec+0x14e/0x190 net/socket.c:798
 __sock_sendmsg net/socket.c:816 [inline]
 __sys_sendto+0x435/0x5c0 net/socket.c:2281
 __do_sys_sendto net/socket.c:2288 [inline]
 __se_sys_sendto net/socket.c:2284 [inline]
 __x64_sys_sendto+0xde/0x100 net/socket.c:2284
page last free pid 5638 tgid 5638 ts 63486818666 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1435 [inline]
 __free_frozen_pages+0xd1a/0xe10 mm/page_alloc.c:2991
 __slab_free+0x269/0x2c0 mm/slub.c:5996
 qlink_free mm/kasan/quarantine.c:163 [inline]
 qlist_free_all+0x99/0x100 mm/kasan/quarantine.c:179
 kasan_quarantine_reduce+0x148/0x160 mm/kasan/quarantine.c:286
 __kasan_slab_alloc+0x22/0x80 mm/kasan/common.c:364
 kasan_slab_alloc include/linux/kasan.h:258 [inline]
 slab_post_alloc_hook mm/slub.c:4769 [inline]
 slab_alloc_node mm/slub.c:5093 [inline]
 kmem_cache_alloc_noprof+0x2b4/0x600 mm/slub.c:5107
 alloc_filename fs/namei.c:147 [inline]
 do_getname+0x2e/0x250 fs/namei.c:187
 getname include/linux/fs.h:2604 [inline]
 getname_maybe_null include/linux/fs.h:2611 [inline]
 class_filename_maybe_null_constructor include/linux/fs.h:2635 [inline]
 vfs_fstatat+0x45/0x190 fs/stat.c:382
 __do_sys_newfstatat fs/stat.c:556 [inline]
 __se_sys_newfstatat+0x118/0x3a0 fs/stat.c:550
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Memory state around the buggy address:
 ffff88807c579f00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff88807c579f80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>ffff88807c57a000: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                         ^
 ffff88807c57a080: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff88807c57a100: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
==================================================================


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
