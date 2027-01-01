Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836105;
	b=p/ID9U27nVOVp8k2jOQr+mJauwHDMKj/m4oS+X2jMOsARTB9pcnSAg8KQx4MQYkEkRyR
	 4duziAJtpMI+Yc6W+UboprEcWtIkUc0bt+hXjd5YSWB7xejorAIyNNWmUWcJOVEo7Qq2O
	 hOWHA8czi3wUdjFhD7Lgm3edSVFabSf3QapxoI4vL2o6RdMpV4E+5RTXJCiBNsLfkfn59
	 lFTkZAs9SoU8laWnbDVc1BgNffoGjKSlifnZ4XRhsJHCkv9B3Lt3K8QBFJhPoJKby7yAW
	 6IWss1eVd45Rnozi6wI66fofqSK1UFeBZ1OuIUCRaCFi5aKZ91qBm3qO4Od1WbKRrDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/ueDcm7QkrHf5CkDvH7232or2zSuOmKdNVDFKZZJsOA=;
	b=d37Lft9SvS4LfSBDCAhW6coWxTv8vF0huwkFqO4e1hifxau6VMbO45AJofFDRXeQ8NxO
	 R7PpDCRJoMlK4IR+xtM6RAqWvhFhcYGdu3KkpNLMDls+awyubJPz61WSdN5JRD21QjoXs
	 hIz4pIlEglStXXGQDRyfNBvllfMm4C6eg2Q0koTsAiSQA7ZlFdxrP3eTO3j0XCSAD58DS
	 RZ1+t7zDUTcVzsWCIymRndFamZl4m5NtMZge5ugAPwJhM9kk2U3LRj7HxEzWHRHojuRUJ
	 0XFh62KzXwY0OnCuB9iUndqfPpeCxhWdhs1DH/iMLPph6IAIwGH4VAVdrbDeehDQJhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=hLLHdZZC;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A93606A686
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 20:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A93606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=hLLHdZZC
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-560a49573dfso55547361cf.1
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 12:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798836103; x=1799440903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ueDcm7QkrHf5CkDvH7232or2zSuOmKdNVDFKZZJsOA=;
        b=hLLHdZZCMJBIzAUoy36d+jJqdgBfjkrmO+dks5KL9c6Cs2qjMumWEvTaSBkntuiphp
         RyEQMIhjp/NuCcbYGQJI4znz/Uh8LlkXxOTRNQ8MHHa61/xwK1UbtBjBUcmAq9wV2drx
         8b/i4CV5693CXIi8rAwNpgPljBXm1+11yVcz8RoO42CEkdTq8gjydYopKDa31/68Cc8k
         8GP3lIj/yWoPGJPDtK4QF63rZaXUAU5K9h6eCatxD4SYK/1jvGazCFXEsRmMlpMtJ4zO
         YVMbJf34vEjab5fbqC/56VVF31O/J5AD81oNDaoZn4eGdFGzaHZYqPzJAJ1aIM/mmAkv
         Zgvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836103; x=1799440903;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ueDcm7QkrHf5CkDvH7232or2zSuOmKdNVDFKZZJsOA=;
        b=DUHlspyVErjrN99PZ/RPeTeF18HQ6jgvDpigIF3YKX39s4ktl0AnbGaAkFemWVZ+Y+
         6+qswCPYEKkpjHkfB5SftpC5/BY8xmSWG4ZpxqUmXXayRmdVLcrRhAksZaXajAu2mw7K
         DCfHka9j3Q7DrWX7B4dIyJCQbBIk6dDDNics9ma2zCkkbg4tdvS1wMeFuHqarWWApug3
         KcoIqTLGobKTO8JVn87Q54LYo112m4VCB8KRVkejIej/W5hSNRUcE8vNObuNQ4K632Kf
         TB0t0doYY3Ke0kIt/SYrE/+VaocRK3wpttAa37/X4tCfzTPmx0la8bEoXvln47+nDmHA
         Clqw==
X-Gm-Message-State: AB4q+uGYwPp+jB5xDz8zP1j7wvzYXAXh0H9BKd+/U6nVf4l1OZmmqjHu
	mw1xM7kE3pUOw+VlTnCTCSTbhx9QalNN+SG+agyyOfKdBMYfzBtxCPzeB2ry7sh5NyA=
X-Gm-Gg: AZFdTZed3LGG5PjER4ZaNrvUASbUHInEALlPTbBemW8XYa14K5lv6ZwvU41nRjkkAma
	0V1z8Vn2yvX7UsSqUHMMPq2JT6pGJDG0EQ1quJ1BOxmOzvSoDxTvgOEkV40ZJ24121njnHdjBmC
	2UuWx8+nzPDbYnCZc7WbnGcIggr8kyddBbWMERKcxfH11jdUBpF++JbtJfW8+e/zJXHL+ytJFGv
	aRdscS75q8eSZP8P4B6OcTMMBtXlsT65TQ0F4eaomp/AalAsfP9/w30Wa3pKoz7VORYWA35gCsI
	fNjIsZP7b7eVzwpCQNg6QgJtl9neKL0L86Jr7+DBtS0Hcnka7JcbV/8jOQmO/Jc9ksfjLty4cUA
	SuaWCmYKVfIw3GbZDbgpgEQXxjg3rsGmX2VZW6QDHzZ+f8hYOEuYyn5U42aSrJ8c9se6t5BmLjt
	feujQafRSmlEn1mpFKndN0cOrfLgoZnbO281042RmBUCknAZN73gg4JIFMuf78I6AfMJHaLg1TT
	5RTPH/frcFfxxN4TXIhO6WsNUa5iNb0KNx9C7eQplMSEbMsJk9+WFdfRVXBZRRsreslxCUPcjdx
	bAmnZZNGY9hr7OiHK03hAGcySChcXfIge7e/Cz8ZYr2m60AfhVOHG/JvboQHa5QX5pYnbZtgBxh
	V2V0VxuyUQFstcT2zL1zv
X-Received: by 2002:ac8:5f0b:0:b0:560:2cd4:cd23 with SMTP id d75a77b69052e-5608f471515mr548933631cf.30.1798836103525;
        Fri, 01 Jan 2027 12:41:43 -0800 (PST)
Received: from localhost.localdomain ([2605:d580:1408:89ec:f9e4:54ba:f382:9dff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm327503416d6.19.2027.01.01.12.41.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 12:41:43 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: f_eem: limit pending echo responses
Date: Fri,  1 Jan 2027 15:41:42 -0500
Message-ID: <20270101204142.16902-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

eem_unwrap() queues an IN request for every EEM echo command, so a host
that sends echoes without reading bulk IN makes the allocations pile up.
Limit pending echo responses to eight. Echo commands received while eight
are pending get no response.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with Claude Opus 5.5 and OpenAI GPT-6 (Codex), and
this changelog with OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I
reviewed both of them.

Fixes: 4249d6fbc10f ("usb: gadget: eem: fix echo command packet response issue")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline f69035c81d74 in arm64 QEMU with KASAN and dummy_hcd:
16 unread echo transfers added 12,089 skb heads before, 93 with the fix.
A reproducer is available on request.

 drivers/usb/gadget/function/f_eem.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/usb/gadget/function/f_eem.c b/drivers/usb/gadget/function/f_eem.c
index aec8c89fb122d..c3a0744a067c8 100644
--- a/drivers/usb/gadget/function/f_eem.c
+++ b/drivers/usb/gadget/function/f_eem.c
@@ -7,6 +7,7 @@
  * Copyright (C) 2009 EF Johnson Technologies
  */
 
+#include <linux/atomic.h>
 #include <linux/cleanup.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
@@ -26,14 +27,19 @@
  * Ethernet link.
  */
 
+/* Maximum echo responses awaiting bulk IN completion. */
+#define EEM_MAX_ECHO_PENDING	8
+
 struct f_eem {
 	struct gether			port;
 	u8				ctrl_id;
+	atomic_t			echo_pending;
 };
 
 struct in_context {
 	struct sk_buff	*skb;
 	struct usb_ep	*ep;
+	struct f_eem	*eem;
 };
 
 static inline struct f_eem *func_to_eem(struct usb_function *f)
@@ -320,6 +326,7 @@ static void eem_cmd_complete(struct usb_ep *ep, struct usb_request *req)
 {
 	struct in_context *ctx = req->context;
 
+	atomic_dec(&ctx->eem->echo_pending);
 	dev_kfree_skb_any(ctx->skb);
 	kfree(req->buf);
 	usb_ep_free_request(ctx->ep, req);
@@ -389,6 +396,7 @@ static int eem_unwrap(struct gether *port,
 			struct sk_buff_head *list)
 {
 	struct usb_composite_dev	*cdev = port->func.config->cdev;
+	struct f_eem			*eem = func_to_eem(&port->func);
 	int				status = 0;
 
 	do {
@@ -434,6 +442,14 @@ static int eem_unwrap(struct gether *port,
 					goto error;
 				}
 
+				/*
+				 * Each echo costs an IN request that can remain
+				 * queued while the host is not reading bulk IN.
+				 */
+				if (atomic_read(&eem->echo_pending) >=
+				    EEM_MAX_ECHO_PENDING)
+					goto next;
+
 				skb2 = skb_clone(skb, GFP_ATOMIC);
 				if (unlikely(!skb2)) {
 					DBG(cdev, "EEM echo response error\n");
@@ -466,14 +482,17 @@ static int eem_unwrap(struct gether *port,
 				}
 				ctx->skb = skb2;
 				ctx->ep = ep;
+				ctx->eem = eem;
 
 				skb_copy_bits(skb2, 0, req->buf, skb2->len);
 				req->length = skb2->len;
 				req->complete = eem_cmd_complete;
 				req->zero = 1;
 				req->context = ctx;
+				atomic_inc(&eem->echo_pending);
 				if (usb_ep_queue(port->in_ep, req, GFP_ATOMIC)) {
 					DBG(cdev, "echo response queue fail\n");
+					atomic_dec(&eem->echo_pending);
 					kfree(ctx);
 					kfree(req->buf);
 					usb_ep_free_request(ep, req);

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.53.0

