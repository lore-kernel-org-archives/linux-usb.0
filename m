Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446814;
	b=0qNz7/aDuu6m1yPAE9SPCGW0KqAEYbIKk73fpK7arm2MObsy+O7lmXG86Dbdb5us00bT
	 eCl8nex2keUlZjUMw7oxF/9Y2wKTlligFt2LOghyudQvimNJjibaYE1nH/VTr0hR4SP4u
	 A/mzcQ1VLGn3otZvkP19Unm0e/8MaNI/QAMi6jypC3IDUsv0AFYbD4cNYwv+WIyDFPtxl
	 Pgp6jGT5iwfxIfyU+iTrgNGotUKzVbX9knknXl3Y/frR14i/QcmXPFJVEsYr6e+/PUFRm
	 iAB0l2jZy3e2SxjIGdjOx7hxAk8vT8wuvD0S30Cp3GUP0v+Jppn8XT4w0GF3pyX0AOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ePs4CSqdMCpMLovyiCQzJ3JrQ9fsKG2ddJ3PbNQEzTk=;
	b=OtViAtW/96G+JPnO9p0y+wRJULbeXUYWd5iB6pDA328JSXrSGsy6gbMX+YUCPJlkDTR/
	 4SYHZabPdBjlcy7GK3XHq2/sr/x1d12MhCAEg6ZKr1G7NhyaQ1Zatn3K5fTPmFhm61Z+4
	 i8BwAGuGRE2xgLa+u61GjDRYO+lo2EubbgIyaEuSKsDTHLv1URR91TrPFE0o9zyez6eO/
	 j5Oyw9P22rM5mCnyAfvZL4JjtIPSy4VYgt8AKzE9rYNZBjj0eY56ywvbRt/7w5LSj02sF
	 KxzsQuYcQwYpO9eG7Hwr7UCttlL2x+VpFSHYRTema9alCPLwlWi6wbtkpKIpjOUDdrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+1pGX9c;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E64B606A331
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 18:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E64B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+1pGX9c
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1940506f8f.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446813; x=1798051613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ePs4CSqdMCpMLovyiCQzJ3JrQ9fsKG2ddJ3PbNQEzTk=;
        b=U+1pGX9cH1bllCGq8NmJm4BEuj+6xkA3b4zXJXkP94/TnTGx+92ZS2b95Pon36QvM+
         AU92E6UqP+EAiANbEM2teveWhZCnjbJuSbYfaPUu0FDcTo6oczLF0MnFT2ujdOOfW1k+
         2Ld4ytt+QQ+fATld8u+wgk3MLy/UP3u/al6fL9IyDlcgEaTTU9CQ7xtSgRCDYo2PnCDi
         R3hQQ/V7S3gOUtjUvHepmShjBqqDSuWcXQuEfTuwKH43uHrRwQRyqhIT9PY1gGAb44L3
         5CLAgWGv2oBK4S5vhepV3g5GcGfbuZqYOz6nxwUs2NwSJmuavzPqTQHtpDkVfRXGaZRk
         3Gsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446813; x=1798051613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ePs4CSqdMCpMLovyiCQzJ3JrQ9fsKG2ddJ3PbNQEzTk=;
        b=XciLqDQM1pwKYSJ6uOIcY2iqWHi68/4LugYwBn35BR0aYGiDDCUelD8nxItCgqeU9P
         QOz/rA7B+JHmVqeHiL/OMyDTsTVxnKY5mUO+l45VL1kzGAkEh396BvGgiytihR8Kcovh
         ACzft4wGn0BmOJW3gxHJFmOVLonYx7f8rkZal/k/SVa/PKrLFb0rFh4/O+IssTUxCB7Y
         VJ1G5gQKybGtMmh7wYdaguuF2JTcepalGGYDEX9BnidmYyDxVQ1KkU0PJeWfiT1pGCZv
         L8hH2sRD71h7BzOo+AoVPD36EJa7dAr/bpEP07fuT7qDY/3XPYXj7iTTVIHwRjt+z5WC
         Dgyg==
X-Forwarded-Encrypted: i=1; AL+hErH+46YzGwKXOTMSV8MbLY2R8O0JTqMuM6XzOl38L/6u2IrVHcUY1K9CPeKKq3LawlWhxK3C/2uMFQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvYvHZM1CpuwTckOEO2l1OXknpPAwlvFczhW+yxmJJM0pCn8JN
	ooByWUk08UOxpReQKHiR9luK0Yc9UN8sni9CYvt3r6on3eNr0lxRtV/z
X-Gm-Gg: AZFdTZfPjFCtroyW2JldUfMp5dgAePqrCgOZoQ8A8XBspdROhvtkdTCqXVtIRcK9q9W
	kPwVqj75/xNDnjFMc8FaqiTgmE4Ztwps29XUJ8BLw8rhevipCTQfZtZSybHmhJOsmmptuxByvVz
	sr6v2qNs598Ey9qY8p0bfIvTsxioZz37Iikm/MsnVVl4+BeJpBwQGS1b5OODt9RHd2W9LaR+aVZ
	88NEuiZQJbA1ViGIgKurTPF/3bFhDdaF/wdJM9z/+OP0HPzTB8xJi9fgq9uI45kEc/6020c/6Cd
	U/4c5nXs7ZaNcBF9J4QS/ojyWDDgLmvouJMKPHWvrvQ6Z6h3JCBkEIWX80DQZnBBA1HxuyATehp
	i7IfsK6Ejo6OhlENr1faeMvQOtyoa5bYGOnoYMMBid8OENlzAkS24Rvz1q88GlYo9spr7elH0OL
	JwnnQecKKEPy6WOkMHmAZjybaU8tuiIF94xkhsO78AKlMl7af3bA4o3HKWSh3KePVfGcJzh/Wca
	6nHS3ICGkNQ4RlQBoeTdk9X1Zyv3I25XFevXoNhIZZsLU7PF9Mc72A8WZCFB02eDZTl2IvJ5cZs
	bTH7mKj+VhUUbY7Q2VcuXu1kRKE3lecY7WDr9gY1Noam09IFemI+KC3leM1SahC9HkzHPJ9XkNK
	dQFjKvaXBSPxvyyZb4DlHmq7qZ27G0EYfLVfUqt5nozg5mdnlthnDakl/VgoRV/PVCpr7
X-Received: by 2002:a05:6000:4812:b0:4a7:5873:c65b with SMTP id ffacd0b85a97d-4ea7fc2c5b5mr6024569f8f.47.1797446812261;
        Wed, 16 Dec 2026 10:46:52 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm7026025f8f.20.2026.12.16.10.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:46:51 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Nathan Rebello <nathan.c.rebello@gmail.com>,
	Peter Walker <peter.walker78@gmail.com>,
	linux-usb@vger.kernel.org
Subject: [PATCH] usb: typec: ucsi: Handle connector changes on unreported connectors
Date: Wed, 16 Dec 2026 18:46:51 +0000
Message-ID: <20261216184651.81383-1-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aw2Jjyn-nzNRAlaD@black.igk.intel.com>
References: <aw2Jjyn-nzNRAlaD@black.igk.intel.com>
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

Some Acer firmware reports one connector in GET_CAPABILITY on machines
with two USB Type-C connectors, and raises Connector Change events for
the second one. Since commit d2d8c17ac01a ("usb: typec: ucsi: validate
connector number in ucsi_notify_common()") these events are rejected
with an error, but the PPM repeats such an event until the status of
that connector has been read, so the error is logged from boot on, with
nothing plugged in. On an Acer Predator Atlas 8 (PA08-I51, BIOS V1.05)
it was logged 4332 times in 1230 s from 10 s after boot; the same has
been reported for the Acer Aspire 16 AI and the Acer Aspire A14-61M.
While the events repeat, the registered connector does not follow a
charger either: GET_CONNECTOR_STATUS for connector 1 showed a power
source connected with a change pending (0x4260), while port0 had no
partner.

Read the status of such a connector from a work item, acknowledging
only the command completion, as a GET_CONNECTOR_STATUS sent through
debugfs does; that was enough to stop the repeated events. Do not
register the connector, and warn once about the firmware bug instead.

Tested on the Predator Atlas 8 with 7.3.8, which has the same code
here: no error in 35 minutes that included a 15 minute suspend; a
charger plugged into connector 2's port led to five reads of its status
within 9 s, then none; plugged into the other port, port0 registered it
as a USB Power Delivery partner and removed it on unplug.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5); I reviewed it and tested it on the device.

Fixes: d2d8c17ac01a ("usb: typec: ucsi: validate connector number in ucsi_notify_common()")
Cc: stable@vger.kernel.org
Reported-by: Peter Walker <peter.walker78@gmail.com>
Closes: https://lore.kernel.org/linux-usb/CAPv=dGA4maJEzJ1mt6udD71WFD8SbxGFfun5Hg8PpvGEb038HA@mail.gmail.com/
Link: https://lore.kernel.org/linux-usb/18c22d05-af53-4d94-b6ff-91441adc65c2@gmail.com/
Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Heikki, you offered a quirk for this in Peter's thread. This handles the
bug for any UCSI-ACPI firmware without a quirk table. On the Atlas,
GET_CAPABILITY returns the same value Peter reported for the A14-61M
(bNumConnectors 1). Peter, could you try it on the A14-61M?

An earlier version also acknowledged the connector change
(UCSI_ACK_CONNECTOR_CHANGE). It stopped the events too, but once in five
tests, about 30 s after the modules were loaded, GET_CONNECTOR_STATUS for
connector 1 timed out (-110) and the PPM answered no command until the
driver was reloaded. I could not reproduce that and do not know the
cause. This version has not shown it, but it has had one test so far.

 drivers/usb/typec/ucsi/ucsi.c | 44 +++++++++++++++++++++++++++++++++--
 drivers/usb/typec/ucsi/ucsi.h |  4 ++++
 2 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 9d28d9d9d..449a03f72 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -37,6 +37,28 @@
  */
 #define UCSI_SWAP_TIMEOUT_MS	5000
 
+/*
+ * Some firmware reports fewer connectors in GET_CAPABILITY than it raises
+ * Connector Change events for, and repeats such an event until the status of
+ * that connector has been read. Read it without registering the connector,
+ * acknowledging only the command completion.
+ */
+static void ucsi_bogus_connector_change(struct ucsi *ucsi, u8 num)
+{
+	dev_warn_once(ucsi->dev,
+		      FW_BUG "connector change on connector %u, but only %u reported\n",
+		      num, ucsi->cap.num_connectors);
+
+	if (!(ucsi->ntfy & UCSI_ENABLE_NTFY_CONNECTOR_CHANGE))
+		return;
+
+	if (test_and_set_bit(EVENT_PENDING, &ucsi->flags))
+		return;
+
+	ucsi->bogus_connector = num;
+	schedule_work(&ucsi->bogus_work);
+}
+
 void ucsi_notify_common(struct ucsi *ucsi, u32 cci)
 {
 	/* Ignore bogus data in CCI if busy indicator is set. */
@@ -48,8 +70,7 @@ void ucsi_notify_common(struct ucsi *ucsi, u32 cci)
 		    UCSI_CCI_CONNECTOR(cci) <= ucsi->cap.num_connectors)
 			ucsi_connector_change(ucsi, UCSI_CCI_CONNECTOR(cci));
 		else
-			dev_err(ucsi->dev, "bogus connector number in CCI: %lu\n",
-				UCSI_CCI_CONNECTOR(cci));
+			ucsi_bogus_connector_change(ucsi, UCSI_CCI_CONNECTOR(cci));
 	}
 
 	if (cci & UCSI_CCI_ACK_COMPLETE &&
@@ -266,6 +287,21 @@ static int ucsi_send_command_common(struct ucsi *ucsi, u64 cmd,
 	return ret;
 }
 
+static void ucsi_handle_bogus_connector_change(struct work_struct *work)
+{
+	struct ucsi *ucsi = container_of(work, struct ucsi, bogus_work);
+	u64 command = UCSI_GET_CONNECTOR_STATUS |
+		      UCSI_CONNECTOR_NUMBER(ucsi->bogus_connector);
+	int ret;
+
+	ret = ucsi_send_command_common(ucsi, command, NULL, 0, NULL, 0, false);
+	clear_bit(EVENT_PENDING, &ucsi->flags);
+	if (ret < 0)
+		dev_err_ratelimited(ucsi->dev,
+				    "con%u: GET_CONNECTOR_STATUS failed (%d)\n",
+				    ucsi->bogus_connector, ret);
+}
+
 int ucsi_send_command(struct ucsi *ucsi, u64 command,
 		      void *data, size_t size)
 {
@@ -2250,6 +2286,7 @@ int ucsi_suspend(struct ucsi *ucsi)
 	 * EC is stopped for suspend; state is re-read on resume.
 	 */
 	cancel_delayed_work_sync(&ucsi->work);
+	cancel_work_sync(&ucsi->bogus_work);
 	cancel_delayed_work_sync(&ucsi->resume_work);
 
 	if (!ucsi->connector)
@@ -2392,6 +2429,7 @@ struct ucsi *ucsi_create(struct device *dev, const struct ucsi_operations *ops)
 
 	INIT_DELAYED_WORK(&ucsi->resume_work, ucsi_resume_work);
 	INIT_DELAYED_WORK(&ucsi->work, ucsi_init_work);
+	INIT_WORK(&ucsi->bogus_work, ucsi_handle_bogus_connector_change);
 	mutex_init(&ucsi->ppm_lock);
 	init_completion(&ucsi->complete);
 	ucsi->dev = dev;
@@ -2469,6 +2507,8 @@ void ucsi_unregister(struct ucsi *ucsi)
 	/* Disable notifications */
 	ucsi->ops->async_control(ucsi, cmd);
 
+	cancel_work_sync(&ucsi->bogus_work);
+
 	if (!ucsi->connector)
 		return;
 
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index c695b7e74..40ea4b4ff 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -506,6 +506,10 @@ struct ucsi {
 #define ACK_PENDING	2
 	struct completion complete;
 
+	/* Connector Change event for a connector GET_CAPABILITY does not report */
+	struct work_struct bogus_work;
+	u8 bogus_connector;
+
 	unsigned long quirks;
 #define UCSI_NO_PARTNER_PDOS	BIT(0)	/* Don't read partner's PDOs */
 #define UCSI_DELAY_DEVICE_PDOS	BIT(1)	/* Reading PDOs fails until the parter is in PD mode */
-- 
2.56.1

