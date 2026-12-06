Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525119;
	b=LHcoi3HgValo+kVIvzZicF7Ms9SslfMiUNXgPFDWApNra6J4EGPytuHcQO+1rjUoO3rU
	 3+Yv/oUAe3a9Ss5P6Pezexhudtf3eCbCgn4QgefpwylGBbxp0oDIVjOf/LPbsXMakGnzF
	 dEt5wKsWGijClzzhksgb12I02qnLFhcmqmddLWAARsopyLBJEiPF50TmL1eZOqUmBvGZn
	 y8e+k4aSn52PQEYLZNHpczR8dQQO2TE4eQLSODW+Cq0p2CP+v9w2zLbgGW7VlEoSQYItR
	 Rha0pZCrWUX9UaJ2ZDAw0yEq8qt3KyOG7owrfwcQBw0lL89OqTTiDppsd4DwS5W8p7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p5rnA0p2L/aIR63JtLjJrAu3uU0XwfScvP8KSP56v8k=;
	b=KrjSY4NNcU2Mp2C+N6x/0j97uwGouaBHEHZ7z6crctzdQQEkQBU/m4vnXwgPOxBxPv53
	 488m3uEVv932jcagFXlVLwLK4MV2j9GG3ONKC7uANzfa8aYecY0nkIWOba1xh+zAFu1Sq
	 PF64YRqw39ZSoJKjLqPKPzRwuOEpEwUrXQCTxGExEVdbI1jmv7fRS6XK098kO2CceOLya
	 E8CdITRUnYxfKn+UxO97+7BhgQVjYWMHKORIJKbDjj7bO5UadVpOZ3ZEnXlX9bwdUAXye
	 MOzFp0UfdrS+k3z+xeDiukGsXOzB2HnT+qmZKu9ynVzl+dMW7tlLdFQLo7Hrr2DYbxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XxSU0kus;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE9460A2637
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 02:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE9460A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XxSU0kus
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso3203860eec.1
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 18:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525118; x=1797129918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p5rnA0p2L/aIR63JtLjJrAu3uU0XwfScvP8KSP56v8k=;
        b=XxSU0kusVKUVafM1yjMZsGqaJAknahCdS6dPKsSvh5VkmkToc7LX4U9T8kJMUnIKUE
         fgIqw4UEJgaCwH2YKPt987SV8ZVoapuo8x8bynQBhtpOBobodhtWnFngGRayK/H7CJ7L
         2iagVKCmvtY/cbTHLWJNdSk6GiZslMWzTq7QKtRwzy5SHqCq6P/LgkdHiEihOMZ5CLrz
         zq7JYPaAMjunHs75pxU3O/7a+1S6jo7flzTpEy0c5odiOAOXDQRvitNi7VecrFMhBBOp
         rAZe6if1gq81ADQz0NDYho5r1/Dp21DZ2dGUDvyvY1Yg98vafa91NufLJ7KbMQw8sWH/
         +KQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525118; x=1797129918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p5rnA0p2L/aIR63JtLjJrAu3uU0XwfScvP8KSP56v8k=;
        b=xtlBLRhUSTW2hm4NouHdHIGJWwkC/woRVi4EmmP7N4BS+QSVqUrUQdl8c9u9wBJK4j
         35GecjiPksxlIjUaEqeOjW7GDX0NAVhIp26zdPeN0H8VS+kEWURjPnuOYUuRNHRopbPM
         UA5QAyHCaPimMeH9/yeHiCSo0JvgK0h0M6mZ/B0OGbh55KQPN2bCH/IgqaTJvNQ/+mDX
         T9jyx1/G8Bpfam0ZyzSwj3H5MU8uaxXgVWyeIiYXi7PQKdvDOPYnAZZKXTJYbOt6JYFP
         Ly+piG/84+SBmj2kdv9WWUOvc4m+nRqs+9U2bJ9YWSTJd0mrsAyLVY1FYjjwRZYuyZWJ
         bNWQ==
X-Gm-Message-State: AB4q+uH5r5vT4xqmU2jtn6js5UY65u/rmOGbNE/8F3PGadRei9K7afL0
	MNFgY7xeUizbOQaayJwJKoehqwF0a4y26+R5avOCEw1HVOS4I1wUQJuR
X-Gm-Gg: AZFdTZegcL2s3ZzjeboOs/92QhmY6Zbwt+YLx3gGkk9RhdXGsoMP0c9GMNvg2KYVN9T
	n6BgGR604ZlTsjZRva39QCXc4AIja6rR3UBF0WBHzfi6SXso+TQYAio1jt26DTToNUBBeSlX1bu
	yCKOdzWohbz/lpJKgDg30hIRAaGEh2h42S4s2NoQ+tguJ9XNUck8BYnUg9k58ZxnKXu4Ks+7d13
	nrqk4U3cDTaVX94Ka5xHLkjcZ82S9Uz7vFzYxBXaMrm8Q2OruEZRqAqTaD52hPS6rfUyryOoTn9
	AHtFKo9LXpvBI4ButI5EXzh6tuGECoJuPaHtPTGHR+PYPuQbUJ55FHaSBcMuAkvoo1Ufi+E6wDT
	qrLQT0Hun2aXGuGuJyC3nfd5NEzD9DNRmIByBf86oVTiE4Q6PTk3yR1TEncvEl0r6LNwcxJa7bE
	5wH/w/dpoL6ALKoJWHRX/0NDtTtXPFP5qzqJOVfm7y3zHPQ8Lrl+PxqXpuGfEi8hwC9hxwcdnXi
	aG/ScqDkmIM8zGcN4QtXn/w6mFLeIwPHa2OmN7jsnYQyoW5Is80JrhlqHfvRjgaBqv4pAoKj93k
	kOoi9wOUoEhfChRTEpcY0UhZ/NX5ncjVFTtlyshq55Zvs49XSpZ2Z3VVnzOSH1k84LKMIYLjT+U
	U9KtPuwuQR7YBoUh9HtRvuEW/sijBkXFUnTfXd5/5SN/JDofKlycNO9jaADE2fVJo8adYHg6Doj
	unvQ==
X-Received: by 2002:a05:693c:69d8:b0:387:435c:c223 with SMTP id 5a478bee46e88-3875218f94cmr6280398eec.32.1796525117900;
        Sat, 05 Dec 2026 18:45:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:17 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 08/12] usb: apple-mfi-fastcharge: Serialize charge_type access with a mutex
Date: Sat,  5 Dec 2026 18:44:52 -0800
Message-ID: <e9975a8ccbb9de751a58992b60e943d100020b45.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

Concurrent writes to charge_type from userspace can race: both
threads may read the old value, send their USB command, and write
the software state, leaving the cached charge_type mismatched with
the actual hardware state.

Add a per-device mutex and hold it across the USB control transfer
in set_charge_type, so the cached value always matches the last
current sent to the device. Update the cache only after the transfer
succeeds, which removes the need to roll it back on error. Take the
same lock in get_property and in the resume path. Initialize it with
devm_mutex_init() and use guard(mutex) for scoped locking.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 85cf970e5f5e..fb4b975a62e9 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -7,6 +7,7 @@
 
 /* Standard include files */
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/power_supply.h>
 #include <linux/slab.h>
 #include <linux/usb.h>
@@ -44,6 +45,7 @@ MODULE_DEVICE_TABLE(usb, mfi_fc_id_table);
 struct mfi_device {
 	struct usb_device *udev;
 	int charge_type;
+	struct mutex lock;
 	struct power_supply_desc battery_desc;
 };
 
@@ -67,7 +69,6 @@ static int apple_mfi_fc_set_charge_type(struct mfi_device *mfi,
 					const union power_supply_propval *val)
 {
 	int current_ma;
-	int old_type;
 	int ret;
 
 	switch (val->intval) {
@@ -81,20 +82,20 @@ static int apple_mfi_fc_set_charge_type(struct mfi_device *mfi,
 		return -EINVAL;
 	}
 
+	guard(mutex)(&mfi->lock);
 	if (mfi->charge_type == val->intval) {
 		dev_dbg(&mfi->udev->dev, "charge type %d already set\n",
 			mfi->charge_type);
 		return 0;
 	}
 
-	old_type = mfi->charge_type;
-	mfi->charge_type = val->intval;
-
 	ret = apple_mfi_fc_send_current(mfi, current_ma);
 	if (ret < 0)
-		mfi->charge_type = old_type;
+		return ret;
 
-	return ret;
+	mfi->charge_type = val->intval;
+
+	return 0;
 }
 
 static int apple_mfi_fc_get_property(struct power_supply *psy,
@@ -106,9 +107,11 @@ static int apple_mfi_fc_get_property(struct power_supply *psy,
 	dev_dbg(&mfi->udev->dev, "prop: %d\n", psp);
 
 	switch (psp) {
-	case POWER_SUPPLY_PROP_CHARGE_TYPE:
+	case POWER_SUPPLY_PROP_CHARGE_TYPE: {
+		guard(mutex)(&mfi->lock);
 		val->intval = mfi->charge_type;
 		break;
+	}
 	case POWER_SUPPLY_PROP_SCOPE:
 		val->intval = POWER_SUPPLY_SCOPE_DEVICE;
 		break;
@@ -176,11 +179,16 @@ static int mfi_fc_probe(struct usb_device *udev)
 	struct power_supply_desc *battery_desc;
 	struct power_supply *battery;
 	struct mfi_device *mfi;
+	int ret;
 
 	mfi = devm_kzalloc_obj(&udev->dev, *mfi);
 	if (!mfi)
 		return -ENOMEM;
 
+	ret = devm_mutex_init(&udev->dev, &mfi->lock);
+	if (ret)
+		return ret;
+
 	battery_desc = &mfi->battery_desc;
 	battery_desc->name = devm_kasprintf(&udev->dev, GFP_KERNEL, "apple_mfi_fastcharge_%s",
 						dev_name(&udev->dev));
@@ -212,6 +220,8 @@ static int mfi_fc_resume(struct usb_device *udev, pm_message_t message)
 {
 	struct mfi_device *mfi = dev_get_drvdata(&udev->dev);
 
+	guard(mutex)(&mfi->lock);
+
 	/*
 	 * A failure here must not fail the resume: the USB core would then
 	 * skip resuming the device's interfaces. Fall back to trickle so a
-- 
2.56.1

