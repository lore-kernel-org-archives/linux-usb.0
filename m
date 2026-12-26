Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247461;
	b=uf+PdNW7UFOgKOcy/wGcn+fc5q0svR318pmkowN0wrOaRVguWr8bF3W9hDLMofLkwvhp
	 eFizpWyr9Vc1te+Kz8OdOH8mt1MuIm9Bi2aLhnQUuUnLUw2OSRz8UfoqbOzXnocKJDyow
	 pZAVlKttHnSFu1ureHRu+UtnwuMyj/3nuxml3NUbzcFnSAFn0xFaj9Vq8YniMaa0i925F
	 r0XApYqauZtbVD27vTBl8p2WY9yv77JXAX2kFUjyb2ueOZD9YT2MApcAMugWh1qDZIgS4
	 L5663zgyn1thFT19W/VK9/PaEYAdhYLp9mCto+pY/rBzgxyPuMqLTNF4v6rsl7Os0BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w4AGyAGd6CIItxlSoSVZ7CRd6rmbWYh3Tk6ynYdGfJ4=;
	b=jPoFyM/0i3CvJcB8Al857WJGKPjrBqQdDkiKLalFBLQy862SSNyXqsm3AQskr0uebM3Y
	 axRCAPB4eDH5Qrn2j9AVoHrSGsMlOpzrh/EK2Moa5t7oa/Xi+OWuh6zusYMs8l/F+R6Go
	 kLIazXs3YmNawH41Qf+qf5PT1QNIgPwmX2QM9o+Jt/kBIiBFDAMxTOCYLjvEZL9bcuce0
	 gvPpHPXkEK3Lj/q4JDIBC43bbagZvbZQfvns+dYNZpSe5QyChwJShvOKgL+AvbFDGpJY9
	 x4uGUqsV2Jv6LcKSUVMzGUvmMV1mX+tk7esWjaAVSTIroSvLh1hr654CXpDMlSS8EvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifcsUmRJ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E7F606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 01:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifcsUmRJ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d03109f4cso1919694eec.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 17:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798247460; x=1798852260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w4AGyAGd6CIItxlSoSVZ7CRd6rmbWYh3Tk6ynYdGfJ4=;
        b=ifcsUmRJolomW9bWY5cWrnpvNTXzI/7urrtNY2yd97VhC5sKUjHFOhFqffYVdU+Kps
         016l4CahHL652J7Ui9q4+X9keLtKo0jM3CEdht+iorFgqbpRSV/9arXqEioxNiBBcYqU
         YLDh2tFsawJiUmcLM8EaT0dI9yF/xIqdotr0bA5KkRJUvY3tetU0MRYcrHAGJwXObOz6
         jQKoddx9sX5XRkvJ/H1B7t57oLwiqrwsoLIBBTOFL4zzwgkiQVFW1FkuxSwMaEcJ7Q8w
         tf0hO5gPNvStmvNAyf7QcxI0abdxRyjCiGwwCP54cUm91qB5bI/tJ2mxRq69LgnqQXD3
         8lOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798247460; x=1798852260;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w4AGyAGd6CIItxlSoSVZ7CRd6rmbWYh3Tk6ynYdGfJ4=;
        b=uqMgRZmxyMG7eCo2ENyz65A50Zm39wcsfAzpc4axXhhkdpWkWWFCnrIzJ4SznGIPTe
         0ivSB53quvAhJh92SMDtMIjRfV9iZ/yBBKW8tKgFyrv3QSACDWnieM0ZCX1OHBE9wHN6
         gOJnvk4sFuQZf1AMbuje+AkYQepJE5WqQ/X7LKKp/mjPquFKGEWH1AJTBesMNnFP8AoH
         nSn+aW5+cC/HNua5ssm4siUcuEzchkxmtppWERk1LY6fzrQ1JmQ7z0gCEU7W2equF12Q
         PGYMptr/zE7/mQwgxjvnc6AYUt1md4zMVTu6HLU/iRmrUJQaoIgaNaY/Q1H1R0DpDqRO
         osZg==
X-Gm-Message-State: AB4q+uFWAMAA10MNVUb+AFYlfkTaELzYDvP81y3KJyXnaZREa2mmiqqR
	IZz54I8Ub/gE66rjEZ6lB8thHlca+x4iBQAcFQkv9g/bM7by710Pfl8b2lBb4PYJTHBA
X-Gm-Gg: AZFdTZeaYG05ZupNakNkmypdBikZ38adPq4NyxEwZgT/0iO1gtvJHJNF5qAjgUdajvF
	gyGUrqmB/lSUgA6cx1VlAOJ0SXBGXafdHWRAfxGOXLyFll6Lae2wlqhpBh9o09Ah5xYPpu6e6kq
	yN2XKnQRbNrJxzrIDDcXv22jU6LxhkU5LlrQwwUqRPyo2qRu8wJ9dXT0VdU9H2JjZb20o0STuMB
	t+mJdRdZfLvKfOmTLteMXhURmhSmC0mS5Fgc06xZMbHRPrlKsiUqxcCw9yoqckzMAja0vURVKKv
	YV783+BE0II1umRa16fM3jpoylKRE5GdbvO2HQMUkNc2lgZWoRkzHBh/C5/R6XnijDDedJ1kgR3
	gQdZK7FP+KdEWumeA1B4qK7gsscvJgazfbrD8quB225S7mduG+hAn1eoFTUKjzJYFIQg6JpMQls
	V15RkInTMAt1cR+rd6F144cv4jF84OF2b4L+8GQGM4epdZzxD5pBhZzNhqap+mlskQDgHYZfxbH
	mwb0YcE7ey1KLG5AJB3oCU6Od8yxQCqQP2qQ9DKFa4eEqRoW2K6deUVQDSXGKANICKYJZQJoOp3
	9U5RC0FO3dOX226M/PA9IAqRDhU5SUcrSg/u4ub/guriHA==
X-Received: by 2002:a05:7300:6da4:b0:38a:68b2:729 with SMTP id 5a478bee46e88-38b277cf83bmr18092477eec.25.1798247460400;
        Fri, 25 Dec 2026 17:11:00 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm18271061eec.7.2026.12.25.17.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:10:59 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v7 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Sat, 26 Dec 2026 03:10:53 +0200
Message-ID: <1798247453.9304-3-zeroxjacks@gmail.com>
In-Reply-To: <1798247453.2630-1-zeroxjacks@gmail.com>
References: <1798247453.2630-1-zeroxjacks@gmail.com>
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
index 3d703d6..37f463f 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -548,8 +548,17 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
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


