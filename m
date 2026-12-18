Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591983;
	b=MREyI/WEA+ar8jrAfcLOL5aoxq3noMRN3GeWX6B8C9/3H+gSSG3Mr850kSCBjb3h0ybA
	 Zor8gr18CGs1hubV6l6tBHMm84GZc5vN9lfk2ecJVpuCu5wgFel+iBbshZwzklRtyKyY3
	 N9NTdVHMaoCaC+yZP8YDWJpZHCTeLLnayDcMf3uu7k0ZdB0cBscTwPZT8dNepExnplZg7
	 mrjnQTOcSlHZRyKG1vyDuShfb6y6OGCUYRGlpLWT5gZUF1Ho6AezPmkJ8B1HylUi6M/aD
	 qIpMu7ZZsl4ZdluiectRqPyS2ugGC7272BZR1G2UJOMoLM9KMHaON2cp1MeTxw5xXtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O+V7gJ9iB0yWXnF5t4Fz8j5IE1RH924qAtaMJulEU14=;
	b=j0P1f5A0bz8a7D7hm48n2vMh2qjw0NAGt1jIs762pZsruUTScy8jVYcDSaQmoQjGbi8E
	 53ZlIkY8Q6cbmpWP3Ls5JqfecJCnWvfsaRpuAbcbLbeenTVCWkxV5bDuKJiLviwT6P+OD
	 PBy5j9E8RM7IH4MWqEZi7qxydFJaDsxG+RsetRYdLIrNd1pXxCZPc89gMspZAE2wM8SYB
	 0JF/h1Nk/3VufJBxG9T3MuMDtj47/iDzKqPqbTlAXQYYMW00E1ysLMCXwZbbD5R10BDo5
	 1ydbhtw2XlOWPH8k9JwMPsNZjHcPBu/L7rF+0NfE23fwFljtHHd742elkmgGuQeZViA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SjFPb1y5;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288E6606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288E6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=SjFPb1y5
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a3c08d6928so2744981c88.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 03:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797591982; x=1798196782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+V7gJ9iB0yWXnF5t4Fz8j5IE1RH924qAtaMJulEU14=;
        b=SjFPb1y5a4cr62Rp0sIpoL0MtPdu6uHTXBG7ZIrYKsDyxsmxBqSRTbg8/DSSb7Zh2p
         TynrnQno1tmLE0KXdT66tAt41YaOO4K4U7Y7nvqBfhkQSIS4GyDL2NFiMauDtCW53lkl
         /Uzj8phmFhJGhK424/TG4jvtH6KHht20ZShs0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591982; x=1798196782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+V7gJ9iB0yWXnF5t4Fz8j5IE1RH924qAtaMJulEU14=;
        b=sxczz5wnbdPumq3dw/pc/vubqZZa3L58Pl3gfBBS9joSKqPAxIxMcvc7iIVHRsPYvb
         tVLUrG67ZmMDztBvMDqLLGdJ9xkBh52eDNQBnwKCTcafycDKk/HgMyoSjTz4rsyjgLW2
         AxTuzTvC4LYtNZYBhHqGVw64swZxc5OS0wQhgKTj50elLzZrw2apSvzJT0YfMq2f3F0I
         7WRK16TJsn+Bo86RsoOh6iYhaTLG9XjARmH/cs6WTAp++OtDj0C36AUWqbDNne7Nh9tD
         pJZbtZQ9TYtx12XXApRX+NtaGv9sr9F4m6uOC0dhekpmmt5KBr+nhiD6oGsYz0GEHdMt
         plMA==
X-Gm-Message-State: AB4q+uG9fCgDmFJE3W6HVHBHnDLdkwIsFNS9QBASx+Y64IqLEmODVGi8
	/WFooyQ53xabYzEEqa+ffOkql4jQHr+N61Qf0xw1sykqifgzucTBX931NwTlz3NiJg==
X-Gm-Gg: AZFdTZctfAG20DWK6rF3+MRE9QBw3NZ671A1HznUPpGP3OmCofP7SRXkr1QnpuY84tb
	ezksALeXmdrwrfb5tnXjswLy8hTz99rND7DgfNKAwA1E5OW0PtfIWIyW7X4JIV5wJcfNkWwDk5G
	ctpw6iJa3uk84xDKtDBkVnXeMKBviIjNSCnH/0t6o0Ru7DGHSEFnr4C0E17ZC/sik4FIdub85AX
	kWBcSzEtZ77vYwnECs0aTBpLZ1mtWwBEROvb6c3qjx2F1xL+43ZeygGNFgWVyKKyj8olFDoAo6P
	9yQL5yjQnqx2wUvFcppgHIIhITkMfeTcnxMBJr3rSMqTRq3AYKBlEa5Ly5+lyZcw+V7W9+l/bhU
	MnEH+IflePLYyK4a3oslHaUcQGuRde915Y/TjnkjsyEP3D+Bo7gAMmvkJuyLRsfxE7x62rr1nV/
	kcC0y/fGMSK5AlZC4/PTw6LR8LyKo9CNr07BuavMyiqj/Lc/aPQiwtQH8Wf7PBVjhR3MD8yPLbP
	FCqTK7H224PoNUA75yZ06C74aFAeHOQ74knyTxnHGuocgToRHjtuH8QrsNcGDmB8pO7CsQvZVTl
	6Kszt2dp5Kw0wPtrY1dKA6kKIL9C/eutm8sZmw9PP388YU3Q2C4Jk12KLAZn7vdRkGXDDWL6uxV
	NBrNmn3HZX7IQ3hugWZ1y6W1nXQ==
X-Received: by 2002:a05:7300:748e:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38a84d4fabbmr2358983eec.5.1797591982052;
        Fri, 18 Dec 2026 03:06:22 -0800 (PST)
Received: from localhost (158.137.197.35.bc.googleusercontent.com. [35.197.137.158])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a41a682d0sm30879382eec.27.2026.12.18.03.06.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:06:21 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Oliver Neukum <oneukum@suse.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shivakumarmar@chromium.org,
	stable@vger.kernel.org
Subject: [PATCH v1 1/1] usb: core: sysfs: return -ERESTARTSYS when device lock is interrupted
Date: Fri, 18 Dec 2026 11:06:15 +0000
Message-ID: <20261218110615.3324913-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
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

USB sysfs attribute callbacks that acquire the device lock via
usb_lock_device_interruptible() or device_lock_interruptible()
currently return -EINTR when interrupted.

When a userspace process (such as usbguard-daemon) is blocked waiting
for the device lock while another thread (such as hub_event()) holds
it, entering suspend freezes userspace and interrupts
mutex_lock_interruptible(). Returning -EINTR prevents the kernel from
restarting the syscall after resume, causing userspace to fail with
EINTR instead of transparently retrying on thaw.

Return -ERESTARTSYS so interrupted sysfs reads and writes can be
restarted automatically on resume (or converted to -EINTR on syscall
exit if an un-restarted user signal is pending).

Fixes: 7dd9cba5bb90f ("usb: sysfs: make locking interruptible")
Fixes: 4e0197fbb0ee ("usb: core: sysfs: add lock to bos_descriptors_read()")
Cc: stable@vger.kernel.org

Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
 drivers/usb/core/sysfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/sysfs.c b/drivers/usb/core/sysfs.c
index cf4ef7fccbe18..9afea42726fe0 100644
--- a/drivers/usb/core/sysfs.c
+++ b/drivers/usb/core/sysfs.c
@@ -33,7 +33,7 @@ static ssize_t field##_show(struct device *dev,				\
 	udev = to_usb_device(dev);					\
 	rc = usb_lock_device_interruptible(udev);			\
 	if (rc < 0)							\
-		return -ERESTARTSYS;						\
+		return -ERESTARTSYS;					\
 	actconfig = udev->actconfig;					\
 	if (actconfig)							\
 		rc = sysfs_emit(buf, format_string,			\
@@ -131,7 +131,7 @@ static ssize_t  name##_show(struct device *dev,				\
 	udev = to_usb_device(dev);					\
 	retval = usb_lock_device_interruptible(udev);			\
 	if (retval < 0)							\
-		return -ERESTARTSYS;						\
+		return -ERESTARTSYS;					\
 	retval = sysfs_emit(buf, "%s\n", udev->name);			\
 	usb_unlock_device(udev);					\
 	return retval;							\
-- 
2.98.0.rc1.299.g237ac43ce3-goog

