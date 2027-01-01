Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819588;
	b=Esugege7/bHUloQJb4XohwEh0Flz621Pz2OAYvmUA5qEweRqa1Jz9O7Ca10I2jdktzx4
	 TxuYYn5T/xYrAM2RZq4zco0U9cJ1BLtYMOVYNdmZlcve5FdQBH86oSAKWrCV4Awv33Kpk
	 bDeK2fTxcjie2hXTI4XrqVrU6jBAgvlA/Al9AXQy+DbPTN5zbN7WWDC4kK7HPdNyw3oUi
	 ZjXbj7MQzN5/lLg1B6MdQzaIBPH7cV55MrIk6UOOCTtucqZtBqQMmFaR++HxuFAkWpoPD
	 1+vqwU9hSrGw4JfG1RD+yaXYZ6eMfPdstKtAnR7D4KQZOkvjmqq3ZsjtZWQ8K8/yiDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fThQNL4NnxvbM+Usoo/B8aP/J8D/F+694Z4JiFtnl0E=;
	b=iHYJO17dzSnvg45TYArGxpgRsljSj5+MUU2jRzSfp2iUcajTlIAyfV/jwc86hN/GCpHU
	 HdCBe4ubnhd7kFyjD1T4E8dNM8aGSY17Nzye8GzLhHthKSxL61aG3e0q7Y2lgCELwMOtA
	 yyWEWHKS4ZsBDG8Z7nU7+Q7fAlZWDOlRc4kuNX2gJ1l5rGHwu3XdUXFvYhC0bQwFYArDu
	 3inplnPhmkllkDJVCobQQpAueQfn3jSicJdQYZpic4rzT8ddMGC/nV95k28adfNA50yLC
	 t8FVZ8WbZwVSL5eH6NNJSQv07UIOunYam6ufvj7l0v2WyAI0OqNuZ0Py3aEnqG1FfYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=HrKsQqFM;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4EE606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 16:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=HrKsQqFM
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-954564905e3so1069463585a.3
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 08:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798819586; x=1799424386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fThQNL4NnxvbM+Usoo/B8aP/J8D/F+694Z4JiFtnl0E=;
        b=HrKsQqFMgSbu6UMoxtbtA+J9SvBqp4CBRSrhE9g4/kP0olalDgtcKcCqsaEu3CO8Ql
         JkDlmf7wo+Pmf5ifNa4ktGLMzIjRDwbRypGZMDpuo2Oac8aZetMHXbY2KkEkzdxQvHo8
         EpaAxQaJlAExvQjnxxP2HPcsFApgCCBlfvkzeiVhRvOV0U8+4Q//awTU3baDwYTy9/aK
         dxu5XVNbgghccyl9ajQ/Jr5GD4J2fvXoJXbV7WF0UzueNCqoXtM7sTU5QyeyS3Y2D1gl
         6gumDtXqNgSTn+QAxo/N602yAm3rNlOIp6uwSdHgiqoqVW5CHTuphx6mUm5kHekGNi5T
         hY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798819586; x=1799424386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fThQNL4NnxvbM+Usoo/B8aP/J8D/F+694Z4JiFtnl0E=;
        b=MQf6dppzZxOh7CQLxBCFWl/ouZaMOqBUnGwRx0UXihjCv1ckcRzzoVLJW7YdO8/pT9
         kZIX7mym81QnjouhjHA8meMjtcBsZU9TFlpQHdsPrLclGg4wxn1O1l2SYU/+DcbMxTob
         WiKVsErh6OQUa/lCwtOUyj2ACW10RakUO7H47SWeBAhcLw8qQlIKAea5mOLiEbq/TD9U
         odDw0e13t2X9b4XVD3yAW8zPqnkhsR1S87otQwavL1oM/5DcWOcCa7xp3nAD11PUz16C
         WZ4NyDThKpPiX5iwxkc+R8nXuCNecVadvwSGxX1GSWOzLO7g+n8JIAPXre3g+CmsERaJ
         6RFQ==
X-Gm-Message-State: AB4q+uE3FlhLVisACpQSKEnRzFzfYKdIxkbMKuk9QbxNCcqpwpOiayCY
	S4NcVrNX7SFzlCR7YTO7Ki/Qa/tWdqRodESKg+YGpgGgaJgrkA3MKtS/uZ6xMoCdXS0=
X-Gm-Gg: AZFdTZdc2hLHf4XzV2EpmsGStsRMS23i5bwVXUWvo8XNZYCfyOXio3NsL6HNWRdqJ+b
	SkN07r61/pbVOVMdKq7V5ozlmUnFhyrHO/NVaGgFBDMbYLkFuThmTzW7a5RMmEPQfefCA4mCwvU
	8t5Dqzh3X6tMEWhFyHJSsEtQpyvwZX8iQm7FuVq1XnRn8ceCGp6BgKtqvF6toNqrUbdF86Jj7dh
	IXd+DjKpZOrL93coJqNfnnFym13uErcRlGc38LOc4Sw5wc0Fm0qbDjWXI0nVYP5kMPAiybBi36P
	WNU1fOTFkt+n+O1S0i9jpYcuVt8KM9GTa+uElYQzqqQRSv5qiB32CagX6Zl0yLLl13QoaXGA1yV
	atdTqXkJvY5hoGRHWewxLPiIpikkwVRK7lvSYgdG5+WSVt2vdCbUS13xj12AMR8zC/nhFIzAVyt
	vqNrM/mPC8L3EpjRBkUCws/ywkrKzXT4sXRTgvzujuRnC4Wj9Xrqter/BbTlmNYfNcsZUe0+3Lm
	os3UkH7NvbLv+1q1ankUficM7/b4JaXX7+C8hllTeeb5Uz+3jH2ryrCqIDNE46arG2EB8L631hj
	6pKrLOB1iVZOglzEcI5JZ5LURxB7oh5icPMhL7O/bAcDqEJoHesBBPmaFlMrGrDDI92wGVIJu3i
	FtK329uow4hrA2NfplQDvxbfdKImhahwm1cjFS7BxAw==
X-Received: by 2002:a05:620a:44d1:b0:94c:c657:1a65 with SMTP id af79cd13be357-9562c002a24mr6302860185a.57.1798819586615;
        Fri, 01 Jan 2027 08:06:26 -0800 (PST)
Received: from localhost.localdomain ([2605:d580:1408:89ec:f9e4:54ba:f382:9dff])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dffe2adasm3041515485a.35.2027.01.01.08.06.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 08:06:26 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: composite: skip functions without speed descriptors
Date: Fri,  1 Jan 2027 11:06:25 -0500
Message-ID: <20270101160625.44487-1-bugs@stellman-greene.com>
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

FunctionFS can bind a function with only high-speed descriptors. At full
speed, SET_CONFIGURATION makes set_config() dereference the function's
NULL descriptor list. With only set_config() guarded, SET_INTERFACE
still crashes in config_ep_by_speed() if the function has endpoints.
Skip such a function in set_config() and stall SET_INTERFACE for it.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: 5242658d1b97 ("USB gadget: Handle endpoint requests at the function level")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on ec4bfec84a86, arm64 QEMU, KASAN, full-speed dummy_hcd, HS-only
FunctionFS: no more panic; a privileged test module's SET_INTERFACE stalls.

A reproducer is available on request.

 drivers/usb/gadget/composite.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/gadget/composite.c b/drivers/usb/gadget/composite.c
index aab72dc06436a..adfdaec7ff8da 100644
--- a/drivers/usb/gadget/composite.c
+++ b/drivers/usb/gadget/composite.c
@@ -1001,6 +1001,8 @@ static int set_config(struct usb_composite_dev *cdev,
 		 * configuration's setup callback.
 		 */
 		descriptors = function_descriptors(f, gadget->speed);
+		if (!descriptors)
+			continue;
 
 		for (; *descriptors; ++descriptors) {
 			struct usb_endpoint_descriptor *ep;
@@ -1920,6 +1922,8 @@ composite_setup(struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
 		f = cdev->config->interface[intf];
 		if (!f)
 			break;
+		if (!function_descriptors(f, gadget->speed))
+			break;
 
 		/*
 		 * If there's no get_alt() method, we know only altsetting zero
-- 
2.53.0

