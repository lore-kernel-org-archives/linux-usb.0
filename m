Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408747;
	b=xLj6APdHE8yCZv9Mnv5Wg3rnQvFwUEr4Z6BRGeky23smfTlYIj+eQNnn1k1EcMZCSOgo
	 jxX+oLQmAa35kt/QjkAYEcaZKqqOsbFPL+FunEyfozx3/uRJkl4wKtXAKRmOROW8q5AkO
	 pUv7lJWTr1yG/LXw+Q+iLUBVOSXRFyxlI3WQ93r4NZR9hldzvkHeCUkywk0+8WhqOKNA2
	 U5TsVQCW1enX96JRpfymkYsk0PolKLmlEuPN4FDycDw3vbkCFl+nBXbNYVcRX7LKHkE4l
	 qM2UblvifIsGq5zstoV0Qm+MJRU3yqernfkzzT0iWN4QLPuKp/1gT+GBIRmhrwavUZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ozbnj1GYJXLuu8EA2exlHaNk2EIrfkKNY6Nw3z/Ceu8=;
	b=ZdkSAl6Ky/6h2ONd8YyJezM8Azqx7Q8wBv44ncQilc3gJKHUx7pW1M/RK0qvr8hGcovq
	 2pvfAS1ntvCLhPrEmoO2s/pKQVS1mQezyf3ZJPgTyX3olQvusHkCitzjYOxeSr2GEKraM
	 dFrb9Au0CnxFAFJ3ctr3ywOnIXZBjquQ0GjUKJRgEGnuoadJA1/w7+Al0vXVoUI0PjWUV
	 6UA7PQECn5rwfMpMTyq3k7YBb+e375IdDirdSIJFIX51GTHqDeueCweyJnu/V4m0LjoHU
	 DZ5+5tIdy6djaDT9PNSdEKDiF5+GxjlSJ6s7WH8vW6y1WO+9rpgwgKZW9dqys0lafRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6BfdEGI;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0F8606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 18:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F6BfdEGI
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-945e6d9ceeaso117336985a.0
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 10:25:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796408746; x=1797013546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ozbnj1GYJXLuu8EA2exlHaNk2EIrfkKNY6Nw3z/Ceu8=;
        b=F6BfdEGIqYshxWacbmnFql+SnTVr+ptdKc42QnjfjCyTYURebD8kzi/Qw/45oiSMCv
         GnEEyPWrX0sHnZeB99jhosk1HjMyvX98L+gSKlauaCjN9CPagOI82N8eUe8DbfiFulqj
         B8PqAjZhUoZ+Jv/g233kpGEcdx9nKUk5mrLIYEnhharo0boufuz0gtpwW+FAMHgdfH8x
         xuc0nfnlsT9dETarsHBOIcVoYbR5IYYv5BplNKmT6pNgD4pJXZLZaGziC8TiaxQEn+ut
         CbDJVym1nJAjNl8K5OGNEXzHsXssvEdgEA7VNen+P5uLozCyGEWx1si1ZpeUtrPs6sKK
         67rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408746; x=1797013546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ozbnj1GYJXLuu8EA2exlHaNk2EIrfkKNY6Nw3z/Ceu8=;
        b=JQoqcpJC6uGHemKopaFWM2b4KVI3guYPS2dXLgJjvMmMhc+2tLACMIIempYbM119JG
         UXGxPPFWKU3tuilm38P3RvHD2hyqSoD41W0LccdVcolopcjLQEh/e3THi/prLytMUcaR
         g+FPG+pPXPHOMluFplFtSo1WYtd9a3/J7TS3c6gw4ZLcGtwxEq+u2y+HP1jZjKkH6B9v
         W/NbvXehvJ657uaK6U+P7Slap1voFfp+REqHvyYrBWCL07iUIenEPVRKzvJ8wmMo2IkF
         pfFALGRtJGzARBTTwWR7yc7D5Fno3yVTct6vDcbydiroejrqUIADNuODOFlZEh6U0pju
         tVAg==
X-Forwarded-Encrypted: i=1; AL+hErGYK+JxxXrVgb8mSYgvEnp+PkjU8kDSSN06HNy0mM1lZBO/Srh9QhT3lxA3IaQN035Rj7iomlAPsZc=@vger.kernel.org
X-Gm-Message-State: APuU4Z99ydXUNtcUybnXg5bUG+CMOPlGCB3SR6JwYidbicmewa4QiN8S
	3Clq9E9AQwD+KqW2NhgjUe7PIM2ACKvID0asuOxfEvb4bNeUzoIkxDIt
X-Gm-Gg: AZFdTZeBKUm40vNUfKlgj3qE3eUWhtxf61bcRglYJJnLgkdFwuHlCTU3ms/Es+F08bw
	mtpW8digeFkEpfk+xVb+kCCBqWWO5yOLnhK2sZz5H3tTARh7sWiWjkIw2nrMz/vR3f35sPAqrZ0
	1R0j9kltvTd1pQDtpCxYlCVy2Y1Jxtc9Xsv3PIqzMF2TucufTZGMKizt+qZmTXKeT6eMOKkbKwl
	INe5zpCZF+BfXIK+DTCLBZpwdHB76xLtoI0RAMrCB16rkIu03+cL4a+zdz6zXr/4+MKGY0bzazq
	Vw+qnjz7OW+p6eFNrAA1zRe4KwZXdJ8z37vITe5L8bnxPjZijnyFA+tbprmZgPcVcffYXbVUT0t
	eA7dwv0eiHOGX1X42ZBNosoIjeykzOt+IfEjUiDkNzvNoseHJM+bob0LxIVOq9aQoFbAiXHxgPz
	gtLSgMV4E9KG6iork+O36Z4zfyX14azHeYWtkkNN98SgZCkzW2+hK6N0dZYtR0JgdIIJdI2xjtZ
	gm8nwi4QINP50I7FCI5gPNmvTpbJzZyN5tdFa4vUqHKTaDpOydC3Z9AbJ688SiJ2qX99xoHatfA
	Cq0iTb+AhPmGI5Hyl/tjpF4Qx1t1t3cu6XUmTy+XuCYuk9R6OwfPRBMhh/4p0dwKjGD1PmcMAiZ
	YoJcEp3wEO9+lSQzTweIsH1wU4sRZpL4sO9l0/Fl2bgWr/d0+T69kcr1qRQcJ28twFj5ksID/I5
	JGwBxmz7G+LGE3rHcEQCjWI0w=
X-Received: by 2002:a05:620a:4004:b0:93c:9c0b:3898 with SMTP id af79cd13be357-94a82de2a44mr466684185a.59.1796408746228;
        Fri, 04 Dec 2026 10:25:46 -0800 (PST)
Received: from gmail.com ([130.127.133.237])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f39077fsm295179985a.1.2026.12.04.10.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:45 -0800 (PST)
From: Mohammad Mosafer <mohsafer@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com,
	Mohammad Mosafer <mohsafer@gmail.com>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	Palla Raghunath <raghunathpalla.0209@gmail.com>
Subject: [PATCH v5] usb: gadget: f_fs: fix use-after-free in ffs_closed() on umount
Date: Fri,  4 Dec 2026 18:25:30 +0000
Message-Id: <20261204182530.178997-1-mohsafer@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026120316-slicer-twiddle-2f8c@gregkh>
References: <2026120316-slicer-twiddle-2f8c@gregkh>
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

ffs_free_inst() releases the ffs_dev with ffs_release_dev() and only
then re-acquires ffs_dev_lock to free it with _ffs_free_dev().  In
between, the dev is still linked on the ffs_devices list while already
marked unmounted, so a concurrent mount(2) of functionfs finds it by
name in ffs_acquire_dev() and links a fresh ffs_data to the doomed dev
(ffs_data->private_data = dev).  _ffs_free_dev() then kfrees the dev,
and when that mount is torn down, ffs_closed() dereferences the stale
ffs->private_data:

  BUG: KASAN: slab-use-after-free in ffs_data_clear+0x438/0x530
  Write of size 1 at addr ffff88810594664a by task repro/116
    ffs_data_clear+0x438/0x530
    ffs_fs_kill_sb+0x7b/0x510
    deactivate_locked_super+0xa9/0x200
    cleanup_mnt+0x255/0x380
    ... reached via umount(2)
  Freed by task 112:
    kfree+0x127/0x3b0
    ffs_free_inst+0x10c/0x1a0
    usb_put_function_instance+0x8a/0xc0
    configfs_rmdir+0x773/0x9c0
  Allocated by task 113:
    ffs_alloc_inst+0x109/0x360
    function_make+0x138/0x330
    configfs_mkdir+0x48b/0x1090

Hold ffs_dev_lock across the release and the free so that a released
dev is never findable, splitting ffs_release_dev() into a lock-assuming
_ffs_release_dev() (matching the _ffs_* convention in this file) and
enforcing its caller-holds-the-lock contract with lockdep_assert_held().
For the same reason, re-read ffs->private_data under ffs_dev_lock in
ffs_data_put(): the argument read there was unlocked, so a concurrent
ffs_free_inst() could unlink and free the dev while the putter waited
on the mutex, and the subsequent ffs_release_dev() would dereference
the freed dev.  The now unreached ffs_release_dev() wrapper is dropped;
its remaining callers use _ffs_release_dev() with the lock held.

The race was reproduced with a multi-threaded harness racing configfs
mkdir/rmdir of the ffs instance against mount/umount of functionfs on
a KASAN kernel: the unpatched kernel reports the use-after-free
reliably (6/6 runs), the patched kernel survives an extended soak with
identical churn (5/5 runs clean).

Reported-by: syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6227549bd2c8a1ec8ba0
Fixes: ecfbd7b9054b ("usb: gadget: f_fs: Fix setting of device and driver data cross-references")
Signed-off-by: Mohammad Mosafer <mohsafer@gmail.com>
---

Hi Greg,

No, that one fixes a different use-after-free.  Shuangpeng's patch is
about struct ffs_data: ffs_func_unbind() keeps using ffs after
functionfs_unbind() has dropped the bind reference, so that patch moves
that call to the end of the function.  This patch is about struct
ffs_dev: ffs_free_inst() releases the dev, drops ffs_dev_lock, and only
then takes it again to free the dev; in between a concurrent mount(2)
still finds the released dev on ffs_devices in ffs_acquire_dev() and
attaches to it.  That patch only reorders ffs_func_unbind() and leaves
ffs_free_inst(), ffs_acquire_dev() and ffs_release_dev() as they are,
so that window is unchanged.  No gadget bind is involved: the syzbot
report has only configfs mkdir/rmdir and umount frames, and the
reproducer never links the function into a configuration or binds a
UDC, so ffs_func_unbind() is not called at all.

Checked on v7.3 + KASAN with the same reproducer (60 s and 300 s runs),
counting the KASAN report quoted above:

                               KASAN report  clean
  unpatched                             6/6  -
  ffs_func_unbind fix alone             4/6  1/6
  that fix + this patch                   0  6/6
  this patch alone                        0  5/5

One more run with the ffs_func_unbind fix alone ended in an Oops in
ffs_closed() instead of a KASAN report: a NULL dereference on

	opts->func_inst.group.cg_item.ci_parent->ci_parent;

That one does not need this race.  A concurrent rmdir clears ci_parent
between its check and its use there, and a 20 ms stall at that point
reproduces the same Oops on this patch with no use-after-free involved.
So that run says nothing about this race, and I have left it out of the
table.

This does fix the same race as Raghunath's patch [1], which I see is in
your usb-testing tree.  Its change to ffs_free_inst() is the same as
the one here.  What this patch does in addition is ffs_data_put(),
where the last put still does:

	ffs_data_clear(ffs);
	ffs_release_dev(ffs->private_data);

The pointer is read before ffs_lock is taken.  If ffs_free_inst() runs
in between (the putter is preempted right there), the putter goes on to
read ffs_dev->mounted from a dev that has just been freed.  With this
patch the read happens under the lock and sees the NULL that
ffs_free_inst() left behind.

The plain reproducer does not hit that second window: 5/5 runs
are clean with Raghunath's patch alone.  With the putter stalled for 20 ms
between that read and the lock, KASAN reports on that tree in 4 of
11 runs (a hit needs the rmdir of that very instance to land inside
the stall):

  BUG: KASAN: slab-use-after-free in ffs_data_put+0x2dd/0x300
  Read of size 1 at addr ffff8881091a4849 by task repro/116
    ffs_data_put+0x2dd/0x300
    deactivate_locked_super+0xa9/0x200
    cleanup_mnt+0x9a/0x130
  Freed by task 112:
    kfree+0x127/0x3b0
    ffs_free_inst+0x1d7/0x290
    usb_put_function_instance+0x8a/0xc0
    configfs_rmdir+0x773/0x9c0

and not with this patch and the same stall (11/11 runs clean).

If you would rather keep Raghunath's patch, I can send the ffs_data_put()
part as a follow-up on top of it.

Reproducer, the script that builds and checks each of these trees, and
the logs: https://github.com/mohsafer/linux-kernel-ffs-uaf-fix

[1] https://lore.kernel.org/r/20261204055346.42890-1-raghunathpalla.0209@gmail.com

Changes in v5:
- No code change.  Explain why the ffs_func_unbind() fix does not fix
  this issue (Greg KH), and how this relates to the other fix for the
  same race; both checked against each other with the reproducer.

Link to v4: https://lore.kernel.org/r/20261120194656.336875-1-mohsafer@gmail.com

Changes in v4:
- Fix the Fixes tag: the defective shape (the release-then-free window
  in ffs_free_inst() and the unlocked ffs->private_data read in
  ffs_data_put()) was introduced by ecfbd7b9054b ("usb: gadget: f_fs:
  Fix setting of device and driver data cross-references"), not by
  5920cda627688c, which predates the bug (Sashiko review bot).

Link to v3: https://lore.kernel.org/r/20261120192415.335646-1-mohsafer@gmail.com

Changes in v3:
- Drop the explanatory comment in ffs_free_inst(); it duplicated the
  commit message (Greg KH).
- Enforce the caller-holds-the-lock contract of _ffs_release_dev()
  with lockdep_assert_held(&ffs_lock) instead of a comment (Greg KH).

Link to v2: https://lore.kernel.org/r/20261006214940.158352-1-mohsafer@gmail.com

Changes in v2:
- Re-read ffs->private_data under ffs_dev_lock in ffs_data_put(): the
  unlocked argument read raced with a concurrent ffs_free_inst() freeing
  the dev while the putter waited on ffs_dev_lock (flagged by the
  Sashiko review bot).
- Drop the now-unused ffs_release_dev() wrapper.
---
 drivers/usb/gadget/function/f_fs.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index c64a268e98a4..3aab4c28e310 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -288,7 +288,7 @@ static struct ffs_dev *_ffs_find_dev(const char *name);
 static struct ffs_dev *_ffs_alloc_dev(void);
 static void _ffs_free_dev(struct ffs_dev *dev);
 static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data);
-static void ffs_release_dev(struct ffs_dev *ffs_dev);
+static void _ffs_release_dev(struct ffs_dev *ffs_dev);
 static int ffs_ready(struct ffs_data *ffs);
 static void ffs_closed(struct ffs_data *ffs);
 static void ffs_reset_work(struct work_struct *work);
@@ -2231,7 +2231,14 @@ static void ffs_data_put(struct ffs_data *ffs)
 	if (refcount_dec_and_test(&ffs->ref)) {
 		pr_info("%s(): freeing\n", __func__);
 		ffs_data_clear(ffs);
-		ffs_release_dev(ffs->private_data);
+		/*
+		 * ffs->private_data must be re-read under ffs_dev_lock:
+		 * a concurrent ffs_free_inst() may have NULLed it and
+		 * freed the dev it pointed to.
+		 */
+		ffs_dev_lock();
+		_ffs_release_dev(ffs->private_data);
+		ffs_dev_unlock();
 		BUG_ON(waitqueue_active(&ffs->ev.waitq) ||
 		       swait_active(&ffs->ep0req_completion.wait) ||
 		       waitqueue_active(&ffs->wait));
@@ -4147,8 +4154,8 @@ static void ffs_free_inst(struct usb_function_instance *f)
 	struct f_fs_opts *opts;
 
 	opts = to_f_fs_opts(f);
-	ffs_release_dev(opts->dev);
 	ffs_dev_lock();
+	_ffs_release_dev(opts->dev);
 	_ffs_free_dev(opts->dev);
 	ffs_dev_unlock();
 	kfree(opts);
@@ -4363,9 +4370,9 @@ static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data)
 	return ret;
 }
 
-static void ffs_release_dev(struct ffs_dev *ffs_dev)
+static void _ffs_release_dev(struct ffs_dev *ffs_dev)
 {
-	ffs_dev_lock();
+	lockdep_assert_held(&ffs_lock);
 
 	if (ffs_dev && ffs_dev->mounted) {
 		ffs_dev->mounted = false;
@@ -4377,8 +4384,6 @@ static void ffs_release_dev(struct ffs_dev *ffs_dev)
 		if (ffs_dev->ffs_release_dev_callback)
 			ffs_dev->ffs_release_dev_callback(ffs_dev);
 	}
-
-	ffs_dev_unlock();
 }
 
 static int ffs_ready(struct ffs_data *ffs)
-- 
2.34.1

