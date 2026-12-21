Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844497;
	b=WEqgXrVZRaUtI7EqJpUzYnAikjq2Xw//wqXJj0pp2inAQ8PBxU70/Cl8jsT2ibbsmvJx
	 /CKWJcUNCVlEyitaMcIJemNi14YrgFkozUrmJcYrhnjjeLxy5qctdBuVeuDRLyBvXdYSm
	 hCvJac357BA6PgGx7jhdmWnL7WtmF0lNXWkZtBW3bUOaIwEOOBt+wDsF5FAqnhAh7MZzE
	 9lpCzcnCTDNegi+8eSSqLcENzb3InpkmwdwQfJyzmjBBACelKkyyf1aNOaES6io6QkLc5
	 THEwQsTlBdrUd4N+50+9jaoLjndAs+SQudbGM1kY/qHqnpKaR54AthL889rihgsIHAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ywvh54eWwHjonp5BHnyqeRq0u+Jw89CiZp2HIetkeQ4=;
	b=OcwcVegEqMTxyGpQ75jcTfWfJUSLizC+/h+AV78HSR98yEm8ZQAUzGrzQ1ycVx40TaGu
	 xj/liU18bv4mIwmfsyXCPOOu6SzxS6BcsohBJlA38QvOd98rFxfweDeaPbIojGVArw52J
	 HgbEBHbkMNwDOdoaKCNNy4AUVrSDwHPQgYQ2OFtkIOENl2GtaOLJfnXqU8joDYRdtvJ0N
	 KmtMjHpPH/KPPcZ4DiR2TKFy1W2LARkr4hEE5oUijyK7UAq1UvWhxYfvqWTN6AGLm90j0
	 2gLxeDLPACcuriR20f8zx3YKfNqGmtrh6gD551ISIe3RnZUrSCIER8LljABn3D8Gtaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KS7yK9oC;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0900606A332
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 09:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0900606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=KS7yK9oC
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so8526832eec.1
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 01:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797844496; x=1798449296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ywvh54eWwHjonp5BHnyqeRq0u+Jw89CiZp2HIetkeQ4=;
        b=KS7yK9oClkDCi+42NMD1++7BQeoJmqyHzh4hAjQ+ADWwrUAbfpAxv4n5zNy3c/uepX
         BznOtB00n0lvibpGu9PpnRaxD/Tx3/gE/JjQQrb+gTCmTxqyPrWSvJGzjYQnWlBd4+8J
         0ULmkAX8zEv8KhzNa6oYjSWBSgr6VLblb9AbE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844496; x=1798449296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ywvh54eWwHjonp5BHnyqeRq0u+Jw89CiZp2HIetkeQ4=;
        b=Ivn00mu7xhzu4fegh4o1pJYfryENmjU8356yB+rv/4awenQWgOPeuJotRCxbjczSAx
         cwhixJNqh2g7UZmuDWrareerHFsbZp9fa91+UBymrhBEQI8IwPYcU6lNrDeGZ0YhCA3D
         s7YtHnstqBjpMEcsH6hhT3LY5ivigI6+jrcp++sodfqUjLB1EzdICv135QmdBKI7sLEj
         TX4hFGWK6m/uX5HVvivsSRqyPn7ABVFNJ8BPh5m25KSP3oC4Xv5PiQYY94cJTiYHYwCx
         JEsQm9C4wr6XGMz2fgyY5suEBI6qHtkwC/YChJ3sZPDqu5fzHywOkAqmLNQN92sgLgqq
         NCVA==
X-Gm-Message-State: AB4q+uH46yKsogm7K4z7GdG9UOx3rVfjrNtSo7B/Opvn7TMqOpwGnSia
	kXjE1g8U/5PT3im4KirJq6abWskUFsgSYJB7m2kcOVF6S8cdhy/D3l8tNLtHOBKuLw==
X-Gm-Gg: AZFdTZcZOh2h140fAe4JaeRZbsXERp4+Pf47JgUAfNhl8n40FARS6Uk4fL761Erz4jt
	hrUFONpiJ9qZaq5Ta/VGcHViNl08LyiluLTWiteVN954sqh+caVPCX89yT9rghxH86G4iSfzVfz
	xNQEP1rKmaGaIN1p/y0XK/jLqfHERx26U1pcmqfcLdKNNjddyH6owG/7nweMk+/86q3JCHxvLKs
	WQDQOiC3sD0qTYzc9wHWTXTrGj57rkD57RfqI+BNKxCANPvReYWBIc3nc5Sdml/ZWSp44GTwtYi
	OTJSQFfrxmBZAcHff5zVWcx5lgwyiog6003pE0ncZjXZgdZMYsAn5HJr39fmi3La53NS0Pf0rmn
	TQlc/WwcRNUyKO9qKKuMNCn58nQBT3avqEYZaorXKwmXaZv0cmOdqhNVCn+RKI5aQS3h6lFe4l9
	EdUUbkPyCH0OzoW9YgC9iJvrMAf0axOFBRNaSyGywU50GK/V+nwPn6d4xR4ESXcHBuMqQbu9nEs
	QhhB4TfYoKiyZQRu0qrstNDKzvotb7fn9XKOwU/43rZxS/YGELio+274V6hW+mihF1mJf3t4wMe
	YR7mdKnFdP9Tcihc+gKRvch1Vbm5IijXnDD+TtLrhunLf/jJkq6FW7cUra44MjBKAIjcmuXEluy
	U2lk/o1snwg9eYjAYd5Km0sq2
X-Received: by 2002:a05:7300:5415:b0:381:c532:3d88 with SMTP id 5a478bee46e88-38a9cfa8874mr9712777eec.23.1797844495537;
        Mon, 21 Dec 2026 01:14:55 -0800 (PST)
Received: from localhost (158.137.197.35.bc.googleusercontent.com. [35.197.137.158])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a9a392856sm22009766eec.23.2026.12.21.01.14.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:14:55 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shivakumarmar@chromium.org,
	shivakumarmar@google.com,
	stable@vger.kernel.org
Subject: [PATCH v2 1/1] usb: core: sysfs: reject root hub removal before unconfiguring
Date: Mon, 21 Dec 2026 09:14:49 +0000
Message-ID: <20261221091449.3574914-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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
v1 -> v2:
- Removed blank line between Cc: and Signed-off-by. 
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
2.98.0.rc2.307.g244b56dba8-goog

