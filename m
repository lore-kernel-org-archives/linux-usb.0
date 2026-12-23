Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038452;
	b=uuJVkJV51xxhAahUGwl3sQ7E0j198kY5NvbAO04IsKT+LEnyMMxBiewzp1mDe8SixcgQ
	 RFAINNxJh+83XAt9eCyiJ6qIhrSp9sGtOmlPySsWgLe0oefzcV3hAfM63YJF4LXNnhYsY
	 WNixexijMkejEdRrRT1RRnHwM5GT3/gxyKFQxU0bHRHw7skl1Mob5X17pJFy3PIApQ1q/
	 fUFOs+8JdjpRdPifs+GzRYfIH7POeoh0IuhwOeakbDO2hpon8p6O2eirpuoiXFZ6xAhIL
	 Ij7Zh6h3K4yGKzNUy8brk1f0KiG1ZQP7lb/6oqUmogZSg+p46J9BKebh+rIdh5Pm1CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hddhawl5fg7YjS8m8+7im5MhjPK31sHQwIExn91OxM4=;
	b=DYt9ElPAgz9zSnaEe+0G8dSkaw9Cv4nP+moLjkaZEmjhflHQuPr4ILWWKeJ2wP7GTpgY
	 7qP6uL+mWA099jcVmhsJ+O9AFcl9UWSUI58H8PdIUPr6rRckTywMUEZnYm8QdZqew/eQZ
	 UYSQ898wP3sNmSgMKJ4KwxvEWUr8eyWBCjIS4jxvdGsL7Fw4TMeUBPJEypC4iaQ8Ukttx
	 ve/I2vD+IhqdZ7zif25wx2bRi58/0PH9GvMY6QxtDkmB2ioyTvqq/Dq6sGZaMQ3oHBEAx
	 Q3Oo3cADd4M/9m2AoGgDzfuA82KIZvNmtxG0O0wRdl/4ysmGbV1Un8Lt21H9vQLmhvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRjTvf04;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD04606A33B
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD04606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VRjTvf04
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c521de65d01so287956666b.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 07:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038451; x=1798643251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hddhawl5fg7YjS8m8+7im5MhjPK31sHQwIExn91OxM4=;
        b=VRjTvf04i47acMskeNNf3JZ1QU5g1Ez91sD6223CauyQRuZt7aMFthYGKJBMp7X8+u
         MPbCR7Z/Pg2bm7TVkRejy4T6RpLRcgzNO18mQhtMzNICt6pPfyhaKedRv3pA43CR6MF9
         xb5MPztDFqG2+d8yXLjsQxipaTraAGfTvUnc8r66YlmK2Il+XBHwG1mxdhXCc0QoPAa2
         5/TYv3eTULI6sdUyEM0of24QmPEhK70VzUudEJYAN8qoXwQiTbUa6SGtslYa8/arArLx
         bBjoCUjINMfn+ro5B+Lmi1sW1n79rh8hm8P88f2H+wo8J0WC4PaEiggb8yRVeMi0qq1y
         wMNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038451; x=1798643251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hddhawl5fg7YjS8m8+7im5MhjPK31sHQwIExn91OxM4=;
        b=wU4bkcULVEpf6g+ZjAY6eyMZAVqfzrXs75GiyqfE6cb7QTYNU9ZdkuWmJ7QpUgtSvz
         XqZlZMGFUvo2osUEn67Q5GKQV2QddF/rEPVHu939mUOT55WaqSCFzo+AFT81XimhevOA
         mL5E9NpmJ+wjq0odGKyklU2e3yXKXyeImoz1wsivJlOcZauVgOeNBvBgHSSJtxNFQr0+
         499gvnNaC81ajPIt7Uyre1DcZowh4eFYJ16YOBoSn1XzzMn2U8u/cYKM7S6m4fPdwcAO
         /gpzWYqO+PgSSpXta8Un0Z6WhlKeu16feVClX+7N47CHGzrd9nLhK+yH9tzxR5SQYT8R
         PgFg==
X-Forwarded-Encrypted: i=1; AL+hErEEDXbyx/k6OOA5FQ28zNWuqsyMtrHL8ZvNz5S/2+i8ZJ3Ke4nfsScqGCFOOdxYUTnGfHI1zZiMZSE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2A3F0OTtUlGa7RGDbOTGaYn8xuxgoWRv/IOST1fCl8iwrI0JN
	bJkOGYe46viA4P+0Al8kp2ofkCsOhuWjkPoYWKZtzL+PxSdZtNg1awJa
X-Gm-Gg: AZFdTZcgEotoBelkLcM+VijN3KNu2bBk+8vCrHk6KM8t0m8XYXhz5BG9xgzz2hfeAIJ
	Lxr/amWKtcC29+RFRXLNymrCQhToZjWY9wQkWGBIxVG/9jRPwpL9F2yeqHabGqS+wiHO7P7X4LL
	Tc0GQ90pRksFBGYdgEbhBnc3SIxWrwR5odAzYHYOn3dj3LgTOQ2CcHuMHX+jeAGGdC4Iqsa0nH2
	KkYFdfyDvxY33FT58I4awGi+uU+WSqn1M5fjhva/5ClUlF3GcBQevba+3wj3WfUys76XW9uUvDg
	u9wgYvlMJWYN0+85vEJ9eoIJrC73z+g5KJt8r1Mwui8JuQ1HlDI9B6Jwi5vpz/F4rSnDOgwkzU6
	Bsiqpknk5bAt1VNajX7rTaL7NBvrfaG61HMS6FVitWIj1ixhyRlhI2S6TXy2t9/D2KuMevoljeG
	ixL34xcN/08sokgpLC8qpA6pL28nOGeG1X8RQqnTgycKT1iQrVjXI94IYSbMTxJoC94Q00NSiZ9
	fWGctoLXHxY0OpBG/iE/E64nUz8P8PXyaCE5Uwe8X+UbhSKPccO48OW0u+N2xSN0UV2p3kNZ+Qe
	q/uV06NVODzknbnaXgmvM0Riiy9vu1Rf7TxGc72/TVvaXVzVfTBI3p0itjTRPCimXLnE3kCgoZE
	uhbMIAOADSTkMO+L8SDQNuy6G6SaHgG7uM1qTSngxJ+3J3VTpiUFyRGieb+UeWnbhALlogtnPsj
	jU3rImtLWJ8uS8TpXBIeFrD6Hy5Vm8rUUk7oxGx03HdSGPzOQoGOW2Sw5BSVmujhpCXkhpLfyB8
	sod
X-Received: by 2002:a17:907:daa:b0:c51:f492:3396 with SMTP id a640c23a62f3a-c59ea8193c2mr427011066b.19.1798038450478;
        Wed, 23 Dec 2026 07:07:30 -0800 (PST)
Received: from Ubuntu.lan (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca689sm337232666b.28.2026.12.23.07.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:07:29 -0800 (PST)
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org
Cc: Andrzej Pietrasiewicz <andrzej.p@samsung.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com,
	syzbot@lists.linux.dev,
	syzbot@syzkaller.appspotmail.com
Subject: [PATCH v3] usb: gadget: f_mass_storage: use kern_path() and file_open_root()
Date: Wed, 23 Dec 2026 16:07:24 +0100
Message-ID: <20261223150726.2436905-2-krystianmkaniewski@gmail.com>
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

When a user writes a file path to a configfs attribute such as
lun.0/file and the path resolves to the same configfs filesystem,
lockdep reports a recursive acquisition of the sb_writers lock on the
same superblock. Configfs attributes are regular files, so vfs_write()
acquires sb_writers through file_start_write() before invoking the store
handler. The path through configfs_write_iter(), fsg_store_file(),
fsg_lun_open(), filp_open(), and mnt_want_write() then tries to acquire
sb_writers again. Configfs and sysfs cannot be frozen, so this is a
lockdep violation rather than an actual hang.

The extra write access comes from the last-component lookup done by
filp_open(). For an O_RDWR open with an uncached final component, the
slow lookup calls mnt_want_write(). This recurses into sb_writers when
the backing file is on the same configfs superblock as the attribute
being written.

Resolve the whole path first with kern_path(). Then pass the resolved
path to file_open_root() with an empty name. The empty name opens the
resolved dentry without another last-component lookup, so the
mnt_want_write() path is not entered. Permission checks and the actual
file open still run.

Validate that the resolved inode is a regular file or block device
before opening it. Keep the existing check of the opened file and
release the resolved path after the open attempt.

Fixes: ef0aa4b92cf1 ("usb: gadget: f_mass_storage: add configfs support")
Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemini-3.8-flash syzbot
Reported-by: syzbot+da381387152f0dd8bedf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=da381387152f0dd8bedf
Link: https://syzkaller.appspot.com/ai_job?id=51bc4b0c-018c-49b6-ba27-c5a411bdae5b
Link: https://lore.kernel.org/r/b2f6dc55-7c79-4d46-8c1a-e94c41cca331@rowland.harvard.edu
Tested-by: syzbot@syzkaller.appspotmail.com
Signed-off-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>
---
Changes in v3:
- Explain why separating path lookup from open avoids recursive
  sb_writers locking.
- Add a comment describing the same-configfs locking constraint.

Changes in v2:
- Restore the file type check after opening the backing file, as requested
  by Alan Stern.
- Keep rc initialized to -EINVAL and use a separate variable for the
  kern_path() error.

v2: https://lore.kernel.org/all/20261221145516.1166281-2-krystianmkaniewski@gmail.com/
v1: https://lore.kernel.org/all/f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org/

 drivers/usb/gadget/function/storage_common.c | 25 ++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/gadget/function/storage_common.c
index f026cb714ee1..4beabb10b44d 100644
--- a/drivers/usb/gadget/function/storage_common.c
+++ b/drivers/usb/gadget/function/storage_common.c
@@ -24,6 +24,7 @@
 #include <linux/file.h>
 #include <linux/fs.h>
 #include <linux/kstrtox.h>
+#include <linux/namei.h>
 #include <linux/usb/composite.h>
 
 #include "storage_common.h"
@@ -182,21 +183,41 @@ int fsg_lun_open(struct fsg_lun *curlun, const char *filename)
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
+	/*
+	 * Split lookup and open to avoid recursive sb_writers locking for
+	 * a backing file on the same configfs filesystem as this attribute.
+	 */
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
