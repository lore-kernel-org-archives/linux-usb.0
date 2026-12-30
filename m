Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630661;
	b=jPhg1y+EGc4S420j8Ot21ImN3UqacVrZO2TMKRT3qXYfeyGXsknuC9oibRQNRPi4Ecwh
	 4EK9+g/IbfgEmJKBaKIc5ybFkIzP6JNDdmzH1lZsO17DQNAUuR2Gx0SIlASCZ+uSAVxOl
	 6h00nE0DDqgOU3oi2FvQVEAF40cTL7b7euHo0er9hYWEnScrj3RRT26+roxym3LeXhMrL
	 peGWTJ8h3+vI8Y8JKd3rgfggyFUuBreeQm3C4IQNDnXXN6VNUiEvqPVfxjNe30xZsMsps
	 +h9/u+7bYHlDjNBv3l6ztD7OIh7OZh/PiZTGMMzXJCBXccNXmyQ10dcjlntmtwebKoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fa+G75o5PkXaqnLgjcwJIB7mqtj+J60DYfXjf2zI+XI=;
	b=DmSKxLRrRuqtfpOV5aa/ZKv/Z4ctIyYi7TitKdDFUUVgvbim055JWsDAuWB7MLSdJQbc
	 ku9sxfbwzWl3BTNdobAYh8fjUAixSlc1+6uVAwGhslLgq2J1oPIre3Ujh7sxBXSufBCWf
	 M9tXattF/HaVVUgW/AL+HMFERfD3Hn2ywdOXWjQss90oa1aN5CiqOsxWf+ICuOpEOmFEI
	 F5VBhOo6y7jX4pYsuRsPIXoUwMIHqMrh2ZtjmRlYYiGRvjG0LKKN1LDZgZTizwVUJrUQ8
	 /pfNZfAKeB7aC8s9HTcwgNUQXKSfmb2tWaqQp32/N73cXFqrA3xPXbaiXVdsWf1Uo4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5ejcJfv;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839DD606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 11:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5ejcJfv
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7761291a12.1
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 03:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630660; x=1799235460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fa+G75o5PkXaqnLgjcwJIB7mqtj+J60DYfXjf2zI+XI=;
        b=K5ejcJfvQHfdYkhvu7ZX/lCaYs6y8h1VuFGJGn2Ev7mk+eX86rDYuA0ENdErPSrQoS
         vM3t83nt8hwnHmyrfPY/+O3DR9IFO1fnFNe9d2DYYz/TukGQbovWBoW+OradWozGt0Uy
         6RnWFueMOED/oa7m9Pevmr1lrekTCSJptLCYws3XHeFaORV7OCjqurVXCTrhXnglDPIN
         0awQB1/6edMFXcZtL63JFnQzny9/7/W05MXHN0tymxlXS1QN8MJh5Al//8oN6ex8TePe
         Cpf5nKpusIzqJGRRUXRdDZriBmxPOY5z+i4Qo9zKyPWHo4lLiMl10e0dQscgOfY9jufJ
         UdeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630660; x=1799235460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fa+G75o5PkXaqnLgjcwJIB7mqtj+J60DYfXjf2zI+XI=;
        b=kTZ4BiyM/JCcE+wlE8SFii+Vc3TeTBSmWBwKocSErMt/TR2UzvfKQD/Y0hOMuTktio
         TVqt+/IO2NPwe/4aK/r/CRzwoMadAvokRzbJx2CbYKWUat7EJVNO3m657i+ixBpqC5P2
         a1pbZ4nhAW2kXS+EiSLZSzYcfJe5DHZhaTbG4vMl/HZPEp+cR2lkSn6x9pIfYi/SoH3f
         1hZI9k/xfR+joMwOw8iXWTTi1sCgUrE7gPSq0hrs5lQvOuud2buC4VN4EiGRLjRKYJUP
         0Fmu9s3/a3SCll0UefXj4TjiffGKmfVew+rCVAdYxiKvRe7pJl7sBKZrhCdfbCwTOXBj
         eljQ==
X-Forwarded-Encrypted: i=1; AL+hErHtJGNYKeA5Gl3riHY069t3GGnvsf4H9Z1QV/lwIwlPFn7KpAhBBhwdrC7xcTZe69YYWW5YqBtA7q8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA/raP6d66TXKc+MpWxS8Qy/G49tzdTfKOE7UFtk8UxxnTb4JN
	NbLYbUSDK6CIk/Joz+axCyDnOSyeez6/YRP7lCCIZSxJPtYfCuKbkYuw
X-Gm-Gg: AZFdTZf3sZ4YbcqVg3RxjdR9tyRrSTPzwDP+7hhy7xTwek7LqoM0s+yeEm/CyUSu/FB
	00u/wfAspilX7OnXWseLwZBswTb21Rlb/cKAc0qbuHIKUrdIIGoXTugymuHMALrGGdx+yVwAzPK
	PUD31gZ69CD0KARpKIds0OmOdtHEwrvxK9cYSjtRf4Z386artVcYeC+Z3c/mcVIvW+V8xZBD81V
	72eFOx7W1RomflR22XE1stkpeyY4k3w/x7jNWV1QD9tUR30SPyLtgBE2oSxafZaeClEfMI/2iYm
	s72LFyxnKJ13Dvj3Cl6BhYoN+91vimTeqeoqfwHZY5Zr88o5KKNAx8wkRG/x4oGRN7hhzjanSvv
	hu4DGUIqhPkN3cEiOKkLj/LTWtyQOIXE+1KZDeKhMBMexWYVd9/YBgiFr4YzeZVfyq+tUvUEB42
	bzdhXvJNhEI0qW1RbHcLiTucdSsbFuhkJiuufFCXGuWT7l9Md0yO/Be7ii+hH52wnn+saFuUeBp
	EKoqUV+1rVGgmWW1rDSnupW8nbKjrYIJvbq4Ie39jeE/QDEq60uTJC9+/7cXA/HpMl1p6e/TfiK
	zPtdRCRtYNLldWWknPr9VTBo1TTWV9lfNyyRvMHoI3dkIThRqaEnr2VFYZWNdRbhLqUOS23GoMm
	EfHhq8IHtW2FZF3qeJgKEO6rGEu5lkBT6cxqFC81311N6iA==
X-Received: by 2002:a05:6402:43cb:b0:6d4:f197:71ab with SMTP id 4fb4d7f45d1cf-6d4f1a6b713mr11777868a12.23.1798630659781;
        Wed, 30 Dec 2026 03:37:39 -0800 (PST)
Received: from odin.tail5b968b.ts.net ([2a02:a313:a1cb:ad00:28d8:4774:e7f2:5d76])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6e1c676151fsm39330a12.33.2026.12.30.03.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:39 -0800 (PST)
From: Piotr Biernacki <dorthonir@gmail.com>
To: heikki.krogerus@linux.intel.com
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	Piotr Biernacki <dorthonir@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: typec: ucsi: acpi: Assume UCSI 1.0 on HP OmniBook Ultra Flip 14
Date: Wed, 30 Dec 2026 12:37:25 +0100
Message-ID: <20261230113725.56815-1-dorthonir@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The HP OmniBook Ultra Flip 14-fh0xxx (board 8CDE) has the same firmware
defect as the HP ZBook 8 G2i 14: the UCSI VERSION field reads zero until
the first command completes. ucsi_register() rejects a zero version with
-ENODEV, so no Type-C ports are registered and /sys/class/typec stays
empty.

The _DSM READ function (2) is a stub. VERSION is copied from the EC only
by the method that handles command responses, after which it reads 0x0100
(UCSI 1.0). The mailbox is 48 bytes with 16-byte MESSAGE_IN and
MESSAGE_OUT fields, the UCSI 1.x layout, and _DSM function 5 is not
implemented.

Use the existing HP operations for this board, which substitute UCSI 1.0
only when VERSION reads zero.

Tested on an HP OmniBook Ultra Flip 14-fh0xxx with BIOS W75 01.05.00,
using a backport to the Ubuntu 7.0.0-56 kernel. VERSION reads zero when
the driver is loaded, three connectors register, and the PD contract of
the attached charger is reported.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Cc: stable@vger.kernel.org
Signed-off-by: Piotr Biernacki <dorthonir@gmail.com>
---
Depends on commit 3ee1e1c3fca6 ("usb: typec: ucsi: acpi: Assume UCSI 1.0
on HP ZBook 8 G2i 14") for stable.

 drivers/usb/typec/ucsi/ucsi_acpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index e685b65d0..3febfd6e9 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -264,6 +264,13 @@ static const struct dmi_system_id ucsi_acpi_quirks[] = {
 		},
 		.driver_data = (void *)&ucsi_acer_ops,
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8CDE"),
+		},
+		.driver_data = (void *)&ucsi_hp_ops,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "HP"),

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

