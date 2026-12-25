Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241779;
	b=FXxHzbujrWAe/gtuSuFBHaNHr3fS/Sz0RfdluNmJQgZQ/0PjQzZWPY55r1V6J8MGKZML
	 LWiN5ftqJMUuAXJQ21bwQ8ypQy7HIZMOSW6dEGIU1sauy+o1gwEpZC9evtPwFiWFb1NNO
	 1qZVjCG2iRN+YLJzrq2FlDN1z/BXhLXBhP8QKB3v4uL5ZAgQ2ZOXc8zA4EUoVJK2scRKy
	 XzOmCIVkzKLDBOf24WUI7MmhJzO1xvo3hPG2C/ypsKJ8+aKcaVOHxU7nN8LlG51VTAofu
	 6fTcApJNNjKJ7UzqrmyY47p2ZsaW8BiHJYzBydSzqmF9HKAAJlF0bhngy3l03Az4CFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n4VFeyuBGW1K3/wBjtrnhieDVwTI6PFPt7jfctqOX9M=;
	b=TTe6q59vUWC5qQIwYJ4SEO61XltSGt3LwAU7wsKfreGzEI62/Oippyjfz1c3VbXYztUz
	 ECTTm9pUM7pa3YZoWp9YK7yHHkG/baNvNZa/nSShMBPR1769FzEhIFwIKqQQXCn/Kui/Y
	 rcr3Ke+hGtXNvORFx/41S0d8aBhHQxhQrJV+Tlk8ZcmmjSHGBNwvTE5JbBX5xX3CoTY1d
	 ZVyOhTcGFymoA6uCv46LeuX0TZ+ARjSskF1Wx/6OjMSC/+jmsBJzjU1uvb8u2oREWOggB
	 kNT1twDfC+u5Cvuaish1fV3ZTd1rgDdI9gbd2P46BkDhmE0BW1h0MHRWR2oGdtMECEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9i4DHBy;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37481606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 23:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37481606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9i4DHBy
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso2749523f8f.3
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 15:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798241778; x=1798846578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n4VFeyuBGW1K3/wBjtrnhieDVwTI6PFPt7jfctqOX9M=;
        b=w9i4DHByOfSZZECo+SYlvMkUlpv5O1L/q9BAF2PGTpzRSEEVj+iJhHZr2s6KU9WSes
         PYUq/Bl9cuXiVVbJSXLQS7mZXThuxUkZF/OKwFar2gE6M2UasXZkbKmdV0Ef5Q63vSnV
         UPwlltCzT4s5lkkusNVgpN/oISrj8a4Xrot0ok4HnDjsQd1RaWOJpBOBMwWbrQr/qsSH
         H/dcJMy8s8i4Nq7qi347hYnn5Ny2PWgWmwhIxr8YExlq5hddWjexUqoqWGi//FSBTF4f
         IXN/mfb+CoW1tLmLyux4/JZi2TTc868UXe6MXuaOHs9pKhLmroZLa5ioCCPDoVYIkiGK
         cjmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241778; x=1798846578;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n4VFeyuBGW1K3/wBjtrnhieDVwTI6PFPt7jfctqOX9M=;
        b=lq9cCqvxar9pcuZ8y5+kL9FHtoPCrCbvYA74TOBC/L2DVSkBRtXSGIspp6JKpOKL5L
         U59P541FppDrIyFnZRn8xeIKznajgGVfoqE28dBJ0LXIxdRB671GEcIALSGhikcAv7aK
         fey8b1rCvNzKSmN1pm9ePtZJtSkbpIocNCoC+8r0kMb714ScsSQMIDQcBU4MnEkT0yjL
         ZUX7Y/W/7tXk0kBQUV18g9k8zHdTQ11jUXPaZdIGd+d+O/kNMXC7zV+rtrHjqe07zj2b
         Q1b5hY6j1kNpMHwBf2ZItCFBIClY+oXnVXj7d3m3BSadRzJRPoOlnoBsRDKSk+Sx9jEa
         0bPQ==
X-Forwarded-Encrypted: i=1; AL+hErFqL8yr7UDaMY1nOiCrOTLhs52GkaAH6MNJBf6PNU7mBuzCbJAogQUd2JgAC78rtUKlaX/gGXPm0zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP8xumzvc09xqDbGb15agSsNX7FgOkZKxDgj+uEDGA5t4lv/zc
	uzQp3a1HPWGj3zjJLA8BMsfyvyCBDgqU4YoFQgaJNexcu0YPHpy9P04=
X-Gm-Gg: AZFdTZc4cOXB8LcXg/0MhqPkVjDAKxKMsx4AWhQZNI/Q0nxPZlUkRgHjcfJ9LBy+DRM
	qjUgo4l3Xvm8wi1QB53eQrjH368VPSml9AteKJv/VzRy0w1PifCQENPNuOe3j6G9V07A183askB
	jiZ164wGYQlV3pxCvXe7b/K/ff3DRhWRjH/pqpd96p5h7jbLm5K8UDWUWBe+bqio7U0Tt/nVw0Y
	QMMF7fhotl+QjVVw2aaFve9CkJpX9KO5UYxKP/t/BBW80PTO2//ClujqONJjpmJdcsr0ESm43qZ
	jZVr6K5I/Ye8tkg3Xihxn6ATI6ZYsV6wmI1Fwtl5gS2NFsc5p6CQQ6n3VEsgHAtVen4S24ZoNhC
	nN+M+NBiognlv9F0Qe1cgGuVU6b6MJI/ysy0RmKjkyHK56wN6LIiMU1OrRny7IvZiIxyq5hEdT1
	Zy6+G38B71+F2knecpgXFbERDU9/0kysq7UNCEyj5GF68JIC1+xi9Wimte3FlGnNWL/+86gIjcS
	ICS5It7O3FIyaYGZI6joh1mYBENnbZ5sEY6hX4IDKBmUQFh2XFmxeadtzRx9Pn9qhtJj/603S0h
	EedU3e2R9WMRiLmIz1MJsCiBnQnlaXbRgwEAxnF3Je7CY1AnDIdROcICDdlnBiURd8GtTHd9y4i
	xBGSvVpjZyYFP+/XEow==
X-Received: by 2002:a05:6000:2011:b0:4f1:57a8:faa5 with SMTP id ffacd0b85a97d-4f157a8fcfcmr4370400f8f.24.1798241777576;
        Fri, 25 Dec 2026 15:36:17 -0800 (PST)
Received: from gm-5411 ([193.207.99.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm37786889f8f.27.2026.12.25.15.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:36:17 -0800 (PST)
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
Subject: [PATCH 0/2] usb: typec: ucsi: glink: support per-port vbus-supply control
Date: Sat, 26 Dec 2026 00:36:01 +0100
Message-ID: <20261225233603.23795-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Platforms using Qualcomm PMIC GLINK with an external Type-C VBUS load
switch describe the switch via the optional vbus-supply property on each
pmic-glink usb-c-connector child node (inherited from usb-connector.yaml
in qcom,pmic-glink.yaml). Because ucsi_glink currently ignores
vbus-supply, boards have had to mark that regulator regulator-always-on,
violating vSafe0V while unattached and preventing clean initial
attachment with self-powered USB-C sources and monitors.

This 2-patch series adds optional per-port vbus-supply control to
ucsi_glink and ensures core UCSI notifies .connector_status() across
polled connection changes and port teardown:

- Patch 1 notifies ops->connector_status() when ucsi_check_connection()
  observes a connection state change and when ucsi_unregister_port()
  clears UCSI_CONSTAT_CONNECTED under con->lock, and updates
  gaokun_ucsi_connector_status() to reset orientation when !CONNECTED.
- Patch 2 acquires optional per-port vbus-supply regulators in
  ucsi_glink (guarded with of_property_present() on each connector node
  to prevent of_get_regulator() from falling back to sibling connectors
  via dev->of_node) and enables VBUS only while connected in
  TYPEC_SOURCE power role, disabling it on disconnect, TYPEC_SINK
  attachment, PDR service down, and driver removal.

Tested on Qualcomm QCS6490 (SECO E81 SOM with an external
GPIO-controlled Type-C VBUS load switch) across bus-powered USB-C
devices, USB-C-to-DP cables, and self-powered USB-C DisplayPort AltMode
monitors.

Based on usb-next (190437dbf86e).

Gianfranco Mariotti (2):
  usb: typec: ucsi: notify connector_status on polled changes and port
    teardown
  usb: typec: ucsi: glink: control per-port vbus-supply based on power
    role

 drivers/usb/typec/ucsi/ucsi.c               |   8 +-
 drivers/usb/typec/ucsi/ucsi_glink.c         | 121 ++++++++++++++++----
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c |   5 +
 3 files changed, 108 insertions(+), 26 deletions(-)

-- 
2.50.1
