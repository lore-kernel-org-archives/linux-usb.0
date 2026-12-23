Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999785;
	b=yCayoRaaitYCTg/xPPiAgc/Y7fNaZSbZya+ECIC5PiaTb+XVKg2SkPc3P3Xf216SW/y5
	 qwo7QYNKEhZ721JOoa/Si4hjbs+vhNwOWqYVSfRGh6oy0Ucrw7BWFGNBAK3vzMiXSpMCh
	 eiMeiUweiVr4k97FDb6ycoptoHiEkKy+m5uLMAkU3JNt1AatVaoxPk82MapW9GZ72GspE
	 YvlL4TAQZ7zea9Y9I7zs4kiPViS7PSslQpHebqNVLotDcAJI6VUdIQ5LdEc0LKwUQkH9V
	 HVOsUqd2N4VDc2cNhFP5mdyjRUouC6l+vseDQSJwSrYa5W3IRaPdPjha2l3/vpoS+Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=fR5RGPX302n3nsgkiOo6OmBg0+XKyCTFxjI+qMuE5Wc=;
	b=efg4aEb06LJEQyb8KNQQb6onC2QrghMf6O76fNLT/rS6u+zknGsvC7487LBroECBtWCI
	 AIE//hkj98ptws4eUhnJ5aZeVaiCx07segP/RHCRzrHY7G0xk3xqH/hsDBwycI7J20rH2
	 CAIh4p5Fy4EF2cukWa9Ep2jb6WTPQn/eJMhiTmF2eF9rL2c84xXC6iGTycdQVP+h1gLsJ
	 TR9ppUExwi1hqZGVPvFU6JcnLs8h99jniaDrivPoOJADZHPXrHclQxsBwAS0jlqJdjOds
	 Paho1JwlkjvRlt6Gb6YPS5emco2C1pI78LH4xsT8ZARIy9L7/XMurBogSvy2O7gjWLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xq0aqAqS;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0DC606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 04:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xq0aqAqS
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4a7de733fa9so1210906b6e.3
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 20:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797999784; x=1798604584; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fR5RGPX302n3nsgkiOo6OmBg0+XKyCTFxjI+qMuE5Wc=;
        b=Xq0aqAqSGxt1nvzgiYanFm06+ZDtg8yZOzg4Yk6Z9N6bcXis0Q6N3tAfVBWpCbr2Y1
         HptNmfcxtaYRBgxUynzSqKUOw4V+s9eaK6/O9lesx5/861nkudZ7sjiDhVGVttar3RZK
         RXldy+9+9dtHy55dpnS/KVGdTM8ORSE7L6MCxqamQS3cFMpNjBHYgPKmXI7O0DwbzU3/
         sTpJWz9lv482GKiEh9lBVkAH/DKIiB9K8U9W6eO2Y6g793xwifI8WCCNP1C5R7nIstLm
         wChE2TG8vgggi8yckiVvWBPNp/iVmXsjeSO8/szgfKTQW8437tCbqjtUzA/mTVqI2RXu
         utiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797999784; x=1798604584;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fR5RGPX302n3nsgkiOo6OmBg0+XKyCTFxjI+qMuE5Wc=;
        b=xzGKjjDShiQLWtkqlxSO9XKXoCzPDhsraAfqyIirycqV/iJX5o0ZGTu+jkgrSigC+d
         qMURWHkqcn5lLjE4Iol941D6pHDqQMkdpzxQQKet86Y0g3H9nDNP6zukB9e3Nb8G4C77
         mXgX1TL/Isa+7M755TqXBOvNacXT5qyjW8xHx2yujUqabcsMLXi1JmZ1fwf8qdANvvWj
         fjMu+dnZ+AX8trPajIQ0EN61/diKLndJKMLCtO9ccv8RWX4vArbXxb1tu5a2jg9gdFZe
         2aOT1TelTuKs5Ab/XP0U28bQo2VQNWWNmw7mbk8THuWed/NyhWrHz/26+xPyp6lbQTra
         omdA==
X-Gm-Message-State: AB4q+uE8SAHFmCFVauKWEs3JmxKAM6QA6XBGxy1Q/vweRk/JsUC/5TCS
	7n2JGXtgEJTYmEIcYNfOga3xyoe0WXeLILvQ5mJWM+cwutIDL2JFIN1wUYULqFaTY9BBJHz7BaW
	7niJOcGtmjH5K1XPXGCp7mxK9CsN5CQjVLRnVlSj/U685N7tX4ZVV0K7bKwSwJlqG1L/gl/7yuZ
	+iQJ5/5gBKkmgbI8MURlahKkUJiIzcJXD/TTDMwhEDJu+sRRH2z2GdeHvSu0jervKKQbhQieB7
X-Received: from ilbdv5-n2.prod.google.com ([2002:a05:6e02:4005:20b0:555:7751:cd9b])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3094:b0:585:ffab:1c9d with SMTP id 5614622812f47-589a3974fdfmr3528288b6e.62.1797999783439;
 Tue, 22 Dec 2026 20:23:03 -0800 (PST)
Date: Wed, 23 Dec 2026 04:23:02 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223042302.4184323-1-zhenwenliang@google.com>
Subject: [PATCH] usb: gadget: f_ncm: free the pending NTB on unbind
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Neill Kapron <nkapron@google.com>
Content-Type: text/plain; charset="UTF-8"

ncm_wrap_ntb() collects outgoing datagrams in ncm->skb_tx_data and
ncm->skb_tx_ndp until the NTB is full or task_timer fires. If the
function is unbound while an NTB is pending, ncm_disable() has already
cleared ncm->netdev, so the timer no longer sends it, and ncm_unbind()
does not free the two skbs. They leak when the function is freed.

Free them in ncm_unbind(), after the timer has been cancelled.

Reproduced on next-20261210 with dummy_hcd and the host cdc_ncm
driver: unbinding the gadget while it transmits and then removing the
function gave 60 kmemleak reports from ncm_wrap_ntb() in 20 cycles;
with this patch, none in 20 cycles.

This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.

Fixes: 6d3865f9d41f ("usb: gadget: NCM: Add transmit multi-frame.")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/usb/gadget/function/f_ncm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/gadget/function/f_ncm.c b/drivers/usb/gadget/function/f_ncm.c
index 247a7fa41e37..35e405ceea17 100644
--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -1781,6 +1781,12 @@ static void ncm_unbind(struct usb_configuration *c, struct usb_function *f)
 
 	hrtimer_cancel(&ncm->task_timer);
 
+	/* drop an NTB that was still being aggregated at disconnect */
+	dev_kfree_skb_any(ncm->skb_tx_data);
+	ncm->skb_tx_data = NULL;
+	dev_kfree_skb_any(ncm->skb_tx_ndp);
+	ncm->skb_tx_ndp = NULL;
+
 	kfree(f->os_desc_table);
 	f->os_desc_table = NULL;
 	f->os_desc_n = 0;
-- 
2.98.0.rc2.307.g244b56dba8-goog

