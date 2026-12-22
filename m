Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956806;
	b=HcJUFGKmKuisVIIqO62Zs2BukCamWivFESqavaz3TLuhHjFL/Mp3jqvCxI4qoAtZevf8
	 bueZRFej5ZpN+aCfM5ECXT7TnF3dejoJk0aL5RV4UhIHSwJFgitcGgehC+JgkwR9Mxc2X
	 t31gJG0F+Vyv3eUcI028JwNYCFDj9r4v9Q1xsLIjZuJi4zODDL/1H/SsG6EVrko47ohJ6
	 7zKP+PcF5SR8U92cE4kn+Te8qJmhrCegc6T3NJ3CrWHTmV4b1u5QNyKn8bdORQC3eM5k7
	 QBEkp44VasBptHSlVJopyQm+vkf8hyMPncGH+alX1o5g1nQtIUnQRwOZh6STQg5NmBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Zg/0XqR1lpcejJ7rGwnsJp9HpMx+Ti4ZjLdef/AEjX8=;
	b=I3p6RDr2HcepoDdEYKdOOLDEkjzc4JgL9uqNZPRuMdPeb4BMHZRKf1Al4EnZ+qZx9P1Z
	 +gsC0zB5SHA7r+vtnusTLqgHHSdn+jx4OZDt00bbYTyRXGmUoYzOWiVUd0oJiklIDnlwK
	 6NasCpGffEzVvI3rZtvqmwQtlx6+Lfe39dN+WD98gODwIoy1k0Ge++YuXqMi8OQoSEk4i
	 28J/oYH3iadE7cCAxDI23UT58TQIKZndN/pd8wnFN2yEpt/oFstWZjdfLdlBdAUZIWXuT
	 4e+c55atcJJ55/BVTqANgvdzo5FA2BUn1XI+uxBZchuxAdyBQ0QRGmrk/BpJ1CBCRSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6wdy+qf;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8A5606A6B5
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 16:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C8A5606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u6wdy+qf
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso8404375e9.1
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 08:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797956796; x=1798561596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zg/0XqR1lpcejJ7rGwnsJp9HpMx+Ti4ZjLdef/AEjX8=;
        b=u6wdy+qf8JPU+gZz9a9MfI8HJcTxs9kb+Iy2uUdfOEsqJ7P6zDD9oxxXHuvoDg7dEV
         qmFUFrYdlwnXNZ64fAcFp422enutkX+W7bK/kbV5skPFYnF2bWsJWQbF9mKfdxTiTeXm
         iTREsGdN1hPsl9thFkn/+lMbEnFhORDRD/an1v3dZLvJvOFESZMSZDnDnju9Piot5ERH
         eCjowUClk8ROF0/0EhaxYEzc4WBeFp54Kf6E7fHZ1dzZ3vOVy7ySI7IhPUOuJioRRsBj
         wlUTCytWbGc1yxkHkxm9uKgyYMl028aBu9gPt6L3cUJEBKsT82YmoVhxmg2GT8HEEqE8
         GHhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956796; x=1798561596;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zg/0XqR1lpcejJ7rGwnsJp9HpMx+Ti4ZjLdef/AEjX8=;
        b=mtKsONdwZ2MydKAAQ6MWbTPCyyulP/zTVUGuByBMsofiD4HKl1HsoTSwW732fw9ueo
         LOx4XNUgnL1SyD55DQ4uReeWSpGtKQEHNWKfhTq9SslenZmaDMiiWiJ/vX9MZu4RBQ7F
         X2aBwwgKyq+aa7br19jn5CKlOlqdDE8m5MAZAjDLuNd/mqipF9zvlXzS43YgFnZ2pBIn
         7Dh+p/ItPqSlkw+kYa1ONMom1V0xZNhelqkW2QnJeD3XDUpdNbaIDDh4LMdnk3E66+wo
         dsOILQorU3++PmRRkZO4r0P0AMCotmQ+UpzCF31Qj+dVA5Yey0jzjJthxYw+zGcrkWSd
         tJkA==
X-Forwarded-Encrypted: i=1; AL+hErE0Juwph32XDErrIntnhj2CTDpoo16I0bjPKwR83a3PvvJKMaHMcBQj/bZy0tZtccdFN6O2UQRLWCc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFzYUbvN7LAXsGFtvUyQdDToUJ8LjIaIyvwEPVvU/HEXgpBC2a
	/uOR0A/3nReTGP9L6M/EPQiWq7LrfBApRwOT12tm0UAc9mLh73avGtM9
X-Gm-Gg: AZFdTZerqoeWbg2DjREYbbTt6eH78qT6/MC1yn6KzPdyTpw+YjWSFZLewlRYbJoqY2I
	6c/PmX4atF18LFbh8t2YhCPpACnJU9z8cRsR5keN8oE/gdROQp4/YgXBM+pHbm2+nUy4n7oyKaf
	SsbPf603ZuiiKQev26n8fV8b1d9lHH1Ry883vt7J4R/5Cu829kAQApBGq5YODIMkWQc/0UDe/Ff
	rfuElU8pTllG0z7vkVgUGIHL/h0/tDk0n1oozOjG8tnlwc5o/qITWatR8NEp5ucJn0xH546kDy+
	LQDDyEbpGpriIOgvA10WTg43qBBS6lpYW+23/PoTihXcym4YN8aXq29wQv6tNT4QhOtKq6XXLqn
	Kyu/M08D2TtSRECOpNwvIFq4AhuOKgpeCUrYnwueDd26mZOfyPMEcI8Kf9XEXsv7YiQy7QNPVbf
	YKVR+3ViTzUDfXazCuJAMfXImwDa2nJIHLluCsbuuzPZ1OZhvBs3pcNcIQ6HoJPLsiZs4Pj2WTN
	my/leqMR+zIwUA83rXMDVituTWhXLl5Gp9PRETJjXSBAtamfA0pRG9ST49I7XBslp6PH9oOdP1d
	J+njdDtiloOVoyEhIenLmKME4yp/0HbjX1qjyEb/LOFNMS69W9F94y3EzpewY+Ep2bL6aVYQWA2
	bJKTHDU2VT7yDC/V+tJ1XRFHH+EAx+AYcafS+AUzEZC9//M0=
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr44415565e9.33.1797956795509;
        Tue, 22 Dec 2026 08:26:35 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0d5ec9fsm286573565e9.0.2026.12.22.08.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:26:35 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Peter Walker <peter.walker78@gmail.com>,
	linux-usb@vger.kernel.org
Subject: [PATCH v3] usb: typec: ucsi_acpi: Correct the connector count on Acer Predator Atlas 8
Date: Tue, 22 Dec 2026 16:26:25 +0000
Message-ID: <20261222162625.500011-1-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The PPM on this board reports only one connector in the response to
the GET_CAPABILITY command even though it actually has two connectors.

Fix the number of connectors in a DMI quirk. That makes sure both
connectors are registered correctly, and removes the "bogus connector
number..." error message flood.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
the device.

Link: https://lore.kernel.org/linux-usb/CAPv=dGA4maJEzJ1mt6udD71WFD8SbxGFfun5Hg8PpvGEb038HA@mail.gmail.com/
Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Changes in v3:
 - Commit message shortened to the wording Heikki suggested. The code is
   unchanged from v2.

Heikki, sorry for the overly long commit message in v2, and thank you
for the shorter wording.

v2: https://lore.kernel.org/r/20261219174009.240284-1-mezigore@gmail.com
v1: https://lore.kernel.org/r/20261216184651.81383-1-mezigore@gmail.com

Tested on the Predator Atlas 8 (PA08-I51, BIOS V1.05) with kernel
7.3.9-ogc2.1 and typec_ucsi/ucsi_acpi built from usb-next: the stock
modules logged "bogus connector number in CCI: 2" 2119 times in 10
minutes, these none in 17 minutes; both ports register, and USB PD
chargers in either port charge.

 drivers/usb/typec/ucsi/ucsi_acpi.c | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index e685b65d06..c59619a22d 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -249,7 +249,49 @@ static const struct ucsi_operations ucsi_dell_ops = {
 	.async_control = ucsi_acpi_async_control
 };
 
+static int ucsi_acer_atlas_sync_control(struct ucsi *ucsi, u64 command, u32 *cci,
+					void *val, size_t len, void *msg_out,
+					size_t msg_out_size)
+{
+	int ret;
+
+	ret = ucsi_sync_control_common(ucsi, command, cci, val, len,
+				       msg_out, msg_out_size);
+	if (ret < 0)
+		return ret;
+
+	if (UCSI_COMMAND(command) == UCSI_GET_CAPABILITY && val &&
+	    len >= offsetofend(struct ucsi_capability, num_connectors)) {
+		struct ucsi_capability *cap = val;
+
+		if (cap->num_connectors == 1) {
+			dev_warn(ucsi->dev,
+				 FW_BUG "reports 1 connector, but there are 2, fixing\n");
+			cap->num_connectors = 2;
+		}
+	}
+
+	return ret;
+}
+
+static const struct ucsi_operations ucsi_acer_atlas_ops = {
+	.read_version = ucsi_acpi_read_version,
+	.read_cci = ucsi_acpi_read_cci,
+	.poll_cci = ucsi_acpi_poll_cci,
+	.read_message_in = ucsi_acpi_read_message_in,
+	.write_message_out = ucsi_acpi_write_message_out,
+	.sync_control = ucsi_acer_atlas_sync_control,
+	.async_control = ucsi_acpi_async_control
+};
+
 static const struct dmi_system_id ucsi_acpi_quirks[] = {
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PA08-I51"),
+		},
+		.driver_data = (void *)&ucsi_acer_atlas_ops,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
-- 
2.56.1

