Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593326;
	b=ut6Mi8fszH5y5K4dzQdzFalrz/xvOKGC5uQ9PotOS2piWrujLlJw2DZjdA5cMPeJZBrN
	 VPEMXWKewxerYXVTKINN7yL8wh+zSWaA2fr/I8QBkoa08qlr1ywbDpdawTq42Q9nfaBs/
	 RS7wpPzINlB1VYwDI8DdjW82Ox+EEWUOdmGiiN9lSGT6fr/WhPV9Xq8JO5igYH8S4RjxR
	 zuwzqVDcl5zyKJBf7MMDsVNfNpraVX3lTeY4+H/+dr0Pptyy434cCxU0GYMTk3XaflZBS
	 d48TDExC7rxbbkrip5gbxWIKF7PS1OLezj+TJv+GuvpTo95i6r+h1rQff65XjRpDm3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GMxHQspQ512ERBNl2ciRmiUljyEuOo07EVIqEg9zU50=;
	b=k/vF7MNDPSsoUgktV3o3dkdY4TnTWHdJRGHwXuO4SPsjKp4sfghSsOoAHhNzwB4AxrtE
	 gHcaoNF84Ma7evaRoRRREMBkLmE7vs8qbztV9RrEkUt1CfFlOxcQGpeJiCNb4Kf2FUXmk
	 XYmtgO/rRfeAbD/0LzOOJ2SKIVu2hr1R4LmRBjlFYeQWydymYl0UOF2HPDW3hwFVtFeGZ
	 inqClDTc6tGyb8N2Qhet990WqTeae+EblD0Da/CslY043/4lv7iAz73aMupXBIEqjX1Cq
	 aZxJsOiNMEEfjGEpIWbDjC/KTFM3f94rrxxRWSEaJjJrF6HtihJcfw1WVNZ9PgemoRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=lDuIAyQ3;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 005AF606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 005AF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=lDuIAyQ3
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so3348937eec.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 03:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797593325; x=1798198125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GMxHQspQ512ERBNl2ciRmiUljyEuOo07EVIqEg9zU50=;
        b=lDuIAyQ3Vk3DPRCd3lsRmo2yy0t1a32+tW6upgidSYpTPbixP44t1BJqQVJipuIMuv
         qy36z8QrsTiIs6uPHXEijr8zUXJP/+lvjkDh4FTXMlETrGPtJlPs1EfYcp9uPV3dnIYl
         eF3vTiTcwlF3JVN1G71j+wez+XIJRTHYRVaS8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593325; x=1798198125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GMxHQspQ512ERBNl2ciRmiUljyEuOo07EVIqEg9zU50=;
        b=ONCPMouBoxND7fwqKZcCUx7OOHeI8nnEYgImZJvatrMU5EZjhONtKuYw+yC6vuQsVV
         jz/r3ElR0uZQyGBGB9J7XKf9SI6lXJ32vXgqUO+8ffrmRlsbweVwbzf09Z0mk+FNDVRg
         Os/jRm1umPzoQWSlktL19mhGkffsdZ1LDBRwLFs0jpjdOY9ldZe63a8ZWMgv8yWUuB9r
         lkYjDAKRniqw7XkvkMVqfppdPpWtJCNzJkv71IuBdL8eSDqoMlJROPnu36LhD5l7lApK
         Y4+vVTWo9LG9GxpfQouhCbt8TkfS4cM4nA8/zGUDqE/J6Q8bwotAgurJVh7YG+OMgSDf
         /+zQ==
X-Gm-Message-State: AB4q+uGwqx6FAkDr0PN4ZT0h6lyAwqfqxFdmSNGVtmhFXXkgfyCyG5Yb
	aLLlXz6R6Gfs4/y8d8IDiRBT6uwpYu+0CA0JSuLXUA29xe0k3nrK0iFN86gbtPjWFQ==
X-Gm-Gg: AZFdTZeOJm+kRpQ7vTXjTH3uJEqLP6OjhxaC2DHMasEaVS/a7DkSwEfkKlv+x4eC3yv
	xaB03qfJiYw1zhuuwaHjrg9qMuMJDFybQP42vVb49bKW1/5m+puiiCFNV7g9uNi9k27WBw6aKLl
	E7QxhT49RdGKpLNtzHBDBi0rRfoOvyuiSyEL6fcH6JZtAAY88XQQ+mMZPV7zzZfzl3Ns3MVcLhw
	skEs5qG65mIr+P4onNFC/ngf9yJ8AxmqACdRzkVQh82PT1JjV/jL86ayHLLYLJc9Wu6AfxlMYd1
	ysmeevnsUxeLrynFdDVR+SwpxM5zHJk7pj36KGO51EhZYZJaXMT/4ugWwmX7ZzqnRtGGzPzsRTd
	75cMZp+L9u6ft5ruYuQ3zEoa+MC6hAwnk8ktQ1S9SQRZbVJm5gu/W/ZnMTPL4X/On18KARticZr
	rvpspBCGnJQhO5AQbvQFe5+p9wvfg+F6AZqpKS+M5GL6mYYD476soIZt0+CW2VIIt8qJ+fEkDIZ
	0m40FpXa0P5OX7JUw7Nm04YyvwPv0kpQF7fdii3IbMxvA6ooHt0YVmIwtLukqF6aTH9pVgT+1Hf
	VuNXJl7qmy5fcMe5kUfJEJM28Vx9iI0vxlGU9nggqOiCS6dmJsG+p75rF98c4p2mjKLVPq7bUZ7
	8BiTnSnJ6haIBb5qCwC/GM7UQh8MjZStNnSOnhpsS3cU=
X-Received: by 2002:a05:7300:a286:b0:387:4975:eb1a with SMTP id 5a478bee46e88-38a7266475dmr6622348eec.29.1797593325021;
        Fri, 18 Dec 2026 03:28:45 -0800 (PST)
Received: from localhost (224.57.158.34.bc.googleusercontent.com. [34.158.57.224])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b7841d8409sm24393273c88.12.2026.12.18.03.28.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:28:44 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Oliver Neukum <oneukum@suse.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shivakumarmar@chromium.org,
	shivakumarmar@google.com,
	stable@vger.kernel.org
Subject: [PATCH v2 1/1] usb: core: sysfs: return -ERESTARTSYS when device lock is interrupted
Date: Fri, 18 Dec 2026 11:28:38 +0000
Message-ID: <20261218112838.3341286-1-shivakumarmar@chromium.org>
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

Fixes: 7dd9cba5bb90 ("usb: sysfs: make locking interruptible")
Fixes: 4e0197fbb0ee ("usb: core: sysfs: add lock to bos_descriptors_read()")
Cc: stable@vger.kernel.org
Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
v1 -> v2:
- Include all 13 -EINTR -> -ERESTARTSYS changes (v1 accidentally only
  exported the follow-up macro backslash alignment commit).
  
 drivers/usb/core/sysfs.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/core/sysfs.c b/drivers/usb/core/sysfs.c
index d22dc78457d79..9afea42726fe0 100644
--- a/drivers/usb/core/sysfs.c
+++ b/drivers/usb/core/sysfs.c
@@ -33,7 +33,7 @@ static ssize_t field##_show(struct device *dev,				\
 	udev = to_usb_device(dev);					\
 	rc = usb_lock_device_interruptible(udev);			\
 	if (rc < 0)							\
-		return -EINTR;						\
+		return -ERESTARTSYS;					\
 	actconfig = udev->actconfig;					\
 	if (actconfig)							\
 		rc = sysfs_emit(buf, format_string,			\
@@ -59,7 +59,7 @@ static ssize_t bMaxPower_show(struct device *dev,
 	udev = to_usb_device(dev);
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	actconfig = udev->actconfig;
 	if (actconfig)
 		rc = sysfs_emit(buf, "%dmA\n", usb_get_max_power(udev, actconfig));
@@ -78,7 +78,7 @@ static ssize_t configuration_show(struct device *dev,
 	udev = to_usb_device(dev);
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	actconfig = udev->actconfig;
 	if (actconfig && actconfig->string)
 		rc = sysfs_emit(buf, "%s\n", actconfig->string);
@@ -101,7 +101,7 @@ static ssize_t bConfigurationValue_store(struct device *dev,
 		return -EINVAL;
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	value = usb_set_configuration(udev, config);
 	usb_unlock_device(udev);
 	return (value < 0) ? value : count;
@@ -131,7 +131,7 @@ static ssize_t  name##_show(struct device *dev,				\
 	udev = to_usb_device(dev);					\
 	retval = usb_lock_device_interruptible(udev);			\
 	if (retval < 0)							\
-		return -EINTR;						\
+		return -ERESTARTSYS;					\
 	retval = sysfs_emit(buf, "%s\n", udev->name);			\
 	usb_unlock_device(udev);					\
 	return retval;							\
@@ -280,7 +280,7 @@ static ssize_t avoid_reset_quirk_store(struct device *dev,
 		return -EINVAL;
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	if (val)
 		udev->quirks |= USB_QUIRK_RESET;
 	else
@@ -335,7 +335,7 @@ static ssize_t persist_store(struct device *dev, struct device_attribute *attr,
 
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	udev->persist_enabled = !!value;
 	usb_unlock_device(udev);
 	return count;
@@ -461,7 +461,7 @@ static ssize_t level_store(struct device *dev, struct device_attribute *attr,
 
 	rv = usb_lock_device_interruptible(udev);
 	if (rv < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 
 	if (len == sizeof on_string - 1 &&
 			strncmp(buf, on_string, len) == 0)
@@ -503,7 +503,7 @@ static ssize_t usb2_hardware_lpm_store(struct device *dev,
 
 	ret = usb_lock_device_interruptible(udev);
 	if (ret < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 
 	ret = kstrtobool(buf, &value);
 
@@ -580,7 +580,7 @@ static ssize_t usb3_hardware_lpm_u1_show(struct device *dev,
 
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 
 	if (udev->usb3_lpm_u1_enabled)
 		p = "enabled";
@@ -602,7 +602,7 @@ static ssize_t usb3_hardware_lpm_u2_show(struct device *dev,
 
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 
 	if (udev->usb3_lpm_u2_enabled)
 		p = "enabled";
@@ -906,7 +906,7 @@ bos_descriptors_read(struct file *filp, struct kobject *kobj,
 
 	rc = usb_lock_device_interruptible(udev);
 	if (rc < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	bos = udev->bos;
 	if (bos) {
 		desc = bos->desc;
@@ -1195,7 +1195,7 @@ static ssize_t supports_autosuspend_show(struct device *dev,
 
 	s = device_lock_interruptible(dev);
 	if (s < 0)
-		return -EINTR;
+		return -ERESTARTSYS;
 	/* Devices will be autosuspended even when an interface isn't claimed */
 	s = (!dev->driver || to_usb_driver(dev->driver)->supports_autosuspend);
 	device_unlock(dev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

