Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247464;
	b=xinX69zA+5z5KgenX0AqJ1VUw83xp8pR5UfMtF3C7S9R62GkfH3D3g2jt6Ei3A92Qck1
	 pOUIpgzw3B3PZAY/6F2vt8lpZqwmFugoQezc5Fl2ZlqYbZRyE3445DEDryJzq+ipzQn9I
	 QTdd37yjvuzlWMI3FPsdDXwnaYnCKa40AFZ0U6s3Y5c9AMiXsoOfFFU+qhuYkfxclypPV
	 7tPU4HiaWT0Vb6830kAL7jebrlyRkCJbRo9nDmgdFqodewH5GFJvdOxCdgaQkXj7FDBIs
	 9mGNTGcQgyc+vIhw58tEJVju319mWadC/+NaTKuu1dX/NAzh61g6phEj45uOxkHUhoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aT2myUavfRg0bfujuzjEi+jGxVly5+DSkcvLddbx9OM=;
	b=VuMj7n3Mque0hEkGlxMLC2F9mCPPjuTxKSa8QvmmIbCtsak9/p8h1MqcjvfktLaIURyz
	 1zK/00EsWdhrRAyjlGtos2vf3GgqqMcEp+unJO3dwXXJ6a3FA0+tIW71ObyVwCtt6HW1w
	 B1KmnXTsTvp5UxZFWmtyHBJKHzT1RDzwjJ1a/tR1GBE++fOHRKCySjuJVPZ3fvyL1ZYiw
	 09cCB1oC0xSr+UlCeoBlVuQPeMTSzUUBdZQureFkeJTnqSMpIISITPoQpQ5FUS6ciXdjd
	 XCKXsRZsJfEbnP7vNKi/cTDDq486fCe3xQGagAU/4S8hRCHJBVqF+KZQbzqwFqbi77g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecyXiypy;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFDC606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 01:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AFDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecyXiypy
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so5478654eec.1
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 17:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798247463; x=1798852263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aT2myUavfRg0bfujuzjEi+jGxVly5+DSkcvLddbx9OM=;
        b=ecyXiypyHBEZqwS0aRB5MvjVoCj/m1MqayMHLwDQSvxeSb+MMSDLrCNEq0umYSoejs
         qzCXrlP50Xj58j8/C/06BG9tFBtWgMT3Ru9qOUOmQ9DffmI6EDIXxQytdKNPKv5hDe2J
         uFGZdFU9NZMRnZbq8Pnc3fhAiHMTAoieIElAZiYMXEWDxsRREwyDI6VkUGaPeWqSQiOL
         mwcU7VbZvQ7goxr1Rso2xQZoVCoU6B0yBXYH25vI/xAWgNiaPK0VMe3dEWBAGB6vM/2k
         xZdS599uPp/G8xoVgpRuJNXBdkkT0zOwPsGDCz7vC02bnU9hvf1nQyj2JfctlRnMQrqT
         NeZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798247463; x=1798852263;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aT2myUavfRg0bfujuzjEi+jGxVly5+DSkcvLddbx9OM=;
        b=m2dY2GzVCIiNyxqHIdSIkQRzyaLv7cUQwGOIARe2urjrYhSgigz1RAR3HDuEpL8blj
         gw4ZGA1LnvfBRMtwTXPalwKPQBay+AomchwdGF4JO2vjTBLJtdldJRrCg8vsD2qGs7C5
         Is25BwYEp+pwVyDQPj8AnPf20k/mJC8h8CMJ8OeSTAxWRxfj9+SxSrJNaugI35aOxztn
         ngr0xZdqDKSNZaYAMb7VH4Jy0q90dgkP0IiapnjOnwB6txgW+0t88DkgykntmSac7LrJ
         pulg2wfdZdXlIlUR+bKzjPA+VAmKDJ5P2Ad1YZH1aeeZaJOqm1Qf0uH0SMVuNNA2xTWP
         Nb3Q==
X-Gm-Message-State: AB4q+uHTmAw5Mb8aB9LRCydQZDCmKIMh7rHWmAPuxz3MzDJor+VfNtfo
	Hy7k/rwFrpx1YhP+1SPa4qN4NpMkpoSeuAGcGU826Wl9gNQPEoBN6rc=
X-Gm-Gg: AZFdTZdSn6TgGyXFpwdcUaqVK/zjnlu6J2pBLf9h54aMCAQ0MEPOmPCqFhLnR69SIKM
	ZXkhwc46fJjWfoj4EQU45PBr/TUCFH7IlrqDwo7XIGW003JZ3bv6HWEpMn4+DHrAIWjJOiT2ad7
	lE4Tgky4/88FcCgb7QpsHC05gOhbQaeu3vhJN8TVlaekBo1iap616a1RFTfponNSi80JEGJk2K1
	Z1csYBbpE4YZpq5Po0FOsEVd9DWyqLSi7MlzzL+a2OrEUR9OjI2s+GgcPLwIajNFbexX7MnRr/d
	bs0fr/qn2wk7AybjmgYjTig8ReX0Ahp0LCjE/1LxIfCYB9AnSRf2tO6n6yiWkrtDWn2T9JWXUmL
	q4aOkTkffDiwneCRLNGmzOuSLycmG3vj76PzhcwUiwje9ZEMsHusO76wTdHQOxHwHpMW4MPh78V
	5dh15tjaeAESS2PfBwH8yI8Fr3GHTlEDdhdgWt7BdFU2Yq3B4ufhP8t49521crkmJWjRDPNgJs8
	EY2ih/74AxhWE6QUOl6X8dKaFZOndxofcUOAqipI4B9KsbDw2iE7DgraVIOgitYzwqv5+68DyJ4
	SXz7yD2ZFXyIQT5lptL0gO5H5XWXWCN+whDKeLxEaumJwQ==
X-Received: by 2002:a05:7300:80c2:b0:38d:1580:d24c with SMTP id 5a478bee46e88-38d15813734mr13024338eec.21.1798247463350;
        Fri, 25 Dec 2026 17:11:03 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm12691753eec.9.2026.12.25.17.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:11:03 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v7 3/4] usb: gadget: f_printer: clear the receive request that unbind frees
Date: Sat, 26 Dec 2026 03:10:53 +0200
Message-ID: <1798247453.5810-4-zeroxjacks@gmail.com>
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
index 37f463f..defcff3 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1510,7 +1510,7 @@ static void printer_func_unbind(struct usb_configuration *c,
 		struct usb_function *f)
 {
 	struct printer_dev	*dev;
-	struct usb_request	*req, *next;
+	struct usb_request	*cur, *req, *next;
 	unsigned long		flags;
 	LIST_HEAD(tx_reqs);
 	LIST_HEAD(rx_reqs);
@@ -1560,6 +1560,10 @@ static void printer_func_unbind(struct usb_configuration *c,
 	list_splice_init(&dev->tx_reqs, &tx_reqs);
 	list_splice_init(&dev->rx_reqs, &rx_reqs);
 	list_splice_init(&dev->rx_buffers, &rx_reqs);
+	cur = dev->current_rx_req;
+	dev->current_rx_req = NULL;
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	list_for_each_entry_safe(req, next, &tx_reqs, list) {
@@ -1567,8 +1571,8 @@ static void printer_func_unbind(struct usb_configuration *c,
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


