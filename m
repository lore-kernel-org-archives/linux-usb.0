Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245578;
	b=sXV3/eAXa2l15+2n8xkEcjLKKpRGYP8rn4ljsuOkCmiqR7Utd6+N2M+13QMRO+9Azh0S
	 yJwdjpJDkaA3DYbe+aK7ziVo66oUMZTdHr4MBT6itP0KcSSKoijuS4+qHg4YeC30b1e5X
	 7CdewNCzK8pnIKR7OG6PtLXI19P4Mk9RU6Dx8maJDHFmrb6hELa0D7IlnMKe+nTHdBrUS
	 gWakHJAD8VMiqhkCiLHRdL1pa59oy1HfNrgrEhBfS2ZfCfKDo5EwpmlZ+4xt10h2DanuX
	 VwsBwnRllhfpGCN14iAJmNenIRCesTLfELFDbQWVipNFCd0tZO/4QN+aO0wB4DCjFVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245578;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AePvjQPFYG9CntZS2Yh/Gwuguf5guDMI7LfiWNbxT/0=;
	b=cK3IFMinqHaaqCixTWQ/QPOmuFWy1HOFhx8qfQYJk64Vc1PQeOSQPC39qtCg3q7hgTAa
	 BerUJnS2DbB78+3UUjTR49KN9DlRTLkHaMuX2ElZe8Z/hh9rQHQFQuw3KndBMRJAdC9Ij
	 Zeb1PmYWcOfdfZON9RKg5+IMfgbSOEL7w/LsccJOy9zIKUnty/ifOmXliCeV4ERvl9XNi
	 lGX97j2oSgZxD5TBQvuIJeiuQXTRn1FQ54rXmxbGr8kpihzb7I/aBLPR+TZGbyDuyePXJ
	 /uthwElu36WzdZZxyo7hp1L7eQd7uLq0DFe2vReAv+kP9pPU9yWwnP27KdAppDYKf0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NxF5YQD1;
	arc=none smtp.remote-ip=43.163.128.47
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3966E606A31D;
	Mon, 14 Dec 2026 10:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3966E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NxF5YQD1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797245567; bh=AePvjQPFYG9CntZS2Yh/Gwuguf5guDMI7LfiWNbxT/0=;
	h=From:To:Cc:Subject:Date;
	b=NxF5YQD1TDjZvG2DD54+oPlTco346FzhkLDaxzVyW5CIh2q2wRZtEvQiP5+fm8N9K
	 SQlYnEPRAAuiAUyZHhc5em+FyKv+VMVIN6+vSy7XRFMs97kvMafEEQclbpixrmpICC
	 Y9QTJ2EUpKU0R+ekL555TK+zhXwKO1K87YjnPc8A=
Received: from Liujunyuan.. ([58.19.27.46])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id CF4A0898; Mon, 14 Dec 2026 18:51:52 +0800
X-QQ-mid: xmsmtpt1797245512tj7rwnqzl
Message-ID: <tencent_5CE7CA90D93A0802C13607BDEE21F4D4EF05@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJ74CSQwHRKoTXFnCcCHVExPtlSPPtqJ3tCgPUslCGXGkT75Sw0t
	 1sJdl9peBVVendxwuSAFG5JDn+RdXm2+e8kRTR1DQ2AYCLMU8/2fXQes+dYcW5mKNE1WpGV1Kw/U
	 qALU1GW4o3Kh/pvruDDsKW9DWR9ePnQcyfgWF9x38SAhFSesy1lDiY89++ITNJbExgJemMXv5pPz
	 KeLtvXY8udvMXq6a0IhyYfn8//1BXSPQvfeOCRW+KIfP+9Q6AWZ9+DRxdGoOODvkltBIXv/q4znI
	 uewY6MHrFv+aC5Bb7jDREeNks9XDW9joRsqLgSkWqgVyDajCBCrDdxttEutgVdvj75pZUbP9NxIZ
	 iyO2ZIoIkXzLNB+WbbichC+iyb1844coDqbmKVd/TIS8DDlWsdHSY7FeAm7qG5DriXHLoqyZOEho
	 IjrC/FzEuwmlUEQEqvaORtL86Ww/RhzR1Z+EvnYPp+uNEQpdCc8Qa61r1RFPC0//lDmBccg9ap4N
	 ua0F1yLQ0eoiFKPXmAvi4abux8p/FchG9EKb43OlzGcespWI0wBPQvR8UzZdbzZqMqq2FJafDY+b
	 DqW4deiwwNJvx8/eEOCIfreluYP2YUSJ4p7EXApPKJCHm8BK4Xb7wSH6VGSUoZ4UByxWa5FLExKu
	 BQxKI+kpZYzGljd3z5K1QyDHBwTHkGZxP2iDy+se8/NzSma7JTQnKll6wItjzAPLOL7ZQHTkrLpX
	 yqrLzh5NhAJyLQ1hzkKCn2/b3ydMRfd6igpK0DBHyNoilfR2pAd74IIPugYXJ+Re2pOF9W22+7Qf
	 or5PHNC1Nx+wQiwucQS4CVd6TmAcVdkyBavIBhxNwJJeve2HdinieNo6djIggJppc3nTMt99jR12
	 gW6LN2KTMT/tO2r+Q3kQJBLisD8yS3CZpZIOr9Nf8EkbK/jF9GMNhwytnJ1eWm4ulMwuCKsPi/uS
	 /Yp3ZZIMnKf6yyJgmRTz1rfbGOzYpqMZ6iquoghNKpxTm5bACdKYInHGxI5nQqjq2MMxldFT1KEq
	 /k4C33EbALKuy5GYVom4vMlofYj4Quu39S4lOnZllbTL0A14H3Ewx45/AvykW7lLLKn+isUg==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Liu Junyuan <2058432396@qq.com>
To: nkapron@google.com
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2a7ce560c30c4ca3bc22@syzkaller.appspotmail.com,
	Liu Junyuan <2058432396@qq.com>
Subject: [PATCH v3] usb: gadget: udc: handle NULL request in tracepoint
Date: Mon, 14 Dec 2026 18:47:51 +0800
X-OQ-MSGID: <20261214104751.15828-1-2058432396@qq.com>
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

In the syzbot reproducer, raw_gadget binds to dummy_hcd. The dummy UDC's
dummy_alloc_request() returns NULL when its kzalloc_obj() allocation
fails, including under fault injection.

Make the tracepoint handle req == NULL so allocation failures can still
be recorded safely.

Reported-by: syzbot+2a7ce560c30c4ca3bc22@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2a7ce560c30c4ca3bc22
Fixes: 5e42d710a108 ("usb: gadget: add tracepoints to the gadget API")
Signed-off-by: Liu Junyuan <2058432396@qq.com>
---
Changes in v3:
- Explain how the allocation can fail in the dummy_hcd/syzkaller path.
- Keep the explicit zero assignments because trace events do not provide
  a macro that zeroes the whole entry automatically.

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

