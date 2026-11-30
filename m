Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043861;
	b=NeqKRxPjV0FaebpMc2Wzr/WU/caEGZXKlLlT3OFeStSZbOnrpmLzKBt3+BCfSimgt7pz
	 ljFz29mjCEYOpuhuejuxwldl6l/59++kjVp41qVdRwRQQi/ZOSO0TTATvCeYNp4mO7QfI
	 alPTz2celZSBiWY2twjHE2dV1uUglMCLjnzapO5JHhz5ppkvymN0qh3NDj8ss7tDPlPil
	 Ipp3eslDkJDQ8rc26OE8KDJuOOgKgmZtwOHt6ZW30kpH6wrRuUL9wuME5SYj4ZWBb3cJq
	 UYRQegLldC76HukBNAT/0yriVzFEktk5B4OOYTW9l59GHwPd1lPxM8ZxsNosk83abhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043861;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/9cbAbroiOzCCrzJpGQx/9KL9LGa+aBNtcyEtANe1uw=;
	b=ota/o+DS6/L7Xj2qRihkRpwrzi9/ISnFxqhu9W2GqjYbVwYzEz5gOwHX3yC9EXcYt3Jh
	 e20Nyhb5Sl2GvHOTU4UKw761YDypoelHDei80LzR7z6hIJBKIt50wocoJ5p/TetXehEyg
	 IN7Z7UIR7TRfVKJ0l8dXdbAgncEToHvCN1jZhMrolL22KHO+X+S1K5iTAXrNEhsbP3Ez8
	 cRLEMXd6izojzaw6wvqWkKTEwZ0GNZJl+01TZn/ZP977q4QJmeR+/mBWoFc3o0ayV3EAK
	 4u+1aiot92ZWb7rieyNHUYEjeGKEIZGKAPo6bCpcMrLyADafw72YBGmzQpuSPQmohYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=LcdyVkSR;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF1C9606A31C;
	Mon, 30 Nov 2026 13:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF1C9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=LcdyVkSR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796043850; bh=/9cbAbroiOzCCrzJpGQx/9KL9LGa+aBNtcyEtANe1uw=;
	h=From:To:Cc:Subject:Date;
	b=LcdyVkSRQHrxT7f7sfrZRPEKKj5XqpBNUZG019mVKoPxyf1aHdZEkMrW5WpNiriur
	 DHON9Fa7DGyuAKjmAUdq3k6KhsPayjeSwprwG6UBiJfiyEhs4PjSPT2SnJsTs47lV4
	 rgbH+zcUlJyC2Y812nyu8XThYO/HBSj40BUG107E=
Received: from Liujunyuan.. ([183.94.22.46])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id F62D8A2; Mon, 30 Nov 2026 21:03:54 +0800
X-QQ-mid: xmsmtpt1796043834tf6x1lvzg
Message-ID: <tencent_A0751604ACAD2E3AE803C9A9CE8FB0E1BC06@qq.com>
X-QQ-XMAILINFO: Nr8YfRCXK4tZheA1jJrNPq60hfjWU5+6sHWQ1DCPDc9oaIL57Pi1uP48p5YSlv
	 RFPR2PWvxjB/GeXBFOQxBfLxMH+GSQrjzrDMGBY8MMRs82uRUuhfUpCqzEpzZTsUj37TKHSKCkOL
	 /d3naepmdaNOLKtsMZJ4dbHP/3F1cD24sA0ZC5WaOle645Y0yzEPo5TwluoW9O3VS/qH7J0xsSpA
	 KmZ9B8lgd6RR7zUOTA5J78+GrhLRJdIzg8BXJO9MCDV/eq+PyjpoqdVP5vi/7yQXJN8AAT/QBgNG
	 h/smss8Ulz53MnGkQv4EBYQ0M18/XB6O9hVkQLOsQcYIzHIB8l/MWf1byan71DzrLXXt6pVGr0kG
	 r+fO1zzP9KGHHkEAsX95Zh8JGl4L2vM2jUq6+741/aKXHe33XnG7iQdcVzChNlXOQUXR3He9HvBc
	 sAAlXqIkHwrxwco6SVeUdib33kCxc2BnYf6V6C2o4piAE8ik135wYpZl+vOPoRQCFmcN0jDoGq54
	 gVqkkV838wkvpXQPCiAz2FIaXhT8lblmSr84RzeROaC3ntykndks6I/+6GQfmY7/wvUYXiQEY9uj
	 iTs+N4qSMZvobzY+oCAZgrp+0MehgAKyMq5u6zk5aKRjqy98Lsih3D/geZqFEkkW0bi5Oop3n9Iz
	 dC56DkI84ScwPpJ9op5BGMdqmukb5q480ANg3y1rqIFkF3xTaQcpHvH1s65sFvZyQ25QOmNsfA1r
	 JU/lom0AK2VuPs03/qbG3grdM9sn/mIuJvV0Ucx7gRrfDtMS0JyUc2IsU84k05mm9WQ5K+yZg9ZL
	 sAdITZsN7/LTNesyoM6s5STtvx42hJAHv2eV5OnYuQASyJtw7+Hxy7KusofqYUGFCR0oL+fuEMxR
	 ow/a3dY8dVBIALH3qULZ5VDMPLjDbU3Vv4VdsTd49mrZYcCpEvrs85po1FguCUGSzI1o86FRm3WJ
	 b24Z2F3Ejw1cKT+pnH42GcUrz84b8+IHz3gsgXsleYdMpr7d9eTl7vklkUWeGNvBkkY6YP3hrOUj
	 fsDq9nXC95rN4cU+U6TQBA9WjajRsdcPjdiXQ6gWtw+CL1i57CzrIMtzh36itObN4wD/fPGbLz2p
	 v+PGF/
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Liu Junyuan <2058432396@qq.com>
To: nkapron@google.com
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2a7ce560c30c4ca3bc22@syzkaller.appspotmail.com,
	Liu Junyuan <2058432396@qq.com>
Subject: [PATCH v2] usb: gadget: udc: handle NULL request in tracepoint
Date: Mon, 30 Nov 2026 20:59:53 +0800
X-OQ-MSGID: <20261130125953.15606-1-2058432396@qq.com>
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

usb_ep_alloc_request() passes a NULL request to
trace_usb_ep_alloc_request() when ep->ops->alloc_request() fails.
The udc_log_req tracepoint assumes req is non-NULL and dereferences
req->length, causing a NULL pointer dereference.

Make the tracepoint handle req == NULL so allocation failures can still
be recorded safely.

Reported-by: syzbot+2a7ce560c30c4ca3bc22@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2a7ce560c30c4ca3bc22
Fixes: 5e42d710a108 ("usb: gadget: add tracepoints to the gadget API")
Signed-off-by: Liu Junyuan <2058432396@qq.com>
---
Changes in v2:
- Use a space-separated full name in From and Signed-off-by.
- Keep tracing allocation failures and make the tracepoint NULL-safe
  instead of returning early from usb_ep_alloc_request().

 drivers/usb/gadget/udc/trace.h | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/gadget/udc/trace.h b/drivers/usb/gadget/udc/trace.h
index fa3e6ddf0a12..bcf89b5693db 100644
--- a/drivers/usb/gadget/udc/trace.h
+++ b/drivers/usb/gadget/udc/trace.h
@@ -239,15 +239,27 @@ DECLARE_EVENT_CLASS(udc_log_req,
 	),
 	TP_fast_assign(
 		__assign_str(name);
-		__entry->length = req->length;
-		__entry->actual = req->actual;
-		__entry->num_sgs = req->num_sgs;
-		__entry->num_mapped_sgs = req->num_mapped_sgs;
-		__entry->stream_id = req->stream_id;
-		__entry->no_interrupt = req->no_interrupt;
-		__entry->zero = req->zero;
-		__entry->short_not_ok = req->short_not_ok;
-		__entry->status = req->status;
+		if (req) {
+			__entry->length = req->length;
+			__entry->actual = req->actual;
+			__entry->num_sgs = req->num_sgs;
+			__entry->num_mapped_sgs = req->num_mapped_sgs;
+			__entry->stream_id = req->stream_id;
+			__entry->no_interrupt = req->no_interrupt;
+			__entry->zero = req->zero;
+			__entry->short_not_ok = req->short_not_ok;
+			__entry->status = req->status;
+		} else {
+			__entry->length = 0;
+			__entry->actual = 0;
+			__entry->num_sgs = 0;
+			__entry->num_mapped_sgs = 0;
+			__entry->stream_id = 0;
+			__entry->no_interrupt = 0;
+			__entry->zero = 0;
+			__entry->short_not_ok = 0;
+			__entry->status = 0;
+		}
 		__entry->ret = ret;
 		__entry->req = req;
 	),
-- 
2.43.0

