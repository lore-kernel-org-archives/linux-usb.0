Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823552;
	b=mhgwtHMplJZ3/Il1q15fZSAXMK+GCsEJSP2RsFw1VXfyycuU1CtVILRXZMrlmU6oJe8j
	 A44YvaGW9JLBFNGtwH/eI2W2FSBYI0tBnznWylQ2iB3Hj/N+Ok1YxBUrHXNcWEty9Gj0V
	 yRPh8+G2xAQ0ldo4h/rmIv9Ad5oGRkZab2iCEmRJx/qZ+ClXGyQzToj6RhjEEcWvZjZtc
	 wT30F1UGiRK4V9glvaWqkSdTVn/cKRjtPldGK7IcZC4SOI2ysE3oOSus9uaZuYGK28l+U
	 eDTbLggFn/amFkoNO9N4HydPkfdIBrmWlWeJRQWHNoOas6IbcaJOLHOR8zeE1Z1DAoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=090KbYrxdiTkfgylaSo4rrdPgMXjJvKrHNuC6Ff/RIE=;
	b=mYtbeFNWjnhHucGhWl0iC2LYiYa2LIuTkhfp3NrmqobvgF9UsNKfiDEcGbLgzMdYTEaW
	 1TNrYmGu7CRjk6ltFAedsP7zDscpiG1D9cmD7i+sri5+HXcc1tb13D4nuy/Sb/jxzC0bK
	 xJZeBMvmFmUXtmtjSXnjaB/jY4AIa3tTJ7WEqdbk41g+OyCTan0eRT9WKHouPBWSIf7+G
	 0Bn+4GTHylttqOKw1ahnLxJmqY00GRtagypqw7Y+OOGHxeRGzDqgcE9ebDRAIEcDyCP93
	 KBiVd7amwrf+PwauPcZ8EueCX/8lUXbVQOkoXIN5y90IU0HcZwMiDEC1j0FfsSi9OOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBxh8QD2;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCA3606A683
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 17:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCA3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBxh8QD2
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso5430722b3a.1
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 09:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823551; x=1799428351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=090KbYrxdiTkfgylaSo4rrdPgMXjJvKrHNuC6Ff/RIE=;
        b=NBxh8QD28ofN1pbWsry+3awvid6Na8gUUOmWcjg4yuEyVXliI3VOOnVXQiyyrjLXI1
         GyLGKhF3TnNz+7GMgrklhhoRamBcN2jbhpVgfvC2WMeAPaPkAKJSoDjixoWaQSId0C46
         1kotdzTv76PklGlDR6Vm+xIYNv2evZ0ZAv8HR0C+pfNY+qHglYTcd/znMjRtweeqdHBJ
         V4DglOFJgSrw+x3TqUs+su5JXKOUI3jM3x7h8SpobfXHEgn3n316Si6r3Qns7k3198HB
         sIBwFlSg6bgRzPqtuzlEnKSoxP49vyzrjlkCJfMoWZMuENbwu7A+0A1xpkkn0WQSCMEY
         67tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823551; x=1799428351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=090KbYrxdiTkfgylaSo4rrdPgMXjJvKrHNuC6Ff/RIE=;
        b=cEyb2q5xP03YZx5ALI7oI09BoU08ntUAN4M24ZSejVw+Y8Vy6O+1O1RZ+lwByUHSlc
         u2QCUUmd+mKA4cfdmXvcfgJof/IUCvvVdTX/aCwZSTVmvCo3mssvgQ0P+n2AByETYA8B
         0Q1pK31uWbsJQvLq7HLOYxagfWdhtr6F8QS5J0SOFU3ZtXOqWHQCs4lrfs5OCTfL9avR
         o/4Nki0dxFh3r5E7IHDcyktFBsgKNfS2GyxXv9l5VYNbRW4zongCuCVxmdthL5BA/iRZ
         JXzcBIYRLA5DuCzim/JEkQsfsZ1OATYH45uRO01O4YK4d3a5qynB6s2+ZcKExuRkxzek
         lsTw==
X-Forwarded-Encrypted: i=1; AL+hErFxSmGDDlS01x2jFXvbsi55VgC3h/PlPkiUzZE3m0ocFYUuxl/OwzOYyGgu1dy47hK7MsRvHuVSFoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMkms2maAOt3djZutBZ8tNr/f/YPVfwJ/WTU/+ps/IteEzavrb
	RpH6n7+ZxNewgdeWBUjylYANzkYuzlLcbpHTE0bT6GoPYV0CZjp1Nt2z
X-Gm-Gg: AZFdTZekkVppEwJmxDafe3Jf3cDQ08WbZvuJKUl/3jAO3LlMfMQQ42YZEvO2VLR8WCO
	+6SIv5iFRzhsXma6oXyzZ4x80cWCoXNiXbtyh9g+IJWlKM9RBEcQG9SHEmetESbmz3wNnWLyDBT
	DGWQgODGvXqyEhBRFTTgypXDAZwYRgZZHYD1LJqES4fRTfmbUpzSlPTVFpx4SnVcPcNuyrVvT8I
	mpNyoPcjGnTEE5X53oPrPz5Jlhg44BkR2yZEgbvjpGIFtrVkXOZOrt96kcrkLbCXab6ehEwJGTG
	yIWNQBS3Xo2Ig0PEDK8QlaP89Fg2Xge2dbwIoxioDfBM38WRGnCMkbTwc6mi3ppmQsAZe0WeXg1
	6PMFIvonktjkk5Fq9dQGZGVroe3cRyCtaxBVOFq7YO9jVU17VsdedB0S6y3nPM8bObkPfm59MK4
	YhCzns1YgEWXNjXcRf+LYDlPFkoDOAa7x+GwvpY1+IwNIaTsPY7UMTU5RA7bYGJaMqYKorkBGBG
	ZuGelT1YwALdUokEeWAH3qXBfYsFDSl76tmWpd5eyBM6G4plpsB+4pwoMmWRn02iAE12VuYJEFT
	yZIdi7HPr9x3rZyWuUYMksozomrIgd8ZWnzjtCGhTLSi12Ehu4I4dcNU0GgWUeMaqh8fJFblg4K
	Enc0kAA==
X-Received: by 2002:a05:6a00:a21b:b0:8f2:313b:75f8 with SMTP id d2e1a72fcca58-8f274dc313bmr18768611b3a.16.1798823551089;
        Fri, 01 Jan 2027 09:12:31 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm28705190b3a.12.2027.01.01.09.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:12:30 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	sst@poczta.fm,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Subject: [PATCH v4 2/2] driver core: bind an already claimed device even if drivers_autoprobe is 0
Date: Fri,  1 Jan 2027 17:12:07 +0000
Message-ID: <20270101171207.1082417-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101171207.1082417-1-vineet789thakran@gmail.com>
References: <20270101171207.1082417-1-vineet789thakran@gmail.com>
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

usb_driver_claim_interface() can be called on an interface that has not
been registered yet. cdc_ncm does this for the data interface from the
probe of the control interface. In that case it only sets dev->driver
and leaves the bind to the later device_add() of that interface.

device_add() ends in device_initial_probe(), which does nothing at all
when drivers_autoprobe of the bus is 0. device_bind_driver() is then
never called for the claimed interface: it has dev->driver set, but it
is not on the klist of the driver and has no sysfs links. When the
device is disconnected, cdc_ncm_unbind() releases the interface with
usb_driver_release_interface(), klist_remove() is called for a
knode_driver that was never added, and klist_put() dereferences the
NULL n_klist.

Only root can write drivers_autoprobe, so this needs a privileged user
who changes it while such a device is being probed. It is a crash, not
a way to gain privileges, and syzbot reaches it with an emulated device.

A device that already has a driver was chosen explicitly, not matched by
autoprobing, so it must be bound whatever drivers_autoprobe says. Do not
test dev->driver in device_initial_probe() for that: it is read without
the device lock, and a concurrent manual bind through sysfs can set it
and clear it again on a failed probe before __device_attach() takes the
lock, which would autoprobe a device on a bus with drivers_autoprobe 0.

Always call __device_attach() instead, and let device_initial_probe()
pass the new DEVICE_ATTACH_BOUND_ONLY flag when drivers_autoprobe is 0.
__device_attach() then skips only the branch that looks for a driver, and
does so under the device lock. A device that already has a driver is
bound with device_bind_driver(), and a device without one still honours
drivers_autoprobe.

Fixes: b8c5cec23d5c ("Driver core: udev triggered device-<>driver binding")
Reported-by: syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cea0030a649d7f1f8039
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/base/dd.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 435b30f117a51..f790b07195554 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -1100,6 +1100,7 @@ static void __device_attach_async_helper(void *_dev, async_cookie_t cookie)
 }
 
 #define DEVICE_ATTACH_ASYNC		BIT(0)
+#define DEVICE_ATTACH_BOUND_ONLY	BIT(1)
 
 static int __device_attach(struct device *dev, u32 flags)
 {
@@ -1121,7 +1122,7 @@ static int __device_attach(struct device *dev, u32 flags)
 			device_set_driver(dev, NULL);
 			ret = 0;
 		}
-	} else {
+	} else if (!(flags & DEVICE_ATTACH_BOUND_ONLY)) {
 		struct device_attach_data data = {
 			.dev = dev,
 			.check_async = flags & DEVICE_ATTACH_ASYNC,
@@ -1184,16 +1185,18 @@ EXPORT_SYMBOL_GPL(device_attach);
 void device_initial_probe(struct device *dev)
 {
 	struct subsys_private *sp = bus_to_subsys(dev->bus);
+	u32 flags = DEVICE_ATTACH_ASYNC;
 	int ret;
 
 	if (!sp)
 		return;
 
-	if (sp->drivers_autoprobe) {
-		ret = __device_attach(dev, DEVICE_ATTACH_ASYNC);
-		if (ret == 2)
-			__device_attach(dev, 0);
-	}
+	if (!sp->drivers_autoprobe)
+		flags |= DEVICE_ATTACH_BOUND_ONLY;
+
+	ret = __device_attach(dev, flags);
+	if (ret == 2)
+		__device_attach(dev, flags & ~DEVICE_ATTACH_ASYNC);
 
 	subsys_put(sp);
 }
-- 
2.43.0

