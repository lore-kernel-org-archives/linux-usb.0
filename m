Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735515;
	b=usBfceXH5ExmUHRCbBpwIoFZ4/3CnCecS7cwpVQrqY31F6FBhf0MtUwNusSf4toBVOsx
	 usOIIm2KCkBTzLksvs0a/qg40fFJzSQkpk4yG8qhDWCddcE2MqCl69hfFL/5VwcdtsJuq
	 uim8WZpfs9yaxVGCMxFrNZp6190lxHTr96PUPmIIaab+YBXMNQk1k1qzocR25qOwHlsDo
	 FHTN+xToLkxtYeeuo1KpOcRxatbgR6D7aY7ND3lAH5X8gGyRqpQdfmwCqB/aO2fzSD2WU
	 lyMPMpFyLQH9v6Ql3JBQ9OEMptWdWoLpp3JFgGsxoc+ZYdg1p/GKBkF9AOucCpLg4JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UH19YJse3+lh86Mo0/rl3aTtZbWlDwYmOpivQugb/d0=;
	b=puKnjTx/L/LhPVAa/v8C5J2dccQ6UDdLYVO+J7wik7Kk2jpxoxVUL7O+3jQvI2f+ioFL
	 9FCQ07pkAHiBABAOdywoni5ZIQTcEVMcBa6SN+vjNuDslPxDRSqbJDlm1QcLa9ibbdLEr
	 p8cqVY83im773U448/tcoToa+SnKoyCifiVQL3f+tDud59AwzHIxDxal6fVR2Z6PQ+lpL
	 e3tL29LRAFl+Eio0PghTUeAUt3qZSyVAdau3nvri0HIP4rRiIBpYnyVZieLqnw23DYzec
	 0E11oakuX3UPR6Q7CwKoiNCHqgD16HvN3jm38/uqYYQtlT5+Ds9K5x93gMK2WEyGURg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJZ07L6Q;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05BD606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 16:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJZ07L6Q
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef47a892afso921198f8f.1
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 08:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798735513; x=1799340313; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UH19YJse3+lh86Mo0/rl3aTtZbWlDwYmOpivQugb/d0=;
        b=JJZ07L6Q7jdnYofgK88DXe33cmd6XcxAGZ6W8wZpxuMFaGYjuRd5I/Q9lQjzAlTNtl
         GMyBbgsLqD4FzboP4cn/huWBsFVVdEO2iCnCJjkeKtsoR24yOfHhsP3xCSm1W/BKXZVB
         DaBWDj4H/Qa3pJATNMcW82DnDTw97h7+VQraJCy35CJOlRh+WYm2uznFGJqr/pkokQZJ
         suWXGtWg+UfpA7IK51mol08cfUTJpWZJ6M+hVquDftUyRk0t9Bu0rAC+S2sWt517Etc8
         Q0w9UXlYfSmqk2nXpep50eZwM3mtB/jGEyyu8OauerU1+dcWirEgxi0ti0mpY7F37O6w
         p89g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735513; x=1799340313;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UH19YJse3+lh86Mo0/rl3aTtZbWlDwYmOpivQugb/d0=;
        b=G3I/Kjw4Kf55c3brpq6HD/9tcUXP4WNr2JrGmh3CgYT9y06VrxhlD9fbszuGVhPjDp
         03cetKAEtMamNQP61M1EYPs/LWlheRY6fVkmDdd2P/8tPMiyY5eCaqRCXIXSbgch6/lm
         hYGmr0ZdNk3R8ye+sFbxVCxtxvIwLTM+o76VnbBQfarpzWTCQxSmQw+WxwJtMguBIxPl
         jWO+nU3izJZaHJ3pVEtkdno2Fp2K983rWZ7TOJS+zzJmKpJGt2V65OQunZcIaleocB9x
         VV42Zg8FNpD0nJbhFXS/91IPGJWVrDFT1O0cBQw2QtPnLmoOCg38FZwKMUsQS4JzSOnQ
         ekBw==
X-Forwarded-Encrypted: i=1; AL+hErGke0VukGSJuEkf7UlvNKnKq1IIPTcuY9PbBDfBjapS5NdgBp1FwYKftnCdEEwVEzeTPAM7oYN9RYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEunu59SeuePwpy4+N8hfAyC6gzjOLvUeCmGoWIyVIkrhReYpB/
	9X7MlfiO4ps5vnnjAt2ksUMoyVHiDmLLh9KdHYvHpSA2eJCVEdzdcLYk
X-Gm-Gg: AZFdTZddMX5JRME1F8+gX1u3s6u7mbpjAI1UIFQXfqpQluoDdgRejrcLplpSYzbJ0rv
	bA+Dc/PVKt/Dj/bAjgsjMkMHv6tnnoWB36On1SzYpb0wOLnpxLpZAJ+xBxt65+GKM3X/hyf9Ytp
	yVcV5QfG3C+2b0zSlEl4vF3m5m48cpW68jyqTiTFLCouq8WIx5jlczm0RNggvPVjWPbebUJxs4R
	hCW9+RCiO+ZApYTIWPaBUU6xzCQOwCVsdcdbr/OXmqxD7vV8ZseyjiFo/6kvB+lZcG67h6duzTC
	Gyc/IyZnveBcCpBaVCvAJ0/xIB/1fFh2YH6C2ELAzFdkqLAcBsb36uZRIsFVo4mQthLUDnER80H
	jC4oL5aYA/rwI3M6+zdIvkHn/01Y0ljCRC3QXg2WbSkX9qj8tTZToKPhDREg9DJ3f5ATxedBjXc
	1xwor9wLwPRtGxVFIupaXSKe2xgw9H9ykoJY8Eb2can+HcoPuQiDGhyBQT/bV5F3haTMhmFWCk4
	98MpXpkX5ttktD/vLj5I/MWSB/ytek/q+mjgo0+umuCcOCRXu4Ucic08auvW8hr3j6W4tzJw4z4
	lrZWR7jqV8Lk9WDQ0TvCZX9PU4+fpVAb0h1FtFI8JnUiAQs6Z6zhbiYAVlt3sCw2cm7XD5IT56W
	LH+EchOrJIhuF50H0VrcxiKZ4iT5JApxqROFw1YhDIPbw8qjUizI=
X-Received: by 2002:a05:600d:650f:10b0:4bf:4757:759e with SMTP id 5b1f17b1804b1-4bf475776abmr30888855e9.2.1798735512799;
        Thu, 31 Dec 2026 08:45:12 -0800 (PST)
Received: from aether.tail04ad90.ts.net ([5.176.99.166])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm819670725e9.11.2026.12.31.08.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:45:12 -0800 (PST)
From: =?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?q?Micha=C5=82=20Nazarewicz?= <mina86@mina86.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-usb@vger.kernel.org,
	=?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
Subject: [PATCH v2] usb: gadget: f_fs: fix use-after-free of the gadget in ffs_closed()
Date: Thu, 31 Dec 2026 19:45:00 +0300
Message-ID: <20261231164500.1689300-1-yigitturan29@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffs_closed() looks up the configfs gadget that owns the function, drops
ffs_lock and passes the gadget to unregister_gadget_item(). It takes no
reference, so the gadget can be removed through configfs in between:

  close(ep0)                         configfs
  ----------                         --------
  ffs_closed()
    ci = <gadget item>
    ffs_dev_unlock()
    FFS_FL_BOUND is set
                                     unlink configs/c.1/ffs.x
                                     rmdir configs/c.1
                                     rmdir functions/ffs.x
                                     rmdir <gadget>
                                       gadget_info_attr_release()
                                         kfree(gi)
    unregister_gadget_item(ci)
      mutex_lock(&gi->lock)

  BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x35/0x50
  Read of size 1 at addr ffff888005d6a350 by task init/80
   __mutex_lock+0x36b/0x2ab0
   unregister_gadget_item+0x25/0xf0
   ffs_data_clear+0x45f/0x580
   ffs_data_closed+0x226/0x880
   ffs_ep0_release+0x2c/0x50
   __fput+0x361/0xaa0

The call used to be made under ffs_lock. That kept the gadget in place,
because removing the function instance ends in ffs_free_inst(), which
takes the same lock, and the gadget directory cannot be removed before
that. Commit b3ce3ce02d14 ("usb: gadget: f_fs: Fix possibe deadlock")
moved the call out of the lock and lost this protection.

Taking a reference in ffs_closed() is not enough as long as the gadget
is looked up through ci_parent. symlink() holds a transient reference on
functions/ffs.x, so rmdir can unlink the function without running
ffs_free_inst(), and ffs_lock then protects neither ci_parent nor the
gadget. The gadget can even be bound at that point, if configfs_symlink()
is between allow_link() and create_link(): the function is already in the
config, but rmdir does not see the link yet. ffs_closed() then finds
ci_parent cleared, skips the unregistration, and ffs_data_clear() hits
BUG_ON(ffs->gadget).

Store the gadget item in struct ffs_data when binding and hold a
reference on it until unbind. Set and clear it together with
FFS_FL_BOUND under eps_lock, so that ffs_closed() can take its own
reference whenever the flag is set.

Do this before ffs_do_functionfs_bind() drops ffs_lock, and take the
reference on ffs_data there as well. Otherwise ep0 can be closed and
functionfs unmounted before functionfs_bind() runs, which would then lock
and modify freed memory. Now ffs_closed() either makes the bind fail, or
finds the flag set and waits for the bind to finish. Drop everything
again if functionfs_bind() fails.

Do not take ffs_lock in the unbind path: it runs under the device lock of
the gadget, while g_ffs registers its driver with ffs_lock held.

The window is short, and removing a gadget through configfs normally
requires root. To hit it, a test on dummy_hcd closed ep0 while another
thread removed the gadget, with a real-time task delaying the close. This
gave 26 use-after-frees in 14724 rounds on the unpatched kernel and none
in 20400 rounds with this patch. Two more tests ran for 20000 rounds each
with this patch, without a crash or a deadlock: closing ep0 against
symlink(), rmdir and UDC bind, and unbinding a configfs gadget while
g_ffs registers. There were no KASAN, lockdep or kmemleak reports.

Fixes: b3ce3ce02d14 ("usb: gadget: f_fs: Fix possibe deadlock")
Cc: stable@vger.kernel.org
Signed-off-by: Yiğit Turan <yigitturan29@gmail.com>
---
Changes in v2:
- Store the gadget item in struct ffs_data at bind time instead of looking
  it up through ci_parent in ffs_closed(). This fixes the race between
  symlink() and rmdir that Sashiko AI review reported for v1.
- Set and clear the item together with FFS_FL_BOUND under eps_lock, and
  drop both when functionfs_bind() fails.
- Pin ffs_data before dropping ffs_lock in ffs_do_functionfs_bind().
- Test the symlink() race and running next to g_ffs as well.

v1: https://lore.kernel.org/all/20261231090551.1196677-1-yigitturan29@gmail.com/

The existing ffs_lock vs. device lock inversion between configfs bind and
g_ffs is unchanged and will be handled separately.

Note: AI tools assisted with the static analysis, with drafting the fix
and changelog, and with the QEMU stress tests. The code change, locking
invariants and test results were reviewed and verified manually.

 drivers/usb/gadget/function/f_fs.c | 95 ++++++++++++++++++++++++------
 drivers/usb/gadget/function/u_fs.h |  6 ++
 2 files changed, 84 insertions(+), 17 deletions(-)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index d003f85156b0..3d2228439d21 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -2380,22 +2380,80 @@ static void ffs_data_reset(struct ffs_data *ffs)
 }
 
 
+/*
+ * Mark @ffs as bound and pin it together with the gadget it is bound to.
+ *
+ * Configfs gadgets call this with ffs_lock held. ffs_closed() takes the
+ * same lock, so it either runs first and clears desc_ready, which makes
+ * the bind fail, or it finds FFS_FL_BOUND set and waits for the bind to
+ * finish in unregister_gadget_item().
+ *
+ * Legacy g_ffs does not hold ffs_lock when it binds to a UDC that shows
+ * up late. Its teardown is synchronized through ffs_closed_callback()
+ * instead, which unregisters the driver.
+ */
+static int functionfs_claim(struct f_fs_opts *opts, struct ffs_data *ffs)
+{
+	struct config_item *parent, *gadget_ci = NULL;
+	int ret = -EBADFD;
+
+	if (!opts->no_configfs) {
+		/*
+		 * rmdir of the function can clear ci_parent under us while
+		 * symlink() is between allow_link() and create_link(). The
+		 * parent is part of the gadget, which stays around while it
+		 * is being bound.
+		 */
+		parent = READ_ONCE(opts->func_inst.group.cg_item.ci_parent);
+		if (!parent || !parent->ci_parent)
+			return -ENODEV;
+		gadget_ci = parent->ci_parent;
+	}
+
+	spin_lock_irq(&ffs->eps_lock);
+	if (ffs->state == FFS_ACTIVE &&
+	    !test_and_set_bit(FFS_FL_BOUND, &ffs->flags)) {
+		ffs->gadget_ci = config_item_get(gadget_ci);
+		ffs_data_get(ffs);
+		ret = 0;
+	}
+	spin_unlock_irq(&ffs->eps_lock);
+
+	return ret;
+}
+
+/* Undo functionfs_claim(). This may drop the last reference to @ffs. */
+static void functionfs_release(struct ffs_data *ffs)
+{
+	struct config_item *ci;
+
+	spin_lock_irq(&ffs->eps_lock);
+	clear_bit(FFS_FL_BOUND, &ffs->flags);
+	ci = ffs->gadget_ci;
+	ffs->gadget_ci = NULL;
+	spin_unlock_irq(&ffs->eps_lock);
+
+	config_item_put(ci);
+	ffs_data_put(ffs);
+}
+
+/* Called after functionfs_claim(); releases @ffs on failure. */
 static int functionfs_bind(struct ffs_data *ffs, struct usb_composite_dev *cdev)
 {
 	struct usb_gadget_strings **lang;
 	int first_id;
 
-	if ((ffs->state != FFS_ACTIVE
-		 || test_and_set_bit(FFS_FL_BOUND, &ffs->flags)))
-		return -EBADFD;
-
 	first_id = usb_string_ids_n(cdev, ffs->strings_count);
-	if (first_id < 0)
+	if (first_id < 0) {
+		functionfs_release(ffs);
 		return first_id;
+	}
 
 	ffs->ep0req = usb_ep_alloc_request(cdev->gadget->ep0, GFP_KERNEL);
-	if (!ffs->ep0req)
+	if (!ffs->ep0req) {
+		functionfs_release(ffs);
 		return -ENOMEM;
+	}
 	ffs->ep0req->complete = ffs_ep0_complete;
 	ffs->ep0req->context = ffs;
 
@@ -2410,7 +2468,6 @@ static int functionfs_bind(struct ffs_data *ffs, struct usb_composite_dev *cdev)
 	}
 
 	ffs->gadget = cdev->gadget;
-	ffs_data_get(ffs);
 	return 0;
 }
 
@@ -2423,9 +2480,8 @@ static void functionfs_unbind(struct ffs_data *ffs)
 		usb_ep_free_request(ffs->gadget->ep0, ffs->ep0req);
 		ffs->ep0req = NULL;
 		ffs->gadget = NULL;
-		clear_bit(FFS_FL_BOUND, &ffs->flags);
 		mutex_unlock(&ffs->mutex);
-		ffs_data_put(ffs);
+		functionfs_release(ffs);
 	}
 }
 
@@ -3662,6 +3718,8 @@ static inline struct f_fs_opts *ffs_do_functionfs_bind(struct usb_function *f,
 		ffs_dev_lock();
 	ret = ffs_opts->dev->desc_ready ? 0 : -ENODEV;
 	ffs_data = ffs_opts->dev->ffs_data;
+	if (!ret && !ffs_opts->refcnt)
+		ret = functionfs_claim(ffs_opts, ffs_data);
 	if (!ffs_opts->no_configfs)
 		ffs_dev_unlock();
 	if (ret)
@@ -4436,7 +4494,7 @@ static void ffs_closed(struct ffs_data *ffs)
 {
 	struct ffs_dev *ffs_obj;
 	struct f_fs_opts *opts;
-	struct config_item *ci;
+	struct config_item *ci = NULL;
 
 	ffs_dev_lock();
 
@@ -4455,18 +4513,21 @@ static void ffs_closed(struct ffs_data *ffs)
 	else
 		goto done;
 
-	if (opts->no_configfs || !opts->func_inst.group.cg_item.ci_parent
-	    || !kref_read(&opts->func_inst.group.cg_item.ci_kref))
+	if (opts->no_configfs)
 		goto done;
 
-	ci = opts->func_inst.group.cg_item.ci_parent->ci_parent;
-	ffs_dev_unlock();
-
+	/* The gadget can be removed as soon as it is unbound. */
+	spin_lock_irq(&ffs->eps_lock);
 	if (test_bit(FFS_FL_BOUND, &ffs->flags))
-		unregister_gadget_item(ci);
-	return;
+		ci = config_item_get(ffs->gadget_ci);
+	spin_unlock_irq(&ffs->eps_lock);
 done:
 	ffs_dev_unlock();
+
+	if (ci) {
+		unregister_gadget_item(ci);
+		config_item_put(ci);
+	}
 }
 
 /* Misc helper functions ****************************************************/
diff --git a/drivers/usb/gadget/function/u_fs.h b/drivers/usb/gadget/function/u_fs.h
index c280c495fbd2..f8831cd34700 100644
--- a/drivers/usb/gadget/function/u_fs.h
+++ b/drivers/usb/gadget/function/u_fs.h
@@ -211,6 +211,12 @@ struct ffs_data {
 #define FFS_FL_CALL_CLOSED_CALLBACK 0
 #define FFS_FL_BOUND                1
 
+	/*
+	 * The configfs gadget we are bound to, NULL for legacy gadgets.
+	 * Holds a reference, set and cleared together with FFS_FL_BOUND.
+	 */
+	struct config_item		*gadget_ci;	/* P: eps_lock */
+
 	/* For waking up blocked threads when function is enabled. */
 	wait_queue_head_t		wait;
 
-- 
2.98.0

