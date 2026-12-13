Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200321;
	b=PZ+EM41VAuR1eE9CFnkQgwzqjziR5TGyhdmFSNil/hJ0QQxPR5LOiMbqBpgA9hBNqOfG
	 lpN2ckfacgSVNhm9WBBh4PHMbgWIOJHal+/6qgZ+C2P9ZRsa8jZNsoLznLGO6gMhME/Ws
	 rvVh7f8JpNxZ5C0n+bhG0hCK/nFNROe9Jd1XK9MBnYkQw0xDl/Z3OK233etalm2VkuXga
	 +F6X0CGP+yEohbevoEg0g2+dTyP+j1uly9lb+tEkB4uyL91K+tS3f+owm7MizotNCex9g
	 cU16nKDs42+KfC+mDXQgUU8EE6Mu2HcIt0OPepoALTZDZTkgbZt7AzZIYm4s0VC5GLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200321;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=9VpHa2HR+Au9Hpb6BfpYMp1rgkOvvNIoPET52Py6l7E=;
	b=XEWgozMnt9nSwFqJg67p91Q1m9+1TSKlrOZeTH/8Y88eqnhjVMLHAOCuSmLejljLx3Gi
	 1lFHLvvzJWOztiYf9+synJp3fOJDmslTiZr0gYPfVsVwabY+OhVZB5JsTUq2WTw15rSUf
	 8o0WITMbX5XFzeLd4tO39qS00aUCb6A3sKavl8lVTTmcxk72QT7/4Lsm8MHVrzxqXqON/
	 CYleFMW4s+8YpLblocM+s/Mi4sSniD3Wfkkb5cVOfMBCNf2UAAFWlbq58fYkMnDfZ7BS0
	 EO8kkfEfDtlMr6cLqOyr8AzNwlyLgsg1ZOGEsWGupX/zN9WdE1Y+9wIJTxnKTYw4buw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AE4606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 22:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60AE4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86444ed2eb4so1289965a34.3
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 14:18:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200320; x=1797805120;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9VpHa2HR+Au9Hpb6BfpYMp1rgkOvvNIoPET52Py6l7E=;
        b=M5gfPLTr4dR3wVTd4kXnisdXwJylhLTYIagNqVkLQ3HVXPWHoSJecMYMJU9NFRy/Tm
         L72anoSSI361qP9XB051QT8xBlhBAGNN8WdEoNguKkf1D1aBvDGNn+47UJJBwEm75Ue7
         iWeLHbCOMrsmCZqHhE60K7s15uboINSA9PhBKAJHre92gXZfE5eTuBjbeEio9kDUNTLX
         UA9u6HjoxZUgTPjqJZdhESDK2CJiiEKT4C2Y4VvjCWR/JTBgkkbkiL/Pkh6zX9Iug3D0
         L441LMMEf8BA9jNpCfRAGcM1efu1/n3p5IKkPwVHTnIqcqrNNnNEp7JR/XaTndRpmyls
         00tg==
X-Forwarded-Encrypted: i=1; AL+hErHlsLdjTDlJXzmGF6sLR3n95NC238MD5ka9oZGsxZ7DMVok+BBHGFVRZzvGEVFiwkVwA2r6koCCCh8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Uc0ugmyJoWhwaC1w4xcJGGOnIEGvSqQL4LW4kuXX4W9v92d78
	bBrk5vvYIEa2pd5RbRgwZemv9SWGIS08Q5/aaah9edln1o8MUDnZ7c9MFGUdpfxGrSE5AfEhWbT
	RIsr6KYg+mb2NfKAwR4DsnzeZrFMXyGOY+IV3PDY4W2FV2m/G4dImjxWbb6M=
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6820:1386:b0:71b:cf3b:b029 with SMTP id
 006d021491bc7-71c5fbf0a46mr5311466eaf.33.1797200320397; Sun, 13 Dec 2026
 14:18:40 -0800 (PST)
Date: Sun, 13 Dec 2026 14:18:40 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b1f19c0.77af066b.f53e0.01ba.GAE@google.com>
Subject: [syzbot] [usb?] KASAN: slab-use-after-free Read in composite_setup
From: syzbot <syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com>
To: balbi@ti.com, bigeasy@linutronix.de, gregkh@linuxfoundation.org, 
	igor.skalkin@oss.qualcomm.com, linux-kernel@vger.kernel.org, 
	linux-usb@vger.kernel.org, misha.zubenko.01@yandex.ru, nkapron@google.com, 
	stern@rowland.harvard.edu, syzkaller-bugs@googlegroups.com, 
	wangjinchao600@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    c7e6e95444f8 Merge tag 'ksmbd-for-7.4-rc7' of git://git.ke..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=120f0bea580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=7bf37511ce654f4a
dashboard link: https://syzkaller.appspot.com/bug?extid=87802e8946bb3ca6c325
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=15045e23580000

The issue was bisected by AI to:

commit 88af8bbe4ef781031ad3370847553f3b42ba0076
Author: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Date:   Sun Dec 23 20:10:24 2012 +0000

    usb: gadget: the start of the configfs interface

reasoning:      https://syzkaller.appspot.com/ai_job?id=43554a52-8786-49c2-8d21-a1466de47fca

AI-generated root cause summary:
In the USB gadget configfs driver, usb_string_copy() allocates 127-byte
(kmalloc-128) buffers for language/configuration strings (manufacturer, product,
serialnumber, configuration), and configfs_composite_bind() attaches them via
usb_gstrings_attach(), which stores raw char * pointers in cdev->gstrings
without copying the string data or taking configfs item references. Because
gadget_language_drop() and gadget_config_name_strings_drop() allow userspace to
remove these configfs directories while the gadget is bound,
gadget_language_attr_release() and gadget_config_name_attr_release() kfree() the
string buffers without synchronizing with or detaching them from cdev->gstrings.
Subsequent USB string descriptor requests via configfs_composite_setup() ->
composite_setup() -> get_string() -> usb_gadget_get_string() pass the dangling
s->s pointer to strlen(), causing a slab-use-after-free.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=87802e8946bb3ca6c325

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 88af8bbe4ef7 ("usb: gadget: the start of the configfs interface")

==================================================================
BUG: KASAN: slab-use-after-free in strlen+0x85/0xa0 lib/string.c:402
Read of size 1 at addr ffff888022bfc200 by task syz-executor335/6033

CPU: 1 UID: 0 PID: 6033 Comm: syz-executor335 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 11/25/2026
Call Trace:
 <IRQ>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_address_description mm/kasan/report.c:378 [inline]
 print_report+0x13d/0x4b0 mm/kasan/report.c:482
 kasan_report+0xdf/0x1c0 mm/kasan/report.c:595
 strlen+0x85/0xa0 lib/string.c:402
 __fortify_strlen include/linux/fortify-string.h:218 [inline]
 usb_gadget_get_string+0x10c/0x380 drivers/usb/gadget/usbstring.c:58
 lookup_string drivers/usb/gadget/composite.c:1238 [inline]
 get_string drivers/usb/gadget/composite.c:1315 [inline]
 composite_setup+0x5f90/0x9290 drivers/usb/gadget/composite.c:1846
 configfs_composite_setup+0xfb/0x130 drivers/usb/gadget/configfs.c:1878
 dummy_timer+0x20a0/0x3840 drivers/usb/gadget/udc/dummy_hcd.c:1983
 __run_hrtimer kernel/time/hrtimer.c:2079 [inline]
 __hrtimer_run_queues+0x448/0x9a0 kernel/time/hrtimer.c:2136
 hrtimer_run_softirq+0x1ca/0x360 kernel/time/hrtimer.c:2153
 handle_softirqs+0x216/0xa20 kernel/softirq.c:669
 __do_softirq kernel/softirq.c:703 [inline]
 invoke_softirq kernel/softirq.c:542 [inline]
 __irq_exit_rcu+0x178/0x220 kernel/softirq.c:786
 irq_exit_rcu+0x9/0x30 kernel/softirq.c:809
 instr_sysvec_apic_timer_interrupt arch/x86/kernel/apic/apic.c:1062 [inline]
 sysvec_apic_timer_interrupt+0xa3/0xc0 arch/x86/kernel/apic/apic.c:1062
 </IRQ>
 <TASK>
 asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:674
RIP: 0010:__raw_spin_unlock_irqrestore include/linux/spinlock_api_smp.h:211 [inline]
RIP: 0010:_raw_spin_unlock_irqrestore+0x31/0x80 kernel/locking/spinlock.c:221
Code: f5 53 48 8b 74 24 10 48 89 fb 48 83 c7 18 e8 a6 c7 f0 f5 48 89 df e8 2e 1e f1 f5 f7 c5 00 02 00 00 75 23 9c 58 f6 c4 02 75 37 <bf> 01 00 00 00 e8 45 d1 df f5 65 48 83 3d e4 38 c4 09 00 74 16 5b
RSP: 0018:ffffc9000387f8f0 EFLAGS: 00000246
RAX: 0000000000000002 RBX: ffff88802a5f0000 RCX: 0000000000000000
RDX: 0000000000000001 RSI: ffffffff8e630d78 RDI: ffffffff8c836b80
RBP: 0000000000000246 R08: 0000000000000001 R09: 0000000000000000
R10: 0000000000000001 R11: 0000000000000000 R12: 0000000080000000
R13: ffff88802b650480 R14: 0000000000000000 R15: ffff88802b650400
 spin_unlock_irqrestore include/linux/spinlock.h:425 [inline]
 dummy_urb_enqueue+0x56c/0x8b0 drivers/usb/gadget/udc/dummy_hcd.c:1369
 usb_hcd_submit_urb+0x268/0x2140 drivers/usb/core/hcd.c:1542
 usb_submit_urb+0x827/0x19b0 drivers/usb/core/urb.c:594
 usbfs_start_wait_urb+0x127/0x3d0 drivers/usb/core/devio.c:1149
 do_proc_control+0xa66/0xe50 drivers/usb/core/devio.c:1223
 proc_control drivers/usb/core/devio.c:1280 [inline]
 usbdev_do_ioctl drivers/usb/core/devio.c:2648 [inline]
 usbdev_ioctl+0x2941/0x3b40 drivers/usb/core/devio.c:2829
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:598 [inline]
 __se_sys_ioctl fs/ioctl.c:584 [inline]
 __x64_sys_ioctl+0x18e/0x210 fs/ioctl.c:584
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fd8149f7aab
Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
RSP: 002b:00007fff057b6420 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 00007fd8149f7aab
RDX: 00007fff057b6690 RSI: 00000000c0185500 RDI: 0000000000000003
RBP: 00000000c0185500 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 00007fff057b6690
R13: 00007fff057b66d0 R14: 0000000000000003 R15: 0000000000000003
 </TASK>

Allocated by task 6033:
 kasan_save_stack+0x30/0x50 mm/kasan/common.c:57
 kasan_save_track+0x14/0x40 mm/kasan/common.c:79
 poison_kmalloc_redzone mm/kasan/common.c:412 [inline]
 __kasan_kmalloc+0xaa/0xb0 mm/kasan/common.c:429
 kasan_kmalloc include/linux/kasan.h:267 [inline]
 __kmalloc_cache_noprof+0x2f8/0x6d0 mm/slub.c:5680
 _kmalloc_noprof include/linux/slab.h:991 [inline]
 _kzalloc_noprof include/linux/slab.h:1312 [inline]
 usb_string_copy+0x14b/0x1b0 drivers/usb/gadget/configfs.c:128
 gadget_language_manufacturer_store+0x22/0x60 drivers/usb/gadget/configfs.c:779
 flush_write_buffer fs/configfs/file.c:207 [inline]
 configfs_write_iter+0x302/0x4e0 fs/configfs/file.c:229
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x6af/0x1040 fs/read_write.c:667
 ksys_write+0x12a/0x250 fs/read_write.c:719
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Freed by task 6033:
 kasan_save_stack+0x30/0x50 mm/kasan/common.c:57
 kasan_save_track+0x14/0x40 mm/kasan/common.c:79
 kasan_save_free_info+0x3b/0x60 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x73/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:239 [inline]
 slab_free_hook mm/slub.c:2780 [inline]
 slab_free mm/slub.c:6637 [inline]
 kfree+0x22d/0x6d0 mm/slub.c:6930
 gadget_language_attr_release+0x42/0x220 drivers/usb/gadget/configfs.c:794
 config_item_cleanup+0x146/0x240 fs/configfs/item.c:128
 config_item_release fs/configfs/item.c:137 [inline]
 kref_put include/linux/kref.h:65 [inline]
 config_item_put fs/configfs/item.c:149 [inline]
 config_item_put+0x93/0xb0 fs/configfs/item.c:146
 configfs_rmdir+0x5e3/0x950 fs/configfs/dir.c:1580
 vfs_rmdir fs/namei.c:5533 [inline]
 vfs_rmdir+0x328/0x8e0 fs/namei.c:5506
 filename_rmdir+0x31a/0x610 fs/namei.c:5590
 __do_sys_rmdir fs/namei.c:5613 [inline]
 __se_sys_rmdir fs/namei.c:5610 [inline]
 __x64_sys_rmdir+0x46/0x70 fs/namei.c:5610
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

The buggy address belongs to the object at ffff888022bfc200
 which belongs to the cache kmalloc-128 of size 128
The buggy address is located 0 bytes inside of
 freed 128-byte region [ffff888022bfc200, ffff888022bfc280)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x22bfc
flags: 0xfff00000000000(node=0|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 00fff00000000000 ffff88813ff11a00 dead000000000100 dead000000000122
raw: 0000000000000000 0000000000100010 00000000f5000000 0000000000000000
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 0, migratetype Unmovable, gfp_mask 0xd2cc0(GFP_KERNEL|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 65, tgid 65 (kworker/u8:4), ts 4199934943
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0xfd/0x120 mm/page_alloc.c:1873
 prep_new_page mm/page_alloc.c:1881 [inline]
 get_page_from_freelist+0xdae/0x2c80 mm/page_alloc.c:3963
 __alloc_frozen_pages_noprof+0x2ad/0x31e0 mm/page_alloc.c:5505
 alloc_slab_page mm/slub.c:3384 [inline]
 allocate_slab mm/slub.c:3499 [inline]
 new_slab+0xb1/0x6d0 mm/slub.c:3550
 refill_objects+0xe3/0x410 mm/slub.c:7554
 refill_sheaf mm/slub.c:2917 [inline]
 __pcs_replace_empty_main+0x35e/0x650 mm/slub.c:4811
 alloc_from_pcs mm/slub.c:4887 [inline]
 slab_alloc_node mm/slub.c:5021 [inline]
 __do_kmalloc_node mm/slub.c:5530 [inline]
 __kmalloc_noprof+0x677/0x840 mm/slub.c:5556
 _kmalloc_noprof include/linux/slab.h:995 [inline]
 _kzalloc_noprof include/linux/slab.h:1312 [inline]
 lsm_blob_alloc+0x68/0x90 security/security.c:219
 lsm_task_alloc security/security.c:271 [inline]
 security_task_alloc+0x2a/0x260 security/security.c:2815
 copy_process+0x2cdf/0x8700 kernel/fork.c:2296
 kernel_clone+0x176/0x9d0 kernel/fork.c:2801
 user_mode_thread+0xd1/0x120 kernel/fork.c:2878
 call_usermodehelper_exec_work kernel/umh.c:169 [inline]
 call_usermodehelper_exec_work+0xcb/0x180 kernel/umh.c:155
 process_one_work+0xaeb/0x1b40 kernel/workqueue.c:3512
 process_scheduled_works kernel/workqueue.c:3595 [inline]
 worker_thread+0x5ef/0xe50 kernel/workqueue.c:3676
 kthread+0x373/0x450 kernel/kthread.c:436
page last free pid 65 tgid 65 ts 4199849395 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1415 [inline]
 __free_frozen_pages+0x7b1/0x10f0 mm/page_alloc.c:2971
 __kasan_populate_vmalloc_do mm/kasan/shadow.c:393 [inline]
 __kasan_populate_vmalloc+0x1ea/0x210 mm/kasan/shadow.c:424
 kasan_populate_vmalloc include/linux/kasan.h:587 [inline]
 alloc_vmap_area+0x963/0x2bc0 mm/vmalloc.c:2154
 __get_vm_area_node+0x1ed/0x350 mm/vmalloc.c:3289
 __vmalloc_node_range_noprof+0x2ad/0x1440 mm/vmalloc.c:4120
 __vmalloc_node_noprof+0xad/0xf0 mm/vmalloc.c:4221
 alloc_thread_stack_node kernel/fork.c:359 [inline]
 dup_task_struct kernel/fork.c:915 [inline]
 copy_process+0x80b/0x8700 kernel/fork.c:2134
 kernel_clone+0x176/0x9d0 kernel/fork.c:2801
 user_mode_thread+0xd1/0x120 kernel/fork.c:2878
 call_usermodehelper_exec_work kernel/umh.c:169 [inline]
 call_usermodehelper_exec_work+0xcb/0x180 kernel/umh.c:155
 process_one_work+0xaeb/0x1b40 kernel/workqueue.c:3512
 process_scheduled_works kernel/workqueue.c:3595 [inline]
 worker_thread+0x5ef/0xe50 kernel/workqueue.c:3676
 kthread+0x373/0x450 kernel/kthread.c:436
 ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Memory state around the buggy address:
 ffff888022bfc100: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff888022bfc180: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>ffff888022bfc200: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                   ^
 ffff888022bfc280: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff888022bfc300: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
==================================================================
----------------
Code disassembly (best guess):
   0:	f5                   	cmc
   1:	53                   	push   %rbx
   2:	48 8b 74 24 10       	mov    0x10(%rsp),%rsi
   7:	48 89 fb             	mov    %rdi,%rbx
   a:	48 83 c7 18          	add    $0x18,%rdi
   e:	e8 a6 c7 f0 f5       	call   0xf5f0c7b9
  13:	48 89 df             	mov    %rbx,%rdi
  16:	e8 2e 1e f1 f5       	call   0xf5f11e49
  1b:	f7 c5 00 02 00 00    	test   $0x200,%ebp
  21:	75 23                	jne    0x46
  23:	9c                   	pushf
  24:	58                   	pop    %rax
  25:	f6 c4 02             	test   $0x2,%ah
  28:	75 37                	jne    0x61
* 2a:	bf 01 00 00 00       	mov    $0x1,%edi <-- trapping instruction
  2f:	e8 45 d1 df f5       	call   0xf5dfd179
  34:	65 48 83 3d e4 38 c4 	cmpq   $0x0,%gs:0x9c438e4(%rip)        # 0x9c43921
  3b:	09 00
  3d:	74 16                	je     0x55
  3f:	5b                   	pop    %rbx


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
