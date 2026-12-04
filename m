Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363630;
	b=LLVBuHJFsmz/60ga8QqSRm+oU4ZFQ9Lz5H5n22rMKa02SBajHAhTY2vjHrzRsCSqD9SN
	 kBf/w48eURYAqqfPm6DOncLLeqQVBWDMKKhuCm/FQgtCsobb5Ygct09/YBtq1NLbhDZLP
	 HvbjdmXjIu8uZ7XQEOfzZVQoIJe6VjEVqcBuwCBhtUNer86S+bAS/yAxxj+YHZZh2A6PD
	 HOZO0rcJM1mdDbUqVitML78aPxBCx9XHmWYac5CVJo1MsrYpRILEASZpZSlpaZPGgBTLB
	 YvLJfHt8RP/xmxqua+crz4YdCiWM1dL213VCb56lor+i6meh3eudmmjbZjWzTBnx+ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1JsTnQMUgAh4Ljc6otKG0IBmdfXMkZGS2WFe1QAxbIE=;
	b=1UDW9YGiTq0E7mVzO4Rf79wMi4LnqmGBGPqkS02AdC8LhEAPAq6rKTSyQh1JVo6XZjDO
	 Ltm08GTR6kr0Q5AOOAJzt+oRHZS8St4VtgEfT7UnXp9BdyT+/+hL5tJa9ZOFL7VTSF7cw
	 0TEBSekZgnNWNcSx9fnRJh+1CnGJ3mMxEPL2xGZCZ8Z1HmJ6sAVWGs/hbVUtsG0MxW7B6
	 UZbtdBlq4UaeEgd9WS/ejFz/zSwLf+VFSZK8uvS+JtR4JZEsTRTREdxgV2tfS3+kobvfN
	 8D1TMcH/zObBIPr0aukWtUoLGzQMSsLJSZboTNbucYbp91FiO9GMJn4ShWcGLAHny+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fm8cDKWl;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D3C0606A32F
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 05:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D3C0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fm8cDKWl
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so2145785e9.3
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 21:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363627; x=1796968427; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1JsTnQMUgAh4Ljc6otKG0IBmdfXMkZGS2WFe1QAxbIE=;
        b=Fm8cDKWlr7mZKDkhtbo0B+8iDL3EYIiL/wpRYtcUufefeFmbYPuPS0RtXTaanldl0g
         T1Dup5Sb1a40MY5/wOQ2lKKOg2gNpwxHlo8Qp327GT/DNKaAKMIrrc368xr8FTnu/X/o
         859A64apfJU7BoSaa7El4Oruc4P1upZlX7RCkhc1ushlfpanPuaowwyG4aPEt5trxKVx
         F7C+sDRKBwK/PgV1EHm3eY97VUWhvqVRx2R8xAPyBW6xOD0ffXzkpBLFiPO9kFD/Nsxd
         4vp/k/ZmMkvPxH+aIgmLyUWUu7+WJa6ewhBFgtPNk70wdPgZl4T6zpacgRG3wB8phr8A
         iYdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363627; x=1796968427;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1JsTnQMUgAh4Ljc6otKG0IBmdfXMkZGS2WFe1QAxbIE=;
        b=xkqzrTXXfW9IN6OBH7rQvvMfE4e8QN57SegGLjsmt8Mv9YMvsolgPFLJuaP9o2liXn
         gvcuLtLCaXkN3wYEY0dDwxGK8yRM1SC4Wbwqbt/MEDT89ffFmmtkKeiuO7QJG4MBpAqo
         YvsicpKaHYlumVC6oiqSYEZ+uYyW9XqVwE5ljhSoqI1w4wKxc63lUFHf3ORgDKiqpyxR
         eQpBtq50Ej48SwHV8CEv3Gs2FGQtLvu7YCSaFbmZNiQTWbJ2F6f5l0pDdIus1oBixOmk
         lPDwG/IZ8aVIIl1f9uvKe3C8GhISGEL6LhlMpeY79v2nQdf35Ctt6nllLtvP2fEel/ZD
         lqcQ==
X-Gm-Message-State: APuU4Z+Fuco9BhkZOSe3Rvmm4fnVxu53fzcYT9Tb6eSlF+p32AzYcBmU
	9wbzBndgX8bWVSvBAzdyIj5O/BIWI/KhpNp9FyFvxdqmiSsKnHY7a/fI
X-Gm-Gg: AZFdTZffIs91GooWJXC5ozixP7raoTdweMJMMQkpXQshz1iDoSim8RC+ihtdqpv1vlH
	cJzxYY6R7jU44NV0i1GYdYAefXs0Avv9vSw0j4lnMvzq/ASSc835zgSuPoNAh9PLTSS2TZMiWPE
	MXeI1gRLXm5thzUit3jmbh17pIF//Dub8TiQhuYMuOZCpv0uD7RqnPH7hkob+P4IWrumo++jWDD
	Zx/gIMBBXeqH+4+e5mnr+Gf4P/ce0I47HjC54+lIqnvqmImgxezXe0hH5JlY4E/rsVCkXSDlndn
	yy1DpHHe5w6JqP+N/+AyEYAQce9NZNGNKrT4Ya5o1/dP7tMh508kbKM33CAqjnS30cPNkWtuRTD
	SgIl+bgzs7OLCmtlPcIFH4AsMG6Zwe+Uak1QyBMccia13oCr+jRZY2pJXGb+Y9tFtZUBK/HbzY+
	ayt/Agn3bwqNVkw64QpYVIHg/PnJ3fOYa8wpnX4YxamvklZQs7WJEcZFbeDHQm9EaWuryErnRLX
	yjEHUaz5Z87SGES6aZLH7P8RAUgpw+KLfqtC/m9cs7BTPmMP85BIY0Zk9MGlNnArF6Vql5Ek0/1
	GogT2zuEe9S4mtnrNU9tLGgIYsNJ5VdybqCGTYOZHGbZb5y9aJjQuPQ6MRWRQxaDTV6YTQ0GLoG
	uKApCfkG8F/2r0BmCl0hFWik=
X-Received: by 2002:a05:600c:3113:b0:4bb:5e6b:49e with SMTP id 5b1f17b1804b1-4bbeb87716bmr14325345e9.6.1796363627291;
        Thu, 03 Dec 2026 21:53:47 -0800 (PST)
Received: from Raghu007.. (sgyl-44-b2-v4wan-174108-cust110.vm6.cable.virginm.net. [80.1.81.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm142431965e9.2.2026.12.03.21.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:53:47 -0800 (PST)
From: Palla Raghunath <raghunathpalla.0209@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>,
	=?UTF-8?q?Micha=C5=82=20Nazarewicz?= <mina86@mina86.com>,
	Shuangpeng Bai <shuangpeng.kernel@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Brigham Campbell <me@brighamcampbell.com>,
	linux-kernel-mentees@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com,
	raghunathpalla.0209@gmail.com
Subject: [PATCH RESEND v2] usb: gadget: f_fs: fix use-after-free of ffs_dev in ffs_free_inst()
Date: Fri,  4 Dec 2026 05:53:46 +0000
Message-Id: <20261204055346.42890-1-raghunathpalla.0209@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When a function instance is removed through configfs, ffs_free_inst()
first calls ffs_release_dev(), which takes ffs_dev_lock, detaches the
dev from its mount and drops the lock again. Only then does it retake
the lock and free the dev with _ffs_free_dev().

Between those two steps the dev is still on the ffs_devices list. If
someone mounts functionfs with the same instance name right then,
ffs_acquire_dev() finds the dev, marks it mounted and points the new
ffs_data at it. The dev is freed a moment later, and when that mount
is torn down, ffs_closed() writes to freed memory. syzbot hit this:

  BUG: KASAN: slab-use-after-free in ffs_closed drivers/usb/gadget/function/f_fs.c:4427 [inline]
  BUG: KASAN: slab-use-after-free in ffs_data_clear+0x543/0x5b0 drivers/usb/gadget/function/f_fs.c:2305
  Write of size 1 at addr ffff8880237b1e4a by task syz-executor/11910
  Call Trace:
   ffs_closed drivers/usb/gadget/function/f_fs.c:4427 [inline]
   ffs_data_clear+0x543/0x5b0 drivers/usb/gadget/function/f_fs.c:2305
   ffs_data_reset drivers/usb/gadget/function/f_fs.c:2336 [inline]
   ffs_fs_kill_sb+0x84/0x370 drivers/usb/gadget/function/f_fs.c:2180
   deactivate_locked_super+0xbe/0x110 fs/super.c:586
   cleanup_mnt+0x3d3/0x460 fs/namespace.c:1329
  ...
  Freed by task 17408:
   kfree+0x1c5/0x650 mm/slub.c:6923
   _ffs_free_dev drivers/usb/gadget/function/f_fs.c:4336 [inline]
   ffs_free_inst+0x233/0x2c0 drivers/usb/gadget/function/f_fs.c:4152
   usb_put_function_instance+0x95/0xc0 drivers/usb/gadget/functions.c:77
   config_item_release+0x13a/0x2d0 fs/configfs/item.c:137
   configfs_rmdir+0x885/0x950 fs/configfs/dir.c:1580

Fix it by doing the release and the free while holding the lock once.
To allow that, move the body of ffs_release_dev() into a new
_ffs_release_dev() that expects ffs_lock to be held already, annotated
with __must_hold() so the compiler can check that, and keep
ffs_release_dev() as a wrapper for ffs_data_put(). A racing mount now
either gets the dev before ffs_free_inst() runs, in which case the
release clears its pointer, or doesn't find the dev at all.

I was able to reproduce this in QEMU with a small program that keeps
creating and removing an ffs function directory in configfs while a
second thread mounts and unmounts functionfs with the same name. On an
unpatched kernel it hit the same KASAN report within about ten
minutes. With this patch applied, the same program ran for 30 minutes
without any problem.

Fixes: ecfbd7b9054b ("usb: gadget: f_fs: Fix setting of device and driver data cross-references")
Cc: stable@vger.kernel.org
Reported-by: syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6227549bd2c8a1ec8ba0
Acked-by: Michał Nazarewicz <mina86@mina86.com>
Signed-off-by: Palla Raghunath <raghunathpalla.0209@gmail.com>
---
RESEND v2: no code change. Greg asked whether Shuangpeng Bai's patch
"usb: gadget: f_fs: fix use-after-free in ffs_func_unbind" [1] already
fixes this. It doesn't. That patch is about struct ffs_data being used
after functionfs_unbind() in ffs_func_unbind(). This one is about
struct ffs_dev: syzbot's report shows the object allocated in
ffs_alloc_inst() and freed by _ffs_free_dev() from ffs_free_inst(),
and the race is in the window where ffs_free_inst() drops ffs_dev_lock
while the dev is still on ffs_devices. No gadget bind or unbind is
involved. ffs_func_unbind() isn't in the report, and my reproducer only
races configfs mkdir/rmdir against mount/umount without binding a UDC.
The other patch doesn't touch ffs_free_inst(), so the window stays.

[1] https://lore.kernel.org/r/20261120210616.2293426-1-shuangpeng.kernel@gmail.com

v2:
 - Annotate _ffs_release_dev() with __must_hold(&ffs_lock) so the
   locking rule is checked by the compiler (Greg)
 - Fix the comment to name ffs_lock, the actual mutex
 - Add Michał's Acked-by

v1: https://lore.kernel.org/all/20261006204202.59604-1-raghunathpalla.0209@gmail.com/

 drivers/usb/gadget/function/f_fs.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index c64a268e98a4..996fa0767de2 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -288,6 +288,8 @@ static struct ffs_dev *_ffs_find_dev(const char *name);
 static struct ffs_dev *_ffs_alloc_dev(void);
 static void _ffs_free_dev(struct ffs_dev *dev);
 static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data);
+static void _ffs_release_dev(struct ffs_dev *ffs_dev)
+	__must_hold(&ffs_lock);
 static void ffs_release_dev(struct ffs_dev *ffs_dev);
 static int ffs_ready(struct ffs_data *ffs);
 static void ffs_closed(struct ffs_data *ffs);
@@ -4147,8 +4149,8 @@ static void ffs_free_inst(struct usb_function_instance *f)
 	struct f_fs_opts *opts;
 
 	opts = to_f_fs_opts(f);
-	ffs_release_dev(opts->dev);
 	ffs_dev_lock();
+	_ffs_release_dev(opts->dev);
 	_ffs_free_dev(opts->dev);
 	ffs_dev_unlock();
 	kfree(opts);
@@ -4363,10 +4365,12 @@ static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data)
 	return ret;
 }
 
-static void ffs_release_dev(struct ffs_dev *ffs_dev)
+/*
+ * Same as ffs_release_dev(), for callers that already hold ffs_lock.
+ */
+static void _ffs_release_dev(struct ffs_dev *ffs_dev)
+	__must_hold(&ffs_lock)
 {
-	ffs_dev_lock();
-
 	if (ffs_dev && ffs_dev->mounted) {
 		ffs_dev->mounted = false;
 		if (ffs_dev->ffs_data) {
@@ -4377,7 +4381,12 @@ static void ffs_release_dev(struct ffs_dev *ffs_dev)
 		if (ffs_dev->ffs_release_dev_callback)
 			ffs_dev->ffs_release_dev_callback(ffs_dev);
 	}
+}
 
+static void ffs_release_dev(struct ffs_dev *ffs_dev)
+{
+	ffs_dev_lock();
+	_ffs_release_dev(ffs_dev);
 	ffs_dev_unlock();
 }
 
-- 
2.34.1

