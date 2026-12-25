Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230768;
	b=48qAork+bmBg0YpbMs+fRcnvQm+Ftc4dHI9sjLz62iX5mXiJ0MhHGrx0zGJR8CtUFodi
	 Y/jbnYslyugUdogNU8sJDAOtrlKd7oxiU1R3nztz7HdZISg7MHNaKmXyYR86VfHWvhGFE
	 LFNyGDn3gzhl5LCOYwsoO7g7SouXal2kfmXdVauxLXSLByNLKquN/wHhgJi0j0tnaPSx9
	 41Mzs6ylh7G64EOfb7clkpD7uxIfgkXFO3tfu3ttRxd4EPDhB+jjjIRN2Xko6dDBxAC9H
	 XkY+3Cl7l5oo4dOOOMVAuNkdq7XXamfpB+O+owBHg3nTu9e9swIaBevsP2QCRDok+cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4RWpi4rbgbqE2bo6uE1F8+Yek/f/BuZpYGFaPXrwBH8=;
	b=w1fIOxJ0DcyAE9krMVDMURJtlobCyBPjcPvD4NbO1cdbj8lqayoSSMpqFBOvS21khNQ0
	 vt+DqstN/QkQRS4askUeyJzONdMha3nFiUpA1Al6PZjmZhOEAY6losXY2gNlQLkEBrmMk
	 uSiADVNrnK2ZIwb/V2yGmu6fntfPTGyZktt6BONLNEGdFRcuvN6akNESn6Dc4eHXQFizx
	 JFCK0kMe2+dt+8fcBQ4Dxqx51Xa7wUeSV0PRg1012mISHVas9Vtj2482puEt7sKYM9lkL
	 JVSLxQmMAoch0EK2hE8k5CYjOUessOK3idDgWa7j8WQzdvVZ02KsWeoMXg6WC40tScQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdh2qcqc;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC95606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdh2qcqc
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so2427233b3a.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 12:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230768; x=1798835568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4RWpi4rbgbqE2bo6uE1F8+Yek/f/BuZpYGFaPXrwBH8=;
        b=jdh2qcqcN5WQC4KBlCGRfSOYbCA+oY2G7dvqKtL9vAlyfnaGobOca2GEV9q30FPaxw
         KO8kQXD/vIxX3dgLVQHH12OhTTxhe1g6eLez2reH8YVKxmJRmjauB6Jks4dK1o2Z+g/r
         Mwz/sgIREmLwjTz2ZTXzzbXeBMHrJFaMpPhJA9ex4vlq16B3Cn7/XDAfU7UJ3ixiKgPC
         +nhuxTeWRoBK0ZU/tfdwwvru/NROo5QlYxUyhv2Xy21tLCjHHSv44SRkPk9KE6eB7Auh
         HOMWvVvSmH3KBRB0OWJqaD2KMGswqbTa6LjgC0cWDmi9zopqpwT3piT6GzMtrYu35nH7
         1iOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230768; x=1798835568;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4RWpi4rbgbqE2bo6uE1F8+Yek/f/BuZpYGFaPXrwBH8=;
        b=1QwJLes0EF2N1mrutXFujkSq1/sGbxdGeAlWmRC4q+y8eT5HzAkaVEQadLe01im0Tx
         U54sbvLLeuzVK2J/zSkA/4AndeDtIna0RCZDuIiqYw7D0nACNaKJOFdawm3C3IsYkF9f
         XALYMZOd5H3c9NuAf9RYHJiSb2o19wNvrSzoJUoa+ylm/banLBjn24nZC30GnyT+Dl7i
         1mEKjtfGQwVE/6IZhaeqibi6Tc7QXa02iWv+JdgX9gs9RBMbswcSYYK4AYXfX9E+KLAk
         YKYzSPUV7IveBKD3KHCFkZuWL/1E2Ev5zMLhQdFfDPk5GsU96+ZTi9edSkgKqVLhmm4V
         bjvA==
X-Gm-Message-State: AB4q+uER2YOlZXqzDe8ygQzctymY/jGPI1cCokbcoAmQ0lxGSvoH4Y/A
	dWULW5lizDxglNyfLYTFsJsi8vq4g6jltUO5jcoHLt+bQAve7KXYlDM=
X-Gm-Gg: AZFdTZdKNlK3zwhaOM3GkWcfF8tuzKjIIDSd2g1T7Vo4nf/a7C28WHfgEPilxEmiFUO
	SZQV4UFdEdl4i/xREAuI3nTdHjgNcNs7siXqtn9j6kblbSQlw2iM4PIndL7UgLofsqKKMUEl/NC
	ZuShmILuilZ++Rk6fymH2dhH6tDFZTBGbLVRO3BMIiSaKEJ6YM/2+1D/Zg0JWLuf5OjdypqaNAp
	8rJkqeMzqa0xzbHO9I39Jxhc+7pFnKusuLS/tJr/+e1yz8N6l5WgiZ0XMijT8bi7osNtIQAuVAX
	NTym7EK2Cq1noAqIQOMYDTtP7D09pGOkSp/J1duIOiP2lAVB+tc1XrvrxVrY5tm9mVKLvwy8PDs
	+T2iD7JWQstImQ+eZxittvSqjR63ZdTKaBRSSLKfeA4Bl0pjqNhq9ty0aHKdd5Db1A3YJ9uLr6p
	SQSA3sWfQYXONd1mrTQHS22bw1bcGmmZspsd1lRLsBi3rj/IZ4EZqk3MoLa7mn4wkU44DgN3RMf
	2IyzrQSuzS4BRGkMSYJJI3cO9ESXB3zKK+1WCLF43pgFF294uqR66F9hUmiXazagWoLWrK4wbcn
	iX2A3rPvln3c1e9foCxUHxXjWxnxI6ZCZQf5/IRepH2Gpm8=
X-Received: by 2002:a05:6a00:1823:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8f274e264bamr10205086b3a.34.1798230767671;
        Fri, 25 Dec 2026 12:32:47 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbd3sm15187412b3a.54.2026.12.25.12.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:32:47 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v5 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Fri, 25 Dec 2026 22:32:41 +0200
Message-ID: <1798230761.1558-3-zeroxjacks@gmail.com>
In-Reply-To: <1798230761.5755-1-zeroxjacks@gmail.com>
References: <1798228699.3530-1-zeroxjacks@gmail.com> <1798230761.5755-1-zeroxjacks@gmail.com>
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
index ffcd705..9a73003 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -550,8 +550,17 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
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
-- 
2.34.1


