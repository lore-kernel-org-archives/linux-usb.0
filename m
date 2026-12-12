Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797054917;
	b=BkId9orQMNdmsp9dcd7ZIJdZMD+dqCag0c3w7Lrs0R5EcDqLOIhgg9s52gPiASSUsBW7
	 x/KMpQD/eGLPxiGJRWLv9dGRPi+iFbfnd++4x/Ua/qFPg+COcVePWtAuRC+pVUo5i1aqd
	 RbdVxFnUsuOQJHDHSdSwsH9F9qm92w3EHS91hKeCEsZMfqskjqLXqA8oa076e4N5HAsqo
	 6hAw9AtPTMxKkSDcnnuts3AFUjEpqR7PBwMS3Pabb6O+UaL3kh17Y6UJuj8ubMf+ugFo2
	 La5jPjfp2qKPHlzS+I4prhhBebNvdfLi8k/Um8+SyQe7HPPClJtAmyqDft7UhAKHeZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797054917;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1+t4ORNgIPTGFK6QGEK/cQapgI51EV6UqX0rn0NOszk=;
	b=a5XQze9/FODu6wI639R7zycbiem5vkL4M0tjoIUHl3kJ1RtFf8itubMuu2tds45CsWeL
	 f/W0htl/Smyq5fBOQHpjb0REwFibmosBXNMpehaznEWVrfaui+PHBq4znaYp9haBzL6S9
	 5wIT5SGZRMHMc0OpXKmYqQmzpqQo9AnCAQXfIBaL+BX/BOj+0ZMx0I6LUzIsxhQXUkU4b
	 eP1ip3dFKfyfzHiivY1p4G+TnzkvM1i7TANUAumHqoDfslaWHmQawOkSvzaRt3pNj5rXe
	 +apq1nLJA9RXjbZnxbf+9z1E22WjwYxBDWBUsMqAvoMHEeymBXKKvmxSvG086KenEdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=TU3YAtq9;
	arc=none smtp.remote-ip=203.205.221.205
Received: from out203-205-221-205.mail.qq.com (out203-205-221-205.mail.qq.com [203.205.221.205])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A2D606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 05:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63A2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=TU3YAtq9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797054906;
	bh=1+t4ORNgIPTGFK6QGEK/cQapgI51EV6UqX0rn0NOszk=;
	h=From:To:Cc:Subject:Date;
	b=TU3YAtq9yYKy76iJSuyVWJdRTGg76n0C3Z54ARBbo3VgUFkCLi2xDkC1pZRZMGWYv
	 BuhbTAPWZsFpcXXcKF6b1poO/MNAodxUqB1mkESIbLV5c8NGisc1xtXHEds98BuAxc
	 Wz217ixDN02Q0O6w2qbl6+Xz9ocFbj93hVTh8Zoc=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id DC495C88; Sat, 12 Dec 2026 13:55:04 +0800
X-QQ-mid: xmsmtpt1797054904thb4ox58h
Message-ID: <tencent_C40A515AEC1E1EA1B8B81F3EC80D307E9D07@qq.com>
X-QQ-XMAILINFO: No7DFzN00JnR2sttJUYaQbCjyYwXB5a8/zDjzJ5LxIEyQiJeka24yAAKfkBS6V
	 5L52B/0MviGmwdM09/3jUDP8DI2+hhq+fz9sOl5TGcjBEG22Ixojvd8/7mpor7BX9LGo4mWOpniP
	 ku2mUtaBqtEhhganMOl3x2ZROVImpJwvCJ+gSZYMLgC1IeLbzW5LnitWovcypigoT81X5toRc1vf
	 vUbHhORDgbi4/HX4TxxLK1IE1pI2nWq91Ptt2DD24gxZyIBVSPDpY8hs8u2PTkiyzM1WKpZglBqf
	 R1gttbUHJe14cxb/t2tNgLfWJJaxQyoRM5nPF0tBwDBR3z023UONPPN3FZF/1EaOHBGzaKgHadlS
	 cRKIF0Cl9OnFfU9FLD8+rS0rHABjtSdiG596Fz4wetpCmSphb0WOHLBV8JiameByjwzCWicwXtRU
	 rjIyH3YrKxVQxd2W0VrhjgI8dgEuKnEGqEnl+CMfNytl+ZNfm4U4chdQqJphG7VmgKY+4ZA/LoDK
	 WOy+VZf9sDgPiqfztzotmXo4BFEwz/6o8tlaZB8KrUU5gHAQbJUV0H2dRX87CDBGklxFD/9gJGCE
	 UZv7xT1Z5bzgxODOlbSNbizBqYbaoQ+eTNPDf4H6rqQtL0sjjzoel+5i/6cFCka4mWmrOuozkOdC
	 XK9F0psuKxbVukw5y7DV1RZADf5JrYORCu8rrPSKIjLZovb1knp8DZvZPQOHj0CXwb8aj+d4d0nq
	 RrJcJyBd9bql+A9cQi4/G0WRQHiV8ldskDXtIesKQAVIeKbxcu4EvQ2vblz5IjXkrHLsfRdzWXPY
	 K0YnU8RD6k1+Sj25vVxupIaqbMa8A2EBxIkow7yRdvY/oT67gMPNbm1xy7lRX/c6t1Yd3zCHzUu9
	 Q8RKmNRhwYEdMuprsnM2RBkFEf2WCFsKiHDtmq9Q0SZpCcfw3olw4+ikHCW0DVf8/50Tlf/954uV
	 ghOlE75TJFc3sxa/pPJpgIa0oKQNdX8HKAn5A7jicIjvAdqcuqcX6CXnvtP9XcNuEEeubN2zhXjH
	 M8ATJhKM3j2l6thFNhJcAwWZUV1mrgZ9NA1Uhrl8mM63wTHoykz/jGeDZG5UrOpbB7Qg9LbWHNvR
	 OQFU+X
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	linux-usb@vger.kernel.org
Subject: [PATCH] usb: gadget: net2280: remove sysfs file before unmapping registers
Date: Sat, 12 Dec 2026 05:54:00 +0000
X-OQ-MSGID: <20261212055400.446657-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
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

With CONFIG_USB_GADGET_DEBUG_FILES enabled, net2280_remove() unmaps
the controller registers before removing the registers sysfs file.
A concurrent registers_show() can therefore read from unmapped MMIO.
The callback takes dev->lock, but net2280_remove() does not hold
that lock across iounmap().

This can cause a page fault in registers_show(), as observed on x86.
The same cleanup path runs if usb_add_gadget() fails.

Remove the sysfs file before calling iounmap() so that active reads
finish while the registers are still mapped.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Tested on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_USB_NET2280=m,
CONFIG_USB_GADGET_DEBUG_FILES=y and KASAN enabled.

The test ran as root in QEMU with a synthetic PCI device and a delay
during teardown. Concurrent sysfs reads during unbind triggered the
following fault in all three runs with the unmodified driver. Each
run ended with "Kernel panic - not syncing: Fatal exception".

BUG: unable to handle page fault for address: ffffc90001a0002c
Oops: Oops: 0000 [#1] SMP KASAN NOPTI
RIP: 0010:registers_show+0xa5/0x8c0 [net2280]
Call Trace:
 dev_attr_show+0x4d/0xc0
 sysfs_kf_seq_show+0x159/0x280
 kernfs_seq_show+0xc7/0x100
 seq_read_iter+0x34e/0xa00

The registers_show() fault did not recur in six runs of the same test
with the patched module. Testing did not cover real NET2280 hardware,
unprivileged access or teardown without the delay. A reproducer is
available privately on request.

 drivers/usb/gadget/udc/net2280.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/net2280.c b/drivers/usb/gadget/udc/net2280.c
--- a/drivers/usb/gadget/udc/net2280.c
+++ b/drivers/usb/gadget/udc/net2280.c
@@ -3598,6 +3598,7 @@
 		free_irq(pdev->irq, dev);
 	if (dev->quirks & PLX_PCIE)
 		pci_disable_msi(pdev);
+	device_remove_file(&pdev->dev, &dev_attr_registers);
 	if (dev->regs) {
 		net2280_led_shutdown(dev);
 		iounmap(dev->regs);
@@ -3607,7 +3608,6 @@
 				pci_resource_len(pdev, 0));
 	if (dev->enabled)
 		pci_disable_device(pdev);
-	device_remove_file(&pdev->dev, &dev_attr_registers);
 
 	ep_info(dev, "unbind\n");
 	usb_put_gadget(&dev->gadget);

