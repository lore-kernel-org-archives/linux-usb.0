Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673751;
	b=q7iwOGyKO7VuShAG95GNtIuxet6ya7jvcq23UErgJW7UXknFrDiB6+qHQcVM/0ZsygPS
	 TOeDGjaNvFmpaqbdfG+s8ulryL7Pw7PUAmXjY7Qx8aax6IVBalWnR9TDSbJTju5ScjK/k
	 XFvonnpDUF9A2dXF0c5YeXi/9c5F351VYRkg2DY3eH1BndWWFJR88UA23W01tjq72D/uR
	 FIgVKPa/dQnLZSX2YPdptjuc5leUn8QzJS+V81/sx4jnkVczgGrpa+OANWDRPYGInFiYP
	 +BNhXPIgf4zOwv3ffQUooHtssNVPIMc1tpAQeZBEu+Vgep1Ve6LbQFT1CJg+4WRb6/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jza7qP6naVYW+Inq0I+tBL4CXWp6KUiIx+242YZsqjo=;
	b=QU5iOsuSNSLnzVWoRdNqR4snWipu96cmVe5uVj6Cbiv0of/BqGbkgCsBg/vbzqDXPjxP
	 nve0/pSHES7zCvbFpBFvw5JtgMsyIIuWiUYjvkThSQR4PmMPLushQf2IgIHISPiLWugCk
	 gcgL2nmnOIvXAqVEv+GhxGwG9zrQk7nZCj8zN6QiP0H4SkC8zfGZZajb+r09AYDUSEV6t
	 hI/dtmwpYJbcwWXFZWGbxkgnLR4ZVMzBKFNLcAxp8tASob4f00zfIbmIy6AIzoW3AiXSC
	 9U7OjL/NMsVH2BNe1R6LWaetRhVmatW00ADG8wonu/lskEq7mXS+YdcpqK36ywjeL2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fp2szibG;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BAA606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 09:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BAA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fp2szibG
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c51a145899so1568888e87.1
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 01:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797673749; x=1798278549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jza7qP6naVYW+Inq0I+tBL4CXWp6KUiIx+242YZsqjo=;
        b=Fp2szibGqvQpq+MUdHYJfO0S+iaRhCADTWBjhO7919kVmcPvYnbTnBswYRzK0z6wjU
         Kqo8slhd/LR0wqCtsTAQywflW1ByhNlhmVBw1ZRRhP2sO46c9tLIf+wgEfj0BTv2s6OG
         NBRmXHdglCcpJ2hTYPkUv1XP/iXHAK+3x9G5SdCkfxvJjCM+vGszxp9UK0ylQBfP/Wyl
         Z8ukmqHHZaaq4YM28L5fY+nuLDfUqCU1uk/FlsHxNqRHwZXfDo0SiF+6vZju91rOKsY4
         5UcJBE6IjpJtgYw2LjsuMFcu7WkzgbLKj1+D0udX9HaYQkRh5JjeAYQJ1LX+KdMi5VKu
         vuHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673749; x=1798278549;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jza7qP6naVYW+Inq0I+tBL4CXWp6KUiIx+242YZsqjo=;
        b=a23q312n81sVQQPBQfAupuS1JVThgcNk0uIxeqHfuPtQP/+U6pHrVuOHWfsKc4zZay
         ozBkeUp9mJ/zUbCfwCrX79ELJkcPAlfA8acMHfG6oC1HZX2nB56YTdHwU6e3twW8rR5o
         bpKi9Am8D24A7N3TcickVz79l73Jjp7ICz5NoS9a/Sm2MKzWw8L4cEYCzcnGYN1ESyzk
         n8enn4xOT42LTzJSVDO9k6ZR7ZRZ3J74nf2guYGXLPpWjuoTZl1XZ4sTJa2owZcnfL6w
         YeVNgn6LNIJEf93D11N2As1PUYguJjh9udmEcAXwCv3ZLHxUqKU0IcQ2YVNwTE8w4qqo
         QCNg==
X-Forwarded-Encrypted: i=1; AL+hErGorGOGCfztIL/j4QThAolPBq9RxXizXeS7n9bxnO2myfO7BGl/FsIBOueUontXnrP7uVzX3qXH09I=@vger.kernel.org
X-Gm-Message-State: AB4q+uH772SBEo2oDl1IRn59tVI1Fyf+1pE8NWcRNxCwrlbeMxyMc+bJ
	2EeYodu3kmvPYuS5Fh76FcUHOeMz3Ph3ifY3Wn3CwIZPmfRdJtpgnZT/
X-Gm-Gg: AZFdTZcXcpqgbqXwmWT2X8s7FpTwtmgD6LQm3HinW/+kYnuGS++Hal85XNKAwZQvvhN
	MqnaCq3sSCBMdGoWbYPL8cj7wohV0EsIme+DHtUJBF506nSSBMrCgDyOXjwWmsGBpnvxWPo5C3k
	sMrS7mm9iz4IvfolBlHY652OpaK97OCyUHz4Pr10ukNrylv+h1KRQieaBWbvTrUqgAncfSw03mk
	h4++C1rVAAj6yyBTg1nCupTYdIdZ2WUZOm1gM6Qp/h7zSOwRXbX8fQPouwGkDk9311pL2FR+ybQ
	+vsux5PdOQ5lITqBncwfKgwkBPOxYV5NulLAnfc9vOe58w4Gr+V59WsX6B7vGZ+q8bDPzBn9oAd
	EwYH0P0p3wqfkx/ELfC1mlPxWAj23hPYb5a7ogWEjsHcdtKf1YW1LeB6XNlkNCkg+uLJ8ZGqS8I
	Do11Z5NqIa0BXXT4OCe0vl5RmYylc5G/at76u2ye1ofl54B5uUnQNkBeJwlPl4zXasuoSS/NBlr
	iAhC7mGyD30iXtwnDvfUk4Er81TPGK1qv4vHK40tVJQkyH3F/ubxP8cLyeiWvtA4M1r9UT5LOHk
	z/1/bGD38B2psEA8StNQNCFkAm/XJuVb3M7NdlrxCvogiCkQAU1Xy2P7Ev3HYVEcsp7deN9WuzC
	oWtohfOGC+f+MCk1bEq8xbIz63kt8zDc7dN5ZxpC44fEPKiJ3a6I+5DDqYohN9db4qAWQqZ/CJz
	3jsP5Bk7HYsOMj581V2bLmOf1Qb3VbolhhumtyQA75dFOfwA3GYjaH
X-Received: by 2002:a05:6512:3791:10b0:5c3:a38e:cafb with SMTP id 2adb3069b0e04-5c579832d25mr344562e87.40.1797673748125;
        Sat, 19 Dec 2026 01:49:08 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b89c9sm275202e87.28.2026.12.19.01.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:49:07 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Badhri Jagan Sridharan <badhri@google.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Kyle Tso <kyletso@google.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-usb@vger.kernel.org
Subject: [PATCH] usb: typec: tcpm: Wait for SinkTxOk instead of polling for it
Date: Sat, 19 Dec 2026 11:49:02 +0200
Message-ID: <20261219094902.2250467-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A Sink that finds Rp at SinkTxNG cannot start Discover Identity, and the
discovery work is re-armed to try again 100 ms later. Nothing ends this
if the Source keeps Rp at SinkTxNG for the whole contract. One USB-C hub
that offers only 5 V does, and the port then logs "Sink TX No Go" and
gives up again ten times a second until it is detached.

Remember instead that Discover Identity waits for SinkTxOk, and arm the
discovery work when the CC change to SinkTxOk is reported in SNK_READY.
Arming or cancelling the work clears the wait, so detach, hard reset and
a return to SNK_READY work as before.

Fixes: c34e85fa69b9 ("usb: typec: tcpm: Send DISCOVER_IDENTITY from dedicated work")
Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Tested on a Xiaomi Mi 9 SE (SDM712, PM660 with the gen1 Type-C backend
from David Heidelberg's RFC [1]), on 7.3.7 with b1c46affc996 ("usb:
typec: tcpm: don't wait for the VDM discovery work") applied:

- a USB-C hub with a PD 3.0 charger behind it that keeps Rp at SinkTxNG
  (5 V/3 A contract): without this patch Discover Identity is retried
  every 100 ms ("Sink TX No Go") for as long as the hub is attached.
  With it there are two attempts, one after the contract and one after
  the hub's DR_Swap is answered, then the port stays quiet (watched for
  80 s).
- a USB-C hub with a PD 3.0 charger behind it that sets SinkTxOk
  (9 V contract): Discover Identity, SVIDs and Modes complete as
  before (DisplayPort SVID listed) and the port stays quiet afterwards.

[1] https://lore.kernel.org/all/20260926-typec-v1-0-31adc19f32c6@ixit.cz/

 drivers/usb/typec/tcpm/tcpm.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index d839695f6f34..588726b96524 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -545,6 +545,8 @@ struct tcpm_port {
 	struct hrtimer vdm_discovery_timer;
 	struct kthread_work vdm_discovery_work;
 	bool vdm_discovery_armed;
+	/* Discover Identity waits for the Source to set Rp to SinkTxOk */
+	bool vdm_discovery_wait_sink_tx_ok;
 	bool state_machine_running;
 	/* Set to true when VDM State Machine has following actions. */
 	bool vdm_sm_running;
@@ -1781,11 +1783,13 @@ static void mod_vdm_discovery_cancel_delayed_work(struct tcpm_port *port)
 {
 	hrtimer_cancel(&port->vdm_discovery_timer);
 	port->vdm_discovery_armed = false;
+	port->vdm_discovery_wait_sink_tx_ok = false;
 }
 
 static void mod_vdm_discovery_delayed_work(struct tcpm_port *port, unsigned int delay_ms)
 {
 	port->vdm_discovery_armed = true;
+	port->vdm_discovery_wait_sink_tx_ok = false;
 
 	if (delay_ms) {
 		hrtimer_start(&port->vdm_discovery_timer, ms_to_ktime(delay_ms), HRTIMER_MODE_REL);
@@ -3005,8 +3009,18 @@ static void vdm_run_state_machine(struct tcpm_port *port)
 				res = tcpm_ams_start(port, DISCOVER_IDENTITY);
 				if (res == -EAGAIN) {
 					port->vdo_data[0] = 0;
-					mod_vdm_discovery_delayed_work(port,
-							SEND_DISCOVERY_VDM_RETRY_MS);
+					/*
+					 * A Source may keep Rp at SinkTxNG for
+					 * as long as it likes: retry when it
+					 * moves to SinkTxOk, not every 100 ms.
+					 */
+					if (port->pwr_role == TYPEC_SINK &&
+					    port->negotiated_rev >= PD_REV30 &&
+					    !tcpm_sink_tx_ok(port))
+						port->vdm_discovery_wait_sink_tx_ok = true;
+					else
+						mod_vdm_discovery_delayed_work(port,
+								SEND_DISCOVERY_VDM_RETRY_MS);
 				}
 				break;
 			case CMD_DISCOVER_SVID:
@@ -6742,6 +6756,9 @@ static void _tcpm_cc_change(struct tcpm_port *port, enum typec_cc_status cc1,
 			tcpm_set_current_limit(port,
 					       tcpm_get_current_limit(port),
 					       5000);
+		else if (port->vdm_discovery_wait_sink_tx_ok &&
+			 tcpm_sink_tx_ok(port))
+			mod_vdm_discovery_delayed_work(port, 0);
 		break;
 
 	case AUDIO_ACC_ATTACHED:

base-commit: e6fe05cfad675ef3c025519e6e5981f7273c6afe
-- 
2.53.0

