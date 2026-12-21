Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864922;
	b=WvdkL67Z8qaO4ZrH5pivWdSIkrQEeYwnmWX/f/lJcIyRS8IFHKdlYFjgzvW6XydNqXeR
	 l3xdIkFKsDXrwAalGB6nlKjsTR8R7DU9uaPK/Dy6LfySmge1JjayykyR1HcBRs6wSbAGQ
	 pvs0U4nhA05TnRWMO61NHAhlUeVufJQsgQ/tSU7p5iYO4xF88yXzE5r13KZARtS/1kW+1
	 Ipj5H1Wc5y/ULrGREFsHbgd0eoRu4tzyC6HQ0goHVS177vuPrgk0jyvdKBz/KSeZwIIKm
	 YDhfUT2phIPlV3y2IuQ/n4PBaDA+m4tHh7shNx3s43Tl4mJ9VcLXXNddp8QzcGKjbcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p6gJ9gsa8FHrj1lj/9fS3JKSBxsKfbLNvHvp/8boTzg=;
	b=M2IFXmDKo8Jlj/Gfco7NMQKYidYL4ARxSTEcI1OiD1fsMFzVewogpBPuhxadXmabaeNw
	 VArxSGONVg38HZAQPMZAoyFRre1lztsYhNBnX5el34JE/1tlnuPhpyKlWPbmI0gJ1KDOa
	 2dLbQOMq5LZMDWjm8HlmHo6vyyyX4brdEE9jQ2UdHpNhSS0YjwK8ZCEFi0NYVbOq53DVV
	 9h5jZ7ofrE8SxM9FJst73auJ6ombkh5pV0JDh/mnpyDvKfzx7VKQtyBpc5gyJhHBiGQfM
	 kh6GOqLEdAqqKM0vykPuoKsGIFHRaGRhU2tkst7Zvg8rmd/pmJyeZxC0412SEkXq46g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtMZzEkD;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7E1606A336
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 14:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7E1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtMZzEkD
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so5335849a12.3
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 06:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864921; x=1798469721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p6gJ9gsa8FHrj1lj/9fS3JKSBxsKfbLNvHvp/8boTzg=;
        b=qtMZzEkDarL0aY+oyYoJFQNOX76sm9hAZxSCL0oReqq59ZUZp4wJorVlYgeb6LgBGk
         ZY0ny5y3n5JteCJcJUihcnbf7S+vuEpBEzgOoSIEdJO3pC3qrtcoOWnygNJUnOHjiDX3
         D7U8ksAIwGgYUSml6ZNfFw/xncEq25yhbNBCCzfovIQ6hsN3ZfYyB/oEH+LF6tr0ou3z
         OeBiTpQ3gq14yFtDNVRgroix0qx+LcQS/nGFJVfQMI07qa54ySoUEAy1ahCVteKOj/2N
         FK8okqi71QgZC5Wr9nj5L0rzAuFbPSzxpdZkwthsW3oM7rOWQzMbhJbR818sJqPfpBpW
         mGww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864921; x=1798469721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6gJ9gsa8FHrj1lj/9fS3JKSBxsKfbLNvHvp/8boTzg=;
        b=uqlOzQ/mRk5+gGxrJwZqpY3g6u1tUx+lmAL87sXMZdbnUS/coEaPoNqeooXbQyS6sW
         O4VAispkp4RZBUXYFO9c7AECvi7epNbETVN3vczRRqpB06DaDIVWeYvds+ZQLu9Fm/Qr
         fpPzYinM00mPmqsm4yUfNAyZoILh7fre+sUYQrj+WaCdoP1tKR9goNmQfNwes7zFInzH
         VLjQM4+LTmteySP50CQEc30uIxj5Qy/BtVZVvd3i/RSEj+Gw2PxaHErcu5BNzu/ZYiAj
         01L84uEqIUwzKtgGjcsz+R6Hv8SHyZMHpP1pYZt/Kb6vAYR22FihYr4TKPk6Gq4oSGrr
         WyNQ==
X-Forwarded-Encrypted: i=1; AL+hErF6BhdC2fxQjsTN4ckjVdlb0VUl+mOeJUxTZexWHXkMU25rU+8r1hNWPIZdMpwk8VHzIlmaOeLormo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIWlG5k60OSuCLKx4lb+/mBY0j4epd4/sVFaFk5eOEL3cHiuTG
	1LfVzoKxMV2iy58IDDGKcyAQmGtQ+pD1SARXdmxFmTFkpmXeGoZV/wPL
X-Gm-Gg: AZFdTZfG8HEeA5+FXiZWuv0iEwSr37Vy7zGUnEtpLuHiKgD0b/Q73DEzK7F9OitAFwF
	367zj5f+LytVYfa5gSaejcjoaJcB81cK0iYUJ9oyxxQIkwEh11PgMIvVpErsD700amMdGwpiSQr
	/0Ifxd17yXF7EHMAfhTCTT/Tdg4k3WXrojim6fb5T7zkxiN8jgj4lWDpY0Gxm7U2aI7qc/MLVy3
	xbgWaxv2Dgij7is4bSqRXb3uz33We95INdAkTBGReaQInpYcloZpRzMV7BdpIXSzA72jWMVjvjC
	x+Au7Q5cKPHvUNKMk1VZzmvUTwwDP99k56sKzuHtat6l4toGDV+0QJEHF+kgUIMeXFQrOjXgyS4
	MNu32VsN+mkulwzz9o1lBv1bUWjRISqy8n4Ru9PZWL82kccl7TcGtnTP/CwiG8NIcT9X+YQ1ICf
	kdJaJ2Wy6pxPU5MWNdFzWY4YssY0ViRO/ZYYCwX8V2Z4DkYfgOzLXDP0dIAXMePFf8gkahRuzmG
	bYkciKFsDEoG9ARpdLZCB16CZZcilcGS33cY0cWOTcqJCkpuF9SBUq7U58lStr7NQxCEM8ihyAC
	EWmuHm00ia7/D6SpNJDH/akhvHaSbh0FaeG1+vRday2gmaUIVxG25TSoDxUSeaXyev3Wx116ZSs
	/05GTAOrHwI45HifkZOkrUXRBRZp6oU9qGBkOXvK/rYT3TD+9FB9igNlnw+boVKQSR3fcYGcZiW
	UbiV7XcULK9xVrCT+SAvl38NbMqllXDNGFnhC9/g9UCp5+O4W0udG73BVfQYHauYNUzxDu0zj/V
	caghXyvgFWqYSZXi486R7Y2
X-Received: by 2002:a05:6402:c710:10b0:6bb:6ef:49e with SMTP id 4fb4d7f45d1cf-6ce6439d2d2mr2513984a12.39.1797864920590;
        Mon, 21 Dec 2026 06:55:20 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44827310sm1972654a12.24.2026.12.21.06.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:55:20 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev
Subject: [PATCH v2] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Mon, 21 Dec 2026 15:55:14 +0100
Message-ID: <20261221145516.1166281-2-krystianmkaniewski@gmail.com>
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

When a user writes a file path to a configfs attribute (such as the
lun.0/file attribute of the USB mass storage gadget) and the path resolves
to the same configfs filesystem, lockdep reports a recursive acquisition of
the sb_writers lock on the same superblock. Because configfs attributes are
regular files, vfs_write() acquires sb_writers via file_start_write() for
the configfs superblock before invoking the store handler. The call chain
vfs_write() into configfs_write_iter(), fsg_store_file(), fsg_lun_open(),
filp_open(), and mnt_want_write() then attempts to acquire sb_writers again
on the same superblock. Because configfs and sysfs cannot be frozen, this
report is a lockdep violation rather than an actual hang.

Fix this in fsg_lun_open() by resolving the filename up front with
kern_path() and validating that the target inode is a regular file or block
device before opening it. The resolved path is then opened with
file_open_root() instead of filp_open() and released with path_put(). The
type check of the opened file is kept as before.

Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
---
Changes in v2:
- Restore the file type check after opening the backing file, as requested
  by Alan Stern.
- Keep rc initialized to -EINVAL and use a separate variable for the
  kern_path() error.

v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/

 drivers/usb/gadget/function/storage_common.c | 21 ++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
index f026cb714ee1..4251108e5109 100644
--- a/drivers/usb/gadget/function/storage_common.c
+++ b/drivers/usb/gadget/function/storage_common.c
@@ -24,6 +24,7 @@
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/kstrtox.h>
+#include <linux/namei.h>
 #include <linux/usb/composite.h>
 
 #include "storage_common.h"
@@ -182,21 +183,37 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
 	struct file			*filp = NULL;
 	int				rc = -EINVAL;
 	struct inode			*inode = NULL;
+	struct path			path;
 	loff_t				size;
 	loff_t				num_sectors;
 	loff_t				min_sectors;
 	unsigned int			blkbits;
 	unsigned int			blksize;
+	int				err;
+
+	err = kern_path(filename, LOOKUP_FOLLOW, &path);
+	if (err) {
+		LINFO(curlun, "unable to open backing file: %s\n", filename);
+		return err;
+	}
+
+	inode = d_backing_inode(path.dentry);
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
+		LINFO(curlun, "invalid file type: %s\n", filename);
+		path_put(&path);
+		return -EINVAL;
+	}
 
 	/* R/W if we can, R/O if we must */
 	ro = curlun->initially_ro;
 	if (!ro) {
-		filp = filp_open(filename, O_RDWR | O_LARGEFILE, 0);
+		filp = file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0);
 		if (PTR_ERR(filp) == -EROFS || PTR_ERR(filp) == -EACCES)
 			ro = 1;
 	}
 	if (ro)
-		filp = filp_open(filename, O_RDONLY | O_LARGEFILE, 0);
+		filp = file_open_root(&path, "", O_RDONLY | O_LARGEFILE, 0);
+	path_put(&path);
 	if (IS_ERR(filp)) {
 		LINFO(curlun, "unable to open backing file: %s\n", filename);
 		return PTR_ERR(filp);

base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.53.0

