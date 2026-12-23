Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013852;
	b=gGA7R3ZPqT8cHUGyP5tYPlHAdZyoBOO95Sf8W69X20DDRcPa/GmHZ/enz3VuIcLJ4iKk
	 L68/JzcLuKP3421wel0puU4tkLvhoaO+5bAXw/sB0ibjnbuhOnBYcg3tqkQZjcQS59yQX
	 bpKNEvFzbuR2cbkW9opqCvok5B1MjLO3KrGtyoBPnA9QOFcUoszPwfkxMGGkz/90Rbo+m
	 9PEawJnVZ1mL5MWGiHqq5kmQraeuXFuGPaoYXHgKT448lfG5s3vEh/dvCS2tcC0H3wPRb
	 JAo7RI3Cv/plD0SckrhXRFI1NAAAdamKIIFqF3E1pxr/7pQeYBWdcNTGm/nJdwmawBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=ezDtG820TKP76BeeL+OZEyCMOhy2hpQ6LFq/2YjSvIM=;
	b=EwFZUT3ya7QBk9g3fwOvu0Kq/OpEnT0Mi0tdco5eLPkci6dYVA7i3NgpsHkwa/FxnHKp
	 RvJBgZHTl73YfDwv4qnhhmOlGirRUiMEEbhAxVVBq1BRAtkJkDODojEKBlnV0kAQ1JDnv
	 NvboMap7g7iGiCk0OYwpcYc6G8guB3KA4J6YJavUlCAD+mXSKjGTlnVr9xNTCQf9zyOjV
	 1cMFPtQ5LQvZ46Ry66Y05MDPGjtl79EgMp4YsLSZHe3sCdMaurSZde6qaUB/CAjGyBJIa
	 zyn/HIRh30rKTx04Q/4osADNL8r9QqAL9PYXAfGhndrXMRgkvMzOtJ0rE5xX1Y+NC5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkHDMTfh;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A238606A333
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 08:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A238606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dkHDMTfh
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38af265f23cso3038253eec.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 00:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013851; x=1798618651; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ezDtG820TKP76BeeL+OZEyCMOhy2hpQ6LFq/2YjSvIM=;
        b=dkHDMTfhjfS92sgTxuT/P1lA4K4mZBR46STCqw+aoM7Ut39hwCUgkEFF1k14su8hw9
         BvfQgeDyZitXAJK/JGxthymPgB15rMk/Wlgi3eQ3sR+/w5kwT9D5SZP951/N15TyY40O
         bgTEctyzwaIp7EQHHweG3GmpC+ydKJW53YdN3UD80nwFOG93/qO+oR0IRY/0c0IzDuVG
         iiycpDHP5Lo1bnhFDiLT+/R155SLxFDgHRy7pku/5KS9BtvhftzJVoecrbalk0tdCtBD
         fsAvUVdAazG0bd6hwpisj+4bJpk4oj50NrVjv5e87J5izQXmnfkTTTOZuX+PnlBcwDYN
         kZjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013851; x=1798618651;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ezDtG820TKP76BeeL+OZEyCMOhy2hpQ6LFq/2YjSvIM=;
        b=DytMwv8Nx5BfSQCRHXgnKZauXuHW4fB1A5ORYGfq3V49cwYDslRaBELVR0LR/z+rhg
         sM/WLCZ2UKmYlIqnbVQEAa5NR+bb9ir24VOYsKhGtvI6Qur+GXrmV0+gh07BPP7MGfOY
         nbrLCHUahuWMxf6i8TtrQa5iKag2iyRecUIuYga3F+/pGjy24CSNkTxm74P6YoEtHsAX
         PL2hEgm5Ttme+y44XUxc8cRkaQIDRXrrdXiVD721dqhwvMheSn0MWoHEH4z2LiGAWInm
         Z5BLLU9Ef5WfP1XMcfhkZKZ9GIvWT7E5IUnYcQAim+uH7jePk5kYC64w8MGm1PYrix6g
         N0+w==
X-Gm-Message-State: AB4q+uHPKOwz93k5T3RcoWY39q3aemRf6X5YXxibfAVTF5fhE809CBu5
	iF6EF3nk16X1uqhHFRiQZM81QEQyi2mpMqlYeZAOUSHG0Pfz3gsimzn9
X-Gm-Gg: AZFdTZdJzzW1fIYqF/Ad/mckSrFOJAoRrK9htCsLVP5gEW5VX21Eo9sSnPiT6WR3lTz
	2FiyWtsmpZtQIXpbnS1EFofsrCBMdA7GKn4Tu7mhXruQDezQFEZ87P/uPnOvuYvkm9nCycmkrUw
	H/8Pz8fTjF7/9YNEB0pfAUo/6YaVEm4in2rpDpHBR2W/r6AwozexFt2Hsy+nKDsBteC8/kZVVbR
	lVtGSYiTgg8Tf4rO71w7QXX/HeGRSojEAzbeTF1somhZOu4CmzztnSgdpsbCZ88jAhL8GbVO6RQ
	nUMMTlfhHriniZqVYvgytoxUwAkIMDXfh1e/RDNkRzZKoOmj9vkZ1EJVMNF+pqmMycvc6drVkLz
	2Mi7a1xtyuWyQ2cxTspf3xjIFVGq2XG09HGjWIa+hSDcA3O/JusQUAuzu2Sx4zUey155i3Azt+o
	Zgacw5+OFU4H0Q2blTa2lWnega97pvyOO43Tki47oiKjWGWoViPD3H185ifX/5JVRc6HePPQREU
	eWr7Z9F6hfaQbS7rXTOHCSaU3/o+mleYSPZ6oBpKKFWzb6i84ZMi6hlK+MqTE3nohkdBon0iiZX
	3kjzsLne35Uns+QhLu4TN1y+sbfSB+SHoZ7nZSgddyacmtuFGJhYTbdCHcxK+EA=
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38b277ec329mr5917326eec.22.1798013851323;
        Wed, 23 Dec 2026 00:17:31 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm43032689eec.6.2026.12.23.00.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:17:31 -0800 (PST)
Subject: [PATCH] usb: usb251xb: avoid a double regulator_disable() after
 failed resume
From: Alex Guo <alexguo1023@gmail.com>
To: Richard Leitner <richard.leitner@linux.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 08:17:26 +0000
Message-ID: <179801384646.3164863.6234678800608438363@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

usb251xb_probe() enables the vdd regulator and registers
usb251xb_regulator_disable_action() to disable it when the device is
unbound. usb251xb_suspend() also disables vdd by hand, and
usb251xb_resume() enables it again. If regulator_enable() fails during
resume, vdd stays disabled, and the devm action later calls
regulator_disable() a second time at unbind.

This is an unbalanced disable: the regulator core prints a warning and
returns an error, and the consumer's use count is wrong.

Remember in the driver data that vdd was disabled by suspend, clear it
once resume has enabled the regulator again, and skip the disable in the
devm action while it is set.

Fixes: f06947f275f1 ("usb: usb251xb: fix regulator probe and error handling")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
    - f06947f275f1 usb: usb251xb: fix regulator probe and error handling (introduced the devm disable action; the Fixes target)
    - No closer historical fix of the same shape found; the flag mirrors the usual 'suspended' state tracking in other drivers.
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/usb/misc/usb251xb.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/usb/misc/usb251xb.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/misc/usb251xb.c b/drivers/usb/misc/usb251xb.c
index 81bba33e66a7..088bc31f7018 100644
--- a/drivers/usb/misc/usb251xb.c
+++ b/drivers/usb/misc/usb251xb.c
@@ -114,6 +114,7 @@ struct usb251xb {
 	struct device *dev;
 	struct i2c_client *i2c;
 	struct regulator *vdd;
+	bool vdd_suspended;
 	u8 skip_config;
 	struct gpio_desc *gpio_reset;
 	u16 vendor_id;
@@ -637,6 +638,10 @@ static void usb251xb_regulator_disable_action(void *data)
 {
 	struct usb251xb *hub = data;
 
+	/* A failed resume leaves vdd disabled by usb251xb_suspend() */
+	if (hub->vdd_suspended)
+		return;
+
 	regulator_disable(hub->vdd);
 }
 
@@ -713,7 +718,15 @@ static int usb251xb_i2c_probe(struct i2c_client *i2c)
 
 static int usb251xb_suspend(struct usb251xb *hub)
 {
-	return regulator_disable(hub->vdd);
+	int err;
+
+	err = regulator_disable(hub->vdd);
+	if (err)
+		return err;
+
+	hub->vdd_suspended = true;
+
+	return 0;
 }
 
 static int usb251xb_resume(struct usb251xb *hub)
@@ -724,6 +737,8 @@ static int usb251xb_resume(struct usb251xb *hub)
 	if (err)
 		return err;
 
+	hub->vdd_suspended = false;
+
 	return usb251xb_connect(hub);
 }
 
-- 
2.43.0

