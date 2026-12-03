Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338046;
	b=Mv3nOwtpZfBcYnJtSxVWR5z+edOJRA3DVcjQI3tb/zMS/kjBaquEQxQdxkikq2tFjAk2
	 t3JfMk40jW0/1dlm+x50x46anM3AYVk/cZLJ7uaMMyNgFGYJb0O7y2nPaRFR6iOGi8i3l
	 ufngEWf5Azi07ZufIku1+/Gl+pbbilZxH4w2akXtCaGFgg+Zoa2PE2ni0OHifXxvOPFp1
	 A/b+KJG3AsanSPYbRlyylqCXgLV6a1FJX4PA1jH0t6/G5oqAR3+ko6f+Vgd+PrWz34c9A
	 mh2nL2hiColB5X3Iu7boIDfRTfGKpoyej1y06VchfX6N9QO7TOHhnMBYmhCBMP8wSzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=LYvCvtvpZJ5QnysVwpqLyrZ0PRmLnl9w/dkUUyD0p+M=;
	b=Txq7PmyFqN+FO/srr0ocys9a+qSCFiHRJ+ccxKhpLqONIwMnfXTdNYCAafIEQUTaX8nv
	 NA4nA4WdQ07R7nwTx6FBRt0uXS9nCwCJ1GaiFZY0c3ecZAszgHqdvXGkt/V0TLYrhxHAt
	 xG7JdnvlTqsN96oF8yrOCbr0Vif6CWUjwOT44ONXrD1r0M0UCFt/HaWQ3xkOKdO6mMiGr
	 CFsO2e6rmaiE/Hw6/UUb6phLb1VcdJoWPbcuQe4yMzzCy3Q7KMDcVxNFecfQTe9+bQEX5
	 dYQqzLGy35KAk69EMxsB3Zahkv804LMr7oPFOc6s2Wdp69aVnl1Hu9jza4JvMomIMTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mattedavis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nbYMcix8;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E71E606A32C
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 22:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E71E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mattedavis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nbYMcix8
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386c3309469so471799eec.0
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 14:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796338045; x=1796942845; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LYvCvtvpZJ5QnysVwpqLyrZ0PRmLnl9w/dkUUyD0p+M=;
        b=nbYMcix8vEpjRne+Lcuch3LLnMAQiizPU3gLyT7bbW04e3/DgHHhigjSJVKQEuCrXw
         b+VisV4bEE6OsW06TMeUAJV47IPf41unVnZblQtWJ0SAnoX9SWvQ9z2iGBgN3oSgdIMi
         XFa/gtuJNJZN8bTOljAazTunOcQB7hX68VXK4c8vdZzLV49tEQh9iw26eng+FsqR+SFI
         /e/k8Swq7nVn334vhPckxRmmmJhbuEa2Mf4zlS/x3A3i3IWks4W6VZNpLuv7/JCQXnr7
         WdE0wK5zDDudZeAwoj6RxlQttcS3erd0VtC2Cw+GIBMp3KaLeAkOdzmZHg0m5xmISloD
         zjgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338045; x=1796942845;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LYvCvtvpZJ5QnysVwpqLyrZ0PRmLnl9w/dkUUyD0p+M=;
        b=ETy+6AMPSMIi4YF9/MB78urbvaXVvBbTTV6VQa0DPyPweXchm670ypE0MRio2iBD4q
         kWIMWouN/HiVnpf63sH0u+s7szKe+8J+NLp0O0weevNeeewSM+yVg3p4Lc8uL2jy62ae
         DlotnFNNcNIc9pQiB+++0BMRGhsOZJYR4p0XpmcP9ZlTQwnI9btkdjIhKmBDWTwcBw3K
         cEryM/9bG+biA59/ENz+dCqogLE19qPMKstbaMkAKfEBAr57SmYSA4pE3tjRgXRy8mVI
         pWf003wXiQOvL+HClHtZhdd/vYpz1t2su4/05jhu9ABuxBPrpWCe+pqJq1+KEOoCZ0pQ
         Y2Pg==
X-Forwarded-Encrypted: i=1; AL+hErGVE1VQFmiqG1B+YS1eoW5jFrD6REI8cmWOExA7hgFFUDlUMKSLbx1OAn6XOv4YVH6QzkdHcLwJUu4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oq6AcK8oW+9t8iplSkN8lQ6l94HB6WhxegaIK1KsRfp7VT9iU
	r1SU9/39gcEwzffVWN/hoLo1Mqfjat1E5smPAz7W+OZeuBFByeuKE4fIRBq4z8LovERHz5WcoDR
	VJnItEQXJotS5TjOF6xYjuQ==
X-Received: from dybvu13.prod.google.com ([2002:a05:7300:f80d:b0:387:48a0:a074])
 (user=mattedavis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2214:20b0:386:548e:e533 with SMTP id 5a478bee46e88-38752107004mr227193eec.18.1796338044890;
 Thu, 03 Dec 2026 14:47:24 -0800 (PST)
Date: Thu,  3 Dec 2026 14:45:44 -0800
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203224544.3225503-1-mattedavis@google.com>
Subject: [PATCH] usb: typec: ucsi: Defer cros_ec_ucsi probe until EC is registered
From: Matt Davis <mattedavis@google.com>
To: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, 
	"=?UTF-8?q?=C5=81ukasz=20Bartosik?=" <ukaszb@chromium.org>, Jameson Thies <jthies@google.com>, 
	Andrei Kuchynski <akuchynski@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Benson Leung <bleung@chromium.org>
Cc: Guenter Roeck <groeck@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-usb@vger.kernel.org, Matt Davis <mattedavis@google.com>
Content-Type: text/plain; charset="UTF-8"

When bound via OF or ACPI, cros_ec_ucsi can probe before the parent EC
driver sets drvdata or finishes cros_ec_register(). Defer probe until
the parent EC device is registered instead of failing with -ENODEV.

Fixes: 40b17a345d3f ("usb: typec: cros_ec_ucsi: Load driver from OF and ACPI definitions")
Signed-off-by: Matt Davis <mattedavis@google.com>
---
 drivers/usb/typec/ucsi/cros_ec_ucsi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/cros_ec_ucsi.c b/drivers/usb/typec/ucsi/cros_ec_ucsi.c
index 1a052524ed83..1e7bd832ad39 100644
--- a/drivers/usb/typec/ucsi/cros_ec_ucsi.c
+++ b/drivers/usb/typec/ucsi/cros_ec_ucsi.c
@@ -277,8 +277,8 @@ static int cros_ucsi_probe(struct platform_device *pdev)
 	else
 		udata->ec = ((struct cros_ec_dev *)dev_get_drvdata(dev->parent))->ec_dev;
 
-	if (!udata->ec)
-		return dev_err_probe(dev, -ENODEV, "couldn't find parent EC device\n");
+	if (!udata->ec || !cros_ec_device_registered(udata->ec))
+		return dev_err_probe(dev, -EPROBE_DEFER, "couldn't find parent EC device\n");
 
 	platform_set_drvdata(pdev, udata);
 
-- 
2.56.1.915.g69d5ec7298-goog

