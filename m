Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091519;
	b=F66UqXGOzI6/gW8urorH5uT1gT+BEiiR9563f2zF9br6WrcmKRiKuVo9UVT5uyS6gcFo
	 WTqIls91Q5VwV8pDMl7jGsaLoZqbzz20d5rmzEL+pgWQ33BtykmIT6w7oBkW9o7f8DKci
	 o/fIph9zArN9CR5V+REaG5qkNGlpi5CVrMKv4atoiCt9DUnLFJahChHaWpWUtdLdePEnP
	 UGyAg1CDG6HL0YKAOKMMlvLJIhpX5mSWr5tfbdj+O0VzGSWs94a8/Tk9G+UxzO7vIdsGX
	 WpP3hcjF/avuYV2xsrjwgEupHf2xg5H6LwcgmMcwnFF9HNqfXcIzSoCESxAQBl/H8Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091519;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=aqYGCxvB1afAoT2Rz8VMbCH3wdj4XnOmJsBIiuSURUE=;
	b=xcdl7yXH+T9MCq/V3rwpt7Nqx4pXQqg/oJU2KliVJFBx1WUdCq1DC3PDhH+u4pY6GySe
	 rBEv5kgs82apwXlPZQq7dPVKFJzzVRbf3zDTrrMKccutIA8QPxjRI1p/PIb7F0BUBu8MP
	 8y1owc5QllEpw7o0itU7S14swJeWuDnvAxA2ddnkTH7txJ+1nqwmGDgusxz1OPJCepgbJ
	 rqt8ejmc4umyXkuHKD+lNp4hCdG6/8xTD6r+Cp/jfILK/rW4Lp0lwQIPrR3W6/6rem7LH
	 e6I0HqhToUJE/icgHdAuYFdd6QlcepyHw6O76jOy8C7SGxj9fPSV2U1oVyrj3qE6v9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b="OVcn8r/A";
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4FB606A31A;
	Tue,  1 Dec 2026 02:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD4FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=OVcn8r/A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796091483;
	bh=aqYGCxvB1afAoT2Rz8VMbCH3wdj4XnOmJsBIiuSURUE=;
	h=From:To:Subject:Date:Message-Id:MIME-Version;
	b=OVcn8r/AeRFCrNpFoA0Fxm+f5YNpcrHj8X7U9L77ulDmddE6HfKAlLN26XEQGWH+5
	 LivALUDjZyiP1LpsVvBO913bdmmcdnGi9kdtXo02t34oNQ0RXoOmNFY/HljKIy/4SB
	 FMNDvKjdH66EGeHgdd6XKEZiSTnyvt87vBs1S3wI=
X-QQ-mid: esmtpgz16t1796091476t66588d43
X-QQ-Originating-IP: X3SuYG8YRNdDgOym/PQ1gRw8/lqyGS3uNHJEFQXXp+s=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 01 Dec 2026 10:17:47 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 6425071683372230124
From: Siqi Chen <chensiqi@uniontech.com>
To: Matthias Kaehlcke <mka@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Jonathan Stroud <jonathan.stroud@amd.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: misc: onboard_usb_dev: check i2c_transfer() return values
Date: Tue,  1 Dec 2026 10:17:36 +0800
Message-Id: <20261201021736.2748309-1-chensiqi@uniontech.com>
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261124022500.1020611-1-chensiqi@uniontech.com>
References: <20261124022500.1020611-1-chensiqi@uniontech.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MVXqJ8QGfaW1jP8oQ4YegBiOYNquD7nzUqk+ZjjEFXx6Yp7kz0A1fVYM
	qQIq0kadzdDMbJEuE6nuH8/47hUR8xfdPE8cVWOKfNLMOqmYj5DmnrC4GCjRpHBtsyw606V
	v6arXd/LGCagf+oLbjuoxvxz4qE9LZYI+IKJTlBkXwB+MYV0dMur7ZIZVq2sZ0QY6V1hsMz
	d68fQO0KPWdiNOFHVs3mrE5TlyW+2XLHckfHwPUph3oRq//HE2AEQgDNhlo7YfDCg37cKh+
	43twWGs7DuRHSV0jBxcIePMjuRSDEqlhj60Ohxamf78/EaNSsaDORD1wLG1N62dGnkLEjW6
	/LZg4+38hC19Wvh5qwxoX4iqeHML2U/eQQTnzphWfeLKKgf4lyT1K6YICuZu2Uki2jCuG50
	nOAL41UsdsiCrz9ia0PUuH7bPSy18GE2ISoF7sJvKY6yZYLqeLwtzWxgFhIaTZa3E9R75Hh
	eNu4YdrkXZO4J49dAsnhkVnbmXq6axz5+JNwovJtKngbL8TlPBfh5UeK2qgdOgu1HG6r+cc
	dZyIxJWqRYARkpXEsSp+P0+8khyZ/daB7s5HHF0giBcv28Y8UM/7XL3tniVBX3ydhmrU5OZ
	4BBjHh/2iIKhOKSTt07Z0MrL9Seqj+AE84KQl3TL80Smt0dlHtrNws7g0Gg/tDin+nJmyeV
	oy869z82H95OWbNy2ayrQWGtjyT8A/iTCvzVrHIMivRmXR2Ak1aXnrzumLN2wvoRvWah2vN
	FpJCq7fISSy+jWx4ysivV+CrstA3yT47FmhcNjtpLveXDgBytq28J2MAJQI62SmAEITnt1x
	lkp3c50EQ+Uu5v54WKjZCfdWYm/oEnZIcDZ7EYxK7rVOxrL7JMe1giJPLvsxak8m3gQJnCy
	1lXsqLuicyBC9ySvebJ7wSGE7nB2vC4s5otsjDxW2BDz2/KnGTfUBc4SagZ0rE7haU+EJ4e
	x/AFh+mxyfXr3dF0ojM4EoF2VizhW9HYEWHexF515Izm9x/7jwBl5iwQCICGX03njc61/d+
	Os2cDAQn+L7OT7XZUzr4fNS66YR3UT2VFynitv2CM1wFO+kDGVkAqc7kmpkxAaA6SuOyYHp
	1Fmx2Nl2lDH1dEtAFp1hUYlD15Frt3l3o0wO6IyKyht
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

i2c_transfer() returns the number of messages transferred or a negative
error code. The USB5744 I2C helpers only check for negative errors and
therefore treat short transfers as successful.

In particular, if the two-message read completes only the register
address write, the driver consumes uninitialized data from rd_buf and
uses it in a read-modify-write operation.

Require every transfer to complete the expected number of messages,
preserve negative error codes, and return -EIO for short transfers.

Fixes: 1143d41922c0 ("usb: misc: onboard_usb_dev: Fix usb5744 initialization sequence")
Signed-off-by: Siqi Chen <chensiqi@uniontech.com>
---
Changes in v2:
- Add a local helper to centralize transfer count validation, as
  suggested by Radhey Shyam Pandey.

OpenCode was used to identify the issue and draft the code and changelog.

Compile-tested with CONFIG_I2C=y, CONFIG_USB_ONBOARD_DEV=m, and
CONFIG_USB_ONBOARD_DEV_USB5744=y using:

  make O=/tmp/opencode/linux-build-usb5744 W=1 \
       drivers/usb/misc/onboard_usb_dev.o

No hardware or I2C fault-injection testing was performed.

 drivers/usb/misc/onboard_usb_dev.c | 33 +++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
index b17a6c80c4ab..efab71ea4e6d 100644
--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -311,6 +311,18 @@ static void onboard_dev_attach_usb_driver(struct work_struct *work)
 }
 
 #if IS_ENABLED(CONFIG_USB_ONBOARD_DEV_USB5744)
+static int onboard_dev_5744_i2c_xfer(struct i2c_client *client,
+				     struct i2c_msg *msg, int num)
+{
+	int ret;
+
+	ret = i2c_transfer(client->adapter, msg, num);
+	if (ret < 0)
+		return ret;
+
+	return ret == num ? 0 : -EIO;
+}
+
 static int onboard_dev_5744_i2c_read_byte(struct i2c_client *client, u16 addr, u8 *data)
 {
 	struct i2c_msg msg[2];
@@ -326,8 +338,8 @@ static int onboard_dev_5744_i2c_read_byte(struct i2c_client *client, u16 addr, u
 	msg[0].len = sizeof(wr_buf);
 	msg[0].buf = wr_buf;
 
-	ret = i2c_transfer(client->adapter, msg, 1);
-	if (ret < 0)
+	ret = onboard_dev_5744_i2c_xfer(client, msg, 1);
+	if (ret)
 		return ret;
 
 	wr_buf[0] = USB5744_CMD_CREG_ACCESS;
@@ -335,8 +347,8 @@ static int onboard_dev_5744_i2c_read_byte(struct i2c_client *client, u16 addr, u
 	wr_buf[2] = 0;
 	msg[0].len = 3;
 
-	ret = i2c_transfer(client->adapter, msg, 1);
-	if (ret < 0)
+	ret = onboard_dev_5744_i2c_xfer(client, msg, 1);
+	if (ret)
 		return ret;
 
 	wr_buf[0] = 0;
@@ -348,9 +360,10 @@ static int onboard_dev_5744_i2c_read_byte(struct i2c_client *client, u16 addr, u
 	msg[1].len = 2;
 	msg[1].buf = rd_buf;
 
-	ret = i2c_transfer(client->adapter, msg, 2);
-	if (ret < 0)
+	ret = onboard_dev_5744_i2c_xfer(client, msg, 2);
+	if (ret)
 		return ret;
+
 	*data = rd_buf[1];
 
 	return 0;
@@ -371,8 +384,8 @@ static int onboard_dev_5744_i2c_write_byte(struct i2c_client *client, u16 addr,
 	msg[0].len = sizeof(wr_buf);
 	msg[0].buf = wr_buf;
 
-	ret = i2c_transfer(client->adapter, msg, 1);
-	if (ret < 0)
+	ret = onboard_dev_5744_i2c_xfer(client, msg, 1);
+	if (ret)
 		return ret;
 
 	msg[0].len = 3;
@@ -380,8 +393,8 @@ static int onboard_dev_5744_i2c_write_byte(struct i2c_client *client, u16 addr,
 	wr_buf[1] = USB5744_CMD_CREG_ACCESS_LSB;
 	wr_buf[2] = 0;
 
-	ret = i2c_transfer(client->adapter, msg, 1);
-	if (ret < 0)
+	ret = onboard_dev_5744_i2c_xfer(client, msg, 1);
+	if (ret)
 		return ret;
 
 	return 0;
-- 
2.20.1
