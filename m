Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983147;
	b=3Irqq+wUxCbQx4gGLkWs3wasr9v5iRyR6rWBHSQVxM3r0C2NohQX4Q5cEvLyBdi1gmqW
	 Or46UYZ5YlurTUlMmCiAnjdeO/TmeQq/Ch/BbSFv/hqKkCJ/ao6io8ay+NG/eTtesHexR
	 Vmjz+4yazdLZqPYYfWLvs3hKgaqY0rEfFLgh1wierBCgS49jzl2gT09a0ACaAr6Ved4G5
	 /DH9jlBWySix0kNUgs0BH0SA5Vknr5h5lNzB3eqZMSQWtP7sbCQjDqDKM4xb30VHHhnrA
	 nLW9kOFpanRlfanZw7V4xEEg6DdaNGDsFm2eBglpdxzmnL4IGeR/1GOg3pOVOcudUHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bXOI2e5Sq0wrptGPn3c6qAuouEOUOhc3YuH/3kYWkEE=;
	b=Iq2GzMq2ZCorpU185e7TPoKxhE9TRTiJrcKnTeRQTQro1yHCkYHfBLk/y5MpVBtBkwyz
	 mV7+wonYl+G+LE4aFW0Z0N+BO230S4VG5eU7jxHFYcW0qu3Nrt6Yl1fgTLvKGq35BvYWE
	 822MrQQqyTceKoRFGMqRMKiEB1CRvBNnSIKa23euYqTnAc/o2TVnEuiw9t63kjUVopM1Z
	 09x/7tkWzIHhxSXJKGYa1XCwy0w06zCy2QMXpLULY8BIrv2EZa3X/m4HameGl3vBqRB7h
	 rsBkwLusVORnS+2x5C/weETHXe3dZYPFX/HQEFO3l70TTotaNvhYpfdxQ63CCAiuqWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kMrZ4Mk4;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF8B606A33B
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 23:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF8B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kMrZ4Mk4
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c734afb8deso1415074b6e.1
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 15:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797983145; x=1798587945; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bXOI2e5Sq0wrptGPn3c6qAuouEOUOhc3YuH/3kYWkEE=;
        b=kMrZ4Mk4VE3PuBxWIUKentYI1d2e9zUSZGtc5tmyJCz8aeI4QghZ41TkseMj/btsPk
         i0T5TA/Wge8rCoDeyU9RobuhrwqPDoiw7tCibD/kEd6J+XbPUaWZwDzHSndz1jyDb618
         BMdzovgA0d06Z5CQH/4dR6Vuo6gjBVT/7vkNbiR81kPK7mhe87dWbrdZzS6Lk/mxFSM/
         cO5uc+5bVkAsDSx0VmP6xc5sPlc8l43YkS9xSGKZYEzfUtyH6cayKnZPdFvSHypr9SkG
         w6tDpfE3DD7LFlmsKMYttR1P1J7eRx8sxVHXd0bCqxQ7d7TcxiWvbJ9vh4S606NgSb6C
         HHlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983145; x=1798587945;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bXOI2e5Sq0wrptGPn3c6qAuouEOUOhc3YuH/3kYWkEE=;
        b=uRTQDXL0gwtdirXDbrBVdO7hXckAnSktjMo0FhEkCDBmQnagJ9bgM1j5I04dCcWE8v
         BCuQyMokwTOx3m92ZG28/oiCY49OA7DQpaC/eCf4FJwsBz7qAa76Ocp6DnSngvxU5rW+
         eZcfvotymrEG6kZQr1YBxbxWwyw9J5Mx8wsUwmF66/xojPSTkaJAOVbWpiB7sFBIfU6Z
         PSnkd71G4+C9rXdZbRUM8QguLk8NLUNT3FNcvDX8ZwRXl3Oaq2CzqzpkG5gThJclRXhj
         GDi1YLhBbZuYe0RS0ZtVut6yxwSZoncBpj6PUknYZjOEmvjLgIbiIFDMdvwTw3nSQ5/V
         zu2A==
X-Gm-Message-State: AB4q+uGIkUGseGRu/5pib82RLqqkCOme4ijmTF5vs60Lod4mSQhKEGAp
	p7a/rO7zyrSYggQGu0kjMIkZ50qmKws60KdBVMiE9A4etp89Z9mkTsW9wnHs6KHASBpPKCZlV63
	nauFLQsNJ19hOH27pd+7F5nl/cqEohsl9SjnZIzeeiAyRGKPSKfML9DD2SucOV7/ICE6uiFssWg
	baNuMYSiwBDqbj3lgqaWv2F9XBMWrugUuz72mUo4iSc7ia4kCtCcIHOz0jRIqmFy74Fr6gtqAG
X-Received: from iocow8-n1.prod.google.com ([2002:a05:6602:c5c8:10b0:9c4:a4a1:b54d])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:4704:b0:57e:6f22:6430 with SMTP id 5614622812f47-589a04966a1mr3927505b6e.3.1797983145158;
 Tue, 22 Dec 2026 15:45:45 -0800 (PST)
Date: Tue, 22 Dec 2026 23:45:41 +0000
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
Message-ID: <20261222234542.3626363-2-zhenwenliang@google.com>
Subject: [PATCH 1/2] debugfs: add stubs for the cancellation API when DEBUG_FS
 is disabled
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org, driver-core@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Johannes Berg <johannes@sipsolutions.net>
Content-Type: text/plain; charset="UTF-8"

struct debugfs_cancellation, debugfs_enter_cancellation() and
debugfs_leave_cancellation() are only declared with CONFIG_DEBUG_FS=y.
Define the struct unconditionally and add empty inline helpers for
CONFIG_DEBUG_FS=n, so that code which is also built without debugfs,
like the usbmon text interface in the next patch, can use them.

This patch was prepared with AI assistance; I have reviewed it.

Cc: stable@vger.kernel.org # 6.12.x
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 include/linux/debugfs.h | 34 ++++++++++++++++++++++------------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/include/linux/debugfs.h b/include/linux/debugfs.h
index 5fe583c19129..dde5c4f82edb 100644
--- a/include/linux/debugfs.h
+++ b/include/linux/debugfs.h
@@ -73,6 +73,18 @@ struct debugfs_short_fops {
 	loff_t (*llseek) (struct file *, loff_t, int);
 };
 
+/**
+ * struct debugfs_cancellation - cancellation data
+ * @list: internal, for keeping track
+ * @cancel: callback to call
+ * @cancel_data: extra data for the callback to call
+ */
+context_lock_struct(debugfs_cancellation) {
+	struct list_head list;
+	void (*cancel)(struct dentry *, void *);
+	void *cancel_data;
+};
+
 #if defined(CONFIG_DEBUG_FS)
 
 struct dentry *debugfs_lookup(const char *name, struct dentry *parent);
@@ -234,18 +246,6 @@ ssize_t debugfs_write_file_bool(struct file *file, const char __user *user_buf,
 ssize_t debugfs_read_file_str(struct file *file, char __user *user_buf,
 			      size_t count, loff_t *ppos);
 
-/**
- * struct debugfs_cancellation - cancellation data
- * @list: internal, for keeping track
- * @cancel: callback to call
- * @cancel_data: extra data for the callback to call
- */
-context_lock_struct(debugfs_cancellation) {
-	struct list_head list;
-	void (*cancel)(struct dentry *, void *);
-	void *cancel_data;
-};
-
 void debugfs_enter_cancellation(struct file *file,
 				struct debugfs_cancellation *cancellation) __acquires(cancellation);
 void debugfs_leave_cancellation(struct file *file,
@@ -466,6 +466,16 @@ static inline ssize_t debugfs_read_file_str(struct file *file,
 	return -ENODEV;
 }
 
+static inline void debugfs_enter_cancellation(struct file *file,
+					      struct debugfs_cancellation *cancellation)
+	__acquires(cancellation) __no_context_analysis
+{ }
+
+static inline void debugfs_leave_cancellation(struct file *file,
+					      struct debugfs_cancellation *cancellation)
+	__releases(cancellation) __no_context_analysis
+{ }
+
 #endif
 
 #define debugfs_create_file_aux_num(name, mode, parent, data, n, fops) \
-- 
2.98.0.rc2.307.g244b56dba8-goog

