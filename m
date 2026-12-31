Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707999;
	b=0SH6N8bWt243vOQceUm4VFslS9VRXK98JBawz804KKx81cwS/ygZThHLc683yyeeWbDW
	 ZmPxjZGDSIQ0fD6ZsxcbJt9Z1lzO2E1AcwX9g1mcRr8gMKtsR3w0+tAycmJiDCFMBVI6F
	 5hhwI1G65iKl/z472WxSHJpdGEYrOdh2J+YbanDaOBCSyatikrnVc+bytXLrrNFbus9RW
	 rq9t4XC9Lknw1GdkjAYs7J8dn1oMSJbmI52imPV8tsBbcLfAJoS5sYwAhxJjsqhMzp/5N
	 Y1PZfN8k+Zfb9nK+WVVi625PTrVpF7aNULANG0ZvPWTNdtK82KJxPnft726289ydzPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=imIHZFxQGz+Xzp/DEF0/uCi8LsdxY5zTe4dGhvKkjU8=;
	b=WH4K4RRZA1ZsLjbKxz7NCaNHTvS7VoMlHoflcEC5QB8ye24jK+ogQIAr/U2kuREA4ErE
	 Bf4MoG00oDCzY+0IrYtEJGVwZS7Z1tNhnZ1SFG7tadzir0tcVrxK8xjwbkK9MXVd3D505
	 m/jXL6+i4LF5xSc1SnNEbfIXOIOqc+ScerE4sLocownFjCn0HIdBMwihfQ1IzrBws7QYH
	 pOv0V1/wFGoUdwYFVevJsA0gIcZTP7UfQefLZv8qx85gt+zSMCgQgrIYHR6fOof2pljin
	 8Vgu645Z7X4Xpc3JqgkE/8b435tSNzb30SWYqA09NlZXVFJ+6OJWaSZxU9qqFPARzww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AytOQ/nG";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26959606A683
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 09:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26959606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AytOQ/nG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so12127095e9.0
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 01:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798707997; x=1799312797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imIHZFxQGz+Xzp/DEF0/uCi8LsdxY5zTe4dGhvKkjU8=;
        b=AytOQ/nGGTZpJQkRn70BtfTHhJs9UFaAxCCxkvD33V/eaT1lVqhDPnP5bhhL+sXsC5
         tGU2xZmiA7mOGSth+g2qIGZAj0gp4u2/NJh/tPQN8pBoKDL2gxrm8pUicHK9ocYwxHta
         fea1GsH5jqmj1LL3v6t5xM/JwMqKcvTknWO8SjDBCAG374gNkaP9HnYsI9dvZuC4ZwHZ
         4+GslZYk+2eWeirtk90O15XeXK+af3SaeHEnlQYauUH+/gAxy276x29VCsTSxkW50Lz7
         0KJMxI32QZILS+A5NwbQ/Opkja54Ei4A6DUG16FvXjc6VH1GUBoqS6bdnUTO9IS2QrsB
         oCLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707997; x=1799312797;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=imIHZFxQGz+Xzp/DEF0/uCi8LsdxY5zTe4dGhvKkjU8=;
        b=Edpn89pEdMegHGe5HVQfk4rHHlSnweJbrPdRH3URHAgPXVl1TImRGNy7VMy2F6njcU
         oR4qYTCAkZ6RKs6L4HEKauBvzt/JbRhyB8BPYFp58G44XJK9SfpVz/jpMQH3RmZaeUpU
         ND7GxYp5/89lgybgo6LksriahIhGF1uxPCla9xy/ikmPqUuMVhAF1GdVGtvTu3WWqjgp
         lmhq5RRhtMJoFMDC6KWRFHl883eekqbbmhZ0IQJTnqdQRXoY9V/81uSYGzqPljvJ1pJj
         NkjbtnaNFT4n+eZ03u+7k6R8W4SvX3iJH2KjMDgy/VPZsKBxNvKmCQJaNUYJWJjEArHx
         MPpQ==
X-Forwarded-Encrypted: i=1; AL+hErGTZHBLhSZj6lzUfcjVBt6VzFxhrua1JfT8B20eAa4CpeU7jKdJ8MteLtqQ8+Vii3t6yN1T9Wf+YW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3Bt4T+PPNS0wpsFad/03oQ85iBJGEHjh7LoESsnQNyzLBWfVG
	OcMevv76WdX1lFU7pkDmD4MiQtgeETiIJjl9ssjRnrUTTGf3SvRC1gG2
X-Gm-Gg: AZFdTZdE9ujSY29aZqKzVfY85Jaxc2pGCtucFrD0cDaGG9r525bEQKKe2AZCY4+/oIr
	4ct+zxtbbXxioGjH9oUnupPoVbz/AAQhawxIbw3CrqaIVAPbhPa0X+/NyxgbJlcTBVBQXK3s6Gs
	mNnDkaWXxf6hJUJOulbOU3cJnO0P4haYmuPxd9mYIvwHenxAUN8CFmo9v4XXZKiKV2BySl5/Bx2
	HSjk4N2gKrdHl7MIJhv1rIrgXoNCopF6QL4y5uskYw6Cw42r740WL9yuP77lpReSpFMBrZ3KjLS
	WYyMXn41Caz3kmsH0IzAGCdcvPUOc85iUJ3Sz8LPIiiu3FatIgDYl8BvC5zKqZkyFWIMfatxh+t
	I3HpbvwwAg5y6iibibRg0yROS4W1o6aLKSkBANmEspKfj6O/fKj2OD2klGYc7e/CktMySEV2D6L
	y2jzt7WV9PF647pLwOAvNQS9XNdZ7OyJ0AwOCXxA4ju7aQ8GeKrD/wUxwF+BPWGBnSDlP+u5xTy
	RcpkGZ3vqGKtAflh6CSxhs3TqIbiu54qCYm4zc8JAu7eIRCWs3Hr1frJjGIsTb2YUJTJvRHt2Kw
	fgmTaiWVl1/+lj6+jf/hztexjAwT8fYahJDaVMa+huHsGjpWdDDWxGObVvfunXvBVvFE3BwjRza
	WwT4SE9KztGAzhLBcDS66tTp+PFvl5yOsP+yZCeglc3wRyZ+RjgTz
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdcf88f4ccmr450069745e9.1.1798707997327;
        Thu, 31 Dec 2026 01:06:37 -0800 (PST)
Received: from aether.tail04ad90.ts.net ([5.176.99.166])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm744832295e9.1.2026.12.31.01.06.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:06:37 -0800 (PST)
From: =?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?q?Micha=C5=82=20Nazarewicz?= <mina86@mina86.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-usb@vger.kernel.org,
	=?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_fs: fix use-after-free of the gadget in ffs_closed()
Date: Thu, 31 Dec 2026 12:05:51 +0300
Message-ID: <20261231090551.1196677-1-yigitturan29@gmail.com>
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

Take a reference on the gadget item before dropping ffs_lock, and put it
after the call. If this turns out to be the last reference, the release
only frees memory and takes no locks.

The window is short, and removing a gadget through configfs normally
requires root. To hit it, a test on dummy_hcd closed ep0 while another
thread removed the gadget, with a real-time task delaying the close. This
gave 26 use-after-frees in 14724 rounds. With this patch there were none
in 20400 rounds, and no lockdep or kmemleak reports.

Fixes: b3ce3ce02d14 ("usb: gadget: f_fs: Fix possibe deadlock")
Cc: stable@vger.kernel.org
Signed-off-by: Yiğit Turan <yigitturan29@gmail.com>
---
Note: AI tools assisted with the static analysis, with drafting the fix
and changelog, and with the QEMU stress test. The code change, locking
invariants and test results were reviewed and verified manually.

 drivers/usb/gadget/function/f_fs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index d003f85156b0..b73cffe13f35 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -4459,11 +4459,14 @@ static void ffs_closed(struct ffs_data *ffs)
 	    || !kref_read(&opts->func_inst.group.cg_item.ci_kref))
 		goto done;
 
+	/* The gadget can be removed as soon as ffs_lock is dropped. */
 	ci = opts->func_inst.group.cg_item.ci_parent->ci_parent;
+	config_item_get(ci);
 	ffs_dev_unlock();
 
 	if (test_bit(FFS_FL_BOUND, &ffs->flags))
 		unregister_gadget_item(ci);
+	config_item_put(ci);
 	return;
 done:
 	ffs_dev_unlock();
-- 
2.98.0

