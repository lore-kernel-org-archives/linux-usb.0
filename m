Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308653;
	b=DdV3Hle/JgunBJdSEFVH6J7wYyGoybMhgWJx3+dpWMFh6iFDzZP62dORgSRMnREMRfvu
	 IXfdmQVScQdEbXHtUezOaUi5D+2RW55BfeZhGPqiLyDoii83f7S0yziN+j9eAloGcXof0
	 dgW3sQC+bXhCiWrp5SL9I6zF1uLLgTbKELIRLe5H64GdpHMdldvVVdIxYxpYhkthlC766
	 +8tScr/iLUjn1I60txKyg8pgr8LaVvgpydmOrffkpiTPuA0I0/aN1QuhcbQQPyYwPKAGO
	 eD0Xq9vzRrolj1mcFSWMXZ0BHnrb8o4ZUPYglTFQdFBKf4W7kcIqUSyGiFvCDIgRGmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kTM3BeJpou3T5ADzBauJRw3ycI7aBBLcAJZGJRnWk5g=;
	b=ArVVKXOCtcfK+t4GV2n9g8akNtMAxdaJYYYcgjWKmIFAs66pu0b/65xANIP3JSLh+0p8
	 m01Lj/Fp4rhehHH4D9yZKS4vF10O99uYlrUc1l/u9GzLvBzO5fwvMYx8CLayADeMsHC0k
	 cBn0lTU6l9O2Pa0Hy0DkNF4TBb5ELXOnDUxgyPX3m4WvfG3QcwFibK9xBAlclnxVUAdl2
	 qu6n4Ja4aBEbrsYyLM+kTdOyVJso0UKn4NtlZ0mNBd9NY6oHc79Q9+r2VSZ5jBjQiuZuk
	 btW1ech6/5PyVaqRPf6d+zk1Rkw8Mm7wwG/FaApsKR71+2JD/mYnoLzW/mR3gQU0Xsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MqaIFGeJ;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A215606A327
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 18:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A215606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MqaIFGeJ
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f775b08c86so24224025ad.0
        for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 10:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308652; x=1798913452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kTM3BeJpou3T5ADzBauJRw3ycI7aBBLcAJZGJRnWk5g=;
        b=MqaIFGeJbwQP7aVP3i8kTTL95Fl+2sV4k8NH9ljDXLbsk18aMxDNzi8VdhbG/Wvvzk
         YHhIt0kDvCDXYMI4OkJN8aEV4EBTTmwAoGuLy6Rar3ohGCkoGavaGR3MNhUjiDgDII9Y
         2QPTc6+YgLhn5HrGzDdz3L5+9fXaQ//y3eDIDZW0rgoplbUFct65eLpQ8raxH8kOPHQF
         EUal/essU2QoYeYUxe2Choex8WYtkQnFc5rq35r5o31o0dE9cNDW19lZVy22SBeheD6z
         CtsQvwaXo7J7eBf69xbnciThFYmxZXjEl0wCr15/XXpMyxnrjCKb8OHq5iiasFoBo9+U
         WVmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308652; x=1798913452;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kTM3BeJpou3T5ADzBauJRw3ycI7aBBLcAJZGJRnWk5g=;
        b=H/dZhJFagNIIfYFc0oA/alQbmYQKqYtGcppd0IyV2syPgzgSwEDc+ysI056q5iW5ZT
         5pI9ySex5joHFUAYJoO75fjSpZAgeALalGL+J30ajY4Lx8g4aaveefSIzVwlrMXN36Lc
         lmWTi8/i9M8qsE16+j17UcIiXYdhUgYRz7+Ia4g3Y/CxSBCqEbPifwVTwjPT4c72DNxL
         mj/NeKniJBwvEEE+l94b+8xx/PmyCp7cqMwVw+Ha2fDaSA4WBgsYBe1yDx4wi1CbAPHQ
         bFTRhRp//E8jySkcfxDsiKt5//vTlPP2+f+c3Pi/0zEw/yBBn/pQG/7GBhJcdyWLkMz3
         5FMQ==
X-Gm-Message-State: AB4q+uEvBIuU/RvTYySwuWNzrW1nwMX1E4n6axWE06g7kHGrH+FS7094
	SKOYrN4+guk4Xpl/zofuVEOG2yItv36faKi2mOSTKrLe9AnL2bBHPmk=
X-Gm-Gg: AZFdTZd93SOFnTmJcfwnhWhdhxEVCLewBsGR3bmuK3S5pEUOiPdTE/MeekrO1TCTCLK
	QczU8hxdMvt7v4PJhtbS1bu0A5wF6xumOrMhn2aeFW26nORdV9o1bO3xoybwDdsr0ARLCUWrqM0
	otmt6w5phDLKkYboZL5XxhKSjP5CUV3k9T2jlDGypo1D9fWtXl5tX5oo2IM7qlYDYz1LXeJy1iB
	VLXzoZuiiFpz/YZ5HhGmnCdXXgiedtYF7rIAtahhzZFg38/eUPBx0Y8Mbgqo9jfVa3oS3dzKhBb
	rMbaurak9MXeJtwgqhLK8VuZqjOrI4fV89zDm49+nVkmu2VXPvsv7ZGcJy0M9c5yx4fO8X93vWj
	zsSp3+zlv0Wr6K2nKXEd0646doQWLy+d/QgK3fWjx6t7ZABtBbANgsVfioHBEisl3dFUVWBhKNJ
	Ms1K72t6chM0x6eQNhDitNsGWT240E+Ez9xPnQk8PacCPTxMr53P1KMwwMcyenSYOHu5z+USWMy
	gmkTStSEufn2nRQ9uCDba2oX3cDcpLLqoRKpfhG4N6Hh2GClzqwt3p+3Xakd5G0ESOhsSRf7Dkd
	rhETZnc8V6b2a0OmDzRbiMRNsdcOzpAWs74khQDylZMWSPa8aI3ifr5nG1Iu9gEaj358NXMK8Is
	XYwlAlh+t7R9C8e+5qle5eihaS+c9MvE=
X-Received: by 2002:a17:902:f651:b0:2f7:1d68:7995 with SMTP id d9443c01a7336-2f772110aa4mr127900505ad.10.1798308651996;
        Sat, 26 Dec 2026 10:10:51 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-249-160-205.us-west-2.compute.amazonaws.com. [44.249.160.205])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm121701815ad.74.2026.12.26.10.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:10:51 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v9 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Sat, 26 Dec 2026 20:10:50 +0200
Message-ID: <1798308650.9039-2@gmail.com>
In-Reply-To: <1798308650.3353-0-cover@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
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

printer_read() holds a request that is on no list while it copies to
userspace: it takes dev->current_rx_req into a local and clears the
device pointer, or takes a request off rx_buffers.  If the interface
goes away during the copy, the reader leaves through out_disabled with
that request still in the local, and printer_func_unbind() frees only
the requests it finds on a list.  The request and its buffer are lost,
and after q_len of them rx_reqs stays empty: setup_rx_reqs() has
nothing to queue, rx_complete() has nothing to complete, and reads stop
returning data.

Put the request back on rx_reqs where the copy loop can leave with it
held.  The wait before the loop cannot leave with a request in the
local: it is entered only when current_rx_bytes is zero, and
current_rx_req is only non-NULL while current_rx_bytes is not.

printer_func_unbind() does free dev->current_rx_req; what it misses is
the local, because printer_read() cleared the device's pointer when it
took the request over.

This is a separate defect from the one fixed by the previous commit and
not a regression from it; both are the same pattern, a request held in
a local while dev->lock is dropped.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 89fd850..e80f6cf 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -573,8 +573,17 @@ retry:
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
-			goto out_disabled;
+		/*
+		 * The interface went away while the lock was dropped for the
+		 * copy, so current_rx_req is on no list.  Hand it back for
+		 * unbind to free, the way printer_write() does.
+		 */
+		if (dev->interface < 0) {
+			list_add(&current_rx_req->list, &dev->rx_reqs);
+			spin_unlock_irqrestore(&dev->lock, flags);
+			mutex_unlock(&dev->lock_printer_io);
+			return -ENODEV;
+		}
 
 		if (!copied) {
 			dev->current_rx_req = current_rx_req;

Runtime, on the v9 text.  Base usb-next 190437dbf86e, x86_64, gcc 11.4.0,
defconfig plus USB_GADGET, USB_CONFIGFS, USB_F_PRINTER,
USB_CONFIGFS_F_PRINTER, USB_DUMMY_HCD, KASAN, SMP, USERFAULTFD, SLUB_DEBUG,
MAGIC_SYSRQ and DETECT_HUNG_TASK, with CONFIG_DEBUG_INFO_NONE and
CONFIG_KASAN_OUTLINE so that the image links on the build host; the kernel is
not built with DWARF, so a report from it is symbolised from kallsyms.  Guest
under QEMU, dummy_hcd with a configfs gadget and usblp bound to the host side.

The receive-side run: host writes 64 bytes, the reader stalls inside
copy_to_user() with the request it took off rx_buffers held in a local, unbind
starts, and the fault is resolved.  The unbind was blocked while the copy was
stalled, the reader returned -ENODEV, and the unbind completed in 227 ms, after
which three rebind cycles completed.  No KASAN, no BUG, no WARNING, so the
request this patch puts back on rx_reqs was accounted for by the unbind and
nothing was freed twice.
kmalloc-4k active objects went from 892 to 900 across the scenario.  That is
not offered as a leak measurement: the cache is shared with the rest of the
kernel and 8 objects over a boot-time scenario is noise.  What the run shows is
the clean teardown and the clean rebind, not a slab delta.
