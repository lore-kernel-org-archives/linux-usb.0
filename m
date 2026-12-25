Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241782;
	b=pfG3cfs/e5Z9X1ppBBgvlpzCpr5bYzT2UKMg3GDx14L2Nw7gTbOjYOg4rF1E6D/YxL7V
	 fRzdQf8GSGIwWS1fFTtLGhtkK9dChpwl4zUTk6oIhwDi5v3EKwRW2WqtvM/g8wHyu0bT9
	 DGyWCnG/L5VQqDW6jZDcm2WDPvkVRLB4vJnVdNrFLxscZJEjDmDWXFXfVj2Io5hltcsS6
	 C7MrzAVOtAnYBrrhHU0eepu/no5pwZ8IiwIux1/ZGZje1oAdUOFJ/pKTyzOXy1RREQxar
	 iKUxcWjp60LfVTzfTym/CEndxziw9i1ReJiYbPWKN/+ZRbustCXmxxSs0Vc0HszMs4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cAAEPWYGmoZK2kB3XFh19e3PomkeKxjAyUV5iu+BIY8=;
	b=jauEddl2fnZRwbRZgYPKBL7wKof0g02kplWGVWzFyhC7jYoG9rXZv6ZNrJbYUCot7ufs
	 3Ik7RfuBdY4p8nRkygwnZT3kykn8yw8xjwy92OR5LuRqi1MN8ADw6GBm3iylXgXgDEHdH
	 gPJx+4E/Q/ufE5IWL/DMylStEp6Fof3KtRoHvaUewVX+UoDq0QH/9HSplHeGYPTCYVcLn
	 vQDqIrbupl0YZFxGrLEHtcVFKwA/V0MZRb8Af1OqfAuqXH05p+wUExX2F/KQFHyVmgLEf
	 TC9eK7BPFr2tQwbyu1I7rPCuQZ3pmjNSkcFJp5eaYg0uogeRutnEAVsLGbNBVxgQtuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJr4eePx;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B101606A685
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 23:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B101606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OJr4eePx
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso524754f8f.3
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 15:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241780; x=1798846580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cAAEPWYGmoZK2kB3XFh19e3PomkeKxjAyUV5iu+BIY8=;
        b=OJr4eePxdNCxaBD+iZCAduKaSav0ALAZjU5ukfN93rxCPLJDqRD/g+R825ud3aINVS
         8id7hgGYe3GsHxP2geNfYlJlhlrcll1K2J4smcZSzdnHe3JNi9rjUgYoTOuXBWJzIli6
         9hsoBmU9QgsyaZZ5QATRWbkMYJ96zowMeWgewOiNPUHj6duYCDmjm6IyQiKPpTHYG6xG
         DQWL5yFsusxZ57a7dTMkM++VLJN1eL0/5zX4v7AyAzFgLB4Ku1JLB25nqmbErRxlW8Kj
         KtMJQ6VJw4Tud7uNcW5bV4p++FnDo5YTHhTM1dE88TrhOFAI3otm8Oq6BkDwHdXHyeJx
         MuSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241780; x=1798846580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cAAEPWYGmoZK2kB3XFh19e3PomkeKxjAyUV5iu+BIY8=;
        b=QsZ0+nBcHk2DN+Oli9lQAma1WTluGisFfMXiiFIdIxZLF/uurVR8yBDhTeF7J5XxQY
         bMOKdvL/D2qytguqeskav04q0lPuzCZZzy7S8pO11bkTJ+u2TjS1RtyMnQp0MggQQ91Q
         vreVSHLYfCaAMaXHk+9DQHtsVYDomrLy2AGdPVGPM2PbckROloErD5eqcLhayeKnarKF
         Lj4mRXJ3DN0hwls/OIbMt8u0AY+A7TkT7A7taldPBbYfrpk05uWymnBR8MvT6fUnmdZk
         0G6d/J4B8ARl6zZw/YeYCVlIBmVHsiRpJicCy6ffmnocJjCMGQ0OgifI2pVDi9JeUWTr
         lWSg==
X-Forwarded-Encrypted: i=1; AL+hErGGTLGBZ65iMWWD6SffmsWZGccRAhhRy5dGNtZ/we0yTrVQsjJFIirSJlA0u3TpYQlIU19npDYlaFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWdK+ZP1tkrm1aWB27YI943MvGzR006O9eHlC2kp9sD/8duRt2
	cydWSv+pEcHSZjQJ8t/oVXW7mUpiptVuLk1PnmDScQ0wU2WC26K76+M=
X-Gm-Gg: AZFdTZdj4v8fpjzBaU+9YRYW/orsTe96F/J8WDTMUysW/s5HiooeoioNzbvTgxsOpIy
	nF0bz1jw+QpLfT64zKZ6bVrF35Elq+HWx2MiVx+Pj7B/asHUdGRFudc6MaGh+lcuzdKuHSF4o7r
	yKTdq2IckURWtQHCJbm8BWP+0wmPkeWeoY+L6JMNiMiA/6v6JItgIjzjHLBJJrK2pRfm75ToMeg
	veIj6IPgu8MmNFZIVFJAxg5KDjxY+6E71P7NpvF659kjrdADJzvczGQ/T7lFHnUJPZC/5Q1EYXF
	lSFsSYlKZ1HSf/NTRwfDsjlI7GjrIWduOmXpfS7WUHCHkIuYkwsR8sQYKLbmDSBm1DUbaMB0WoV
	GJM+ORYIgquN/ZhBQ7ZZ+ZaCYjUBcoON5TdG/PIwppyjbRzLjeMQXDn9AgcSFT7DLkJX4t0+MEH
	YHBFK7qIl7aY6dpmUH5Dz862jyJ7mAEJ5bKv0lYedNAtlj8gW0/ZNZ3yLKlttSmTs1vwGX5X73A
	6OavXEzRWuM2zR3pKdrfKp2i3RONwLDwp01sK6xyTy2CUjVkbupi1X/7DNL6tXVoVRQnEYSmNIj
	StjHT1iy0JZQcoWhm2VD7BSH3TkHKhJ2KfbFGbVtT3bZUr15WI0XtWyi7VmPUsYrGh6b71Bf1Z3
	fj0Wds/imAR23ZwHXCuQ=
X-Received: by 2002:a05:6000:4308:b0:4f0:29a4:e36f with SMTP id ffacd0b85a97d-4f029a4e3e4mr23501739f8f.1.1798241780416;
        Fri, 25 Dec 2026 15:36:20 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm37786889f8f.27.2026.12.25.15.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:36:19 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pengyu Luo <mitltlatltl@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/2] usb: typec: ucsi: notify connector_status on polled changes and port teardown
Date: Sat, 26 Dec 2026 00:36:02 +0100
Message-ID: <20261225233603.23795-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
References: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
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

Both ucsi_register_port() and ucsi_handle_connector_change() invoke
ops->connector_status() after refreshing con->status via
ucsi_get_connector_status(), but ucsi_check_connection() (run after
attach and on system resume via ucsi_resume_work()) does not. As a
result, transport drivers relying on .connector_status() miss polled
connection changes (such as a disconnect while suspended).

Likewise, when ucsi_init() fails partway through registering connectors
or when ucsi_unregister() tears down a connected port,
ucsi_unregister_port() clears UCSI_CONSTAT_CONNECTED without invoking
ops->connector_status() to release per-port state.

Invoke ops->connector_status() when ucsi_check_connection() observes a
connection state change and when ucsi_unregister_port() clears
UCSI_CONSTAT_CONNECTED under con->lock, and update
gaokun_ucsi_connector_status() to reset orientation to
TYPEC_ORIENTATION_NONE when !CONNECTED.

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c               | 8 +++++++-
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 5 +++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ef9b1c9ce73f..e1a50b87018e 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1415,10 +1415,14 @@ static int ucsi_check_connection(struct ucsi_connector *con)
 	if (UCSI_CONSTAT(con, CONNECTED)) {
 		if (prev_state)
 			return 0;
+		if (con->ucsi->ops->connector_status)
+			con->ucsi->ops->connector_status(con);
 		ucsi_register_partner(con);
 		ucsi_pwr_opmode_change(con);
 		ucsi_partner_change(con);
 	} else {
+		if (con->ucsi->ops->connector_status)
+			con->ucsi->ops->connector_status(con);
 		ucsi_partner_change(con);
 		ucsi_port_psy_changed(con);
 		ucsi_unregister_partner(con);
@@ -2031,7 +2035,9 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
-		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
+		if (test_and_clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status) &&
+		    con->ucsi->ops->connector_status)
+			con->ucsi->ops->connector_status(con);
 		ucsi_unregister_partner(con);
 		/*
 		 * queue delayed items immediately so they can execute
diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index 6a9d50c1c11f..23a4f2222fc0 100644
--- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
+++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
@@ -200,6 +200,11 @@ static void gaokun_ucsi_connector_status(struct ucsi_connector *con)
 	struct gaokun_ucsi *uec = ucsi_get_drvdata(con->ucsi);
 	int idx;
 
+	if (!UCSI_CONSTAT(con, CONNECTED)) {
+		typec_set_orientation(con->port, TYPEC_ORIENTATION_NONE);
+		return;
+	}
+
 	idx = con->num - 1;
 	if (con->num > uec->num_ports) {
 		dev_warn(uec->dev, "set orientation out of range: con%d\n", idx);
-- 
2.50.1

