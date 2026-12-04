Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349200;
	b=coNmMTykUzbbyqy0C4PADPncfzrsE93l2Ecsjc489Yg6GrK/Fwpr4iS5yyxYuOdYDAf9
	 IPLWqdPbW4w5GSt9B9/gDpW79sWBOMJQnonljF1C33EfvYb8S5q9vpG4f6HpOujYmDAiX
	 cSgJtVRKR3x9pq8u1D75jU9QIrx50crDxi3N6GufDtQFgyT8TWUA93tp0DGLB5nqzSEEJ
	 10CA/Jl/LR5jEBKCoIvjQ0/AE1EWz5CV0odmNHX3858NLurPBxjY8asQEbCxgBhdhF+76
	 OfT1NP36+OWnxHInb7KWL9tcGaY6/XtBFOVnsliq2YqkDnPHHtqS7iTvKRUNAegD5Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349200;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ZTT1laSsuVsFfQHauZUlEGYKwZCh9L4HlGdkCb/3bwc=;
	b=d7YxQaisDVbCm6mWWcK0ye8cTuBnvWk5tTZ6SGef09wjInZwmf0QmaW1JPnIBDLPlbSP
	 ydX6vjR4LhaIVsL2u20JyZpn1e/x5p/19bywwS9qJN08DzE8kFFmFbFkfPFbGegqs0xeP
	 9pTlQgk1/QD9lgNwZ447yvuFairqpP3h/bFEXIup62JQ/B13QoMOCn01WsRKAyQR7dvvE
	 5JkFa5SnpliZJcEsFrFeq4lHU4LvUBl3SlQQCYamFMUuvx/dR6BzfQJt9fFjOb7JSnCAt
	 TYlrh03LZoDe1Rvpx5NJY7F3kcL7V0jx5taHHSRrwfU47gvpSEGUrtVDUgwPmVBkEnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WQG6uamE;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0D1606A322;
	Fri,  4 Dec 2026 01:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WQG6uamE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ZT
	T1laSsuVsFfQHauZUlEGYKwZCh9L4HlGdkCb/3bwc=; b=WQG6uamE/1Yem2Z7dU
	kXAvnw+Xyv/U6lflAZy39UB+EJ9zLmw7xmEn2jsgwPkLjI5dSmd0sSA7MA3ncmH4
	eEYsNYRt5Qa0W4HHtqiFf9eXGqsrwvsA6alCdPVQVCWyh9LvzmZZEPedo2oueJjx
	Ub8Q2aYfN+e0RAn2/zQ2nSScU=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3FpEBHRJrKpk3Jw--.98S2;
	Fri, 04 Dec 2026 09:53:06 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Peter Chen <peter.chen@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] usb: chipidea: use IS_REACHABLE() for CONFIG_USB_OTG_FSM guards
Date: Fri,  4 Dec 2026 09:53:03 +0800
Message-ID: <179634918375.74470.14982859118717970691@163.com>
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
X-CM-TRANSID:PygvCgD3FpEBHRJrKpk3Jw--.98S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw43Ar17Zw1kAFW8urW8Xrb_yoW8tFWUpF
	WUA3yrJFykG3W7Aw4UAwn7u34rGan7JFyDKFyxW34DXF15tw4UKa4ktayjqFnrGr97Kw43
	tF4rK3s3JFWfCrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRpT5kUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gKmb2sSHQJOcgAA3-

The ChipIdea OTG work and initialization paths use different tests for
USB_OTG_FSM. With both components modular, a plain CONFIG_USB_OTG_FSM
test selects the stub even though the FSM code is reachable.

Use the same reachability test for the declaration and the
implementation path. A built-in consumer must still not reference a
module-only provider.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 57677be5ef83 ("usb: chipidea: usb OTG fsm initialization.")
Fixes: cf4f21938e13 ("kbuild: Allow to specify composite modules with modname-m")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built ci_hdrc.o on x86-64 with GCC 11.4 and W=1 (CONFIG_USB_CHIPIDEA=m,
CONFIG_USB_OTG_FSM=m). No runtime or hardware test was performed.

 drivers/usb/chipidea/ci.h      | 2 +-
 drivers/usb/chipidea/otg_fsm.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/chipidea/ci.h b/drivers/usb/chipidea/ci.h
index 97437de52ef681a70cbab1c0f4d94eab5139e7e2..f0151b4711547430fb142bfe28edeb4550ff108f 100644
--- a/drivers/usb/chipidea/ci.h
+++ b/drivers/usb/chipidea/ci.h
@@ -460,7 +460,7 @@ static inline u32 hw_test_and_write(struct ci_hdrc *ci, enum ci_hw_regs reg,
  */
 static inline bool ci_otg_is_fsm_mode(struct ci_hdrc *ci)
 {
-#ifdef CONFIG_USB_OTG_FSM
+#if IS_REACHABLE(CONFIG_USB_OTG_FSM)
 	struct usb_otg_caps *otg_caps = &ci->platdata->ci_otg_caps;
 
 	return ci->is_otg && ci->roles[CI_ROLE_HOST] &&
diff --git a/drivers/usb/chipidea/otg_fsm.h b/drivers/usb/chipidea/otg_fsm.h
index 1f5c5ae0e71e782d76ab66390e465affaf8a1bd5..409c6b566886237f26dac107ce8b883c4d969655 100644
--- a/drivers/usb/chipidea/otg_fsm.h
+++ b/drivers/usb/chipidea/otg_fsm.h
@@ -61,7 +61,7 @@
 
 #define TB_AIDL_BDIS         (20)	/* 4ms ~ 150ms, section 5.2.1 */
 
-#if IS_ENABLED(CONFIG_USB_OTG_FSM)
+#if IS_REACHABLE(CONFIG_USB_OTG_FSM)
 
 int ci_hdrc_otg_fsm_init(struct ci_hdrc *ci);
 int ci_otg_fsm_work(struct ci_hdrc *ci);

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

