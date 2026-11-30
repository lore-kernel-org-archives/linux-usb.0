Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073906;
	b=PH9zvFOhlgHPIR7rmCafXhJdgXpYIGwaYvpHjr7KswnxXFUjVsh7Z0IBTn2FZXWAxUN4
	 5OwEBPkgM4jcUkcXwGEdqeBGIsP/x7kCshJpwpicwz3nc+b9bEEeoScFkiKELHhzkAySB
	 3bgxuCFl2hWRyuxxwzcEjYBdVhMdJgChfKow8AwuwpkkYkRqBKlRInXnE2lA/ENpUXCC1
	 7pbPaIQ4rx8TAUDHN2+clRh1qCCEGBX7/g/JXxMHQ+BzB6V9ZCfHqj7G9UQCOtww2Ns/p
	 b+Sm2QQDqZJV/25A03lp2rwrckJ5aUqfOv9jF0Onu2w9zoiLTOUUOIXZQAVpyDXd9wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WB97+jj+ZAJTVlF7NDMPNJV2T2O80NTyC5tAOEjZLkY=;
	b=AWBb5PCAq94XNzssEfhHHhSXekPtJpRxU0yQYNQE7W0THLBsA88mEOcmMPwpnec6BK6r
	 YXHiDqll6OyTwvqdHnJOpkXRDOu0N9nwpI8gnc/9a3Qga1ifnGk6TtpETtT0WurGMGBcl
	 9kK1ahxtPUXPICHvlRB0zlCyOq0CRDLULIDpe3hl5EnyTt1WOomhlWmTo5RbXmRpjBlFR
	 NdKl99Hy3SCdrWPjzZlfUPIBKShPaFH6utiudc4eFvQ6V/t4CWRBNdd2oRtQo+VEzFpO8
	 PlmsEeFLT6T6wIfHTowt2+07F4xzXUblUm9hF4opp6G5R3QVa59yzpTeoMciJaRcIOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ssx+xxdO;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2D9606A320
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 21:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2D9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ssx+xxdO
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so3340352eec.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 13:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073905; x=1796678705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WB97+jj+ZAJTVlF7NDMPNJV2T2O80NTyC5tAOEjZLkY=;
        b=Ssx+xxdOkP7jxylR17oP/TagYPixCYV5HnkjxA3lu+G5ap+wde4h0iRiioJve9cclV
         u6Q9GHTDJD1xtClyvHmVZBAmURLfBvFwRuUl5WnZFWT+LoPdk5FkwVyn8y0EG8EeSfQa
         C4vNKHgG7KOIx1Ho45uiqIWrp4M6vRjOsfMu7KsvcHmTYgLy063olGR1kJeAhcUnUfnl
         xCfZjTeUkpOnR/SEVyw3FVGRh9KdLyfLm3pN0fsPvy8y5Ez5HEFN9wv6TyZi99T3bKBX
         +MvVllB1SEFSs0X4vpY8sENeSnICgLrI7zy6Jewonk0tkxEpOc/n/rSchbAV4eC7uViA
         ISHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073905; x=1796678705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WB97+jj+ZAJTVlF7NDMPNJV2T2O80NTyC5tAOEjZLkY=;
        b=dosaboNZDAmao7gLJ5mtLm50KH5LaRt6snt7QObxI3JDAwEQXDxR2NlihWcfIaNNMl
         1bf5qz20iQNtJgZo2U+DMblOFbowErajUVbKOAseHfiKqkETjbVulzCqPZzr4vLwjb6r
         BjOQVjhg+CylU2rwpxr/yeufYlVoyB3Aca4Y9YaLNGpSY6vlGlJmMh2XM5AEpiBoac1I
         hDXRT85iJktelGhcoz1fVQ/zvPqa2tDkowcW0PPVK02vkjv/0oIXOEUEoUP3VR8AwauQ
         hOmYnmqgtJ5TfZaUEa5VleF3AX0RWQ/uW/p4FTxO1PBPdl0nQAfkZEv2qwlIVI/yQl/R
         6hGQ==
X-Gm-Message-State: APuU4Z/p5PnYEuxsxEka8EPq59kcrbJglhyQVBcRau/0/yRLJxEHhsnR
	819lSK3i6JBdPED0ijg+DH1YKcCIL9UYlrLP8OWEk3EvxCk5z9SkX3VtlfTiLol43PE=
X-Gm-Gg: AZFdTZeJ5Z4Uif3k8ZeJP3HpcqNfTcjkHulP0J0sF7Z8ZRhgMPKZmOq03zoF7C4gGzZ
	FABvAxD8umZXWaFof4QzkecQXcxxaZeVJMsDAzNA3d2wt6SyzotkSaK1u0k3nre/Nrq3Vu1gkvZ
	lD2RFDgWMIyCmgmU+UO40xT6W9rDr/VtoNaCz8HlKDuzkRANVYAajig3/mskpHxrknmHF34Sg9A
	c92ixdb82svUkZ0T/JzmYM2KsTI7GyCr3LfA1oWa7MaG6stu+pVFtZbmQojbEkr5NXlJN+HpJDu
	BbBFIWYMA2lGe3c8azoAPhQ5Wa5ypkssgVD7c7hX3RZlUp+SU9M3Anh9xNKJ5s55lVMtORk2C2E
	ZCGZBeruBQj4BbTxBP9OFIpbUEB5tzue8oQvzOQpyINSvr6efDAW6w3djK+112FpCz5x7vlo4uw
	+ulfhTTPr2Q4oC3fXz0NCyFSvIXfGk9dIAlq8ovQNozTofWSGJSDnkKEnLgOupUEH6UMecr3zVE
	kPUtrRoD5V+7SD2qhwjUTF2+Y4QoMyWy5W7VYk7hMMAkusZBTH8ua4u9BzC6BaF+f1gDtAZS4aG
	kQ998JdsU47pH8GCRJA4Wg21X81FRI9SDIb8q94KsXsOCzZJ
X-Received: by 2002:a05:693c:80ce:b0:36a:12c1:3adb with SMTP id 5a478bee46e88-3856f254a24mr35770326eec.20.1796073905247;
        Mon, 30 Nov 2026 13:25:05 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm17843315eec.22.2026.11.30.13.25.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:25:04 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: configfs: fix OOB read on ext_prop type toggle
Date: Tue,  1 Dec 2026 02:54:59 +0530
Message-ID: <20261130212459.85640-1-ertanuj96@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In ext_prop_type_store(), toggling the property type from BINARY to
UNICODE doubles data_len without reallocating the data buffer. When
ext_prop_data_show() subsequently reads data_len bytes from the
original buffer, it reads past the allocation into adjacent slab data,
leaking kernel heap contents to userspace via the configfs attribute
read interface.

Fix this by reallocating the data buffer with krealloc when the type
change requires a larger buffer. Zero-fill the newly allocated space to
prevent information leaks. The halving path (UNICODE to BINARY) is safe
as it reads fewer bytes than allocated.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 drivers/usb/gadget/configfs.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index 51df6d1..1fcc010 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1311,9 +1311,24 @@ static ssize_t ext_prop_type_store(struct config_item *item,
 	    ext_prop->type == USB_EXT_PROP_BE32) &&
 	    (type == USB_EXT_PROP_UNICODE ||
 	    type == USB_EXT_PROP_UNICODE_ENV ||
-	    type == USB_EXT_PROP_UNICODE_LINK))
+	    type == USB_EXT_PROP_UNICODE_LINK)) {
+		if (ext_prop->data) {
+			char *new_data;
+			size_t new_len = ext_prop->data_len << 1;
+
+			new_data = krealloc(ext_prop->data, new_len,
+					    GFP_KERNEL);
+			if (!new_data) {
+				if (desc->opts_mutex)
+					mutex_unlock(desc->opts_mutex);
+				return -ENOMEM;
+			}
+			memset(new_data + ext_prop->data_len, 0,
+			       ext_prop->data_len);
+			ext_prop->data = new_data;
+		}
 		ext_prop->data_len <<= 1;
-	else if ((ext_prop->type == USB_EXT_PROP_UNICODE ||
+	} else if ((ext_prop->type == USB_EXT_PROP_UNICODE ||
 		   ext_prop->type == USB_EXT_PROP_UNICODE_ENV ||
 		   ext_prop->type == USB_EXT_PROP_UNICODE_LINK) &&
 		   (type == USB_EXT_PROP_BINARY ||
-- 
2.43.0

