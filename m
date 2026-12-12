Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797107295;
	b=xvKGoH/xaUqLEKlcVV5IOxENJwTLxyT9RtMHmHx/hpUHh9sionlfJZNwhTMr2cXwdIom
	 /Z6zTafPi3KuZpi6J5ewgtqTdlLdLq1eak9SMg3LX5zxYtd6y1akhy5+4z3Y6byQJ8FGO
	 SZ8XfYkQEsNaV1EBzMqQPp+KERf6dAcBUuNxTPAszu0nWjrg28Ltf3r6nldhG6OZRqnKF
	 pVn/N4fWgL0ABe+LIKhyFzV5BAWviIQB8N8mm66fztdkJ5KgWr7wUPrmVKXeSEF7NMgK2
	 SoB2wUZlRdt1j4QegfwLgTevDaW4IbrIE0TIB9SLji6IFeUcl4rcAHUV2j28WcacQqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797107295;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lmbKyJIVRGXQP3pqXXi6acwDN9JLwC2c+abzYJcAHf8=;
	b=BWAboqNaY7QHGpWmejLqPRRQszrUXIKRl4EedH51UFQo8ktAf8698HFErB4J7CjElmC3
	 Jg0EdB0J37IuHt62e/G0BOV8xwsozNjWIX6VuHyEVsA5L2Ac1qfTtg87hBM8rCiYVQl58
	 /hLf3MmrQpek7sfpjF7p5UYXTQby+hPBFqvVOEfWZkeWHyCz4zoQIMpZyI9VE7gzODoV5
	 JNG5jR08BwPMpmBXqywlrMaHd3m8vc9q94KUBiu7Bglt8n8cnmcTUOGQpS6zzkbIkEgDE
	 BawoaWfAca2swOZU2mJqcbZzT6QysBGbYBRPQEqamSAF6ue3GN+jXKFfZX9Yh6Fu/nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQESbF65;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CBF606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 20:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQESbF65
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797107295;
	b=SLy7yeX+mVhH+byEoOERfZzIzfCieMiFUgXltdKlO2XB3r7/peL02hFQtW+E+RwHciw9
	 2T4yRJifThPmQW3FhpfC3b+PX6S9u9XUHqIEsNOK/Iq+tulsb6a1aFH50ucO0HjZjLmCj
	 7s2/ZN6LiRswB0RZNc25yNx0N9E/2MEooWP+xXaxyfK3g22DRsXTEOIJB98nVcv+MxVVl
	 tuut2FRKCN3F+HHGF2lYeFtjVpD+OGbUSOi3VVtEXzR5iBTw8z1q8cbSmTC674m1H9iOj
	 Dw2vvmzAFMexFt0lE+MzAzK1uu/71KCK6WibQLcT57CzYGmQijRfuTrvylM2B90jDYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797107295;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lmbKyJIVRGXQP3pqXXi6acwDN9JLwC2c+abzYJcAHf8=;
	b=rCjUWcoW29rg6sjPTDtnFtNHMl+79p4sftWfa4LUwbXdW5RppwvBsv1hklyOvD7DlUZK
	 RpnIedrUq1onuEB62+9XMlnl3l1qxMOUXsT39a7VCCFEf0AiR98ou/4ISQQMoAaTSws6a
	 42OVIKFs4tl5ZsyaAQseAfiz8tuFzf+2aFa+0snmx6DLDYQLF4WaJA1AOROGtV499uDA/
	 nxN92kv7AgHYtZV2fSdQfK7ygxpz7vGIiPJ8W9iY+M1hKLUgep030WXTqkOvwtcfKrLky
	 KR3STN+EMFwreivl4N3eiXtEFAYQdCahN72H4MeGT6X3bw6NprL2EZP3kTphNbzEkCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7724B1F00936;
	Sat, 12 Dec 2026 20:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797107294;
	bh=lmbKyJIVRGXQP3pqXXi6acwDN9JLwC2c+abzYJcAHf8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GQESbF65xoVBSh6TbG1qIPFMiyrNLRGWx1eRoFczixbnBsjw3ZjEUa7k6pgVvdXfg
	 btxZoFikYrB6MtknKimirPPfHTaToXY2lSaE2rn+MigQs523DU30GKPX7gJ2T79/bM
	 ZOkmSOq19aJLX4CvKxs8JNNvXd9yVg1ymGHfT644DBZl1xBmHc42KHoM/9v212ZNvJ
	 FY5rBKz/cvF3LnQwQ+P3qGTH1oT+MAjG5AsXcfW5ZhsLMlNqfuZxdw1MpEbkyNb1fb
	 iUnEdl4UPuWtwjZEEizmHSV27R+oILTnP7gTxRjLXvmVfvHoBqN9Peo6RF+kJ0DtFg
	 6sQ6pKbcGF4gQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0CE353065;
	Sat, 12 Dec 2026 20:28:13 +0000 (UTC)
From: Jens Glathe via B4 Relay <devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>
Date: Sat, 12 Dec 2026 21:28:10 +0100
Subject: [PATCH] usb: typec: mux: ps883x: add VDDIO stabilizing delay on
 power-up
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-ps883x_vddio_delay-v1-1-95b2f8c7814f@oldschoolsolutions.biz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avErBN0opi6SoRITjUQFgphRHdPW
 r7F/w8kjsIJhuqByJckOUKBqSuYNxdWVuKLATV2Bg2qMxE12V7ey2E97+5WrdOEszPUk4YSnpE
 Xyf90nN73A8ghHFNkAAAA
X-Change-ID: 20261212-ps883x_vddio_delay-5a082ca18980
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, Josh Pozzolo <sweatshopking@gmail.com>, 
 Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>, 
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797107293; l=2993;
 i=jens.glathe@oldschoolsolutions.biz; s=20240919;
 h=from:subject:message-id;
 bh=VdK+Nry8MTKUVmpejVhHBUTh2ZU4VDDnnxhGdZmYmEg=;
 b=NbBPsWlfddFhLNQIyM5gaFZh3nFqThk2FjpCzKNZc38LzZLIAMOGZqWGkbV4mEyZJUqXupE+/
 jbG7Vi6Tk28Dz841/hDVH7S6pK+qbgkrov1YOEYn4WWCNV5B2G21Arc
X-Developer-Key: i=jens.glathe@oldschoolsolutions.biz; a=ed25519;
 pk=JcRJqJc/y8LsxOlPakALD3juGfOKmFBWtO+GfELMJVg=
X-Endpoint-Received: by B4 Relay for
 jens.glathe@oldschoolsolutions.biz/20240919 with auth_id=216
X-Original-From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Reply-To: jens.glathe@oldschoolsolutions.biz
Content-Transfer-Encoding: 7bit

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

Since commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer
off when not in use"), ps883x_configure() powers the retimer back up
when a Type-C event arrives while it is in reset. Unlike probe, that
path releases reset immediately after enabling the VDD IO supply,
without the stabilizing pre-delay that probe waits before deasserting
reset.

Factor the reset-release sequence out into ps883x_release_reset() and
use it in both ps883x_retimer_probe() and ps883x_configure(), using
msleep(20) rather than usleep_range(4000, 14000) since a tight wakeup
is not needed here. The delay is only taken when bringing the retimer
out of reset after inactivity.

Thanks to Josh Pozzolo (sweatshopking) for investigating the PS8830
power-up timing on the Surface Pro 11 and suggesting adding the VDD IO
stabilizing delay on the runtime power-up path.

Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
Suggested-by: Josh Pozzolo <sweatshopking@gmail.com>
Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
---
 drivers/usb/typec/mux/ps883x.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 66072a08d3bde..9c0a78e19546e 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -174,6 +174,18 @@ static void ps883x_reset(struct ps883x_retimer *retimer)
 	retimer->in_reset = true;
 }
 
+/* Must be called with the vregs enabled and the reset line asserted */
+static void ps883x_release_reset(struct ps883x_retimer *retimer)
+{
+	/* Let VDD IO stabilize before releasing reset */
+	msleep(20);
+
+	gpiod_set_value(retimer->reset_gpio, 0);
+
+	/* firmware initialization delay */
+	msleep(60);
+}
+
 static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 			    int cfg1, int cfg2, bool reset)
 {
@@ -189,10 +201,7 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 		if (ret)
 			return ret;
 
-		gpiod_set_value(retimer->reset_gpio, 0);
-
-		/* firmware initialization delay */
-		msleep(60);
+		ps883x_release_reset(retimer);
 
 		retimer->in_reset = false;
 	}
@@ -480,13 +489,7 @@ static int ps883x_retimer_probe(struct i2c_client *client)
 	} else {
 		gpiod_direction_output(retimer->reset_gpio, 1);
 
-		/* VDD IO supply enable to reset release delay */
-		usleep_range(4000, 14000);
-
-		gpiod_set_value(retimer->reset_gpio, 0);
-
-		/* firmware initialization delay */
-		msleep(60);
+		ps883x_release_reset(retimer);
 
 		/* make sure device is accessible */
 		ret = regmap_read(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,

---
base-commit: 8b0d3307bcb1d241f4efba7b8ccb35c76b533f6a
change-id: 20261212-ps883x_vddio_delay-5a082ca18980

Best regards,
-- 
Jens Glathe <jens.glathe@oldschoolsolutions.biz>


