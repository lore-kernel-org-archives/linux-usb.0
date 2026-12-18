Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589026;
	b=QxYBf3AvnMv3lqwSq8IgO79Of1kCzdeMBGqAofL+HCwYjgKSQKY7GbSs+u2sYd4C2E1V
	 ZG5nzv0d4KViozeclPQbh+H6FmMH/+I/aKrZ4EkZ/VnpPlQU4wr6z3bJXMQmchq7G4YEu
	 AFxDxn+XBoqyJzVBH+5K6unP851SjhwntEQGqSudJKh7DDjkEtZ+WhWtI2Ba1hOo91PWq
	 n7t0KwyWfXod8DsCecezp/Iw+Bl3ZKyRE0PV7axvC3TE1AzQCEJ0ceQs+wq59FO9ToCwQ
	 ZdY/sF/xeMsVIxZKcOocscHJlPsw3ZIK0CZiPwTEqQUEbL0zUgcTk9A8CGvicHwHSfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=G9sfEY14W8hFq6MpkYQwiN0LHoLMIyBOMmkkTtf3CjA=;
	b=doErJKWJaQ0LJ9FSpR8MH4ywwA8XGYogEMYwWaaUSjEGHdHi9GiWVxwf0eYIrcdIqc3v
	 iPSwNJI14Yz87SqErOazmeTq0q4vGCIXf/CKGkX4HoIXo0UV0kjEEiYRhNAADbJXqLeS0
	 PrV9q0ipvklsql4FRGGL+yuUwCXlF2D+8KfU/renHHdxtirKmihLdUqxgDc7yjpW5uA5f
	 0sIBvT8F65mTk79zsOnJnqDkaFK6L2PWr7gNci7zexne2BGwGfmSXPmLL1bj9A90hQLOn
	 poLuNh2BzlAp8JWLqcJVjpKD6u+jpZT2fLP+zFyNDU6GRzC1mJX1doazhFxRxb3VeBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hKXHrVAf;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081AB606A334
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 081AB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hKXHrVAf
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so2692483c88.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 02:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797589025; x=1798193825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G9sfEY14W8hFq6MpkYQwiN0LHoLMIyBOMmkkTtf3CjA=;
        b=hKXHrVAfxh9Rwb3Jm1jlE5mHTDc613KXfxcqdDZFJLUVTD3N0x38HgBKfLa5FJ+7Cp
         qE6GW+OzalQZACqFMeMJzpi2Cq6tWGLTp67Wd/pHToxeAU5/VRHAj6N9/tf3h271JKaY
         fFdRkSfOSzY97GCe+kZf87kEOrKhx+JNmsYIg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589025; x=1798193825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G9sfEY14W8hFq6MpkYQwiN0LHoLMIyBOMmkkTtf3CjA=;
        b=L3bSwZ8hsXwRjIMJk19xzUfIHONrecHMH09dcgCuxo51F6VnzufTIpk8J+E4EAUZG4
         W69Xu3RnOsMWc7g2cJbxmQmbjW0TIY6ZYP3CIvJZQoTBTBP3HYNLtFfwbkwWE9Q0vjUb
         LEUw4EtfdZ7LpvNjBb0c7mVN2T0WuBV4DPmiXxS6ffRh6sPtpYitsOisaNoeUtpuiAq8
         aY83sCAVoS9lmVxlWG3AxJ9NIu1HkXhfOdrcTduwQkRcW2f90/1VQzPGhyVU2iXdcj4E
         1wm4uffgYXxGeN43JozA7uKJR4xdPoZkz7w6307EmN6bacH6snlH3ZesqbP5WvV83NXK
         PVCg==
X-Gm-Message-State: AB4q+uHS5EkZ5m9uJsBEZ9O/Be8UwajWsm2Q1Ym3Qf/0EX3+7EZXovNB
	c51/fa0lDsAuZM3Sr4uB+xZ4zSFiBTvWVTvghBXqPR6Y7j/2ZP7l55u489sfl5aVjA==
X-Gm-Gg: AZFdTZcUsvxfuCAbcrJCaPXwYjXw4WYPuByy9DD0jEGuk8bACPf6dWceB9vnWXYk8/F
	WE8LfRyxts6lo+ekNP8dKjErouP9bGuFANZvxJRTY0aPf8KW/HAlzif+NY4YT9hDdQFh4vkvu4u
	JkrnTvFqMnYfPwAmvKApZbwWiaA1Pul5L5ZCwaMHZeXH1PPCsK39CcAvJAWrhGQimFzAnWAIQCC
	qW/8QdSTMWmnQi/YPRK2HRIFcFFCey1LfB4dXUqchbwBn8NVBPjtJvW9jq16r75z0vdiy2nw2JK
	grt2vL2H5RQJFneTWWyTZC6wFOGdkNCV27e8t0JKDpA6cl2h+bDNRnj/QTD/Cwhe+icGOIIafY0
	sVbXbT7GS9SypnlTPlTnLJ24RBHCGOXOiulva6COzd08cxa00GaE1yolQueDfyVX2Kfd3KuwzL6
	0009avG2dL7GZHMLN1kTJCsYvKeDU8AxtSZnTMcPNsEb+aFDeg8pyUcN3OtnHNZGKjSdMcW2LTF
	BGyDyY5wTyKY7BFj2bH2Yh47GDKvtu6nqJCztnd10dzMxy3D3wjrE3/sG0K+PeP/Hnb2/f6TH25
	DCxooAqPoWyiGUNAykPu1Tlr8+BEhQY/89DEjPElI2mCoQzmEeHIcROBJMPlvR3FL/mqI87Wm6Q
	20zarFTTUWXB6zRp6Ub+qJw==
X-Received: by 2002:a05:7300:748e:b0:389:d450:8e4d with SMTP id 5a478bee46e88-38a84d4fec7mr2033489eec.7.1797589024819;
        Fri, 18 Dec 2026 02:17:04 -0800 (PST)
Received: from localhost (224.57.158.34.bc.googleusercontent.com. [34.158.57.224])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a419cb30dsm27120165eec.5.2026.12.18.02.17.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:17:04 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shivakumarmar@chromium.org,
	shivakumarmar@google.com,
	stable@vger.kernel.org
Subject: [PATCH v1 1/1] usb: core: sysfs: reject root hub removal before unconfiguring
Date: Fri, 18 Dec 2026 10:16:41 +0000
Message-ID: <20261218101641.3284611-1-shivakumarmar@chromium.org>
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

Writing to the "remove" sysfs attribute on a root hub is supposed to be
rejected by usb_remove_device() with -EINVAL because root hubs cannot be
removed. However, remove_store() calls usb_set_configuration(udev, -1)
before calling usb_remove_device(udev).

As a result, writing to a root hub's "remove" attribute (for example,
when userspace such as usbguard rejects a root hub after an -EINTR read
error during suspend/resume) unconfigures the root hub, unbinds the hub
driver, sets maxchild to 0, and disconnects all downstream devices on
that bus before usb_remove_device() finally returns -EINVAL. Because the
root hub remains authorized, subsequent re-authorization attempts are
no-ops and the bus stays unusable until reboot.

Check is_root_hub(udev) before calling usb_set_configuration(udev, -1)
so root-hub removal fails immediately with -EINVAL without altering its
configuration.

Fixes: 253e05724f92 ("USB: add a "remove hardware" sysfs attribute")
Cc: stable@vger.kernel.org

Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
 drivers/usb/core/sysfs.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/sysfs.c b/drivers/usb/core/sysfs.c
index d22dc78457d79..ebd9521794b78 100644
--- a/drivers/usb/core/sysfs.c
+++ b/drivers/usb/core/sysfs.c
@@ -763,8 +763,10 @@ static ssize_t remove_store(struct device *dev, struct device_attribute *attr,
 	int rc = 0;
 
 	usb_lock_device(udev);
-	if (udev->state != USB_STATE_NOTATTACHED) {
-
+	if (is_root_hub(udev)) {
+		/* Can't remove a root hub */
+		rc = -EINVAL;
+	} else if (udev->state != USB_STATE_NOTATTACHED) {
 		/* To avoid races, first unconfigure and then remove */
 		usb_set_configuration(udev, -1);
 		rc = usb_remove_device(udev);
-- 
2.98.0.rc1.299.g237ac43ce3-goog

