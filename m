Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246585;
	b=UoidGfbAkC3Jn/az/ESWKpaMVKd9a7zjTqm98WzJEHLjaz5t2UaQawV+qxOLX78VrKsk
	 avtUQokQFphWFSdHcalSvXrWqesb8Ubl3zkkbL1qiNOpuvI8bB2K6NxCK+qJd/LS2iTVW
	 5Giwg7o/5jO3EzhosS8VMpxq6UWDQAudFo0E/CLEYWknR4/2pGljRuf3D59kJwTxbLkLh
	 LH9/IgohOVbg2Pbe4bebVjBR3zVHKxJpm67qvkxJQxmhTnjde72tguWIsgb5zzOqgN66T
	 cqtXcesM4bqJYFs7atAjzGJuV+WHu0CkC07aiOpuxvCaCuAbrPNsG+rhFkKuC4KjYfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x+gNNitVOOD5mwabJMppsihJvsvQoCU5Mp01Xz1zZLs=;
	b=5B+RlfEc2vRDmoCCKkPfU388VhuT6cqEgougKnY+/iD96p8zTdCM2m0Lluy+9a611O+I
	 p+hf9FDvmQKWnHeTk2on6UfDLL4awkYiX7VuXCeXf+5lUUphjJJBA3agPAMRzyuISdD/x
	 xpCyGG5RNcsUmZPkWK5jJw7SAaX09goJ9zouCs7PwHGfHHxnGoHnEBnVrQoCog5lW6Cpb
	 0mBaSbzHKj41Wahrb6v4ojBorY0SBS/LWShqXMGVMgaJvGuQq7qxA3UQDcgCl2bGi7h5R
	 uquFqrrdqBOR3ch9zhT+a2FU+21aVs6y/IHApGLnOx98hzt/EYMNMiW1I1Ou481LSlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdWFJEEr;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2EB606A31F
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 00:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdWFJEEr
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5973030eec.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 16:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798246584; x=1798851384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x+gNNitVOOD5mwabJMppsihJvsvQoCU5Mp01Xz1zZLs=;
        b=fdWFJEErtCaD5lEwRd8pDZPeR6N2mpsl4GsyQakmjrUl0xE/OJ2v/qsMb3ZPTbPy/s
         /tdr9+t3p5SkTDp5FXqxZq6RvvXGKB807UyskjqeI1/FOb3zDTy1/xv4xhGd4nMHyxYG
         nubGhfzIsEg31ZXvehh6vM/kCeIXecthnxfSssdiPysDThx4y6jipmpvDtZTIQQ9qW1z
         ljJN5j8w8DIBbN0fHXxtvNabnm+NZFT7lok8+oKUhV5zo4y6FA8607lf8IL/8h93CHu7
         Zlws3chxnh7hb++f47qXopHmeApE4eHv7m8EugGaLJ5S0uxDMj8L6dufKa9QEZOkvT4O
         nzRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798246584; x=1798851384;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+gNNitVOOD5mwabJMppsihJvsvQoCU5Mp01Xz1zZLs=;
        b=w6/FIQSuS4YoeAPNAczlSBiioJ9T9OLR5aAlh4A2VvDGHL86awAIgIOlNsUFHmMObY
         J5hRFCMrY3xAxWeI2hmiazWMnJICdxJ6420RKgY9qpH5E18db6tRiKXHPdm3Rr2iJeO+
         QAGBjUjzf1qThktP6r2DZ23I5wy1GFN+tFXoAOGF9X9dZ9cfpaaGwBfGLawF3n50CEMJ
         qRNqtAkeQOszO5/LOhMyjjh8qpRWdpgg761TBG2s9lC2MTVDj296NxCgnd2QaqPGiR/D
         rQj6a1w0ny1WNi61ZXztMibojJgwOwbfZMRer/epxVi1AUr1K1KOYuuN25LXWOP8g2vn
         HZMA==
X-Gm-Message-State: AB4q+uG0kPmoWtAYwWiaeslDobXpGFgkIWkeWqP4qgK+SE3nQgEM8fj1
	wm/BIuZZQKFgNU0+psSS8MN1CCYZRhmsXbEoNeq79LjMjG0LiTZiqnc=
X-Gm-Gg: AZFdTZc6jay7Wa2TdQYjsULItKzpDRvKPs3pmnqdssQna5gJmL87YOWtdmy+irUmjo/
	aDvRbYu39WnckLzmyXEZ3dbJQKilCEDHwfpqjrxpRAF637X1cJNcwf4Y4bK0hGQtfdkblAsLXu+
	jezsM4Hq2he/bIyI3gErRJLC1GMjfqrm3tTrBp6GW0B6gu6PG04nwAc8D7ad+MFENH85VRnSW6R
	v24aSKZa7JS/sFWSoPPFBqUbP5B8RRiNPtVgi033yy7Zp/h5gg/UtanpCoS4n8r3S/j3p78kVRU
	oiA0f9xGsKl38AKmpvrAx3axCNDQjmt4OneWuqH536dPPmWFshBCWnT1sXgx/pJWx/vUB46xZa7
	6Vom1lJsVJiu89h6Xnjuz0K22cwwuBRKjoFaxEE5OnZ2Boxl5+5IcdN5RQqCowwh3fsEse58JyU
	JpffK9VnAqk6RfYiwtWyKoFxtaWu2q9D48KU2oDu16G+PJPQtzzfzfMVt+x9bpPubqKDL9cuksb
	sQ7jsUJDDoSCJ25A5oyKlXy0NehiJiNWPtQQTGN3PKFPgzeakS60tXgRLxJVmQWAoxZHNAhTVOy
	pLY8fYNHKcJUHhOTEsf/IBeTcitflyo6yZ15D53+LoPY02OkJ0QFiWoIgdyPqsb11aY=
X-Received: by 2002:a05:693c:37ca:b0:38a:91d3:194d with SMTP id 5a478bee46e88-38b2785a78dmr19261444eec.9.1798246583627;
        Fri, 25 Dec 2026 16:56:23 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm41495833eec.3.2026.12.25.16.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:56:23 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v6 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Sat, 26 Dec 2026 02:56:16 +0200
Message-ID: <1798246576.2017-3-zeroxjacks@gmail.com>
In-Reply-To: <1798246576.2665-1-zeroxjacks@gmail.com>
References: <1798246576.2665-1-zeroxjacks@gmail.com>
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
index 4dabd29..f24b132 100644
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


