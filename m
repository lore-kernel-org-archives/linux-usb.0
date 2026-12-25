Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228706;
	b=M/P5VhrhX/GStP6RX1qoBPKtITBycmbpmSiTq0XFIIt/D2MoBFfmaKJT+Gnl4YCB3+5/
	 FjfUV4VC3D8LukBIjNyChBZuH66qM2FmAE6j/qRJzc1BaGZNqRK/4bMbF7DCMoHTFq0uW
	 ETuRmpAKzCFWIUb5lsFXWawh0Z/R/WY+TVrJ72ugxLMohhhfS1QeN7nNkH+t1PweunSjo
	 NxlL3z2Hbca+oI8Zv1WqWA3IWnQHcqH97cUWFhdqKR+Y4tBZFuGxNFOVppdQbk+r7HdXW
	 Bit+IKzVyLah7h3xbcAigrHWDlsQiD8caSh6enwigiL/vwtEZww9qm+FUo1odlka8lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=m1JHV4ph7qvDhyFD2zZSnA1ZycMrfQL/Qp0HII4msww=;
	b=zy5czER+gIHyBku3a3QhMEAzMqHpbJBZQD8YR/r3QNtEPT5R8VDptbWLgN5EWVRnIcv0
	 Yr5aRHU6sd0NM9ENKsiTmR+TWi01hnGhY3pouyKy33mezdaH0Rm8Cd+ZPvgXQWE1klUgN
	 0V/bHXDweHvV+aOudE7SbQcu7OsEa/8XAyeSqVZM0W5cOwtHf2BPn+MzYH4SFWdvVCl5W
	 DJbMhWSEd9wr/00aIKDoPSDL7Fb8Xo8C60jd9OoqoSWdI4PuqPx6sbS/pweNE5Zgzu+Ug
	 QwoNrtvCg+SdHFOG8hmsXCsAmXMjeQGoLfqPfEN1unZy9I+a9f0/ldR6YmqunXu0JiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nytc5rOx;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3291606A329
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 19:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3291606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nytc5rOx
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f23caebb97so2419508b3a.3
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 11:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228705; x=1798833505; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m1JHV4ph7qvDhyFD2zZSnA1ZycMrfQL/Qp0HII4msww=;
        b=nytc5rOxG96IgEa/PYxCj4Bv3Y2bICQjLArajh+hFTcBCeMY+xrwgdkjtKOxLja0ce
         /VYI4OegzEoCIoWJBUFYv/56olg58v1iQcu/8KCHmgYjIAsWwc0248wVDvAz0jWQfTJc
         7IhxTi+IT2AX3XnrmOmZWX7GERwfPQux61v+7fnaFE2NOuJ9t8z2y3qGAWq+oCwA6A6w
         me86UqHvUHrzeM6UgTNNvFpbTDi0n+CP99IEDMbWsW/UMSwOYSJdbYDbaRBxHtmaADp8
         /8y2vo6JK3/JreqFCT/0skMkRbSxTlThKqrzrPLHg6gLlmJJ1fd1HLVG/CzhoMdXoNDI
         FHHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228705; x=1798833505;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1JHV4ph7qvDhyFD2zZSnA1ZycMrfQL/Qp0HII4msww=;
        b=aaCoRvrf8C2SeyOPdCzwBcgruBk4qDNl9Upc/L7wsA0SnUlFHBrtU+BcgkjIkuJXqI
         nPWa82Y68v28CWZlfeIe16an6b+s54XswIOXv+6bRYMqHM3nsdfVLzDGKAhwhON+OFXA
         vZ4Kbo3qBfM5p4sN4TxeSXNmNcK7+owm3dcaBddaZVCp+5kmacEPCtX0FTfWItpd5rLl
         ln+wDw4kM2VpPMYTNi3LoPkSwQ0Ap6a3wJID1PGytpjlEj/d7MuXH5XYsilUPkiOTkfi
         o0+wf7FMGzF7fS/4cs26Xd+qO8NMHKbzq2uTsPA9AOAAYR8zG0Qsh6CaLQp1gUPLgTyO
         xKng==
X-Gm-Message-State: AB4q+uFoHnIvFtCy+66dIt7rdTt8TT5cRewafdhee8albjmpxWqgbInz
	o3D3jzF3rkVgG4iAD8taoUVm4nLhMWAk4rBaC5cR15ys+EhxJlLJLB0fm/JYkf0Vgf98Tgg=
X-Gm-Gg: AZFdTZcCYaITnwNZhmvDfwDtFqC07eTB2Jvc22Vw2sc7wjkyhGHG/GZBV11pwHsSTDX
	uSxw3s7FWF3TQ5d7QF+vSm0h5ZPtOLQy0Gx6y0aUxJUspYqDwH0BiiVirwwsWUu269UJ4PDhbiJ
	GSUkWylpp4lszLvCPuBoaHpRBgo7lHwxFOC4LFPVjfH46wcPmwfkEPizY2iuVHDQYuNx9x3xBXJ
	AgzWyEHduuandzYmnjVzqnLpLYR9/Ud3FyQ8MixN/FaRfhr+ukxAQzeSfDNKRtyycIuplmwWz7s
	pRJCpjL/zBugvawhxv2+Fk/3oxNP9ByYnntuAV3E3yXD+WEhExlzcBFNSM3zFjM+zqwnWSIHePk
	7aqWXFpAkaCf1TUHNKHsGp5wHTdLc9pgqvkMO9mSu6/0TSJg0TspkdPktkWEp9URK0qoqITXQap
	6+NvYJ3TjIpEvNyVCcsB2VVxCxXCeEKyH5fcnNRhHaLSPOsllPNBLyd4ZwCkz/nQB+ILxl7qyQP
	15MbU44/NT22zr+O9yBUllpjTWZ9MuXaZI22gNHGiGsSQy65cRukq0nAbT/47RdRzAYlAOcUqIj
	onbmlQ9hjVNIqsnbNDrmURUzOKGIOGRhSQXScwkYsZZ3ktc/KtzTthpJO/0WTeS/P8nuTLNk8Fw
	eEBz0mbm2cEri00rYButsSl9YiAszXL0=
X-Received: by 2002:a17:90b:3b8e:b0:3b9:7d36:bade with SMTP id 98e67ed59e1d1-3bbbaf8d676mr10285066a91.2.1798228705218;
        Fri, 25 Dec 2026 11:58:25 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-250-209-150.us-west-2.compute.amazonaws.com. [44.250.209.150])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987c5sm15061616b3a.6.2026.12.25.11.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:58:24 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v4 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Fri, 25 Dec 2026 21:58:19 +0200
Message-ID: <1798228699.1786-3-zeroxjacks@gmail.com>
In-Reply-To: <1798228699.3530-1-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com> <1798228699.3530-1-zeroxjacks@gmail.com>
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
index e0df46e..cad7b8c 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -547,8 +547,17 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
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


