Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308653;
	b=m1FBhXOE9f7C5BhbH3zxQHFbY9qdzJLtS14MkNVBnWoBA/mi2tCS/v2PHlOkpUC2wGzz
	 h9AHYJP6T55+Tw+U4lfGCiJtXgkckLIy5GqS+M83yagym9/UgXzOPVgqgdO1qjKI/HibR
	 pJvo9bSwMzm2sliZ3+zkUSbb0IOfW+/vU6UjG5BeWEIImgWeobhY4CMuRDXouWcSFN8lO
	 YC2eMq18YSpCLkVJyFOJ9DCglUjFejYm7DcozLpPR4Yvr8kqY+NMi7heH5qJXjHmrFh/e
	 es4mQ9nzDRd0A/H/9GdLJ+Iol906xwa6L8D815PrVkgY11DGvMH3wOj80hu/K75i3mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I+rvkVJ5MwYGMz2KOyuQNtrRJSl8Y0V4srA5Ke1P7Vs=;
	b=PKdDr5m6EnF/andddQO8aIsSCdYGtUPojQA65Cy9MK+IHlnEM0E2sH0ISj6VJ4m/Dmoc
	 jAvVquv8iOuJiBStTIRSWsdv2Om+/UNgNRqJbA+3t8hGcgGkBYIjw7KhbEDpD+W0nmGKc
	 BaS1697XpQ+z/HE1hziyzKGQ2FTxw8lDPVyy9wUIfTX0nCYgup4Us0+N44/o07wSfAyNl
	 lWvhs8+LZPjscIp4dFK9mJlIp6v68igfD7HUJUrZ+/vQ2qfpz+m8M+rmYafBP9Tsy40gw
	 ZkBn7feSMg+8DgTE5c/F5lbVttShtwH7/jX/thcrkyASN5DscM6trrn7Gb49f0O4JyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaJeNEbb;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6DB606A32D
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 18:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A6DB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaJeNEbb
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so17657895ad.1
        for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 10:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308652; x=1798913452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I+rvkVJ5MwYGMz2KOyuQNtrRJSl8Y0V4srA5Ke1P7Vs=;
        b=SaJeNEbbhusz7qqZQPnFbCO0HD5J45nN0lRyd2R0LRUL/xXaal6HF2Y3f7ZXP0MoDp
         TGRfLFNKSK496LeAD0EY0crfehnBF22XPBnbCeSJwMKG3k5SBlAV4TI3S6zdVuQc74M/
         NEL2ghvSPhMeeqXml82tsC3g+LQCmPUbxLAUqTqz4BrO70BA8fHvjKiCi1MhiPFwrJof
         570lHjH9MMuy62yfI4zrVrn0LdOsGfKA0DrbDq9Yk5oEOCcPBUe+8fuTYZ26l7BNIOpw
         6P2y6WseSbCunO25fJ1hO5WQR8WIikcWe/9MVFyh0l6834iuSjv8JHGYlAgceS0/7UAP
         LXnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308652; x=1798913452;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I+rvkVJ5MwYGMz2KOyuQNtrRJSl8Y0V4srA5Ke1P7Vs=;
        b=paDr1Jn4x4EZ94bQDwjWfvxTAGm0atZApvqFTsUF1OkKo3C4E+hKib8Lbbl+AGHS0/
         LgvUWjTzu+aSGoCbPlodVsWsvWYp/CoMoJw1k52lr/XoiMwt7il94tqUMVJyHq410CSk
         en2SXDFW37NClexOJZeTZOO56fuv9M6AKiqt/G27jaJusC6BnT3oAtOeox7haH35T0cG
         ZKhFHnn8HeuOD9iKYPSrac2mvOfo1nj5BLSk1wdaMZCpuJy0tyjFeG0zfGXWilUe9GVy
         byR9neOxWlmLe04DV/KL4hCwlRGA9ajBw/xo7Vqa9oaBZgifjIbdpKybfZVpWzgPPHmc
         AnCA==
X-Gm-Message-State: AB4q+uGMJ6Nd2B7XVDjF7ARtkrq4ZBvfmzfjtUXk/2FThRv4Uvmk8IeN
	KrOIvo4KRxK1+jxmXZHJojkkN6ap/H86dj4adcvm3xwdkBMhDRxOs7k=
X-Gm-Gg: AZFdTZdU+L1HPvKiXEwGvwjLb/aUND5D2DySenvAAUWdwPt3dunNuk9rRs41JKiVv2W
	AiAz8ZpHaHr7R84/AXueplU1//lQqhvmK2KZ04y0+9cDMtrt9tWegQSXfv4YhAodUC5Ri8E8JHn
	0muXduHrPYYwNleCv3Ok3g4Nw/zSoqTJt51ST3z1VcBDcPsf4fLSQku2gxnrmQYNVxIYMGHqWHF
	2WYaa5xl0eBSnDErOmAI8a4+6B/nt7N/5sJh4qNqxw1XSM7d6HH22oPPcdkprIiw0DlMy5NUSkd
	oBIGBKa+ExH9uUT0u6ZwSLRUKtDtDTABehDX0Eh1U8FjikttFCh/eZNHT4vogQyNWVS/UgpviRA
	kopDtFKpl6KPRxkAOAj/JGmdrSCMLjlxt7foZBNVtybBlRGS5v/VXN/yImYvmmChROJ7zTnY6QD
	uvYYqhLPVvDB2/G89NSmRFyZan4VHP/jcnvuHoRrlqB55D8eKjjwqe18DTOILF61fjWc6C5IO81
	622dXHTDaoc3nK9ZQikkkD4jjTmHdcLSkpYAmp45647uRt6a28eN53BrGwtg50nJoylcCwm3O0U
	YliZyd6aX5WXZRac0A3eeXCelMnxeLrGnMzDnSNTwhWd+qF3oP8/q5jyTVxnMJGcOHumgtqtRJM
	LLLEq6z7KvWTYU8hoDf0MQtXo9kVdesc=
X-Received: by 2002:a17:902:e74d:b0:2f5:a1a0:2b42 with SMTP id d9443c01a7336-2f76588b4a2mr106504795ad.11.1798308652441;
        Sat, 26 Dec 2026 10:10:52 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-249-160-205.us-west-2.compute.amazonaws.com. [44.249.160.205])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm121701815ad.74.2026.12.26.10.10.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:10:52 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v9 3/4] usb: gadget: f_printer: clear the receive request that unbind frees
Date: Sat, 26 Dec 2026 20:10:50 +0200
Message-ID: <1798308650.2084-3@gmail.com>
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
index e80f6cf..d7059ef 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1566,7 +1566,7 @@ static void printer_func_unbind(struct usb_configuration *c,
 		struct usb_function *f)
 {
 	struct printer_dev	*dev;
-	struct usb_request	*req, *next;
+	struct usb_request	*cur, *req, *next;
 	unsigned long		flags;
 	LIST_HEAD(tx_reqs);
 	LIST_HEAD(rx_reqs);
@@ -1615,6 +1615,10 @@ static void printer_func_unbind(struct usb_configuration *c,
 	list_splice_init(&dev->tx_reqs, &tx_reqs);
 	list_splice_init(&dev->rx_reqs, &rx_reqs);
 	list_splice_init(&dev->rx_buffers, &rx_reqs);
+	cur = dev->current_rx_req;
+	dev->current_rx_req = NULL;
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	list_for_each_entry_safe(req, next, &tx_reqs, list) {
@@ -1622,8 +1626,8 @@ static void printer_func_unbind(struct usb_configuration *c,
 		printer_req_free(dev->in_ep, req);
 	}
 
-	if (dev->current_rx_req != NULL)
-		printer_req_free(dev->out_ep, dev->current_rx_req);
+	if (cur)
+		printer_req_free(dev->out_ep, cur);
 
 	list_for_each_entry_safe(req, next, &rx_reqs, list) {
 		list_del(&req->list);

Runtime, the v7 run and the v9 repeat.  Base usb-next 190437dbf86e, x86_64,
gcc 11.4.0, defconfig plus USB_GADGET, USB_CONFIGFS, USB_F_PRINTER,
USB_CONFIGFS_F_PRINTER, USB_DUMMY_HCD, KASAN, SMP, USERFAULTFD, SLUB_DEBUG,
MAGIC_SYSRQ and DETECT_HUNG_TASK, with CONFIG_DEBUG_INFO_NONE and
CONFIG_KASAN_OUTLINE so that the image links on the build host; the kernel is
not built with DWARF, so a report from it is symbolised from kallsyms.  Guest
under QEMU, dummy_hcd with a configfs gadget and usblp bound to the host side.

The run quoted above was made on the v7 text.  The receive-side sequence was
repeated on the v9 text: copy stalled with the request held, interface taken
down by the unbind during the copy, reader returned -ENODEV, unbind completed
in 227 ms, three rebind cycles completed, no KASAN, no BUG, no WARNING.  That
is the sequence in which this patch's stale current_rx_req would be taken by
the first read after the rebind; the run does not show the use-after-free
itself, because the fix is in place, and the receive-side sequence was not
run on the base.
