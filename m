Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762561;
	b=URsXjIW9kuG5WnPVkxOeSG3NA4lB3aQe5ZR4i8eY63hfbdhH+pmauFTQUodHrGAYS+aQ
	 TPwZJddFRpLo2vMH+OjnYPAFfozjKSjstS8JPm+mXyboeICjswfk11p01mjWcW5CwepJB
	 WC7hzd2YVBW6Gq/hVW8H+RKR+GGXs8W6q/MGZtpdU6wUTIBu3gdc2shVdr/lJebpMNeuP
	 AevqhM+3v7cODYg0kvpWQkXgFyChEds1TF84SIfvgl4yfLsFRCGloS2y1l2sCWLBAR9Wf
	 RHpXT9H4ov9MF9Mez/q8tN2Hi8pDbcf0ZM7bI073c5QmoDe0KckeMVyb+PEAQS0Ersg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8eDrIXn3Ut0aNAASYwqF/4vnpIfJClt3LN8i1ZNk1Vg=;
	b=Xi5SuSs2kvUoELI75E0QmTGWbwXktzj8Yye3LpZPycTW0cVm7WUaTORpyghroEb6yF/h
	 KPznWgfATJ1WAAZrKG5y/jC894hSlvpiVzv58/g2/7gDkj/J3ads4Xty6wfWmm3otwuA8
	 dkqyhU6lTDQfHEy6ImpHIQK6up+cBA9GbvFtbUaiXw7W2LdaZ+FRmP04zA3gmiHPXb1+l
	 20/Pj3OkJmwl2geFmmclspwq2vIwqENw8q+nY/X+3NdHyvEgaHUXJvRRkz8sBOBEm64+/
	 SIzzaS6Mhu5scEZ2nITFQh7YElLHR02neFm361axlzMW1OKzSDJSe+XvcWhz1ro9YLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMIs41+a;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59BE606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 00:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMIs41+a
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so2327835e9.3
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 16:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762559; x=1799367359; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8eDrIXn3Ut0aNAASYwqF/4vnpIfJClt3LN8i1ZNk1Vg=;
        b=hMIs41+a0TxkwATzuLUSZhUumbJm1R+9qsFI+e5CsB9biCrgUH1gshzpBPUbZC4fW+
         bc4RzjtKUyHb6/vyOHH5qwMybGTgPLLJ9GGPuUl2JqXWa775W2PKSSpUT2O1/WcjvgD3
         ZCSKKSs7S8TBmMly1Ot6miiqDpyH1cdcrtlv1vwSxjRmAW+5IJj1WZufh0Ut8mvvA54f
         L3Z4VNfWkPr3Voy949yUkxm7JR4h2RIEp6gxWKoyqvliWcXfcwCBePJJuXW3zFZRMnew
         8a/PHLxZnLbeZZVK1y42/xIgKsPSy6IMTLx52kPYH4chut7iknqJtePRnbvkJrW7cPl0
         xOLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762559; x=1799367359;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8eDrIXn3Ut0aNAASYwqF/4vnpIfJClt3LN8i1ZNk1Vg=;
        b=ZhHH76+rXwYPQbT9U0iS1P0zWJ+txxU0ErdNF78SSaF/HYtzxVSpSIojkzZqchVJJv
         DP7ER2CLrVsW/kG2vpIYh4WWL7+zRFGn4I+p/xAfeu8IRQKBxUDjLJDZlqbsIHeGrjRu
         gEYciRR5HgnaPtkjQefU8hI6NhT2/2zFeGh/fFyAIEx8nF7XUi0s6kqqYT7SIgHgYUvx
         znzsbl2y3SG5ieSeIQzI79QoJ/iHzu/MJ38vs8o13Y4/pjbE6Z7YrHT7HsCG/WSQZMET
         UEoevazxQjhtll7Z93bo8bn4Gz1JMAmHsClroTXia/B0tKo4529tjD0rY8ROxJoYYv1o
         w7aw==
X-Forwarded-Encrypted: i=1; AL+hErGqjV8g1GbWftstdl9wN9weLZSLWtrOFkJnMYotAnfOKiB5uQr8vqAjMtvKMmtS9h6uuDeQF6fRUW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4magA+E1Pn2CDf3b6aBpa1u5z7WqwePOv4mbNDrsBXJAJkKUi
	ajJGEbBz9Ghbb2Av1bFBtfjWCGw3qf2OORsuAhsxPVerXTJBmzRJbb3Z
X-Gm-Gg: AZFdTZeSmVwiSUc2sfj1O3TFGVKTzsEKO/cAm/aHA41yMJdL6c+F1HZBxojCdfSwIv0
	KDNXckmF6KwYe+FKi6NsG50Pz4WARS9ZhWwZeyMM0qH4ZWdyqge6uXVlyeY3/WxanJbdKu5/1Ls
	cR9ubTobvmTmjEsrTPUtbgFspA7QcbkAPpPazRWTrqC7wlrIT79+UsTbjVQCyLxPS2d6KJyALQz
	m753pLCyUh9kTaA9FV8ZyXpV9f8LiEZNx1whs4QfIStFzh+tRHQu2E5JDYsH1wgHH2IkwGxCr4I
	/0RS6PU6WWjNG83DhhtJWxu9m0wqXMIJHoD2W3F4CSSyjM2ix5ty4j5kbJ84MMKOntJf3JgVIYy
	k+hzDTtRf5TBRb6ms8QzscdkaF/B5+sTfPcuP/zuaMikx8+khAsTkyQrLAAreKJPaVaOKY+39xv
	UGu/L1OTP2pZnw3INKWnUYqkZ2shXN4zOyp8IAwFtmyYLTetYwQkSRvzywKzhXzCUkrl33nluwU
	naGA7ZuVd3NxjkqxWNjuJ1GAmm/65E1yx4mhEETJ8M1CeMW5SFtUreEELTuuKHtat7DhmKDXtc/
	/6ev8RckoNXfp2ZY2bu1DOga8bUSujbuKV7dha76/+xlo5zECj3ibtkkgA==
X-Received: by 2002:a05:600d:650f:10b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdcf85c5f1mr313403195e9.1.1798762558915;
        Thu, 31 Dec 2026 16:15:58 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1251985215e9.8.2026.12.31.16.15.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:15:58 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:15:52 +0300
Subject: [PATCH] thunderbolt: stream: keep the stream alive for lockless
 validity checks
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-thunderbolt-stream-lockless-valid-v1-1-1c8cab5a6db7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNTQrCMBBA4auUWTvQpBLEq4iL/EztaEwkkxah9
 O7Gdvlt3ltBqDAJXLsVCi0snFODOnXgJ5sehByaQffaKD30WKc5BSoux4pSC9k3xuxfkURwsZE
 DhtGRVuaiztZA63wKjfzdH7f7YZndk3z9h2HbfhNpTEOFAAAA
X-Change-ID: 20261230-thunderbolt-stream-lockless-valid-dfbe216814a6
To: Mika Westerberg <westeri@kernel.org>
Cc: Andreas Noever <andreas.noever@gmail.com>, 
 Yehezkel Bernat <YehezkelShB@gmail.com>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762557; l=3875;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=u1JyM/GBnxApBL/QyReC0Tr7ViQg/aI9LGWOWvDCHpc=;
 b=dHnoOCLjQ/UWNb/juw+veyUntAifeRCWyrn4Lvzb5TnJg4zXBupQptMJbyB2Q4iYnr4WBcspq
 HrT4YyLKsgSB+XZC+Y4AZ0ulW1b6eluomxDuio+g4JpVxptBc0gNC4J
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

tbstream_dev_valid() dereferences sdev->stream to check whether the
XDomain was unplugged. Several callers run it without sdev->lock: the
wait condition in open(), the busy poll loop, tbstream_dev_has_event()
and the early checks in read_iter() and write_iter().

When the remote host removes the service, tbstream_dev_detach_stream()
clears sdev->stream under the lock and then drops its reference. If
that is the last one, tbstream_release() frees the stream, and a
lockless caller that loaded the old pointer reads freed memory.

Read the pointer under rcu_read_lock() and wait for a grace period in
tbstream_dev_detach_stream() before dropping the reference. The stream
holds a reference to the service, which in turn holds the XDomain, so
both stay valid for the duration of the check.

Fixes: 6db21d817b43 ("thunderbolt: Add support for USB4STREAM")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
This is based on current mainline (f69035c81d), since the HopID tracking
changes in 7.5-rc1 touch tbstream_dev_valid(). The race is narrow and
needs the remote host to remove the service while a local reader or
writer is waiting. No reproducer was run. Build-tested with LLVM=1 W=1
and USB4_STREAM=m.
---
 drivers/thunderbolt/stream.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/thunderbolt/stream.c b/drivers/thunderbolt/stream.c
index fb6d25694c..89b3afab45 100644
--- a/drivers/thunderbolt/stream.c
+++ b/drivers/thunderbolt/stream.c
@@ -19,6 +19,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/poll.h>
+#include <linux/rcupdate.h>
 #include <linux/sizes.h>
 #include <linux/thunderbolt.h>
 #include <linux/uaccess.h>
@@ -431,11 +432,22 @@ static inline struct tbstream_dev *to_tbstream_dev(struct miscdevice *misc)
 	return container_of(misc, struct tbstream_dev, misc);
 }
 
+/*
+ * Can be called without sdev->lock (from wait conditions and the busy
+ * poll loop). tbstream_dev_detach_stream() waits for an RCU grace period
+ * before dropping its reference, so the stream stays valid here.
+ */
 static inline int tbstream_dev_valid(const struct tbstream_dev *sdev)
 {
-	const struct tbstream *stream = sdev->stream;
+	const struct tbstream *stream;
+	bool valid;
+
+	rcu_read_lock();
+	stream = READ_ONCE(sdev->stream);
+	valid = tbstream_valid(stream);
+	rcu_read_unlock();
 
-	if (!tbstream_valid(stream))
+	if (!valid)
 		return -ENXIO;
 	if (!sdev->in_hopid_alloc || !sdev->out_hopid_alloc)
 		return -EINVAL;
@@ -1691,7 +1703,7 @@ tbstream_dev_attach_stream(struct tbstream_dev *sdev, struct tbstream_group *sg)
 		return;
 
 	scoped_guard(mutex, &sdev->lock) {
-		sdev->stream = stream;
+		WRITE_ONCE(sdev->stream, stream);
 		/*
 		 * If there is no existing configuration (or automatic
 		 * configuration is being used) check if the other side
@@ -1724,7 +1736,7 @@ static void tbstream_dev_detach_stream(struct tbstream_dev *sdev)
 		stream = sdev->stream;
 		if (!stream)
 			return;
-		sdev->stream = NULL;
+		WRITE_ONCE(sdev->stream, NULL);
 		xd = tb_service_parent(stream->svc);
 		if (sdev->out_hopid_alloc) {
 			tb_xdomain_release_out_hopid(xd, sdev->out_hopid_alloc);
@@ -1739,6 +1751,8 @@ static void tbstream_dev_detach_stream(struct tbstream_dev *sdev)
 	service_update_properties(stream->svc, name, 0, 0);
 	tb_service_properties_changed(stream->svc);
 
+	/* Wait for lockless tbstream_dev_valid() callers */
+	synchronize_rcu();
 	tbstream_put(stream);
 
 	/* Notify any task that the stream is not valid anymore */

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-thunderbolt-stream-lockless-valid-dfbe216814a6

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

