Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257219;
	b=Ze29V5JB8330bOH5AnReOd6i5adVjMhc2QOp5lHXdmfhAaY/IFb/JsM7So8cp8P7XiRE
	 heYIYtllCeS8uB0/RPWd7wF5DBL8wxieXad4XTW3p/QgaWHJvJW+aeRrTX04CSvYaxp8d
	 gMNwktMkmO6/HqAmx6RvEZTtif1VVCnTQB8j1A00ZeQsh1t/hHXJKTnym2qpnPETTL9SQ
	 Qgh1tVL/BmNu8L0hnp+b1e9WHcPP9Lp4q6bHgDSVqqoDFfaU9oiv2z6gvWh+Chcpz3+ge
	 C1Ezp2Z0oVt6q6wLY4JzyXFhn3eyFW9mxt5fQ7mpJy+QO1o0ipdJzES5CbOQ/IhEbsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oKSpT16ePnFMWi6S9XVrOYpOPZsg1ZOMv7aWnBLRSlg=;
	b=uNVCHAM/n2FXBLflfk+Unljyt/w6GWXbrrMfumJEcZJEXE0dzt5CtPZP/K2YrXoLIld0
	 xgESvlRMGwkGl5Kr+DOcFGkGCoXDg3DYZDT0GraDpVBzJM2rs5+qYFSZoBCpi9IBq+jQo
	 QQd9FVL8tNpxxGcgsQ0b2w2fwGq8jkEfJFL7XcadPFjzLBCZDyH60V2in2AiUjxku6nG6
	 8yeiGoWCDDjdtcZKnN9UUN6+r8jClFwK+5tSPdMPFDqFWgpPp4H8WdBxbj6Zb8K+1hLtB
	 /Igk3LWV4tpD0ssNIrXJ0r36xC49+a3jxikI+HOmKDCNG5G+bQHr7H02m9x0oSDaHww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv8s2SXf;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AAA606A32C
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 00:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64AAA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fv8s2SXf
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so20853627eec.1
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 16:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796257218; x=1796862018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oKSpT16ePnFMWi6S9XVrOYpOPZsg1ZOMv7aWnBLRSlg=;
        b=Fv8s2SXftmEn1xJcqhesyMa8SMdsVgidGpStNRMrEV4vio+M4DvqqzjgKYGbcS5U1L
         JKTXsejxTFFDqyFRnk5Mx7rZ3ziqd14iVXbeXygR6ErcfCsZu6kFi9Ko6ZDL1jisMQsm
         cjcUd4SMsv3DTqJmtjlYusG4bwafQlZfEg4dFGLpvUXiIaR8azVHxlxMRq11nOBCfrkI
         F/OaRMctHsaTd/k1L7B8DMQcHxOfV50/8fUEJm0o9e9eUjSAu+hPUWDS3QRiAuwH0jrt
         y8/mukQwTnxV7Srrg6GadL5FTnc/0y+ldXfjdjTdDRZNTP5BwYqRHQyQ/QKZLNC2lHs6
         XLLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257218; x=1796862018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oKSpT16ePnFMWi6S9XVrOYpOPZsg1ZOMv7aWnBLRSlg=;
        b=iz/d/gXS02RBIPXkFpDlw1IbSc9cBeU5QHuxNpP5fVCMRK+KUdKUPZySO4ARDOVDrm
         kKfLXB3dw9ZRqM/9jFh694BacR/CidO6cD/4NMOfK9Cl7HB2n0dFSEtaztCkoBPRhZtz
         JhGy8gE39wJBi7pQu6rVhYjjqpxh4/gDUPNz8UFnYZsqaipazx1/fVu/w85YDhSfKgUc
         Erq+bwLMx8YH25jLrrR4EkdSxXx8D2lmsehrTV2CYgT/fZWvRn3u7q8DuIZhxjOlzqqq
         O/mJe16v95XfVDlzSGN/cBwWoHINnmJ+CBK20HGH98j6fLipeFCQTkudBYZnSjKd2fJU
         gAFg==
X-Gm-Message-State: APuU4Z+8hR1/9uRI55tkzX5efJ2ZTaMfjaBEjOFMAUBN8KypWDMILi2Q
	O1gomr5tfCxhzHfuCwQmQks/iTAM3GhgmyOskXpMH+LwmYAyTjmeTqzf
X-Gm-Gg: AZFdTZcGyGJaPhxxPWDj+2lsnJNINOK5hgNN1dipq2GT7Ql4Qq1oLEz2qxLpXIgaYlN
	Kcxv/l31ThBj68OInsDGq6wEGF3izHLGQMhrCnMyhkZg9XzkpnqmjeLZmIb6wSBPeU7R16SBhu3
	3AD4xleQfl9WGHxlTNuTArwrmFxTTXXodN04jnx+bO6uMq0FiOupvbxwiCPjKg5UIVuwv1Gu0TL
	z8KhAsIKcnErRs+fcdcANb5Q8DpBs7jY/W20GATqZk27fALYpF08CuEEotQv+m2b/R652NoMdHW
	xK+NEPHAUB5/nlsgpYGhEzhdgGe1WbTLO5odnhisL74v5pEsHNP6WXcV3wIuPEvrIEbWZjn5rqG
	1YlrSzDp7b7eobb2X6uwDcxg3vHsBKKaFUiJjJseHsN6PPmyCdlLioXjOU4U5ZCnuDJCwpE7Rr9
	hVXBer33zVnz66KuPFzrFZLPcjGcEm8++WKDDqA7H6Bv7jXq8JGSsr5bE4oaOHUhIbogMcDOVD3
	tjsPPBotwKG64++DWc2doNvOgy08/KJkNXZZ14UbeShx3Y1wux0RgYpEhzv6K/55ULnCth8H60X
	hwW/BVUFT4pLH4uD3SxpobYpPoIdcPSAoVRxjVUAUFYvS2wZvNrkZiw9Y5K27MVuqaNs6qXjRZ4
	eJPYEk4SGVn4dvTE+SlS6qx1yUa6Jtwnc3LIE9cyAhVC5HuDPLRVjiK3oDQ==
X-Received: by 2002:a05:7301:7e07:b0:36f:9d8:4a33 with SMTP id 5a478bee46e88-38570e21c39mr43411701eec.31.1796257217934;
        Wed, 02 Dec 2026 16:20:17 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm104921440eec.1.2026.12.02.16.20.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:20:17 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: gregkh@linuxfoundation.org,
	Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jaegyun Lee <dreams200260@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: gadget: f_printer: take dev->lock on copy_from_user() failure
Date: Thu,  3 Dec 2026 09:20:08 +0900
Message-Id: <20261203002008.1704433-1-dreams200260@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026112917-starship-petty-26cf@gregkh>
References: <2026112917-starship-petty-26cf@gregkh>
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

In printer_write(), dev->lock is dropped before copy_from_user().
When copy_from_user() fails, the error path returns the request to
dev->tx_reqs without retaking dev->lock:

	spin_unlock_irqrestore(&dev->lock, flags);

	if (copy_from_user(req->buf, buf, size)) {
		list_add(&req->list, &dev->tx_reqs);
		mutex_unlock(&dev->lock_printer_io);
		return bytes_copied;
	}

dev->lock_printer_io only serializes userspace I/O calls and does not
protect dev->tx_reqs from tx_complete(), which concurrently appends
completed requests to the same list under dev->lock from UDC giveback.

Reproduced on dummy_hcd with one thread streaming writes to
/dev/g_printer0 while another writes from a PROT_NONE buffer to make
copy_from_user() fail:

[   40.986249][    C1]  slab kmalloc-128 start ffff888024617600 pointer offset 88 size 128
[   40.986284][    C1] list_add corruption. next->prev should be prev (ffff88802afa9170), but was ffff888024ee6d58. (next=ffff888024617658).
[   40.986774][    C1] ------------[ cut here ]------------
[   40.986779][    C1] kernel BUG at lib/list_debug.c:29!
[   40.986795][    C1] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
[   40.990506][    C1] CPU: 1 UID: 0 PID: 0 Comm: swapper/1 Not tainted 7.4.0-rc3-g666539eecdf4 #1 PREEMPT(full) 
[   40.991508][    C1] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   40.992428][    C1] RIP: 0010:__list_add_valid_or_report+0xf0/0x1a0
[   40.993076][    C1] Code: 00 00 00 00 fc ff df 48 c1 ea 03 80 3c 02 00 0f 85 a6 00 00 00 49 8b 54 24 08 4c 89 e1 48 c7 c7 a0 bc 66 8c e8 31 46 a3 fc 90 <0f> 0b 48 89 f7 48 89 34 24 e8 72 7e 17 fd 48 8b 34 24 48 b8 00 00
[   40.994976][    C1] RSP: 0018:ffffc900001f8c10 EFLAGS: 00010086
[   40.995575][    C1] RAX: 0000000000000075 RBX: ffff888024617e10 RCX: 0000000000000102
[   40.996356][    C1] RDX: 0000000000000000 RSI: ffffffff81a10b90 RDI: 0000000000000005
[   40.997138][    C1] RBP: ffff88802afa9000 R08: ffffffff81a092f1 R09: 0000000000000000
[   40.997917][    C1] R10: ffffffff8fcfa1ab R11: 0000000000000000 R12: ffff888024617658
[   40.998695][    C1] R13: ffff888024617e58 R14: ffff888024617660 R15: ffff88802afa9170
[   40.999474][    C1] FS:  0000000000000000(0000) GS:ffff8880e9493000(0000) knlGS:0000000000000000
[   41.000346][    C1] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[   41.000995][    C1] CR2: 0000561c51e97730 CR3: 0000000050d84000 CR4: 0000000000350ef0
[   41.001767][    C1] Call Trace:
[   41.002107][    C1]  <IRQ>
[   41.002392][    C1]  tx_complete+0x16d/0x340
[   41.002839][    C1]  dummy_timer+0x19a3/0x35c0
[   41.003308][    C1]  ? find_held_lock+0x2b/0x80
[   41.003781][    C1]  ? find_held_lock+0x2b/0x80
[   41.004255][    C1]  ? __pfx_dummy_timer+0x10/0x10
[   41.004747][    C1]  ? _raw_spin_unlock_irqrestore+0x5a/0x70
[   41.005337][    C1]  __hrtimer_run_queues+0x17f/0xa00
[   41.005859][    C1]  ? __pfx_dummy_timer+0x10/0x10
[   41.006358][    C1]  hrtimer_run_softirq+0x1c9/0x360
[   41.006872][    C1]  handle_softirqs+0x20e/0x9e0
[   41.007359][    C1]  __irq_exit_rcu+0x184/0x240
[   41.007829][    C1]  irq_exit_rcu+0x9/0x30
[   41.008262][    C1]  sysvec_apic_timer_interrupt+0xa8/0xc0
[   41.008823][    C1]  </IRQ>
[   41.009121][    C1]  <TASK>
[   41.009413][    C1]  asm_sysvec_apic_timer_interrupt+0x1a/0x20
[   41.010011][    C1] RIP: 0010:pv_native_safe_halt+0x1e/0x30
[   41.010581][    C1] Code: 90 90 90 90 90 90 90 90 90 90 90 90 f3 0f 1e fa 0f 1f 44 00 00 eb 0c 0f 1f 44 00 00 0f 00 2d 29 f8 15 00 0f 1f 44 00 00 fb f4 <c3> cc cc cc cc 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 00 90 90 90 90
[   41.012330][    C1] RSP: 0018:ffffc9000047fdf8 EFLAGS: 00000202
[   41.012855][    C1] RAX: 0000000000011ba1 RBX: ffff8880404b0000 RCX: ffffffff8bd63249
[   41.013541][    C1] RDX: 0000000000000000 RSI: 0000000000000001 RDI: 0000000000000000
[   41.014227][    C1] RBP: ffffed1008096000 R08: 0000000000000001 R09: ffffed100fdc6825
[   41.014906][    C1] R10: ffff88807ee3412b R11: 0000000000000001 R12: dffffc0000000000
[   41.015591][    C1] R13: 0000000000000000 R14: 0000000000000000 R15: 0000000000000000
[   41.016279][    C1]  ? ct_kernel_exit+0x1d9/0x240
[   41.016705][    C1]  default_idle+0xe/0x20
[   41.017086][    C1]  default_idle_call+0x6c/0xb0
[   41.017505][    C1]  do_idle+0x3c1/0x5c0
[   41.017866][    C1]  ? __pfx_do_idle+0x10/0x10
[   41.018281][    C1]  ? _raw_spin_unlock_irq_enable+0x120/0x160
[   41.018806][    C1]  ? lockdep_hardirqs_on+0x7d/0x110
[   41.019272][    C1]  cpu_startup_entry+0x4f/0x60
[   41.019691][    C1]  start_secondary+0x21d/0x2d0
[   41.020122][    C1]  ? __pfx_start_secondary+0x10/0x10
[   41.020585][    C1]  common_startup_64+0x13e/0x158
[   41.021034][    C1]  </TASK>
[   41.021301][    C1] Modules linked in:
[   41.021644][    C1] ---[ end trace 0000000000000000 ]---

Take dev->lock with scoped_guard() around list_add(&req->list,
&dev->tx_reqs) on the copy_from_user() failure path.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
Changes in v2:
- Use scoped_guard(spinlock_irqsave, &dev->lock) as requested by Greg.
- Clarify that dev->lock_printer_io does not serialize against tx_complete().

 drivers/usb/gadget/function/f_printer.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 10eeeed..2bf3e5b 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -665,7 +665,8 @@ printer_write(struct file *fd, const char __user *buf, size_t len, loff_t *ptr)
 		spin_unlock_irqrestore(&dev->lock, flags);
 
 		if (copy_from_user(req->buf, buf, size)) {
-			list_add(&req->list, &dev->tx_reqs);
+			scoped_guard(spinlock_irqsave, &dev->lock)
+				list_add(&req->list, &dev->tx_reqs);
 			mutex_unlock(&dev->lock_printer_io);
 			return bytes_copied;
 		}
