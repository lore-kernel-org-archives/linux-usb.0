Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014551;
	b=VrgMQfMPXz+IhbUYduxwVCNnmVU0Z4NlmFmT5ebRAQBrqSoEEVdoYWMYyQEmyAfJS/+m
	 zn22/uCVw866c9dlanOLoUdrWU+SvWY2y9Xu2i56/fLPjx4wlPJTjknPRL2hg5qYbLa5J
	 p5IRqoPOlyr7qadHj5E91QzwIAjArG48RSgHvVDC5eX07sqZCed5rInQYqJONLKxNCp06
	 pmtqtQdVYxTapRwR6pB/cQEEVoKmldjAP+kBSIxQA4bsrbj4bpKlO5xJbUMzbawOtI+LB
	 Icjkew6aHJUup3UynGhxs38sdXJifjs1irZ/FcwqSjDkJ5xtWc5W1xgSCUS9aOVLLhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IP3W0OEXqq+SfRqVSBThz7NrhJCivN2TyKA3JB70n3E=;
	b=LjnpdPnNhQDd9Q9tBod9vr7ZfnjLsk84seWPa7W+5mkUC9XOYmFpG537I92gzi0moNjG
	 Uoy5WfKMG5lwBuL8iri8ZaXfaxKm4JEgsMo0n19iIPviNDtZ0+kFRsofsK9jeQbYLY//d
	 Pfw0fQ3z58yJIzYjnNkE5egBCrmhXtc/SS/VdnYVRBdB8vfiF27aibz12kG2iqNhdf91s
	 fimu3YBYVCAv9HmAvlwy5PtCg2o2Leeb+WXo9M8N71iMVxO7JustbuUooHLlFG1sq2EEZ
	 ErGjPA0F5Ms1aKu+wiBqWXTKbbfwR6T19Bjz04uR0cYw7QXiEbYFVgXAnHNorRd2P2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c3WdiKCt;
	arc=none smtp.remote-ip=74.125.225.74
Received: from mail-wr2-f10.google.com (mail-wr2-f10.google.com [74.125.225.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EA1606A339
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 08:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8EA1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c3WdiKCt
Received: by mail-wr2-f10.google.com with SMTP id ffacd0b85a97d-4b5a3bb6f93so647959f8f.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 00:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798014549; x=1798619349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IP3W0OEXqq+SfRqVSBThz7NrhJCivN2TyKA3JB70n3E=;
        b=c3WdiKCt/8c9Um4LGnnuxVWTAaQWeGij8J8v1NruqEDr+iI1GWrWwEEa9n6QMRZAYz
         d/pfp79QME6qxg7SDtIM2qDq2esEeSajNNMXNsGSFpH7GUzLmjX5MRogJAk7gEWU0KQf
         DVwSj2dAude0AvnFUW32MhKxmPbCTRR+bJInft//9wG0MKtkc+JTS6b1jwVxhnfsdlgW
         OvCidg5okzzZx6WrI1KdTX5oD3Y419IIRn4wOZusEJIMxAs/7uw5RD7Jr7Ens9qpOwRD
         lg7pVxYuqTyZVpHtEhgFNhTuTxl5X5EcuwilAwc/hWszMSLIPx5UViD9raWLet/nb2nN
         wcSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014549; x=1798619349;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IP3W0OEXqq+SfRqVSBThz7NrhJCivN2TyKA3JB70n3E=;
        b=2FVVzOjD2Hho+nS3+YBSYCKOtEpZbnm9n0Y/iRtDZXio+VTjjhZLchr8SpvjkHHJA2
         O4Tdcvhqi3K70bEe5gZUvivTwEpWf9VV04nOP1aRv7jPUEIpfp7NyXr+QMM784C0bXWg
         XisbSL1zv1o45F0EBldEwEkQHohaRLuHMSH7m0fTMcH5stCdVOqjvIP4i/RDPwe0cXaO
         Nr9Z8qWu7k3CozDYMkLD1xG36GSrLv4vp91fYJMkifaYa+/qNImFj/lp+kTOpTbPHEu+
         8Ll/Ow2fTDigx4BJiX7VcarCL4Qg91S6fs00Rih+n72hfG0mcb3cSleIxFnCFIS6HG1M
         RW9A==
X-Gm-Message-State: AB4q+uF7BBdEsfKMj7TwGpMjYbmejMNeTKrWaynkZcGJUv6CVbz2CWbd
	ZrIcz0kukJXgAHSJ+tdIAhaT4iu0//JvE0FCETNMiIHu1ARTiZ0wb/sy
X-Gm-Gg: AZFdTZcOAGZs1uRiIijOygKmbUOJVKZAbvtpg3StX9OwfUOj0uXEsOuiAvgwSxfCrUW
	dRqHA8eNraqeprGdMLkumgp41mPAMAQTSRp8zk5DotEWASk+dN/AiJUXXLFj36ZXqMIpA6FdG/2
	sSsDTxY+S+h5bHoCVQQW5vF/PLdkVBjiberHi2rOJN/kiS1yrb/zQFOYYwyrctxdMT26yeMAPwq
	skWc/DnYjzPmmIRcVPEhTTGbMOzOTq2zMmx8HLLCrL1FwI5z4yIELROKIuPrqKi3x0XE5NL4M9a
	uLKecl9Ruo3RwkDt/1Y5NFsHL5ftJi0rutxpbc+4CttvFBL5/9EZpzIFP1neqZ+Of8yhKQiOKcJ
	C+P+EDHIdsW5pE2/5t7w5UBX9rdybSWJo1QEazrQRSVLCRxb+awKufESjBO8sh4wy+MOxQSiVfC
	5jFv4CCQ3sdkc1+awVyyqzrQiPDSC3R4xYfBx49dY7GgoG3Mgp+3cLZzSvehLCGGliJ8+7+3Dxy
	uADkfAP98PRSPn++3JyL+jr580yO7To9fsWfJrhpZY5FuGobgI2YCLJTZbXjyQg0n9a7VyFr44j
	+fD0ZnWVWh1616XKf4JFZsZD5Y+lfM8TSle0sKK7NozVm1VOCjfoXw0LuzY6wharQaM/1M4Hgg2
	qj5sO8C99Xonivv9cPbdv1O6x+QL9WCSURBcpZVage167RFHnyBWAbc39U2w76w==
X-Received: by 2002:a05:6000:4b03:b0:4ef:bc7e:8539 with SMTP id ffacd0b85a97d-4f005ffb995mr8504107f8f.30.1798014548884;
        Wed, 23 Dec 2026 00:29:08 -0800 (PST)
Received: from KaiserEXPERTBOOKB3.erbakan.local ([193.255.136.37])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm11829348f8f.47.2026.12.23.00.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:29:08 -0800 (PST)
From: =?UTF-8?q?Arda=20G=C3=B6=C3=A7men?= <kaisergcmn@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: typec: ucsi: acpi: Recover lost answers on ASUS ExpertBook B3405CCA
Date: Wed, 23 Dec 2026 11:29:07 +0300
Message-ID: <20261223082907.29813-1-kaisergcmn@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Type-C ports of this laptop are missing after most boots, 64 of 92
with BIOS 310 and Linux 6.12 and 7.3. The log has one or more of

  ucsi_acpi USBC000:00: failed to reset PPM!
  ucsi_acpi USBC000:00: con2: failed to get status
  ucsi_acpi USBC000:00: error -ETIMEDOUT: PPM init failed

BIOS 311 with EC firmware 3.26, the newest one, has the same problem.

The EC puts CCI and MESSAGE_IN into a mailbox and raises an event, for
which the BIOS has this method (DSDT of BIOS 311, shortened):

  Method (_Q79, 0, NotSerialized)
  {
      UBTC.MGI0 = MGI0    /* ... to MGIF */
      UBTC.CCI0 = CCI0    /* ... to CCI3 */
      USGC = 0xF1
      CCI0 = Zero
      CCI3 = Zero
      Notify (UBTC, 0x80)
  }

Nothing keeps the EC from writing the next answer in the meantime, and
it raises two events per command, "busy" and the answer about 20 ms
later. The CCI and the first data bytes at every notification show the
result. This is what a normal GET_CONNECTOR_STATUS looks like, and one
whose answer is gone:

    0 ms  CONTROL 10012                  0 ms  CONTROL 10012
   12 ms  CCI 10000000                  12 ms  CCI 00000000
   32 ms  CCI 80000902                  32 ms  CCI 00000002

In 957 recorded commands with data, 181 answers were erased like this.
In 23 more the first event already had COMMAND_COMPLETE, but MESSAGE_IN
was still empty. The answer to PPM_RESET gets erased, too.

After a lost answer the EC ignores further commands until the connector
change is acknowledged. The core does not do that while it waits, so it
runs into the timeout.

Add a ->sync_control() for this laptop that notices a lost answer,
acknowledges the connector change and sends the command again. Let the
core repeat a reset that got no answer within 300 ms. Hide the connector
change that the EC reports after every GET_CONNECTOR_STATUS if the
status did not change, because ucsi_check_connection() would otherwise
cause a new one every second.

The driver of usb-next, loaded and unloaded in a loop on this laptop,
got through its init in 1 of 10 tries without this patch and in 64 of 64
with it. 111 lost answers were recovered, and no answer had wrong data.

That the EC writes while _Q79 runs is a conclusion from the DSDT and
from the recorded events, the source of the EC firmware is not
available.

The analysis, the code, the test scripts and this text were made with an
AI assistant, Claude Code (Claude Opus 5.6), on the affected laptop.

Signed-off-by: Arda Göçmen <kaisergcmn@gmail.com>
---
This is one laptop model, so the workaround is limited to it by DMI.

Tested with BIOS 311 as modules on Linux 7.3.10: the ucsi folder of
usb-next at the commit below plus the two patches [1] and [2]. Without
them there is a use-after-free when the driver is unloaded, and this
patch calls ucsi_connector_change() from ->sync_control(), which [1]
makes safe.

 - 44 loads without a partner, 14 of them with the notifications left on by
   the previous unload, like after a restart
 - 20 loads with a charger, moved to the other port during one of them
 - 14 unloads in the middle of the init
 - charger plugged in, unplugged and plugged into the other port

Not tested: a real boot with this version, a complete usb-next kernel,
suspend and resume, alternate modes.

The patch is based on usb-next without [1] and [2]. I can rebase it when
they are applied.

[1] "[PATCH v6 1/2] usb: typec: ucsi: stop connector change dispatch before
    unregistering ports"
    https://lore.kernel.org/linux-usb/20261219062051.2858761-1-acelan@gmail.com/
[2] "[PATCH v5 1/1] usb: typec: ucsi: acpi: fix use-after-free on remove"
    https://lore.kernel.org/linux-usb/20261211150705.2915536-2-ivanrwcm25@gmail.com/

 drivers/usb/typec/ucsi/ucsi_acpi.c | 266 +++++++++++++++++++++++++++++
 1 file changed, 266 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index e685b65..c414276 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -10,6 +10,9 @@
 #include <linux/module.h>
 #include <linux/acpi.h>
 #include <linux/dmi.h>
+#include <linux/kfifo.h>
+#include <linux/spinlock.h>
+#include <linux/wait.h>
 
 #include "ucsi.h"
 
@@ -17,6 +20,16 @@
 #define UCSI_DSM_FUNC_WRITE	1
 #define UCSI_DSM_FUNC_READ	2
 
+/* ASUS ExpertBook B3405CCA, see ucsi_expertbook_sync_control() */
+struct ucsi_expertbook {
+	spinlock_t lock;		/* for waiting and for adding events */
+	wait_queue_head_t wait;
+	DECLARE_KFIFO(events, u32, 8);	/* the CCI of every notification */
+	bool waiting;			/* a command is being handled */
+	bool ack_change;		/* the next ACK covers a change, too */
+	unsigned long changes;		/* connectors the core has to look at */
+};
+
 struct ucsi_acpi {
 	struct device *dev;
 	struct ucsi *ucsi;
@@ -24,6 +37,8 @@ struct ucsi_acpi {
 	bool check_bogus_event;
 	guid_t guid;
 	u64 cmd;
+	unsigned long cmd_time;
+	struct ucsi_expertbook eb;
 };
 
 static int ucsi_acpi_dsm(struct ucsi_acpi *ua, int func)
@@ -107,6 +122,7 @@ static int ucsi_acpi_async_control(struct ucsi *ucsi, u64 command)
 
 	memcpy(ua->base + UCSI_CONTROL, &command, sizeof(command));
 	ua->cmd = command;
+	ua->cmd_time = jiffies;
 
 	return ucsi_acpi_dsm(ua, UCSI_DSM_FUNC_WRITE);
 }
@@ -249,6 +265,240 @@ static const struct ucsi_operations ucsi_dell_ops = {
 	.async_control = ucsi_acpi_async_control
 };
 
+/*
+ * ASUS ExpertBook B3405CCA
+ *
+ * The EC puts CCI and MESSAGE_IN into a mailbox and raises an event, usually
+ * one for "busy" and one for the answer about 20 ms later. The BIOS method for
+ * this event (_Q79) copies MESSAGE_IN, then CCI, and clears CCI in the mailbox.
+ * Nothing keeps the EC from writing there at the same time, so an answer can be
+ *
+ * - erased. What is left is an empty CCI, or one with only a connector change.
+ * - copied too early. The first event already has the answer, but MESSAGE_IN can
+ *   be empty, and the second event has only a connector change.
+ *
+ * The command has to be sent again then, but the EC ignores it as long as there
+ * is a connector change that is not acknowledged. So acknowledge every change
+ * with the answer that reports it, and keep it in changes for the core.
+ *
+ * The EC also reports a change after every GET_CONNECTOR_STATUS, and the change
+ * bits in the status are always set. The core reads the status again one second
+ * after a connect change, so that would never end. Ignore the change if the
+ * status is the same as before.
+ */
+#define UCSI_EXPERTBOOK_PORTS		2
+#define UCSI_EXPERTBOOK_TRIES		10
+#define UCSI_EXPERTBOOK_ANSWER_MS	300	/* it usually takes 30 to 40 ms */
+#define UCSI_EXPERTBOOK_BUSY_MS		3000
+#define UCSI_EXPERTBOOK_EARLY_MS	60
+
+static void ucsi_expertbook_add_change(struct ucsi_acpi *ua, u32 cci)
+{
+	u32 con = UCSI_CCI_CONNECTOR(cci);
+
+	if (!(cci & UCSI_CCI_BUSY) && con && con <= UCSI_EXPERTBOOK_PORTS)
+		ua->eb.changes |= BIT(con);
+}
+
+/* The core looks for a connector change here at the end of its init. */
+static int ucsi_expertbook_read_cci(struct ucsi *ucsi, u32 *cci)
+{
+	struct ucsi_acpi *ua = ucsi_get_drvdata(ucsi);
+	unsigned long changes = READ_ONCE(ua->eb.changes);
+
+	*cci = changes ? __ffs(changes) << 1 : 0;
+
+	return 0;
+}
+
+static void ucsi_expertbook_report_change(struct ucsi_acpi *ua)
+{
+	u32 cci;
+
+	ucsi_expertbook_read_cci(ua->ucsi, &cci);
+	if (cci)
+		ucsi_connector_change(ua->ucsi, UCSI_CCI_CONNECTOR(cci));
+}
+
+static void ucsi_expertbook_notify(struct ucsi_acpi *ua)
+{
+	struct ucsi_expertbook *eb = &ua->eb;
+	u32 cci;
+
+	ucsi_acpi_read_cci(ua->ucsi, &cci);
+
+	scoped_guard(spinlock, &eb->lock) {
+		if (eb->waiting) {
+			kfifo_put(&eb->events, cci);
+			wake_up(&eb->wait);
+			return;
+		}
+		ucsi_expertbook_add_change(ua, cci);
+	}
+
+	ucsi_expertbook_report_change(ua);
+}
+
+/*
+ * The core uses this only for a reset. Its answer can be erased, too. The core
+ * sends the reset again if the PPM is busy.
+ */
+static int ucsi_expertbook_poll_cci(struct ucsi *ucsi, u32 *cci)
+{
+	struct ucsi_acpi *ua = ucsi_get_drvdata(ucsi);
+	int ret;
+
+	ret = ucsi_acpi_poll_cci(ucsi, cci);
+	if (ret)
+		return ret;
+
+	if (!*cci && time_after(jiffies, ua->cmd_time +
+				msecs_to_jiffies(UCSI_EXPERTBOOK_ANSWER_MS)))
+		*cci = UCSI_CCI_BUSY;
+
+	return 0;
+}
+
+/* Returns the CCI of the answer, or 0 if it got lost. */
+static u32 ucsi_expertbook_send(struct ucsi_acpi *ua, u64 command, bool data)
+{
+	bool ack = UCSI_COMMAND(command) == UCSI_ACK_CC_CI;
+	u32 done = ack ? UCSI_CCI_ACK_COMPLETE : UCSI_CCI_COMMAND_COMPLETE;
+	unsigned int timeout = UCSI_EXPERTBOOK_ANSWER_MS;
+	struct ucsi_expertbook *eb = &ua->eb;
+	bool busy = false;
+	u32 early = 0;
+	u32 cci;
+
+	while (kfifo_get(&eb->events, &cci))
+		ucsi_expertbook_add_change(ua, cci);
+
+	if (ucsi_acpi_async_control(ua->ucsi, command))
+		return 0;
+
+	while (wait_event_timeout(eb->wait, kfifo_get(&eb->events, &cci),
+				  msecs_to_jiffies(timeout))) {
+		if (cci & UCSI_CCI_BUSY) {
+			busy = true;
+			timeout = UCSI_EXPERTBOOK_BUSY_MS;
+			continue;
+		}
+
+		ucsi_expertbook_add_change(ua, cci);
+
+		if (cci & done) {
+			if (ack || busy ||
+			    cci & (UCSI_CCI_ERROR | UCSI_CCI_NOT_SUPPORTED))
+				return cci;
+
+			early = cci;
+			if (UCSI_CCI_CONNECTOR(cci))
+				break;
+			timeout = UCSI_EXPERTBOOK_EARLY_MS;
+		} else if (cci && cci == (cci & GENMASK(7, 1))) {
+			if (!early)
+				return 0;
+
+			early |= cci;
+			break;
+		}
+	}
+
+	if (early && !data)
+		return early;
+
+	/* There are no events while the notifications are off. */
+	if (!early && !ucsi_acpi_poll_cci(ua->ucsi, &cci) &&
+	    cci & done && !(cci & UCSI_CCI_BUSY))
+		return cci;
+
+	/* The next ACK may cover a change that was erased, too. */
+	if (!UCSI_CCI_CONNECTOR(early))
+		eb->changes |= GENMASK(UCSI_EXPERTBOOK_PORTS, 1);
+
+	return 0;
+}
+
+static int ucsi_expertbook_sync_control(struct ucsi *ucsi, u64 command, u32 *cci,
+					void *val, size_t len, void *msg_out,
+					size_t msg_out_size)
+{
+	struct ucsi_acpi *ua = ucsi_get_drvdata(ucsi);
+	bool ack = UCSI_COMMAND(command) == UCSI_ACK_CC_CI;
+	struct ucsi_expertbook *eb = &ua->eb;
+	u32 con = UCSI_DEFAULT_GET_CONNECTOR_NUMBER(command);
+	void *msg_in = ua->base + UCSI_MESSAGE_IN;
+	u32 answer, event;
+	size_t size;
+	int ret;
+	int i;
+
+	if (msg_out && msg_out_size) {
+		ret = ucsi_acpi_write_message_out(ucsi, msg_out, msg_out_size);
+		if (ret)
+			return ret;
+	}
+
+	scoped_guard(spinlock, &eb->lock)
+		eb->waiting = true;
+
+	for (i = 0; i < UCSI_EXPERTBOOK_TRIES; i++) {
+		if (ack && eb->ack_change)
+			command |= UCSI_ACK_CONNECTOR_CHANGE;
+
+		answer = ucsi_expertbook_send(ua, command, val);
+		if (answer)
+			break;
+
+		dev_dbg(ua->dev, "no answer to command %#llx\n", command);
+
+		if (ack)
+			eb->ack_change = true;
+		else
+			ucsi_expertbook_send(ua, UCSI_ACK_CC_CI |
+					     UCSI_ACK_CONNECTOR_CHANGE, false);
+	}
+
+	/* The core does not acknowledge a change that it did not ask for. */
+	eb->ack_change = UCSI_CCI_CONNECTOR(answer);
+
+	if (answer & UCSI_CCI_COMMAND_COMPLETE && val) {
+		size = min_t(size_t, UCSI_CCI_LENGTH(answer), len);
+
+		/* val still has the last status. It starts with the change bits. */
+		if (UCSI_COMMAND(command) == UCSI_GET_CONNECTOR_STATUS &&
+		    con <= UCSI_EXPERTBOOK_PORTS && size > sizeof(u16) &&
+		    !memcmp(val + sizeof(u16), msg_in + sizeof(u16),
+			    size - sizeof(u16)))
+			eb->changes &= ~BIT(con);
+
+		ucsi_acpi_read_message_in(ucsi, val, len);
+	}
+
+	scoped_guard(spinlock, &eb->lock) {
+		while (kfifo_get(&eb->events, &event))
+			ucsi_expertbook_add_change(ua, event);
+		eb->waiting = false;
+	}
+
+	ucsi_expertbook_report_change(ua);
+
+	if (cci)
+		*cci = answer;
+
+	return answer ? 0 : -ETIMEDOUT;
+}
+
+static const struct ucsi_operations ucsi_expertbook_ops = {
+	.read_version = ucsi_acpi_read_version,
+	.read_cci = ucsi_expertbook_read_cci,
+	.poll_cci = ucsi_expertbook_poll_cci,
+	.read_message_in = ucsi_acpi_read_message_in,
+	.write_message_out = ucsi_acpi_write_message_out,
+	.sync_control = ucsi_expertbook_sync_control,
+	.async_control = ucsi_acpi_async_control
+};
+
 static const struct dmi_system_id ucsi_acpi_quirks[] = {
 	{
 		.matches = {
@@ -264,6 +514,13 @@ static const struct dmi_system_id ucsi_acpi_quirks[] = {
 		},
 		.driver_data = (void *)&ucsi_acer_ops,
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_BOARD_NAME, "B3405CCA"),
+		},
+		.driver_data = (void *)&ucsi_expertbook_ops,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
@@ -296,6 +553,11 @@ static void ucsi_acpi_notify(acpi_handle handle, u32 event, void *data)
 	u32 cci;
 	int ret;
 
+	if (ua->ucsi->ops == &ucsi_expertbook_ops) {
+		ucsi_expertbook_notify(ua);
+		return;
+	}
+
 	ret = ua->ucsi->ops->read_cci(ua->ucsi, &cci);
 	if (ret)
 		return;
@@ -336,6 +598,10 @@ static int ucsi_acpi_probe(struct platform_device *pdev)
 
 	ua->dev = &pdev->dev;
 
+	spin_lock_init(&ua->eb.lock);
+	init_waitqueue_head(&ua->eb.wait);
+	INIT_KFIFO(ua->eb.events);
+
 	id = dmi_first_match(ucsi_acpi_quirks);
 	if (id)
 		ops = id->driver_data;

base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.47.3

