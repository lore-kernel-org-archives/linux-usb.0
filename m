Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123240;
	b=vNBkEVQEBUI7AHtQ2OGdyA3ljxsLPgS9CE6U7f/fC1RHgIsWPRTj+3/SznNBptzLsiFO
	 w1kDbVPA+e2S92UNwAEiihFa420Vq4g70ZzKONrcI4XCOPWyDF2Tcc2a9kHPmxyyk1o8k
	 3h++yCPRiqXLs2BprvUm2CZwAWm5MbT3Zlv/ixQ+qo7JahwgJdQu0uFxk2oSGIdCvlshb
	 cG78PYlzd6bkYJ4oQIOyLYPT2oIONrk+Y9G+L9mJMIv4ih+3WaBnqipFfu/JvY11xe0dH
	 RwRSEIjtKTHt3Qh2GSIeL+MCUEqGgo+K08Ufd5GAMsXvaps721eBphnLynuiPjUv03Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+l7FA55oJ2egPFBJlMA8JKFLUqoCbrybkbcFwlLBisY=;
	b=zRcexy8ePTDqQzsCGrWQbykgvaVYLFIKT0f1mlnG7z+eykeEKNnLWj1+dqcPAIw9ZGb8
	 IZyE2TLmh1AUnjB1YWKZC9VPkSMoosMp//+/gHFHYmE7oD4+g5wVKrrnZIlWqSTrJFBS5
	 3EQ0PF17LjFqaIbX2tY//UgzW7IZU4dFYMEsWQbyp0gbQNPVPaFGpyIUtpKuokqczxQg2
	 3MylpKXOmem7F3TE4KdZNkEOnWEwDfLK5GymnMckJFkyLtvh0vT/Zzgd+xgIIW/szBnb9
	 rvmRf9S0iTFT39pFStFfjUEDLKZfk1vy9jE0ohF8jhl4uhf5/O8HFBQb/RSlCDcrukQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4QA5gRk;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E782606A31F
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 14:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E782606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4QA5gRk
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1cd844d8719so617747c88.1
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 06:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798123239; x=1798728039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l7FA55oJ2egPFBJlMA8JKFLUqoCbrybkbcFwlLBisY=;
        b=g4QA5gRkkwr90ux5abuAbWTDsTxKIjnj/qdl0jygQ7nmcDPyw7JXRUDVf5Vk+RXUEj
         xwE8LS1JgAvT3+aAWh31ajqtNAaUypL+OhepFtDLxY56/yH65sxJt9K9yude8SgLRWCX
         wbTy4tRl8Z1l+CNomUnJ0rLCzZZp9YjdXWX92aKzJrFq5oqhDQ8BgoE9q+GXjc1+s2DZ
         Fx6JPn/lQzFbYKvbIf+XL0NeDKSIga+cfgqw6Iu1wZoDKyx+QAC7XN1VyUwuZKtRz8lX
         4uwjkFhHk95wrpxy3S0/qzegMYV5pEXCxVd8uigryDhNH54lk02EYoB0F3p+hvSh7M/v
         UebA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798123239; x=1798728039;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+l7FA55oJ2egPFBJlMA8JKFLUqoCbrybkbcFwlLBisY=;
        b=SN88m1R3bRYBm6u/3O1Xk088Ol3nZvtUDeIQlu5vUJ0CeaamG3X4B+arJW0I7x9JjB
         k9y+iw+Em4P9o5ocubaB78bdktKszJAY+lUS601jGxu7OdgW32PHmdM3aFZjBlyYz2rw
         FfjhTLFr/2SjXEPfh1FkIcKnixQgNzcAX+l41mAH+UK6hv483sILX1EQT7woOrQcCHq0
         sjoHKQxYyh3UTZjHGTjR12k97G6UTkTnWsd2E0JfNRtT9ZJS3Pkpo2ysMShT6iULifFY
         Xe5yx3pKyubj3f3WKI7RUIgzDJ3g//+Ylo1MulFQ/zKeTSFkduInPiaEPFcXdAdiWZjG
         GiZA==
X-Gm-Message-State: AB4q+uG9Q/yVOi7xi+JNtsdIFqbdjUbN670hzDvnPVUu5HpnrQyCHaJN
	TX5CoWxYGZh34SQG7HWAdimBhNmFENrILLbUlI1yzvKPZt0PKTD0HAI=
X-Gm-Gg: AZFdTZdEyqSGdlLhBUmnAjQpVuFkyxykTaXgx8dzv/dCNkYPoy/ZJcpP1Wg1tNyB6so
	WhrGIXvYDDKCUVA+ng1o19LNqA/kAYAa5QP7ycPHi6U84t/5FaS5TJsmPvYtfibsWAl+BXaGraA
	dcgR5q2PEGwLkKjmXt5UA+troXZo2X6abrHieui6syogpZ1t3aqvgIocDQcoSEQn4bc0Tt+iOPy
	KwMgYzhSck1Mc5NIecLw42s8NDDoX9OALTj0w6SRWmy8FqGkZYqr+lrCsTGkn9G0sqfZlSEmKsl
	l117+iSGgb1v4Mqgh2s+QU+uieDI6OzcHS6ZRlCkkJ7f4gw3xAnJfGLbLFAScYeerkvHdIhecsH
	5A4dWHhwGLmEbC/QYHyA3uqVFuEN+mg3d2OFx0gZ5JowlXEDxvpKb78v1o958UCM8bxCxWedhGX
	tHzQfulGeOcsRGVRhEz8DoYWXICUng2rP5+xLrShC9j+5NxHCK55OfqalG8hWm8x22+TEuh3M2u
	Yb4wp9GUFWLDtadMk+vh3W1H61yBKG0l5HxjSnSUWnboYONTC6GGf51dqKJ/uk5vV5k75TUJklM
	09BzpON24P5cXYmlDGPlJHBcXODQgT/V5mirNhl4c7TiYJ8Ni0fhS4GLmKtH
X-Received: by 2002:a05:701a:cc9b:10b0:1b5:c7ab:b57 with SMTP id a92af1059eb24-1c9b6885de6mr8940977c88.17.1798123238416;
        Thu, 24 Dec 2026 06:40:38 -0800 (PST)
Received: from localhost.localdomain ([144.90.86.124])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm49401498c88.13.2026.12.24.06.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:40:38 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_printer: return the request to the free list on disable
Date: Thu, 24 Dec 2026 16:40:37 +0200
Message-Id: <20261224144037.1312-1-zeroxjacks@gmail.com>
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

printer_write() removes a request from dev->tx_reqs, drops dev->lock,
and copies data to it. If the interface goes away during the copy,
printer_reset_interface() sets dev->interface to -1 and the writer
jumps to out_disabled. The request is then on neither tx_reqs nor
tx_reqs_active, so no completion can reach it and
printer_func_unbind() frees only requests it finds on a list.

After q_len such losses, tx_reqs is empty and later blocking writes
cannot obtain a request. Reinsert the request into tx_reqs in the
disabled-interface branch before returning -ENODEV.

The disabled state is set by printer_func_disable() and by
set_interface() from printer_func_set_alt() during alt-setting
changes. A soft reset is separate: printer_soft_reset() sets
reset_printer, which the earlier check handles by returning the
request.

This change only covers the disabled-interface branch.
printer_func_unbind() does not take dev->lock or lock_printer_io while
draining tx_reqs, so an in-flight writer can reinsert its request after
the sweep; that interleaving can still leak the request. An open file
keeps dev alive with its kref until release, so this window does not
free dev under the writer.

Testing used commit 36727e33dc6a ("myri10ge: fix arm64 build error")
with KASAN and DEBUG_LIST on dummy_hcd. A 20 ms delay injected between
20 ms delay injected between the copy and lock reacquisition produced
10 abandoned requests without the change. With it, the requeue branch
ran 245 times, every request returned, and writes kept completing. The
unbind interleaving was not tested, and no physical UDC was tested.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

---

When printer_write() loses the interface during user-copy, the request
has left tx_reqs but has not entered tx_reqs_active. This change
requeues it when the writer sees dev->interface < 0. The targeted
KASAN/DEBUG_LIST dummy_hcd test found 10 abandoned requests unpatched
and returned 245 in patched runs. The unbind sweep remains outside this
fix, and no physical UDC test was run.

 drivers/usb/gadget/function/f_printer.c | 4 +++-
 3 insertions(+), 1 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 10eeeed..7981d9e 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -684,8 +684,10 @@
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
+		if (dev->interface < 0) {
+			list_add(&req->list, &dev->tx_reqs);
 			goto out_disabled;
+		}
 
 		list_add(&req->list, &dev->tx_reqs_active);
 
-- 
2.34.1
