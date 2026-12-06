Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564513;
	b=BNZi0dTuJANSNz3+LGiaqYPil9I9NAOv6izrBOVxnJvl6AABpmKrGJ6fQnzxlegQwxsc
	 ClY1418GQQamsl/YQgadEPD6rgwi9C7X0MVzzf9woktl3zHBIAq7seQBQmXUZT+E8l+T9
	 Fq1nsYaJP23wa77hxpMMgAQVAY5EhCT0lbZQmHbZsYk0nXS4cfOqe4WrR1YMfmRBJ1iel
	 6wYeya67JJIGoBY00k7wAeUo6hmotj9tLZ+/y6O+l/WpmqMAjcq869KYQ2GEgtCsbIpVv
	 PKNtJ6ZUk/0i2q1Yh0EeQKfSSlUS+uB0Rj0JSvyqxQSkVQlu5HFFKXVD7in4Zmw3kpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=osswuBZxxx61Z1epexBwdMiCUcFA6DN3Qayh8hw+Sm4=;
	b=vnYwmI54RUqd3q+5RcLfmkQaYoIDzTpQgMBPyX2b6LoCReyzxuw3BUfhHGqWFyVcRfD3
	 GvD8e9KkIyx0Fw/V42kgxds4zE7SAO/bXf4+2j/juWEdaLpMTprKvLIKpGY4Z7srij/ZB
	 S5hRqmd0gGnCgOUraqFnyFKgqF3N07qUzw3woFmMbRfiIu9LXWid0i+7reUPVw7WU0mBp
	 vaPR8JvInPiJszBWJsRwmdLyWjXlflZYm8nrdzjxpr0lJdnzzL7XSWVHCtJgAxjfNMruy
	 v/NzU5EWhFh7bNMAAXWoC68f+6nkTCx/9r29ohNcpMrZgv83R5n8d/JJOPMvlSWWT2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPlvuYAx;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB261606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 13:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB261606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qPlvuYAx
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so1087361eec.0
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 05:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564512; x=1797169312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=osswuBZxxx61Z1epexBwdMiCUcFA6DN3Qayh8hw+Sm4=;
        b=qPlvuYAxcOOAXFrlTO1sfR4Q15qPV2j03PTBFa/fMgBLCw+kthqq0yo/8nP/cv2gkR
         CAmiNHPaiGId/x06vKaJM2TjL4s17MfNPCPcgFd86TXnTLmy7Kt/k0newt7bc4/xtgFy
         UHoNGTE2OMt1z5a3eq19J/CA/S/9Svwkfo1NUpfZdBnrJ4UVZW4nJsrUPnsopa8EE9mC
         YEkBAUyeZwRjXcI6Qz2oeLvF7+r/L2LxM6WfdUxRJYFtad9CEqBGfnBQERytQTEvvPTQ
         4TrDpYz1OfjdnZZ/70QSv3505dXVjDcCy5VR2WhrYju8iBxW0Zd8hUeY31owO0E7+7f6
         OPYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564512; x=1797169312;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=osswuBZxxx61Z1epexBwdMiCUcFA6DN3Qayh8hw+Sm4=;
        b=ETLMRybPhIRGpcLqkVTSGInRmS0tUIqZORwHu8mcNsSNUqCbVQ67Z2UfqEaBUQg/3E
         l8WnVBA7opGgBON5cEye4gXIC+1UMHLjpTHAT6aStAySTdBlLXW1ndxpIxb9C/58hEPo
         b+XS7gYJb0pZh0umEahCIwjs4cliPwqaLQMQ+NKZaoOgTXptCbQPkIlfNqx3uaGv8PNC
         bh77/oUeYs6JZewKLpuxyImP423LmoufkUlDz5v+S+oX4rbHBqR+dT0lbwu+831Oo6I/
         VZUFoJR9q6PXGQ7++2bwEUxfQD6Uen19UAILAN6LopJ76UOokKjHmnQSzkiRV7L/JX4G
         Oayw==
X-Forwarded-Encrypted: i=1; AL+hErEM9ZjDoWWMiISKjMUqSYuxW4dY2EPexJI6HE628j70+fS4QStZg/RczGgOAqVU/hNziWuM9LN5FZQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9g3JyURL76LKJBWqwA7yV8TMeFP6RYtoTTxw8ACVgnXCN/AyQ7
	vRBxfmvNzPpXo6nn/fgzoxOORsIin1VyjOI/q7/5at3WAvikc5tea3sw
X-Gm-Gg: AZFdTZcKJiA8R8cRj633nxpzFH0UK7hrDyG5aSHN8l90ldCEy4JPVfgVhlatVlNogOl
	y2q9CcLk8hpecB0b43jR1YRf+TrCdoleIWfyY7v6hoAut5l12m2m4irD51BloZGnF0NKo8ku30D
	kNtzVQCR+iRiKXEHN9DrnCt+80NrDUwY81JycBpJ2mXJTRTQeY7phCKGrsDt4G2oGqK8UYBwrXL
	akVTa1HOzDg+B+m4UQ8FL+fqKv/umq422OD+EPVKgog0jF7xp2zDclo2j27V6RORgi6d8vXYz6C
	n1H4mf82bTyMKFVS6iYz6v51ul/lVMWQxyWeW0GwdFHsq+DFiiu7xWVCcbCBUgVG9EC1sN4nc6E
	H/hVixpIG0Lop6a83XuAnhskr6L3D+5NFNXiwl1Jq1dbxX1ZOsZRgqicnivBCkKDAofc6ZW4aAy
	6AuvJKgUDpAM1soHULLrg+FSb0qYryf1ssienAiiQhHW58LccA5CwerJ8soKbKZpbbsDh+S81Hm
	GZRusxr8opHUh6n2T5wg4uGy4FSzwn97iC2EoPEtPJSQU0UzveL/vFMVXR/uSY+4JkwmB4c130c
	LSFSlUYcWZfe0LB1fiNmV3Xzp/fsgCQoLGpnymIz7cApKKDLsHQD4m+7
X-Received: by 2002:a05:701b:451a:10b0:136:c443:80e5 with SMTP id a92af1059eb24-1b5d70ced0cmr7020248c88.6.1796564511664;
        Sun, 06 Dec 2026 05:41:51 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm28622706c88.0.2026.12.06.05.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:41:51 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Winter Wang <wente.wang@nxp.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+4d1ffdc8360c3ce80fea@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH v2] usb: gadget: f_mass_storage: don't hold opts->lock across unregister_gadget_item()
Date: Sun,  6 Dec 2026 13:41:39 +0000
Message-ID: <20261206134139.2079100-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

fsg_lun_drop() takes fsg_opts->lock and, when the function is linked
into a configuration, calls unregister_gadget_item(), which takes
gi->lock. config_usb_cfg_link() and config_usb_cfg_unlink() take the
two locks in the opposite order: they hold gi->lock across
usb_get_function() and usb_put_function(), which end in fsg_alloc() and
fsg_free(), and both take fsg_opts->lock:

  CPU0 (rmdir lun.1)                  CPU1 (rm c.1/mass_storage.0)
  fsg_lun_drop()                      config_usb_cfg_unlink()
    mutex_lock(&fsg_opts->lock)         mutex_lock(&gi->lock)
                                        usb_put_function()
                                          fsg_free()
                                            mutex_lock(&fsg_opts->lock)
    unregister_gadget_item()
      mutex_lock(&gi->lock)

Both tasks then sleep forever. The rmdir task also holds
gadget_subsys.su_mutex, so every later mkdir and rmdir under usb_gadget
hangs too. Linking the function into a second configuration instead of
the unlink deadlocks the same way through fsg_alloc(). lockdep reports
the dependency:

  WARNING: possible circular locking dependency detected
  ...
  -> #1 (&opts->lock){+.+.}-{4:4}:
         fsg_alloc+0x92/0x200 drivers/usb/gadget/function/f_mass_storage.c:3569
         usb_get_function+0x63/0xb0 drivers/usb/gadget/functions.c:61
         config_usb_cfg_link+0x148/0x260 drivers/usb/gadget/configfs.c:469
         configfs_symlink+0x59a/0x1030 fs/configfs/symlink.c:196
         ...
  -> #0 (&gi->lock){+.+.}-{4:4}:
         ...
         unregister_gadget_item+0x31/0xd0 drivers/usb/gadget/configfs.c:2087
         fsg_lun_drop+0xa8/0x270 drivers/usb/gadget/function/f_mass_storage.c:3362
         configfs_rmdir+0x85f/0x950 fs/configfs/dir.c:1567
         ...

Drop fsg_opts->lock across unregister_gadget_item(), as ffs_closed()
does in f_fs, and take it again for the LUN removal. What can run in
between does not affect the code that follows: link and unlink only
change refcnt, which is not read again. Once an unlink has dropped
refcnt to zero, the stall and num_buffers attributes can be written
again, but they change common->can_stall and the buffers, which the LUN
removal does not touch. The LUNs of this function cannot be created or
removed meanwhile, because configfs_rmdir() holds the inode lock of the
function directory and su_mutex, and attribute accesses to the LUN
being removed already fail with -ENOENT. fsg_opts and the gadget stay
allocated: the function directory cannot be removed while its inode is
locked and it still has this LUN, and the gadget cannot be removed
while it has the function.

Fixes: cee51c33f52e ("usb: gadget: configfs: add mutex lock before unregister gadget")
Cc: stable@vger.kernel.org
Reported-by: syzbot+4d1ffdc8360c3ce80fea@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=4d1ffdc8360c3ce80fea
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
v2: changelog only, the code is the same as v1. The paragraph on why
dropping the lock is safe is corrected as pointed out by the Sashiko
review of v1: the stall and num_buffers attributes can be written once
an unlink has dropped refcnt to zero (safe because the LUN removal
does not use those fields), and attribute accesses to a LUN that is
being removed fail with -ENOENT, not -ENODEV.
v1: https://lore.kernel.org/all/20261206131609.1790879-1-zhangjiayi1014@gmail.com/

syzbot reported this on linux-6.6.y and reproduced it on mainline
7f063b2f17ea with the same C reproducer; the lockdep excerpt above is
from the mainline run. The patch applies to usb-testing, linux-next and
linux-6.6.y.

Writing UDC can bind the gadget again between unregister_gadget_item()
and the LUN removal; that window already exists without this patch
(the bind path does not take fsg_opts->lock), and this patch does not
change it.

Tested in QEMU (2 CPUs, mainline 7f063b2f17ea, syzbot's upstream config:
PREEMPT_RT, lockdep, KASAN), 5 instances of up to 10 minutes each:
- syzbot's C reproducer, which is single-threaded and only creates the
  lock dependency: lockdep reported it in 5 of 5 instances without the
  patch and in none of 5 with it.
- a test program that runs, in each round, rmdir of lun.1 in one thread
  against removal of the c.1 link or a link into a second configuration
  in another: without the patch all 5 instances reported the circular
  dependency; on a non-RT 7.4-rc3 kernel both threads also stayed
  blocked in the first round and the hung task detector reported them.
  With the patch, 5 instances ran it in a loop for 10 minutes each with
  no report.
- with the gadget bound to dummy_udc, rmdir of lun.1 unbinds the gadget
  and writing UDC binds it again: 5 rounds on each of 5 instances with
  the patch, no report.

Build tested with GCC 8.5.0 and W=1 (drivers/usb/gadget/function/
f_mass_storage.o, drivers/usb/gadget/configfs.o): no warnings.

AI tools assisted with the analysis, the code and the changelog.

 drivers/usb/gadget/function/f_mass_storage.c |    3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/gadget/function/f_mass_storage.c b/drivers/usb/gadget/function/f_mass_storage.c
index 52314a0..3676be4 100644
--- a/drivers/usb/gadget/function/f_mass_storage.c
+++ b/drivers/usb/gadget/function/f_mass_storage.c
@@ -3372,7 +3372,10 @@ static void fsg_lun_drop(struct config_group *group, struct config_item *item)
 		struct config_item *gadget;
 
 		gadget = group->cg_item.ci_parent->ci_parent;
+		/* config_usb_cfg_link/unlink() take gi->lock before fsg_opts->lock */
+		mutex_unlock(&fsg_opts->lock);
 		unregister_gadget_item(gadget);
+		mutex_lock(&fsg_opts->lock);
 	}
 
 	fsg_common_remove_lun(lun_opts->lun);
-- 
2.53.0

