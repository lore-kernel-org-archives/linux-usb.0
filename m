Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749064;
	b=QGKacsAsIsaV5XuwVKgM7Nhj1owrqTI1NJu/oEW3Nt1guldCqE1HJfzyNSLFebZ3xahc
	 B8m6my6R2LR2//gkrSlzJs+BJzbhL9eJiP0UA9xUuk5LEk8z9hwYc9n+SszXsH0mClqKk
	 CyxeVF8OX7/1u4H3MiTEbOZH3xTb3REFlagyf3ZxZ6GS/eLX3H7eJfoYPoswbIeU/MSmC
	 guo7E7d1tBofVT+LI5byF0SxhfwMKk3+FzlUaYG3GcarEhKKgCtw1gtHdCvvzwdqHkY1v
	 Cv0E6UPnD3iBU2lpc6evc+7Mli3MqRfNuG+Gk4effJfDDFuY/w4nlo0RGqIiScQHQoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D21i/teAapNVsckMXjyBzLrtv+F4bmdAdJw7smsdJV4=;
	b=ijXlZXGtzZE8aFt3MD/Q4Xvs2DfFezIt7tO7pwnCAYVIMAvinsg5LJIek9B2t4H0fmjz
	 my1FrtTPbnnWTFtAXc52zJupGiQyZjcHkDctf6fzgDPUuakTAnx5gIcQx+LlZL441vPSt
	 tVn/qScNwOMmGMtvoY9E5u8o5uDrnpqG96RL6OXAwOgXl5MgN30OZl+zSJqByeHIwjaWn
	 Ovs/ac0gMh6eEKJLJGThiIFhjw9mA0/r/9NZf0mGlSDqiEtzwlaKDeimujsrQ7AzOf2UK
	 P/N6AJlQ3jpyJVoAomXXfiSb+X5soBk3XwatOJpH6aCTOIUuDPyZ5O+1Ztt0RtkZyRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cojy/YRy";
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232B2606A330
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 232B2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cojy/YRy
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1693a91.2
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749063; x=1797353863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D21i/teAapNVsckMXjyBzLrtv+F4bmdAdJw7smsdJV4=;
        b=cojy/YRy12MVtXdRD+k6w3gsEY0Leys5n6+Nit1HX0txgYc/X9Epqlw3eXswzF5aO8
         iNUBzmUeRSd3aEeQ9+IEwT9nrozw/m8OUGIv8rBFRPYSDtdhzkL/TxzwDfdMovojWxE3
         u0GvUAftlmadmILdcOmFvXBBb/UMiMVRK8k/sF5xbCuHmsV1VotBc1gOTh6EnVQAgxxa
         v9dVNcUt1DhxuXxJmta3tRSpnR8ggztA2H6td6Ude4idfrXeYLpbtu+9bOpGdt+A5mBo
         CoGNHMniRVnqEqOW8Yn1RjdThYYOgNIQHdDpZndXPPYJiuqczs+oZySbXGep2LeOZca2
         R8gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749063; x=1797353863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D21i/teAapNVsckMXjyBzLrtv+F4bmdAdJw7smsdJV4=;
        b=1Gcn26QNbZSnKMwDlR6H4n3JJTCrI4Wkf718k6K5q0bJf2UHjH6WOm5mQjREgeoBru
         uDGEsIZ0XNUalwTKcFXilo8BfMceGNUNnTRZy6mDA2HI8G0O38EEAZjvh2sdUG0DIrsO
         ezrYhMOkN1PDQuXIxpc7rXxFtJR+Pelgw46zjUYbvXx6jUBt7/C/HNQAibvQZFZolYtW
         Rs3Xhups6F815GLV67Qnn9x7t2i6REhQOGZpSIK/98iOnN1BFor/sv26huqsjqch12PP
         aMzunOK5t4vD66djisgi/JeJajOhCpyU4Ud2Mbx6u2nxy3qY0xd2nOHOWlp/8qQ6z9So
         2i5w==
X-Forwarded-Encrypted: i=1; AL+hErFHQ2SFe6SgzE98rHK0fKUZ12x41yAjrfKtv8Z6PtJnSxqlSJ/x/uelbWiN0EAnjhQ92UeWpuooU2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFW9MBy0Bn51s2u9coTosInFKxnbjZUepWumAmsV8fkZRoLba5u
	V7+aIyy28NMV3PJ+mDdu2AgPgA+PKSmn3RhNeWELwpd1pvJk6B01pebW
X-Gm-Gg: AZFdTZcSlAP4xLfPDYPyitb9r7NzrBhR/eb9mPPNBJ34JAHJNiExhNNdUGUwdhJVEqT
	02ZWz50Po3b+h9oyjq5cb/XzoyM8Lx7UHibO+fvjWVTc9ASDuIp+K/w6WGUPQv+PF/v9iDCV5jQ
	ikmo009FsygvhisUt15leqsLCT7xXeNE0AmFh3pdGwW8wi9xsduTuHPkMQOSAOKMLw4SNZAWjNF
	EUBoBiomXOhycVKxUNGIdQ29ABM4FkBxr2y0ye5HkOjs2DsRnG8ldQ2OVCxr2kUAOJmwA9qI3p5
	rH0rq7Ff/nqnxTAYMD7F9u3tjpt7TS3OZar7Y3ynaN4bv5POgRFUSECMxnqCOyzEgLCMMcRVSXn
	GY5RkM7cZV5k/67bkpDMaDHRjlp3C9SG31hAoLSctUh1O1r/syvcZu/dHyQ/2DqHGqMNdmDnCR8
	Ulju2wl9yaJxz+gHZJKql3bwYKbtoqn93zXblPHUWuiLgwqOQhMkocjj48NxJ5yHHwuPvZ4ZZhc
	kFwHojhaaxeQiAMlO4ugCXNPTssxvR0w/Q597QmG84gTAdQB3uG0NyNqjZ9ndapaxnew9aut7LV
	AKEq8WB/2ujCQSDvXjQ=
X-Received: by 2002:a17:90b:2d4d:b0:3b5:7d1d:8829 with SMTP id 98e67ed59e1d1-3b86f36727fmr156936a91.52.1796749063284;
        Tue, 08 Dec 2026 08:57:43 -0800 (PST)
Received: from evangelion-g ([2a09:bac1:36e0:58c0::2a8:1d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce16644060fsm1734772a12.30.2026.12.08.08.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:57:42 -0800 (PST)
From: Ayush Yaduvanshi <ayush37735@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Thomas Winischhofer <thomas@winischhofer.net>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com,
	Ayush Yaduvanshi <ayush37735@gmail.com>
Subject: [PATCH v3 2/2] USB: sisusbvga: fail probe on early init error and drop open retry
Date: Tue,  8 Dec 2026 22:25:50 +0530
Message-ID: <20261208165550.446651-3-ayush37735@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165550.446651-1-ayush37735@gmail.com>
References: <20260907074308.109603-1-ayush37735@gmail.com>
 <20261208165550.446651-1-ayush37735@gmail.com>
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

The USB core holds minor_rwsem while invoking a USB character device's
open callback. Avoid retrying graphics-device initialization from
sisusb_open() and fail sisusb_probe() when early initialization fails.

Reported-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3bc656a9271e7c8a5c6b
Tested-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
Signed-off-by: Ayush Yaduvanshi <ayush37735@gmail.com>
---
 drivers/usb/misc/sisusbvga/sisusbvga.c | 29 ++++++++++++--------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/drivers/usb/misc/sisusbvga/sisusbvga.c b/drivers/usb/misc/sisusbvga/sisusbvga.c
index 9e9443b52c27..e0b1111c1f53 100644
--- a/drivers/usb/misc/sisusbvga/sisusbvga.c
+++ b/drivers/usb/misc/sisusbvga/sisusbvga.c
@@ -2271,20 +2271,10 @@ static int sisusb_open(struct inode *inode, struct file *file)
 	}
 
 	if (!sisusb->devinit) {
-		if (sisusb->sisusb_dev->speed == USB_SPEED_HIGH ||
-				sisusb->sisusb_dev->speed >= USB_SPEED_SUPER) {
-			if (sisusb_init_gfxdevice(sisusb, 0)) {
-				mutex_unlock(&sisusb->lock);
-				dev_err(&sisusb->sisusb_dev->dev,
-						"Failed to initialize device\n");
-				return -EIO;
-			}
-		} else {
-			mutex_unlock(&sisusb->lock);
-			dev_err(&sisusb->sisusb_dev->dev,
-					"Device not attached to USB 2.0 hub\n");
-			return -EIO;
-		}
+		mutex_unlock(&sisusb->lock);
+		dev_err(&sisusb->sisusb_dev->dev,
+			"Device not initialized\n");
+		return -EIO;
 	}
 
 	/* Increment usage count for our sisusb */
@@ -2928,9 +2918,16 @@ static int sisusb_probe(struct usb_interface *intf,
 
 	if (dev->speed == USB_SPEED_HIGH || dev->speed >= USB_SPEED_SUPER) {
 		int initscreen = 1;
-		if (sisusb_init_gfxdevice(sisusb, initscreen))
+
+		if (sisusb_init_gfxdevice(sisusb, initscreen)) {
 			dev_err(&sisusb->sisusb_dev->dev,
-					"Failed to early initialize device\n");
+				"Failed to early initialize device\n");
+			sisusb->present = 0;
+			usb_set_intfdata(intf, NULL);
+			usb_put_dev(sisusb->sisusb_dev);
+			retval = -EIO;
+			goto error_4;
+		}
 
 	} else
 		dev_info(&sisusb->sisusb_dev->dev,
-- 
2.53.0

