Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026644;
	b=GtSpks8Ogm6dnnaGRQ0l0x2yxPKZbDbULbVH+j6RUdXs/E51dix43Ryci9mVFGpQR29N
	 J5FFlAh3QZ5tpGHJiv3oVV39Mr14CODmtPmre2FoobjzpA1c5akSQiBbGNVgsUQXjccE9
	 CL5cZY5QNrsvLmOEWvjgQcN8oQCPp7lJLpioV9ScZPzHgAVVuiu5XPYOmx5PvmOTEP+22
	 iKu3O+OCEM7jm2qQsCMug3AeYJkHjR4EwOg4hgvYL6aJCV7Mlcvbqwvlm2431dkghNW1v
	 wCa/QsTww4QcCnxW48FmidrfIkbNICbgwtzMFurdcLQp/zdDnla+qPiWQ1tei0r2PWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9F9njSnDO94fCgX0N0wlJA+yjipk7vDAEXy2El4pzlg=;
	b=FkI4wLYvJUQM1K5uq3OYI9FS4YkGS5lpWhpNEtWFKte6mxBh6GkaqXdtbkCd6WmADVpT
	 jkEqXx3a039POLsxoNSu7bGt0+O5/6uR/bcYZz3WN52yTN7rnI0NElkm+6Q8zpSP+Y1QI
	 JGzM+DF8LETIWoTFguFFv/1paz/deBcOofC8f7l/RBw0NLb4iPJ8c9yv1z8VEEIsfp9Q4
	 f1YsYYMx1S/bJj3TGlBhrSnd50bRaIezxvXw7WcBMtF4WxSa6ynaQMD3G84tmWEDyEypI
	 GcfBTGl4/YdlVir1F5O08Ge+HCmqDE32TYYZ5XQu3H8g535eyY2s4udQbzeyC82RScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sbKoDs/7";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA29C606A337
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 11:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA29C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbKoDs/7
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so12925305e9.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 03:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026642; x=1798631442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9F9njSnDO94fCgX0N0wlJA+yjipk7vDAEXy2El4pzlg=;
        b=sbKoDs/7ZT3fURzg6TamWZfQdXcHzdf31A+TnXe//KI8n+e4dpmFGHwVzvbxLmEJgx
         sF928kHalDGb/3neIWVXmQYWTU+com0sCofXGv9UA7vjrI/6ENAcaOqFJsPM+8HFqrYB
         8OrRqbUW3F+Y2o9mDoVBZc3Xa3x5/fK+2AOk7dJS7FDLfRZ5GdViCKut6PbbBVCKOg7m
         4FDJ2ultCP1e3e68zePkSdojS4l0jzftOwsdasc0fbhtJClDAvxim0/ci+PMNaVDg9ed
         Oy+V6vfIPa3SsSaD8iM13FhgZdWod5TY7taW2Ih0Vo0Hl2ApS6br0cIjt8hMJeM57pD9
         C6aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026642; x=1798631442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9F9njSnDO94fCgX0N0wlJA+yjipk7vDAEXy2El4pzlg=;
        b=vXYLKhlfJUgdeR9K6FmZXPVFNrTRZS5BpH/l2WXmMSRme3xQ9PVq+2rFGGCZtHFn9U
         acFM6mWjnGuDaJGHhHdYrh76TO2g18+UoKwhiuACJ8OzcaXUj3uZVTTMHFQQSUeZlH+C
         0VkxctSLa/QE9V2yLaw/hGDUJKFSEB8j9iElF3JJGl2VGAupUxVbL2D2eE15SjHNl+Ij
         At1nXetf95LlyL9EHKjwFlJ7T15Rxt4VOxublReemg7cQE2ktrf7VGqu+zeQ6iqOnQqB
         oV5eMHxZZJP+2Ei0NgWCe3iJ6si0Y7afHOTGFyRPzDCdx+7raQztWUsUzWYd+G+TqMlS
         Ie8Q==
X-Forwarded-Encrypted: i=1; AL+hErE4luu8oI0MebZH8fSP697uSDRWOWnRzlb9ItEniL3zwU36tbry5s/0Ltv8JdVaDQuZXZuKCvge3Zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoJh7bzKH2tFYeYLgS1zsvJUp0zlWzJJ/VBMxm2GmLyv3ilwR7
	pgJOiUCsm6C79myXyo2LXyCoZ6d3gLRZhtS/ISGj2ypHMxqiovqwVDdI
X-Gm-Gg: AZFdTZcbQWMZgGdiTVPzf4uJG16yLG59HccEdhiQjuiiPDoHkbe9tvAbJz3rRnF/b7H
	IFx8rxmMT2K2VdSvSO/6hbqsXR8GP3N2H82RRU1ratQt/N3GLE7YoiCnwPz0v45aLHnbbyRssjO
	a+Y0LtLkcBZzuZXTW7CfilcxyKeNoyfPVHb8I1eN6zEwACgtFJ3r3Y5f5uYHAY/XqHL0qPr8bw6
	8EQFBIs2DuIHHrD8OX4k4w8iXHG1vHk83VWdKjs9WPKgUhTdttf2KMX52HZemzPILGvggTEOrTD
	AUxopmtDUGH3c4+y+H3/kOnO9DqjMfeoPCPmjklsL+qlVn6bKFQD6lPg/WQX+myI0/L1p7D1ewX
	AQweGn4XfKVJM/CV3bKXp3wuDTrlWfoxLMGDaaR6F4syjmWCrGCMAsI0nceRjoZxxr7uZ0IguWC
	yl1RCW+A8HqC1AbTEKDXU7hRvIBmwI/JHx4dtUF0e5A6x1PFyUnQ+/175H8VmgYMnjpQaIAKTtn
	mV4PLeEttqS+2HsSwznHxLG9fF+OFk7csOk327EZT8z/4Vo0c1gwICTfpvkAN6JOV6Aj/O/e2Vg
	p0ZYSEhgxIxRFIewdO0FNS+J6Dnb0UI80nUP3/Vwfb/PaLeByu89a72ZSH1QaDbczbPBXD/50ym
	6WIpr+B0zloieFCjMVKen
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr107800545e9.19.1798026641938;
        Wed, 23 Dec 2026 03:50:41 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm31308267f8f.9.2026.12.23.03.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:50:41 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mingxuan Guo <gmx472@qq.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] usb: typec: ucsi: Do not run connector work during system suspend
Date: Wed, 23 Dec 2026 13:49:26 +0200
Message-ID: <5a0e4c2573230ff1a10f40e195d8f957bfc022ee.1798025836.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025836.git.tvlad744@gmail.com>
References: <cover.1798025836.git.tvlad744@gmail.com>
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

The connector work and the delayed partner tasks can program the Type-C
switches, muxes and retimers. When they are queued right before suspend,
they can run after the I2C controller of such a device was suspended.

Use freezable workqueues for both, so that they finish before the
devices are suspended or wait until all of them have resumed.

ucsi_suspend() then does not have to cancel the connector work. That also
left EVENT_PENDING set if the work was still pending, and the connector
changes after resume were ignored.

The freezer waits 20 seconds for running work, and a UCSI command times
out after 10. If the PPM stops responding, several commands in a row can
now abort suspend, instead of running while the devices are suspended.

Only processes are frozen for a kexec jump and for a restore through the
snapshot device, so there pending connector work can still run while the
devices are suspended.

This needs the previous patch, without it ucsi_unregister_port() cannot
finish while the workqueue is frozen.

Fixes: 7c4a234bd31a ("usb: typec: ucsi: cancel pending work on system suspend")
Cc: stable@vger.kernel.org
Suggested-by: Mingxuan Guo <gmx472@qq.com>
Reported-by: Mingxuan Guo <gmx472@qq.com>
Closes: https://lore.kernel.org/all/tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com/
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 2164bf854c3b..b6c13e0dc4b9 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1603,7 +1603,7 @@ void ucsi_connector_change(struct ucsi *ucsi, u8 num)
 	con = &ucsi->connector[num - 1];
 
 	if (!test_and_set_bit(EVENT_PENDING, &ucsi->flags))
-		schedule_work(&con->work);
+		queue_work(system_freezable_wq, &con->work);
 }
 EXPORT_SYMBOL_GPL(ucsi_connector_change);
 
@@ -1865,7 +1865,7 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
 	if (!name)
 		return -ENOMEM;
 
-	con->wq = create_singlethread_workqueue(name);
+	con->wq = alloc_ordered_workqueue("%s", WQ_FREEZABLE | WQ_MEM_RECLAIM, name);
 	kfree(name);
 	if (!con->wq)
 		return -ENOMEM;
@@ -2278,21 +2278,14 @@ static void ucsi_resume_work(struct work_struct *work)
 
 int ucsi_suspend(struct ucsi *ucsi)
 {
-	int i;
-
 	/*
 	 * Cancel pending work so it cannot access the firmware after the ACPI
-	 * EC is stopped for suspend; state is re-read on resume.
+	 * EC is stopped for suspend; state is re-read on resume. The connector
+	 * work is on a freezable workqueue.
 	 */
 	cancel_delayed_work_sync(&ucsi->work);
 	cancel_delayed_work_sync(&ucsi->resume_work);
 
-	if (!ucsi->connector)
-		return 0;
-
-	for (i = 0; i < ucsi->cap.num_connectors; i++)
-		cancel_work_sync(&ucsi->connector[i].work);
-
 	return 0;
 }
 EXPORT_SYMBOL_GPL(ucsi_suspend);
-- 
2.43.0

