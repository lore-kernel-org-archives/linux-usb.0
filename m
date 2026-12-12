Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099285;
	b=ZwcLtgNchUGey//dyfu5zMaVReXDfANPtuHRsAKtHUWrgBYK6dghYMYgmno8jVzntmAH
	 Ii8maSqiFcGu0EGSCwpQ5tRGVHedGYxBo0veEuHeAgM2Di0UFndOnIM2IPydhjYJbSgfm
	 AICCEAETIrTFpSNVmKtBYWn/B703PTBKFDLp0i4vbsBLOqZAy6zJl1e0raMRTTKWrV6lj
	 MeNwnfO2BlsMeXpilczKuXN2yyJ036nTJBeJxrMJG7mpYmChj/l6ppuYWlDqpVh5dfMEE
	 AJj2MMb8mgjTXrGOEaq8fL6cMbU4wirPswd+Dail1RbmXO84gprOkIp9jpjEpRfWsuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fslXmHm2MzvDJDYBsIAz5T6NpwQemsiPkVh0NYQRJJ8=;
	b=BMhmIUxCBGUzYqlLbCM5BJtgkrs+bYsRLTTjUQVd1BBjAMJCTGVbIHvHtz0SVeg8FCYF
	 6yDTcZNUAZX6nJZM+9d9yIDvti08M2S4a/Slf+hgjCJYjkPqWDZSgPjnWLkAQLALAe+7Z
	 q4eU7Ng9GLGs+YVQRylGralrzMzxqDsJDiUGZRlIRc3Bgt8+srbZk4ouoqkf54IQ6QwGC
	 pDG9w1G98okBh9/HwxOyday1NA8JgKT58iAXTeqWNJiB3w/0Qs2VkOFecTadw81mLHkd4
	 cxJoPAb6VAi2OmC/ZgDWaw1d5sCk06GYP/ZyLs92vdhFoulThrpYYJXbracrPcxG4DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asptaez4;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA58C606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 18:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA58C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asptaez4
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b067cc4bdso35624485a.0
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099284; x=1797704084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fslXmHm2MzvDJDYBsIAz5T6NpwQemsiPkVh0NYQRJJ8=;
        b=asptaez4RSHy+MsfUfxbNorrVvLvkwAkrDJ7PO0+8r2of4fEvj7CfS5wQKQqqLAu5L
         UPEdaAN310E5SuiYSLDLfNJLZhUG6HKk5bIvncS4Owgzqc/F5dKTvZv36Ccvj0Oiyd3n
         G46Wywuz8iOcU1gxJWe5tK0HlEARPJDalcpGW7pRk6oW+mn/qoOgcZ4PiBza0QsHQt9r
         eWfrjco7FMLeWtlIeojQG6r3VCYLt3rOxbDOW5s/XCwNFuAjbqFCzlfrZdMC0iLLHq0f
         rBB473GwUkXJ83vDgdQ/dhWMkZ99pXjmYKa5tZcpGx367J5NZch7liVqLZ+jszhh212h
         RPVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099284; x=1797704084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fslXmHm2MzvDJDYBsIAz5T6NpwQemsiPkVh0NYQRJJ8=;
        b=mocDUdEbmbSEfmu/NI7lggSCvE45iC7UqdXJgCD8zF2AKBJFUdCNhAqj56fDvRkRcx
         9IBaKgV46qGYO4JQVnUI/fb/3+H8YWvEnOdXAq7LhrqA0+LNy6DwOAaD3bSVbH9TpGz2
         HYzoplRC8Zt+7Gmfr2pitos0XWT9FKqvQpc3hHWR0XwKd6/PGDWhuXzUYb4+eHp2n69P
         JlTwjpOLLYm79QL2+/6dMz/CifVWbaeDy7FDjaRcSFnqTjKtzSWQZNdkmoosbruNNele
         ZgGk9sl5hIGTuJXFgTZvAqp6RxAa68Fs7g0QIZhiTifkFAR0H1mWXJzxElHoS+gxenAu
         0TWw==
X-Forwarded-Encrypted: i=1; AL+hErGuJ6aa0EpWQZIWWzzXbfBm9zWGCjMNpQxXPFpdbgMVL3rq5OXQpPu8sWa1hlTjyl0yNSAAbinbemA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vMpVPOr9Fe8xBR47DKeBuL1qtBriYNmmPdNrly10Dch30Ay2k
	XunOeCS/ieDIMK2ZqDULahHndhbp3R6lfIBByF2jon9x/r5TJPgA948E
X-Gm-Gg: AZFdTZfErdCP70N25eZD8xb68WzOLxxDMQq+bfO0EzAJ0x5ccx0a0xIld4lRya2l19E
	Ul7dAJ2CprBD571wiF0dAUZsbquFQjhWyUBPW9HU1Cly9QITaxZMLFSN8w6fmNYrhcvYgkIjr4v
	DeG+SoqFZ2gDrg/k+cWddqfe8InqLoGsOT3Veza29jqZcLYdUUYkys/nMt5cyy/mjdpZKNy95sc
	LCFc/Pl0AQwC6j5WGxHn3Z1kfL4IRdk4v9AYnCNlLi3VtqWr8g9f0RcUriA626ltwHRKhYmd3sv
	LCx/WIUiBmbswRbBs7R9hy09yVatauw88yOuO4PSEjS/WxsI6CWowFm6434YdUQ0WzQ4AYpbXxB
	YchOW/dB23950rwzstFXwvRhBwKTaXxEbZOmVuOF7ZGRRz2MQHgPtg1JqpXp6UXVzai01JJ8LWU
	ea6OE3WjsUlBki4sbN/8IgqkDkDw+VJHj26qe52oeGrXwitwPG87OM5z0u5pnamBfHE3A06vH/0
	o5pPOWqLpofPbpb2wveK0wOZ2FBWw0Qf49EWMYwtmOzMkP57mBGjdF5bL2j2igwIR/eZOX7sOjz
	UrXpDEdSbpcqqTMiL1fr5LOSlh/l+OraPDiJLCdtYNtmYCLniALQD9yO+PT+UsqNxGGEEObEBJ5
	/Q5yztqX4JfpxZs4KInvj8x6jM8nC5VgqBRKH4e2U8Nm0imcL2M0kFSaHR28jDpPOjfsBf+Szbx
	KJb8/z7c5ID+69J5CQe20zYw==
X-Received: by 2002:a05:620a:294d:b0:949:686f:6267 with SMTP id af79cd13be357-94afdf4e48fmr367755385a.76.1797099283748;
        Sat, 12 Dec 2026 10:14:43 -0800 (PST)
Received: from gmail.com ([130.127.133.238])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be0fa1sm519676285a.14.2026.12.12.10.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:14:42 -0800 (PST)
From: Mohammad Mosafer <mohsafer@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mohsafer@gmail.com,
	raghunathpalla.0209@gmail.com,
	shuangpeng.kernel@gmail.com,
	syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
Subject: [PATCH v6] usb: gadget: f_fs: fix use-after-free of ffs_dev in ffs_data_put()
Date: Sat, 12 Dec 2026 18:14:21 +0000
Message-Id: <20261212181421.155780-1-mohsafer@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026121110-had-gooey-933b@gregkh>
References: <2026121110-had-gooey-933b@gregkh>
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

ffs_data_put() reads ffs->private_data before taking ffs_lock: the
pointer is the argument of ffs_release_dev(), and only that function
locks.  If ffs_free_inst() runs in between, it clears ffs->private_data
and frees the ffs_dev, and the putter then reads ffs_dev->mounted from
the freed dev.

Commit 8db30c7c072a ("usb: gadget: f_fs: fix use-after-free of ffs_dev in
ffs_free_inst()") closed the wider window in ffs_free_inst() and kept this
read in front of the lock.  Read ffs->private_data under ffs_lock instead,
which is where ffs_release_dev() read it until commit ecfbd7b9054b ("usb:
gadget: f_fs: Fix setting of device and driver data cross-references")
moved the read to its caller.  The ffs_release_dev() wrapper has no caller
left after that and is removed.

The plain reproducer for the syzbot report does not hit this window: the
putter has to be delayed between the read and the lock.  With a 20 ms
delay placed there for the test, KASAN reports it on usb-next in 8 of 15
runs (60 s each), and in none of 16 runs with this patch and the same
delay:

  BUG: KASAN: slab-use-after-free in ffs_data_put+0x2dd/0x300
  Read of size 1 at addr ffff888106198349 by task repro/115
    ffs_data_put+0x2dd/0x300
    deactivate_locked_super+0xa3/0x150
    cleanup_mnt+0x9a/0x130
    ... reached via umount(2)
  Allocated by task 113:
    ffs_alloc_inst+0x109/0x360
    try_get_usb_function_instance+0xf1/0x190
    usb_get_function_instance+0xd/0x50
    function_make+0x138/0x330
    configfs_mkdir+0x48b/0x1090
  Freed by task 113:
    kfree+0x129/0x3c0
    ffs_free_inst+0x1d7/0x290
    usb_put_function_instance+0x8a/0xc0
    config_item_cleanup+0xe0/0x1d0
    configfs_rmdir+0x773/0x9c0

Fixes: ecfbd7b9054b ("usb: gadget: f_fs: Fix setting of device and driver data cross-references")
Cc: stable@vger.kernel.org
Reported-by: syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
Link: https://syzkaller.appspot.com/bug?extid=6227549bd2c8a1ec8ba0
Signed-off-by: Mohammad Mosafer <mohsafer@gmail.com>
---
Hi Greg,

Rebased on usb-next (d6ed2c3c5bb6).  Raghunath's 8db30c7c072a is there now
and carries the ffs_free_inst() part of v5, so what is left of this patch
is its ffs_data_put() part; the subject now says so.

8db30c7c072a keeps ffs_release_dev() as a wrapper for ffs_data_put(), and
the pointer is read before the wrapper takes ffs_lock, so that window is
unchanged.  usb-next checked with the same reproducer and the same KASAN
setup as before, on kernels built from d6ed2c3c5bb6 (KASAN report / runs):

  tree                      plain 60 s   plain 300 s   stalled 60 s
  usb-next                       0 / 3          0 / 1        8 / 15
  usb-next + this patch          0 / 3          0 / 1        0 / 16

"stalled" is the putter delayed 20 ms between that read and the lock; one
more usb-next run with the stall never booted and is not counted.  The
offsets in the report above are from that test kernel.

With this patch and CONFIG_PROVE_LOCKING=y, the reproducer ran 60 s and
180 s without a lockdep splat.

Changes in v6:
- Rebased on usb-next (Greg KH).  The ffs_free_inst() change is there as
  8db30c7c072a, so only the ffs_data_put() fix is left; the subject and
  the commit message now describe that.
- _ffs_release_dev() keeps the lockdep_assert_held(&ffs_lock) asked for
  on v3, next to the __must_hold() that 8db30c7c072a added.  The comment
  that named the removed wrapper goes with it.
- Cc: stable, as in 8db30c7c072a.
- Link: instead of Closes: for the syzbot report: 8db30c7c072a closes it,
  this fixes the remaining part of it.

Link to v5: https://lore.kernel.org/r/20261204182530.178997-1-mohsafer@gmail.com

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
 drivers/usb/gadget/function/f_fs.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index d9b8c05f053c..8dcbc08a9a93 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -291,7 +291,6 @@ static void _ffs_free_dev(struct ffs_dev *dev);
 static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data);
 static void _ffs_release_dev(struct ffs_dev *ffs_dev)
 	__must_hold(&ffs_lock);
-static void ffs_release_dev(struct ffs_dev *ffs_dev);
 static int ffs_ready(struct ffs_data *ffs);
 static void ffs_closed(struct ffs_data *ffs);
 static void ffs_reset_work(struct work_struct *work);
@@ -2240,7 +2239,14 @@ static void ffs_data_put(struct ffs_data *ffs)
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
@@ -4376,12 +4382,11 @@ static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data)
 	return ret;
 }
 
-/*
- * Same as ffs_release_dev(), for callers that already hold ffs_lock.
- */
 static void _ffs_release_dev(struct ffs_dev *ffs_dev)
 	__must_hold(&ffs_lock)
 {
+	lockdep_assert_held(&ffs_lock);
+
 	if (ffs_dev && ffs_dev->mounted) {
 		ffs_dev->mounted = false;
 		if (ffs_dev->ffs_data) {
@@ -4394,13 +4399,6 @@ static void _ffs_release_dev(struct ffs_dev *ffs_dev)
 	}
 }
 
-static void ffs_release_dev(struct ffs_dev *ffs_dev)
-{
-	ffs_dev_lock();
-	_ffs_release_dev(ffs_dev);
-	ffs_dev_unlock();
-}
-
 static int ffs_ready(struct ffs_data *ffs)
 {
 	struct ffs_dev *ffs_obj;
-- 
2.34.1

