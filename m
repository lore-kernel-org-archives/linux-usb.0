Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284056;
	b=XDpqA94jN8bWuXyTv0wXnib/tuInnTXunXPXf2Jxj33hsvt25zfoVO6MQRLRESie3NIV
	 zGQlA9eKgRAnhXnf53rmcZIm2nnU0Hv34kkosr/FNc1r1VC0w9m89JJd0iaPXK5iKMZ9k
	 VgYsgIonFVwZYPdUBSJnTNGU6ENn0Hs3fGC3TM0Vmszf18Rbz3+Ke/izZqOHw+PMPLX9K
	 kgvHkBO6hKpJ3S96Yhg29n9FT6Y5Av/+U7eIIfxriLkNvxwU/Z3ftL3+O0ceVyUIRGSsJ
	 5z+lmPO58NTs0cwwETKgMZAqCa4JAEO1l2/1+XDrDMOx/lE4+rBeyMGg5y95qhqk/mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tfjw6jQfg4kRJ8SsjErclRF3tFkAJRWS7oDKbYjKBhA=;
	b=WhbAtJV7nqgD5q4Kf7o+950Ma1QQ8bASJTcFjZXOoQMog6vOfHBRgMeEYlVNnuMpMrTe
	 OsHRGduLEgNdoA3lkPBy8yboik1fiX2jXdpV9N9ErSkKj7nv5+wN9zC8JZIEc1NB9iAPz
	 GW/YhGDhki9nsStBcGwTScAt6OrpKbzEZYYf88z7nROT2lAio3QP7/E1yJKgazcQbCcmp
	 VBrTCAqcBZBuXnm0gSqQDOMT7bK9bC/63EG9XwiqRjfIbHxa57LTaQu3auSLKU07HesQi
	 LkOQyrhDY7VauRxk6ksSjyBrGSM+QfF/3YcKlYeitpsR7oPX3woEbwBngX5m83qj5dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7Aaaspx;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B09B606A31F
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 11:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B09B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7Aaaspx
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1c00498b978so2132156c88.0
        for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 03:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284055; x=1798888855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tfjw6jQfg4kRJ8SsjErclRF3tFkAJRWS7oDKbYjKBhA=;
        b=G7AaaspxlOjbY3E6Na0CPtQ0NuAGhJFxxrToc1wH4iPi6n/dznDZBqlC2MF//T0C1n
         40G6C0/t9qChqXtqNCU4YrRsW0WypLLq1gzdAgdBXkNkqCL79ghMkBRVz2ZvDI9ErGPR
         WiiCW/hvy7ofg/QaSFdlw2wTMRyCQ00Yn69o9kRSroHAHBpS5pfKmWxEyap+t09SVSmG
         FLl/2P4V01uwdFi24abdfQC2GSqDI/DhawPb5gYJH/0DaQyG6pUegWFWpOgLJpYq6j28
         E42soKjZYr1vQrsmV0v93H+UtoLx8kW3V1DAqHhEPN3waFPo4Q7krkMe4fap1Bv5ljo8
         hzJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284055; x=1798888855;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tfjw6jQfg4kRJ8SsjErclRF3tFkAJRWS7oDKbYjKBhA=;
        b=xaBGKw3eazs/Tzz7mb3mr1NY6IhgNCYADasQ2m3CKfo5JfhbOC8Db89ASRuOV2S8c+
         H+XQ2k/IvhAo7FLZSASNLfA/7+xxJ0LuFDpqxsHb3u7kkvLMXk1JfUd83EYEPEHCK9JH
         A34UmZvplFo5F0oJhjMWgH5hUExKezXeS+RBXLd0wm0jhmzisG6gYCKJ0KTGLJ/5HFA5
         1d0PJamhTRnWjVFoWaKk2hPhYhgl4ivr4V4Srigr4Wljd6Lzp+UtuvVBpV9Z0+l7DMHl
         /36enQJCN+tsj9r8VRuVYd+H+/hm4Z6aGn5HabmSYxZh92kUunWPcb5o/7D3e3sdweNo
         XdcQ==
X-Gm-Message-State: AB4q+uHaOi/82LtpszpjWL7JUjApJeWhRcIkrfhjZRMgoMiKnLRWcLy7
	RuWR0cVkFm/wcf5N2VD3p9DyZYpjxAQjEqitUDP7H6YZTStv2PTvZyQ=
X-Gm-Gg: AZFdTZcaTE9ADn4IsQRgFedhQ4WQAQzVekn3XiZi3ypGpntqIYzAmFR4wvYLpbN5Nf6
	fwBbMfSk9SvXgLCENg2Ud3X0t+vdykxMqXZ13YFRguDJt3AEA1QF+wcfgc6BHX78gwsB43Qjreo
	y6IGAzJx+4omgreTtTCD8Um8seq1DLQC08GdjxeFPGafoHXxk0Liab89G0T8hEZ4HuAt/efD6Lt
	46Lk21vatm791e+Wa7KEVk3t77SGKIcW/VAdoPvjuwYbg1NA4x9oQnP5STTpzt1zJDUaUpwKgl1
	Os059BmtaAtjkHJ+W7nlLH2V6J+ckpvfuU1FCYQOulw54BmejKghXa1ydrjind8E1CZOdxcsx5W
	t5XYTcPQJEA+C/doUjzzQpkZprp01zci/RkGSOm0GehUeMDrEnDbeK0DIRMf2Yf/75IRP4c8utL
	KBD1hL4h7DcpAaAjUBsFLPZZPLizwewHTLFsV0ek3gE4lvnKmeFfGMCbjR974WYo9/MYKwBBIek
	tChjmqBab0Od3X3CvePbBtPeLL62jPmboT4qahTF47VVdVsB9yfYFXH11OH6Rh3Pc2mkoaJUiav
	VXmE4XgYecLMGFOFMmFM5sz8fmGqmueTmD+TiN3T8tlXEA==
X-Received: by 2002:a05:701b:4582:20b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1c9bbc5bb1emr13222946c88.13.1798284055177;
        Sat, 26 Dec 2026 03:20:55 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm64267788c88.12.2026.12.26.03.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:20:54 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v8 3/4] usb: gadget: f_printer: clear the receive request that unbind frees
Date: Sat, 26 Dec 2026 13:20:44 +0200
Message-ID: <1798284044.7463-4-zeroxjacks@gmail.com>
In-Reply-To: <1798284044.7704-1-zeroxjacks@gmail.com>
References: <1798284044.7704-1-zeroxjacks@gmail.com>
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

printer_func_unbind() frees dev->current_rx_req but leaves the pointer,
dev->current_rx_bytes and dev->current_rx_buf in the printer_dev, and
configfs keeps that structure across an unbind for the next bind.  A
read that stops with data left in the buffer, on a short copy or at the
end of the loop, leaves all three set, so the first read after a rebind
takes the freed request and the stale count, finds data that no longer
exists, and copies to userspace from the freed buffer before adding the
freed request to rx_reqs.

Clear all three where the request is freed, under dev->lock as
printer_read() reads them.

The three fields and the free that does not clear them came in with the
driver itself, and moved into this file unchanged when the function was
factored out.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

Note for review: the receive side is where the use-after-free is shown.
With usblp on the host side and the gadget bound, a priming O_NONBLOCK
read on /dev/g_printer0 returns -EAGAIN, which is needed because
setup_rx_reqs() only runs from printer_read() and printer_poll(); the
host then writes 256 bytes, and the gadget reads 64 of them, which leaves
current_rx_req set with data still pending.  Unbinding the UDC frees that
request in printer_func_unbind().  Rebinding and reading again, on the
same kernel without the series, gives a KASAN slab-use-after-free in
_copy_to_user() from printer_read+0x387, with the object allocated by
printer_req_alloc() from printer_func_bind() and freed by kfree() from
printer_func_unbind().  With the series the same sequence is clean, with
no KASAN, no BUG and no WARNING, and the read after the rebind returns
-EAGAIN.

That run had all four patches applied, not this one on its own, because
this patch depends on the unbind rewrite in patch 1.  It is the only patch
that touches current_rx_req, current_rx_bytes and current_rx_buf, so the
result is attributable to it, but the run does not isolate it.


diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 8febe73..5278cc5 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1541,7 +1541,7 @@ static void printer_func_unbind(struct usb_configuration *c,
 		struct usb_function *f)
 {
 	struct printer_dev	*dev;
-	struct usb_request	*req, *next;
+	struct usb_request	*cur, *req, *next;
 	unsigned long		flags;
 	LIST_HEAD(tx_reqs);
 	LIST_HEAD(rx_reqs);
@@ -1581,6 +1581,10 @@ static void printer_func_unbind(struct usb_configuration *c,
 	list_splice_init(&dev->tx_reqs, &tx_reqs);
 	list_splice_init(&dev->rx_reqs, &rx_reqs);
 	list_splice_init(&dev->rx_buffers, &rx_reqs);
+	cur = dev->current_rx_req;
+	dev->current_rx_req = NULL;
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	list_for_each_entry_safe(req, next, &tx_reqs, list) {
@@ -1588,8 +1592,8 @@ static void printer_func_unbind(struct usb_configuration *c,
 		printer_req_free(dev->in_ep, req);
 	}
 
-	if (dev->current_rx_req != NULL)
-		printer_req_free(dev->out_ep, dev->current_rx_req);
+	if (cur)
+		printer_req_free(dev->out_ep, cur);
 
 	list_for_each_entry_safe(req, next, &rx_reqs, list) {
 		list_del(&req->list);
-- 
2.34.1


