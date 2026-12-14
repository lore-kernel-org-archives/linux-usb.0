Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288123;
	b=AUcguwfOEdTMuyY+73L6evS6oRng8une9+SXN34NS+Sf6CIdCRJNqO/IwCVbkCdMHqDE
	 BrAwQ1faLud+sXv38ZtL02vpMN4wRWphBo/wGVQ4PWRzNiaL1i0FNqppxx8O+a2xsj7vL
	 f9K+D5VWQ+93Op1pAFWSEnXDHhGyGmbb8Tw9A1AmZ/Yg/j7/U/4ogDia4EVfuf1AQznfk
	 ybuwOYNNjrxA3eFvvppu6iSCsK7kfdqxw1F9fWdfbF5wBDwONlyn0iPnN1wYGOK4mVODS
	 HtsmsLOj9yoh0DrNtnKpd14f/7skJxBTATuzmlGqjot3fO37rGZ4D5strMnFOQtVNbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=BomEgDKjHqcNXX7SBXfNyS3Fal4j/X1+jfQ3/P8I0cg=;
	b=31fhRPcoPJ8pFGwhfUxnAKVCALhp/AgQgxR7qCEX3uzcxdVCSJEDNRlY6X1PJFwtJjXj
	 dEM8psiONfavf7J9tQie+s5aU0JmopByoN16tk0f9M2OibqFxwm5yOt0OKsbOKmoNNqQY
	 D/KdPQsjH/9kTURZ0gcbkG/Tlb/jwWi5TWxiRPReSkMDop8jXgkz+mvp51lWJcF5X742M
	 FUiVcO9HOsj1mlPb1psy65bg2Ymd7kyEpUmAOGJ2cs1d3Y5ipB3RJn9YPPmomoiYXs3ln
	 gY+vsQ9jb8/ONCgIaFZL2viz4m6YBz/d/FpSJX9DYfTwCqVeZyd4liw4whNvDQ2Z1MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bit3zdDy;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426E8606A321
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 22:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 426E8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bit3zdDy
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a66so306552c88.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:42:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288122; x=1797892922; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BomEgDKjHqcNXX7SBXfNyS3Fal4j/X1+jfQ3/P8I0cg=;
        b=Bit3zdDyUhoHk7CBsfBq2UjHdLuqHmD7w1bGB886CKYA4KkbGNMcFsZIgGEYjGRtv3
         /mMtHxChwiFtAdR8yTV/goolndfSnT2N2twIy2iswWqQHG7t6ULVGhhdbn84s55nTFeV
         ixrq7NQ2Dl2TsQ4ch8IHXdP5JCVxSPTEchuMnQu2UZiReZtVOPwrPdtY27xYHxThT+/M
         WDDEMNA7ghNd5vKsXVwbY61SA3J0eY3oDOKJHm2Ki7zYQ24rXygx1C0mCSGps2OIrfKx
         5w+f1HIkNj9R+wL/n8lEjga7TXH1KRqZq+OLIYE4dNA14C8U97TS1JTSi8t85yecGWB1
         F7bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288122; x=1797892922;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BomEgDKjHqcNXX7SBXfNyS3Fal4j/X1+jfQ3/P8I0cg=;
        b=h0oF/4q1SjYhTYTMhZBECExd8SQb250sjAeHsx8b4jOsbvmZ/A7TgNemHVUQpg/TxO
         xnpM1Rez1MbdWWRaMqLdJxi03gzOjBbffYDZdlIhMvc1/XUcd17Is2tsR3ObmqB/V1oo
         cupt1rg5A7fxUvpOXS6UTxTgRw2zwUFxXuw//+fif64HGxrq8UEDPMJGckJVUNzcoNDt
         8HJ1mi8QnH5wiCaVpZlyYsgcGUnjzZ7/Y/t+OPFW/Bbgip2gEifdXC7Qar1xUV9lc52a
         oA2ebpen5zgBNR3PtjjZ6Sz1WclTxVDYgPPuxRdh9oDc9579H0GJPIYBjRkc+sCLG0vW
         2MoQ==
X-Forwarded-Encrypted: i=1; AL+hErGYNtX/h4e13FVgBfgCZxTylR0XFjg877eW1Ebz7H05hlVS+7xXX1dtIE9DSbvjzx2aC6tlomlFgTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBKT2a75tAqHoVb0DDo/aQ5pUWTVEgQJmFYJGagHUMHBxl2Ow5
	ZAU3hjqewHJL0OBOrRlBfZ497hMo6WsjjOLEHoFG/qDLIKrNc17kchF7I/mh7F3KSuUN9nePaGT
	CJQ==
X-Received: from dlbvg13.prod.google.com ([2002:a05:7022:7f0d:b0:1b5:9ce:e6d5])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7315:b0:381:c532:3d88
 with SMTP id 5a478bee46e88-389fc95358emr10614875eec.23.1797288121906; Mon, 14
 Dec 2026 14:42:01 -0800 (PST)
Date: Mon, 14 Dec 2026 22:41:57 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214224159.2498481-1-elkin@google.com>
Subject: [PATCH v3 0/2] usb: chipidea: udc: fix enqueue error cleanup and
 deduplicate TD freeing
From: Elkin Cruz <elkin@google.com>
To: Xu Yang <xu.yang_2@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v3:
- Patch 1/2: restore hw_ep_flush() on hw_ep_prime() failure before err_unmap (without resetting TD_TERMINATE), per Xu Yang and Sashiko review.
- Rebased onto next-20261214.

v1: https://lore.kernel.org/r/20261125222212.1434148-1-elkin@google.com
v2: https://lore.kernel.org/r/20261208231741.1857255-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (2):
  usb: chipidea: udc: clean up bounce buffer and DMA mapping on enqueue
    error
  usb: chipidea: udc: factor out free_req_tds() helper

 drivers/usb/chipidea/udc.c | 52 ++++++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 22 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

