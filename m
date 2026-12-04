Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351364;
	b=OQiZkagxPBFEf5LmWjfz/0ur8oVqPGEj6cGZVx1vTGbwNjW5SlUrW7dXZ9O5iCGPl1TZ
	 7pWLxnBBG5rWdgaf8wpm8TWntC3Qn7iQxztNXtPQ862HMMXW/Ynwyx24H3tpqs37jbK8R
	 AyKWQSrLHau1qHZtj09G3tcYfaBTxjUZ0bHAf+7aWpGJIYZb9Yvfr0esYBmVjH3ZvvB1j
	 2H9zqzkdE8D+R8a9YGcRq+SXDOr+D1j6FBHAwwduScvO5XvkLBc1qnwCuSM9PTK1wN87A
	 MZxTsA5OLDwR683wf/Lzv2sQfbj7sp9J3KUgukSQb1KL9N5F65Omhj3beXFvdvrJVkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351364;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=mXRWwL06jXSMvZV8mnyhA6fw5IayG6B5ge2VM0Jryy4=;
	b=kHoqEcfJ01XrVSHHgBroSxN/NO5HO/NK30E5QF9RbYZe4eHoXWcVYtNctv0RR+MzLVYU
	 F0cx0u9Vfi8z0rWIJJ27AyMUEmnsVnD6GrJ2x/Ssn8tS8i6ln7XTKp11UsWRsv9VUB6am
	 DGy9bctAHofYLa9y0jb7eAUZ0LUyCeEstC9PQXkS3gRPvX0gDrBxEJy9GTq4AqshU1OgW
	 VYe08MW68ssdTfLYfa12emvTGMWxb7A39OhhX9jgXH2jkkmGhX/tGuTWsznywGGJxsblO
	 NiWSAU5a+EnY8waD93PfM4FNuyaVGUwmMP/lyYOdsJt7+U57mfLbvCTmL6g7Cbpvu6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="mJCx/rHz";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70861606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 02:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70861606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mJCx/rHz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=mX
	RWwL06jXSMvZV8mnyhA6fw5IayG6B5ge2VM0Jryy4=; b=mJCx/rHzfMeZFdPwvK
	Z8WnsqsgnyJSzH9uQDlKsqgPzNI1heaQf9yXwaqZ3dMkpiB4P2V1rea4ziksy/jL
	72nSlhxmhCbd6wwD3CUCVYukGL5xxUndvdsfoCfuNF3mJVgTPKbMXJlMuG06Yv7S
	7AuJveCIBC0ejQDuAee5MYgak=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCn6hlmJRJrVIDZJA--.56786S2;
	Fri, 04 Dec 2026 10:28:55 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Alan Stern <stern@rowland.harvard.edu>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev
Subject: [PATCH] usb: ohci: use IS_REACHABLE(CONFIG_MFD_SM501) for SM501 glue
Date: Fri,  4 Dec 2026 10:28:53 +0800
Message-ID: <179635133288.74470.3309482874196875020@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:PSgvCgCn6hlmJRJrVIDZJA--.56786S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyxurWrKr48GF1fJryDAwb_yoW8GF1xpF
	4fZa15Aw1kGrZ2qa4DCanxJa4Fkay7Xryaga47G3yUZFWjva1DtF98tFWrJF9xXr4xGw1S
	qFWqq3s8uFZYvaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyGQ3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gfBimsSJWezPwAA3V

The SM501 MFD can create an OHCI platform device even when the MFD and
OHCI drivers are modules. In that case the OHCI module currently omits
the matching SM501 glue.

Check reachability when including the glue; retain the built-in/module
linkage restriction.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: f54aab6ebcec ("usb: ohci-sm501 driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built ohci-hcd.o on x86-64 with GCC 11.4 and W=1 (CONFIG_USB_OHCI_HCD=m,
CONFIG_MFD_SM501=m). No runtime or hardware test was performed.

 drivers/usb/host/ohci-hcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/ohci-hcd.c b/drivers/usb/host/ohci-hcd.c
index 129468b1efc25e8e9881ee09b9ef52cd371aedd8..acfc83fc45d8248bbf0cbb9ebce5dbcaec61afff 100644
--- a/drivers/usb/host/ohci-hcd.c
+++ b/drivers/usb/host/ohci-hcd.c
@@ -1268,7 +1268,7 @@ MODULE_LICENSE ("GPL");
 #define PS3_SYSTEM_BUS_DRIVER	ps3_ohci_driver
 #endif
 
-#ifdef CONFIG_MFD_SM501
+#if IS_REACHABLE(CONFIG_MFD_SM501)
 #include "ohci-sm501.c"
 #define SM501_OHCI_DRIVER	ohci_hcd_sm501_driver
 #endif

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

