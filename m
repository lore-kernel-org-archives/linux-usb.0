Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702025;
	b=jSuQxWKWlqn7EcbYYMtYTJ7mbkvlAfT1+VAtvKgwwNSbXhh/5gRsZIChLtRtPyUKBxQ8
	 8L2O9/zBe4vp3QCzF6u0oRp4ERE9if2Vr3U6zjN3CzSzcTAGbHiPEKvEJZi+jRNXDkfIt
	 /Do8MHNHhGUJEZ3AhcT1nQ9BhxS5IZXfPn8EQpicpk4iJVLSTNhnDtDYgjXMk/rNDF9Cv
	 bkm1G0gEwAsNouk7Tt82MR7qWZWFIQmvygLAbxqLmeiE7rgxhK5nhQgsjD/BRKGiTu9b8
	 kDbOejEis8DucE0v14irObA8z+XUsRfurXwTmoMIQ3bZhcgRPaqZozLC2omcEYI72pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CyvrHcKJqyaVXDNdFaecIyBXAgZMSQPfJwfvyjiREow=;
	b=vTe7bqjU3+yPujaD/53ebsnB/1POcpdbcZwJY9NirnPf493YdyILZ9976HONa9pn+J7I
	 jQ4U5ivRVQ+MVoy0Ro2AOy4EtCIB3T7krNCo0I52i7akkrAjfGrkn3OrfK19NGNGudfy/
	 r6ZvyTOUK/WtCDD5Yjelc7DI1kPmQeY21CSWy2P61UthwQJzAQaroZnz1Y6YjzJ6rzIpM
	 le3bF9E2zkTR0u5ybWvHX8bPaGDg0P0+kcvW8YoefL5G1CP0++ctIYub1IHbVTwhIsjgt
	 cfKClP+g7jZEdmEBTrgq9RzhvL/f5gpRKS75VVb1S6cf8bEDSqGLtZ31wqhYMqJPhOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paADJeOa;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1F6606A332
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 17:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1F6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paADJeOa
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso13896955e9.0
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 09:40:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797702024; x=1798306824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CyvrHcKJqyaVXDNdFaecIyBXAgZMSQPfJwfvyjiREow=;
        b=paADJeOaPBFBjpFPkab5Q6BwpZSUbMalUvb19b4I+V2LQr4MdRQqhE/hpsagZ1XnAH
         fpTAAcZVOF5Ne2GRApG7ZfDKNhx3FdUz1fZ9xyJjZ8rY2CrVueTk/g/t215TbxtSdjkK
         Rgqi7KF+F5VEEnxiciniLUtbQiq8hoVpZnDIhc/gWsos4tpbNQ3ZjYrXKcuYefOQcs+5
         jGxmLgYRGm47BX16AW1wdKIrTUu13XhCW1YfG8AAYu0h8HeXDhDG6bSteXgDuUEk/9oS
         yz657Mtr4ACZbjV/h0WjW2xMHitdejWG07NBuQ/dJY/XtV+V/4lkclrzhJrw0mRIz7N8
         /mYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702024; x=1798306824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CyvrHcKJqyaVXDNdFaecIyBXAgZMSQPfJwfvyjiREow=;
        b=Pi5YvqYqAgzcILUGVpL1MrRpIsSO/vdPzvx2fhKpy6f4NRcXxgwYkKA5o6BaV0D0LX
         RGrpZ7Lw0goqLwrgyU+rYzW2Lhm01sE0OY56TEQuWN0UEdKtA9ECyxreQ48QYY911uX1
         DhUWCETJ5sIIX72bBIYe92Eo0KPNXuCehVQRPZGV79fepu6EBKh3rkPB4XyGWR5L3dH/
         T0ykjjdVUbMQFCfxxkhEAdZscNQYDsb9xFsWFg0uC1zvQ3z1FQ+lCf5OVBpqNeV43Rwo
         prxmDAEqaCaf2lf2XExcDe81HUZOUHujEIox7PyQqnONpDZ+AVpztjRv/nJdgYMzR+0E
         Wqhw==
X-Forwarded-Encrypted: i=1; AL+hErHxGZ3hQknygPAy/e6kP1HOoPoSrFig2YiWe1D4sc+gCcNvHk9LNnvTrTLpwy+hxdgPgzUS2jCjk5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFupY+jZ6QnovjbuUYvcLb0LR6DKwHFu/v9h19Qy32FF7X112ne
	k0CTQMOUTb9jclYGSX9wYqRyIrwNUzN29gJwQVMjyqMlcJ9a+Ouk7QcE/+KmdUJh0/I=
X-Gm-Gg: AZFdTZdtj0/n6APGZryaykfChR7iqY+VIEvR2Wv8ALQAxQ9kkDsijQsvXvEU+7TDHC9
	g4UYuS52Lj0a2VaSZR3v7cRSJi2rYXrfXl47NVNQSaHFckT/OXlMmnqZzUhbH9olw2/Prnk4LBm
	agI6BwH9FqLIOAxrdR39HC25zM4k+HShVUmONRFHhaI9fmGFcqzyfcRdv3aiaDKLr2NYRxnAGkR
	7r7aRDeMk+CZQvUCzxaHupTZP92a+uDwWrYIJ0NEftK+PoJYpPFGTelPIS+3QDEF+zYpA9LUu7U
	NAZ+jgT3lE1BfbGdJI/mg77flC3LzZBUUYTw4ixhGtJF7QAGvUwI0GvGTudoZSG/KRbBnNzjjvI
	C8w6o1jchkPHj7yj7GG4O99AkSB7pcBGsBkQAYmppUtPV5onXlik0ihVVRWO9Nu2i/v7QgYtH2a
	eDxx6UgVzSqmDPf7cEQYKoNTD3z7XR1NwPMtZes8Nylpv2LB/eo7v7Lc+S0qkau+n8yr7IaFOcj
	YQMg5eUuNiEUdscauiQMPzN1pJQOQCBoDP+YDz3U1prOXcuiYZXlrdvNFCpvkWY1ykBCZYNbkGL
	yOIxEIGA8pnHbIwqgXr4g7h/s4qVUyyCOi4uiG36N9YobCrUu0sa71r9OCyZHPRnDHreTDNOtR1
	KSvkp5MM1CKlpT2tqCmX9+NMnuJ9EkqQnOZr+GvWrXoQdEnY=
X-Received: by 2002:a05:600c:8b64:b0:4bd:991f:a67d with SMTP id 5b1f17b1804b1-4bdb25760b0mr38746685e9.7.1797702023522;
        Sat, 19 Dec 2026 09:40:23 -0800 (PST)
Received: from bazzite.cable.virginm.net (cpc158825-hari22-2-0-cust258.20-2.cable.virginm.net. [86.18.133.3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm17613535e9.1.2026.12.19.09.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:40:23 -0800 (PST)
From: David Melikidze <mezigore@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Peter Walker <peter.walker78@gmail.com>,
	linux-usb@vger.kernel.org
Subject: [PATCH v2] usb: typec: ucsi_acpi: Correct the connector count on Acer Predator Atlas 8
Date: Sat, 19 Dec 2026 17:40:09 +0000
Message-ID: <20261219174009.240284-1-mezigore@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216184651.81383-1-mezigore@gmail.com>
References: <20261216184651.81383-1-mezigore@gmail.com>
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

The Acer Predator Atlas 8 (PA08-I51, BIOS V1.05) has two USB Type-C
ports, ACPI devices CR01 and CR02 under the UCSI device, but its PPM
reports bNumConnectors 1 in GET_CAPABILITY. It answers GET_CONNECTOR_
CAPABILITY and GET_CONNECTOR_STATUS for connector 2 like for a real
port (the same capability value, 0x03e7, as for connector 1), and
raises Connector Change events for it.

With one connector registered, the events for connector 2 are rejected
by ucsi_notify_common() since commit d2d8c17ac01a ("usb: typec: ucsi:
validate connector number in ucsi_notify_common()"), and nothing reads
or acknowledges them. The PPM repeats them from 10 s after boot, with
nothing plugged in: "bogus connector number in CCI: 2" was logged 2119
times in 10 minutes (212 per minute, 12,700 per hour). While it does,
nothing registers a charger plugged into connector 2's port, and port0,
the only port, does not follow a charger in the other port either.

Correct the connector count to 2 on this model, as the Dell XPS quirk
does for the alternate mode details: after a successful GET_CAPABILITY
that reports exactly one connector. The core then registers both ports
and handles their events through its normal path.

Tested on the Predator Atlas 8 with kernel 7.3.9-ogc2.1, building
typec_ucsi and ucsi_acpi from this tree for it. With the stock modules
the log had 2119 "bogus connector number in CCI: 2" lines in 10
minutes; with these, none in 17 minutes awake. The only ucsi lines
after the initial registration were two about connector 1's partner
when a charger was moved to its socket. A 45 W USB Power Delivery
charger in connector 2's socket was registered by port1 as a PD
partner (5, 9, 15 and 20 V) and ucsi-source-psy-USBC000:002 was online
at 20 V, 2.25 A. Six unload and reload cycles registered both ports
each time, and port1 and its partner were unchanged after an 18 minute
s2idle cycle with the modules loaded.

This patch was prepared with an LLM coding assistant (opencode with
Claude Opus 5.5 and Claude Sonnet 5.5); I reviewed it and tested it on
the device.

Link: https://lore.kernel.org/linux-usb/CAPv=dGA4maJEzJ1mt6udD71WFD8SbxGFfun5Hg8PpvGEb038HA@mail.gmail.com/
Signed-off-by: David Melikidze <mezigore@gmail.com>
---
Changes in v2 (replaces "usb: typec: ucsi: Handle connector changes on
unreported connectors", which Sashiko reviewed with 8 findings:
https://lore.kernel.org/all/sashiko-outbox-273680@kernel.org/):

 - No work item any more. The Atlas firmware reports 1 connector but has
   two working ones, so the connector count is corrected after
   GET_CAPABILITY, with a DMI match for this model only, as for the Dell
   XPS quirk. The events for connector 2 then go through the existing
   path, with a real response buffer and the connector change
   acknowledged together with the command completion, instead of a
   second, parallel path. That removes the code the findings were about:
   the NULL buffer reaching ucsi_gram_sync_control(), EVENT_PENDING left
   set when the work is cancelled, the work queued again after remove,
   the missing retry limit, ucsi_init() bypassing the handling, events
   dropped while the read was pending and no connector acknowledgement,
   the cancel order in ucsi_suspend(), and the bogus_connector data race.
 - Dropped Fixes:, Cc: stable, Reported-by: and Closes:. This only
   fixes the Atlas; I do not have an Aspire A14-61M, and Peter's thread
   is only linked.
 - Heikki, this is the quirk you offered, as a DMI entry for the Atlas.
   Peter: GET_CAPABILITY on the Atlas returns the same value you
   reported for the A14-61M (bNumConnectors 1). If your second port
   answers GET_CONNECTOR_CAPABILITY for connector 2 as well (the debugfs
   command 0x20007), the same function should work with a DMI entry for
   your model; I did not add one I cannot test.

Not related to the connector count, as far as I can tell: after a
charger was moved to connector 1's socket, port0 registered it (PD, 20 V
5 A) but the log had "possible UCSI driver bug 2" and "con1: failed to
register partner alt modes (-22)", i.e. the PPM answered
GET_ALTERNATE_MODES for connector 1 (partner recipient) with
INVALID_CON_NUM. The command carries connector number 1 and is the same
with or without this patch, and the same answer from the same firmware
failed the connector 1 alt mode query once at boot on an unpatched
kernel. I saw it once with this patch and have no repeat or unpatched
comparison for a plug, so I do not know what triggers it.

Tested against usb-next e6fe05cfad's ucsi core; the base has since moved
to 190437dbf8 (changes in ucsi.c and ucsi.h unrelated to this code), and
the patch applies unchanged.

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

