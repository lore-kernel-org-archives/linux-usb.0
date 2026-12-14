Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262293;
	b=pHjv7t/4N5cQsktoLqwObZ/TT9K60ARDl93n30jxtQ2dHEiFGhgkYL5Z/1ab06gP4+96
	 11DZD+OqWfX50+XiRceaJY+9hm25y7u3431Only0W6RqXBeADfw4jv5w053toWMlksd/M
	 E18dXih4V/WPt8ADbxxwUUyrRwxyAO1SbFp+P1km816+CiXhPOODGhwAcMdwukctoiKeE
	 gyIz8v24oIMkRRST2yddYh/zw3jX1u7g2FwMegsjBiodGjSfAqr7tabzovu1mLMS//khz
	 GgpBb1896sIMTtZg7cDKs4eK1rJzcaILMcGVFhmCVYCA/0j2X/T7Muri4SKCa5gEqXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262293;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bKcCMapUWbke+seDNWsLFj1oSCVwOnqeZLLHoHlwmlE=;
	b=0PYW4mIT/qRSwVSFkt8cbdZk8boHIy3UDvIr6ivyExvSLrGMI/ZSyShCQG0KOjAjl5Kv
	 CQecxjEvpkL1WAIxvFWmhoJxGl8AOJjJPnmZhnQcfLZjQRDVPRU8WE+BUo+HjN6uxm+WQ
	 cNJZJox4UZXogTRhhuvg4CUq0A8LSh0HOOlTC03irYNHsD+PoKSbZ/cgc3ZoOQZIEUGlW
	 dwPyESfmpA6YVfxZll8qm6GJsh9QahwViykDinCYnVvVHZHmYoieSpJdV1ZBM35eaVDMI
	 ermk1egjpoH0M4Y30jPk/tJIhDKoygAoIQwcW9/kni+P5hKqEMwu5b8G/Fug7uuaZEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="B/r7xi0A";
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B9D606A31D;
	Mon, 14 Dec 2026 15:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=B/r7xi0A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797262282; bh=bKcCMapUWbke+seDNWsLFj1oSCVwOnqeZLLHoHlwmlE=;
	h=From:To:Cc:Subject:Date;
	b=B/r7xi0A+ZwOwBix8auSBZ8uzG62krE9HylTdvItHyZlzc02Di9Oyr2BDihoQdnUK
	 7Nj8q3n5DVqhyQ/CNedSX8g5IBvBzzJb6n8EN9lzEZsJ+2gSwEn+VrZGG3H99JNWr+
	 jcF5Xggoc2nvnF0KEYY6s1zjXAEr49DPSiNRaF4c=
Received: from localhost.localdomain ([2001:250:4000:5114:457f:6ebf:88fc:1fb0])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 7C70900C; Mon, 14 Dec 2026 23:31:07 +0800
X-QQ-mid: xmsmtpt1797262267tkx76sm8i
Message-ID: <tencent_EA0DA79E3F6E868ED6C2100CB67CE80A0F08@qq.com>
X-QQ-XMAILINFO: M9IkCq5LT1vIEIZZz2Jf8nvjOrIH1H497fmKhbQgggvFpMNluRRzqeVaJ3hR2h
	 zdRmjcG4m2m/qDQWBDMrM1DK8hr3vMGLkXQIbHCgTMmQrCUP7Mph59gREz9M/hWBg2VbMvUIENzL
	 DtWhMuN1Rr590BG0td2ExwY6gkIsI6B5HUKKtIWGa6ZMUBQKLfRATrkwIHaPACF0iLVkBMeWAgFf
	 A3J0iACvXAQkkzBMKPYtUlwql6b75FqU52iPbDSAE47iBBbNQP5NaWMXak2Oq/jNyHyzuSe+VIj8
	 TULtC52h2a5j33vlKyYowGsYFx73yk8B1tZKVkcvc18qmmtOPFfV6r0/NKv9z8M7rOt1++ESc4pQ
	 MVlu3cokEh8ADy/wJmgb30RGdQvgiyQAyAHZJ4qVzUB0q0qoPuufDWj41BESYvjBTfoUWMs8eFeY
	 CErqyLm4uMrruBC1fGuaXZNERw6MKuPYsaZ6qh+BzHFuQg2MdfOB1JAOZzN1QnXf4ZMhegXKqoUz
	 miOx85PtWIGHWFbPnlby2FA5zorUq+Tkriw/4S58qtUlQ9Ovx6T4o4VrGMibtCa5Vw8cofsBz8Zs
	 /cWfDB0D2Rc/kAExf1wKbkOR2yi1Dpag4ZHgSTIX6x6lUOzOiF/hG6t80LLjoAdVD+2zvcCreh95
	 dKXWPYbKaXqEq94IPCg6nfM7skvs1mdK5sZMELRop4rp1g/6NcuoNQ5DtweCfL4GcjDJZ8aGqUKF
	 XIgQMauctHfS1pEMSsIPr8u8OHFCUmNe7dkmLCvaEaK+bwDJujV02hQ70wZJxo+XmASOw3eHTZjJ
	 9/C9YGzQJ6/1SNhTcNpKP9brbtQ8BbjT2sEdWF9EzuMYbMJjgOW5SQq5NPE9Uee4LtUVywiGDzA2
	 3s1VIdrcnjPJ+2lbh2w3c6oU/jDVb76md2KAegLJgngj3XsazhW7+MjOjiTtV79H2YGh7Krjh0xU
	 p0eIDL5WPqgb1+ajXmRvk3VOX6+bYVDvXhRsXzXI75JwnlmbbUgHrSS+b2ZsvgWvdkuDDar0qnFO
	 TAh4z4iYrxAftiFXwFf+tZRk0Sdz3Y+fRfz0L1NmvtAddZD9v/yEFg3TOEeFi9eiHbT9e6KrvWjl
	 iF7DAxiOU129olrXNF6D8ZjwljB3HmX8rc/j8HibGablQeDHo=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Liu Junyuan <2058432396@qq.com>
To: nkapron@google.com
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2a7ce560c30c4ca3bc22@syzkaller.appspotmail.com,
	Liu Junyuan <2058432396@qq.com>
Subject: [PATCH v4] usb: gadget: udc: avoid tracing failed request allocation
Date: Mon, 14 Dec 2026 23:31:04 +0800
X-OQ-MSGID: <20261214153104.11399-1-2058432396@qq.com>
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

usb_ep_alloc_request() calls trace_usb_ep_alloc_request() even when
ep->ops->alloc_request() returns NULL. The udc_log_req tracepoint
dereferences req->length and other fields, causing a NULL pointer
dereference when tracing or perf events are enabled.

Return early when allocation fails instead of making the shared
tracepoint handle NULL requests.

Reported-by: syzbot+2a7ce560c30c4ca3bc22@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2a7ce560c30c4ca3bc22
Fixes: 5e42d710a108 ("usb: gadget: add tracepoints to the gadget API")
Signed-off-by: Liu Junyuan <2058432396@qq.com>
---
Changes in v4:
- Return early when request allocation fails instead of making the shared
  tracepoint handle NULL requests.

 drivers/usb/gadget/udc/core.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/gadget/udc/core.c b/drivers/usb/gadget/udc/core.c
index d5844384c368..4bbdb92c909a 100644
--- a/drivers/usb/gadget/udc/core.c
+++ b/drivers/usb/gadget/udc/core.c
@@ -197,10 +197,11 @@ struct usb_request *usb_ep_alloc_request(struct usb_ep *ep,
 
 	req = ep->ops->alloc_request(ep, gfp_flags);
 
-	if (req)
-		req->ep = ep;
+	if (!req)
+		return NULL;
 
-	trace_usb_ep_alloc_request(ep, req, req ? 0 : -ENOMEM);
+	req->ep = ep;
+	trace_usb_ep_alloc_request(ep, req, 0);
 
 	return req;
 }
-- 
2.43.0

