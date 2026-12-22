Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983148;
	b=J/LcInTY9HE10/yqP4isjqkfh/lxsJaXN/bz8PgLJ7XzYAJdmzjTgsYyYqmSOVEJqVLP
	 b7OwZmNT8DCB0xSHwkBF4hR9lcefbuT/qE9jz+AVGSaapQsmSG2SwpQy3QRnFu1tj/07S
	 /cKa1dnXmfsqaB3K5YMPBSwkAeOMZ+IfJ3hvUaZrwbO51ALwkRFyFHXqdATxaN71uYN/3
	 +30Z7aEPBHFy+1wMK6YLUP74QV9oUFQlQzrsAOSlxX7d89wdcGeS9CHgIuiwzNIeIE98N
	 QAgCyAyehanvJazLWkmQzm9USzCnEW3vDuQwtr7QWDBWX2uecA0uUrMdwpvc/xP4hvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=cLOuneANbho0DAJNm4WVggVR8SHs7y+g8OubISWXrA0=;
	b=Gf6/hrb4tyIHmg3sfPm0+FFFc6c518yDqbq1pxhd3azgcPjMg6d8aBna5FJ+vAxZc1pA
	 CphWVc4n5h1u8UT9dzFE53YqodLrEm9W6liadr4rMWu0IEmxmHrSe8zd6vNxLkxd+MA8G
	 1W3gsZVcZN16BH6vXAfr7GZESlOkm+q+/ArGjWgC9ye14Bc+sWM7AOfAWIsEW2vh0ZNG9
	 KZ9rb8Dcy8xCPYsyred+boMDmPy4MrTTYFfB5VPmKMbOmSEQ+EH1ng59MLpgKX9WcosR+
	 Bo5fLs8pJyOG6lVjTl8u4FBc3mNlcEsSqOgL96E0Ij2xx8php1lvL0VTEyuVNrOcn+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPWBnfdW;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E26606A333
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 23:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E26606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FPWBnfdW
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5804db92640so1519504b6e.2
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 15:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797983146; x=1798587946; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLOuneANbho0DAJNm4WVggVR8SHs7y+g8OubISWXrA0=;
        b=FPWBnfdWDXuwdYh6I9tLvf/tYZXNeCR2AgzjPv2+QjZ90GqfckxvxVHr2Gm2y3FdUh
         xRNycMdjOJYH1J/wqix0eneQCZv1VTLQwG2SUX8it76sMuomc3w/PGyBZ1lmOnmEi0dW
         l+v6SN6lt8yS8BWPoYfAqxg+lkL87NO1g+pPJJdyGE1J8v8BbvWlv1zKJX5XrIE5DsFx
         pjJ27CW3ZyBp8Q1bk5f4gmctwRnE0VS1dQqOoL2e8HdNRnH3Ppl0N3yZoni+nflbgYrC
         xYcSwc5NU47SCMR1Ht+pxQIXAFtsLO81x218rnRMkg5H+xsYiPW5RXnojZSaS/8GjZ3G
         LlKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983146; x=1798587946;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLOuneANbho0DAJNm4WVggVR8SHs7y+g8OubISWXrA0=;
        b=z+KyGqra0d71tSLi4Kl+6KYO5Gqe0whLSKdenXwXNEHH+dZ6l349w+C4q5rThW/LH9
         tWTylk+/bABsh9Ox2bl0dzilZDkZx4MimWrkiywu+reJvHctgibn7JpLuY2V6mVSlsUL
         KZSz41KRm1vAXpj/bwKT2ykDOKXvBqgeMARxBo2XiUFZVLy69tBZ4WQIkfxL7S2V2r2D
         JF+we60Y/xB4kyS2UbMsYv0S4GoUcuyTbJGJc4NKJHHxU4FlwWF/twTjiKZ/nH1SB7z/
         Yh4vRW9NiLiXxO8uBiIpvxqXRoGsYsnsE3IZf5MPb3l1vX/zysywlz9gXnFMiUrlW/Kl
         K+3g==
X-Gm-Message-State: AB4q+uHqWz+rtoqKZMWNDgKAE8m3r2plPhT/oi0FSvLsdqm+ImUd/DV+
	5kVKfkmK2QEgG0Chw70nc68BrxbPNGH7DERmtKaqNfO26bTRROaAukXvdLOZ7IXBxVzeDkLg7iH
	LueL34N/o8x4HcNoeDZYmJ3drJE9YlDd6/rVKVH2qu8tfYM8ANtPRRJzPG6N/4FjKPnVVo/eNjc
	IqOXrhHBIjBW7n+ft9yx1HMmAwMfta2IUcd/YsPe7S+Awe/cXJale9dNaAN76IG/1OHuB1V3Rc
X-Received: from iogp30-n2.prod.google.com ([2002:a05:6602:c3de:20b0:9c7:5697:9ad7])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:299:10b0:586:429a:9e5f with SMTP id 5614622812f47-5899d0adc7emr2349777b6e.46.1797983146336;
 Tue, 22 Dec 2026 15:45:46 -0800 (PST)
Date: Tue, 22 Dec 2026 23:45:42 +0000
In-Reply-To: <20261222234542.3626363-1-zhenwenliang@google.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222234542.3626363-1-zhenwenliang@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222234542.3626363-3-zhenwenliang@google.com>
Subject: [PATCH 2/2] USB: usbmon: don't let a blocked text reader hang bus removal
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org, driver-core@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Johannes Berg <johannes@sipsolutions.net>
Content-Type: text/plain; charset="UTF-8"

A read() of a usbmon text file sleeps in mon_text_read_wait() until an
event arrives, inside the debugfs file operation. When the bus goes
away, mon_text_del() calls debugfs_remove(), which waits for running
file operations to finish, but nothing wakes the reader. So a read()
blocked on an idle bus makes the removal of its host controller hang,
with mon_lock held, until the reader is signalled.

Register a debugfs cancellation while waiting, and have it wake the
reader, which then returns -ENODEV.

Reproduced on next-20261210 with dummy_hcd: with a read() of
/sys/kernel/debug/usb/usbmon/1u blocked, "rmmod dummy_hcd" hung in
debugfs_remove() from mon_text_del() (hung task warning) in 6 of 6 runs
until the reader was killed; with this patch, the read returns -ENODEV
and rmmod completes (6 of 6).

This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.

Fixes: 49d200deaa68 ("debugfs: prevent access to removed files' private data")
Cc: stable@vger.kernel.org # 6.12.x
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/usb/mon/mon_text.c | 32 +++++++++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/mon/mon_text.c b/drivers/usb/mon/mon_text.c
index 4c8e2518e407..5a239cc00229 100644
--- a/drivers/usb/mon/mon_text.c
+++ b/drivers/usb/mon/mon_text.c
@@ -89,6 +89,7 @@ struct mon_reader_text {
 	size_t printf_togo;
 	char *printf_buf;
 	struct mutex printf_lock;
+	bool cancelled;		/* the debugfs file is being removed */
 
 	char slab_name[SLAB_NAME_SZ];
 };
@@ -477,20 +478,40 @@ static ssize_t mon_text_read_u(struct file *file, char __user *buf,
 	return ret;
 }
 
+/*
+ * Called by debugfs_remove() when the bus goes away while a reader is
+ * blocked; the removal waits for the reader to leave.
+ */
+static void mon_text_read_cancel(struct dentry *dentry, void *data)
+{
+	struct mon_reader_text *rp = data;
+
+	WRITE_ONCE(rp->cancelled, true);
+	wake_up(&rp->wait);
+}
+
 static struct mon_event_text *mon_text_read_wait(struct mon_reader_text *rp,
     struct file *file)
 {
 	struct mon_bus *mbus = rp->r.m_bus;
 	DECLARE_WAITQUEUE(waita, current);
+	struct debugfs_cancellation cancellation = {
+		.cancel = mon_text_read_cancel,
+		.cancel_data = rp,
+	};
 	struct mon_event_text *ep;
 
+	debugfs_enter_cancellation(file, &cancellation);
 	add_wait_queue(&rp->wait, &waita);
 	set_current_state(TASK_INTERRUPTIBLE);
 	while ((ep = mon_text_fetch(rp, mbus)) == NULL) {
+		if (READ_ONCE(rp->cancelled)) {
+			ep = ERR_PTR(-ENODEV);
+			break;
+		}
 		if (file->f_flags & O_NONBLOCK) {
-			set_current_state(TASK_RUNNING);
-			remove_wait_queue(&rp->wait, &waita);
-			return ERR_PTR(-EWOULDBLOCK);
+			ep = ERR_PTR(-EWOULDBLOCK);
+			break;
 		}
 		/*
 		 * We do not count nwaiters, because ->release is supposed
@@ -498,13 +519,14 @@ static struct mon_event_text *mon_text_read_wait(struct mon_reader_text *rp,
 		 */
 		schedule();
 		if (signal_pending(current)) {
-			remove_wait_queue(&rp->wait, &waita);
-			return ERR_PTR(-EINTR);
+			ep = ERR_PTR(-EINTR);
+			break;
 		}
 		set_current_state(TASK_INTERRUPTIBLE);
 	}
 	set_current_state(TASK_RUNNING);
 	remove_wait_queue(&rp->wait, &waita);
+	debugfs_leave_cancellation(file, &cancellation);
 	return ep;
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

