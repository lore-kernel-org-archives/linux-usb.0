Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798431320;
	b=muo4NkcO1oUa4SwCJHQJ0E4PbBQR/aeeNn+Uz7oi/lZa1hWyZm7LTy+00LUoxjEyTMBQ
	 IdX2cDSpfzFlvn+s918NiXuMKQ/vJ7QEhgMUkXNZswZc0g0xHvkEuMAdRDOhEAodjErfS
	 muoVovIZdS9tSVvppuK7o7+qbexIqVVgm939/3cAjNz0JH8Qqddt1PvTuVt9qWgNhGsfC
	 oc6cL7nGOG7/h6Qrdr1NZfLig7+441mT+jL5OYsj9x+JU/yHMQJIIj+sSSe+NnXX1wgKP
	 etei1N9gzSwC6TrU7N20AFqwq8tyNiKLw7X/Z/38XusC3z/gh0azHbZonioS97XqnwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798431320;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vQb5I2REAnzas/Ieq4BfTfRMk8zMycadJo4z+g1oZBM=;
	b=xYwLuabTpigExQduGhScXsye/VdvrIpYLy4tGFg+aK3gKPEB9sIn3txJf6Y6QoYA2PDR
	 NN0ntum3zwkbr5WquSYD1AmZZLps+bHnkr+9COoBcU1I+mwc3AFVA45mmrUkmIryc/uqO
	 flW/EdDpVBamf1z+2pDEGpF4aZXvnMYR7XjQJ6W2VD4IreXVPzntAFNLJwf0Bwsdca99q
	 vr2clzDvukQ0TMIifqoLwvsY80ArsZVFPxSA2AbSULlSZqjSgYd+iFYBMeEaHA8IlYvp5
	 PQd52EnxwsYfmaqsap6dYTediAYH8vzK3Jld/nx2c2vnGnqsPHhRIIUZH2iqC2vJ4eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXFRtLPG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBF0606A31F;
	Mon, 28 Dec 2026 04:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXFRtLPG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798431320;
	b=kakx/lFv60y+7P0/AoT4duKdfhMPO+/pXo1FCQE/AKZyjHf0Pu0xgs+I/gkqPUcq79JY
	 nOopLvQWnl+Qq6TAqpZEUTrF9h8R3/n10vD/pJcPjeoZDHM05wxgN3iDJodyarL0YvGAo
	 Al6r0zS8CxVNIUrQYeqrk6lQ9nZm8jgtJ4ASs/kltHvYnrZMYt1Rf2sIVweSVfPURAK8I
	 5KvrcRrmwSFqvFh3kkvEHOwMUN1uzpYRyK0WtOFxDF/AlFGSGDxhJFn3WmmDwohJQi+ij
	 OKYT10NkaBtZo6OFrvL1lx1TKVUklrZSpDobuAotouf0hxqfQleNBu8y/sGHIMGOFtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798431320;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vQb5I2REAnzas/Ieq4BfTfRMk8zMycadJo4z+g1oZBM=;
	b=to8ZsvYyo7gQHaGRxfWI0CS6ZFshWIStMM/jc/oAhexuCQ0rDTSP0eBijmHhZ/fNkcn3
	 BOoygviZ2icUkEcJnXwJbzGOECV84KaN2OC7TFqXarmGFGoYheL5HtAsFqmqCbkXhSQD9
	 3leBKLNfn82qVHIXTQCiutShlwVeg7QllAqHFutvgGydM7XQTCw0kit3HJjEsmx/HiZkr
	 6HhDxWvAcGpDnSSi7Hxrscb4SbNfJwn29clbfxsLqrGyO7OFymmlGSZWJ6j9l7+D2y/IT
	 kzTy8WkK5q95jM1O83YAfJaeu63oH2rLuX/PHP4xGNr6eXNPzmsmI/rvi0tyGpyvQog==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4947D1F000DA;
	Mon, 28 Dec 2026 04:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798431320;
	bh=vQb5I2REAnzas/Ieq4BfTfRMk8zMycadJo4z+g1oZBM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HXFRtLPGR6a0K+Oq9YrHu74oebNIOwk/Bqndsr4wgYpyw44TCFe+AFPNoX9aKNtuK
	 pCXA97jylnYy1XYnpdxp/yiUkW6ZDt2PpEde0PHXrdw7HjSNOjWe6n6Y0PmAKkAjwi
	 +QnZxB5ZkC4k8W3HMQONIXZ025SeuSMTmJ6NtZAxa6Pf8TYmraLrnc8VzD88c5tKwD
	 BeeWrqkNqn37PHYKuIHLmmqYvdtDO3W7RtlGFh5LBsByZuTSct158KdHPwj9x4TNqk
	 3WMoc9zuckurVGcDuVPSHPGzdqUgYihCFkmw6zFkZqNKdA9mxTmzGUAJwh5lA8wa2k
	 MDmbR6K4Yg2eA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CA0F75826B;
	Mon, 28 Dec 2026 04:15:18 +0000 (UTC)
From: Matt Cabrices via B4 Relay <devnull+mattcabrices.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 23:15:13 -0500
Subject: [PATCH] usb: typec: tcpm: Wait for a stable Rp before changing the
 current limit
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
Message-Id: <20261227-usb-tcpm-stable-rp-v1-1-ccfda9897a68@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CQAxG4auQrm0CXQDhKsYFHX61RHEyHYgJ4
 e6OuvwW7+3kSAanodopYTO311LQnCoK93G5gW0qJqmlbUQ6Xl05h/hkz6M+wCnypEArnfYSQCW
 MCVd7/6bny9++6oyQvyc6jg++Ej1edgAAAA==
X-Change-ID: 20261227-usb-tcpm-stable-rp-dbee627b82ce
To: Badhri Jagan Sridharan <badhri@google.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>, Matt Cabrices <mattcabrices@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798431320; l=8372;
 i=mattcabrices@gmail.com; s=20261227; h=from:subject:message-id;
 bh=Ay1VoPYrCVvFoBPWszogAPtL6YJuKzGvD1XnD0PQKPk=;
 b=EcCZvnIFLSfbt6tXGKVZUpGyK2afLYuD7tCp4OHSO+wIKzNNNMmRWACLkurcltDRUUleFcxT1
 GcGkOrP7NVgAsxjOOgkCfv/df4/N0fnkmHX0SwlNqEhfoZVIDsYaS0S
X-Developer-Key: i=mattcabrices@gmail.com; a=ed25519;
 pk=O3EYwFJ6RGuQV3rCuhEBLpdFyMKFDsZy/HLXUaj1LU8=
X-Endpoint-Received: by B4 Relay for mattcabrices@gmail.com/20261227 with
 auth_id=2005
X-Original-From: Matt Cabrices <mattcabrices@gmail.com>
Reply-To: mattcabrices@gmail.com
Content-Transfer-Encoding: 7bit

From: Matt Cabrices <mattcabrices@gmail.com>

A sink without a PD contract takes the current that the source advertises
with its Rp. In SNK_READY, every change of it is applied at once.

A source that supports PD 3.x switches Rp to 1.5 A (SinkTxNG) while it
sends a message. If the sink does not answer, because of "pd-disable" for
example, the source keeps sending its capabilities, and the limit follows
each time:

  [ 1444.965071] CC1: 5 -> 4, CC2: 0 -> 0 [state SNK_READY, polarity 0, connected]
  [ 1444.965075] Setting voltage/current limit 5000 mV 1500 mA
  [ 1444.966213] CC1: 4 -> 5, CC2: 0 -> 0 [state SNK_READY, polarity 0, connected]
  [ 1444.966217] Setting voltage/current limit 5000 mV 3000 mA

On an MT6835 tablet with such a charger, that is about 12 changes of the
charger's input limit per second, for as long as it is plugged in.

The Type-C specification lets a sink wait for tRpValueChange, 10 to 20 ms,
before it takes a new value as a change. Do that: start a timer when the
advertised current is no longer the one in use, and stop it when the source
is back at that one. A change to a lower value does not restart the timer,
so a source that keeps changing between lower values cannot delay the
reaction beyond tSinkAdj (60 ms). A change to a higher value than the one
in use does restart it, so that a short one is never taken. Without Rp, the
limit goes to 0 at once, as before.

Tested under QEMU with KASAN and lockdep, with a pretend port controller:
changes of 1 ms are ignored, lasting ones are applied after 15 to 17 ms,
and a source that flaps between lower values is followed within 20 ms.
An MT6835 tablet runs with this change. On a PD charger, the CC pins
changed 102 times in the first ten seconds, and the limit was set once,
to 3 A.

Written with Claude (Anthropic), which also wrote this changelog.
Reviewed with Gemini (Google), which found that earlier versions could put
off a lower limit for as long as the source kept changing its Rp, and take
a higher one that lasted only for a moment.

Fixes: f0690a25a140 ("staging: typec: USB Type-C Port Manager (tcpm)")
Cc: Haipeng Lin <jimmie.lin@gmail.com>
Signed-off-by: Matt Cabrices <mattcabrices@gmail.com>
---
This changes the same place in _tcpm_cc_change() as "usb: typec: tcpm:
Wait for SinkTxOk instead of polling for it" [1]. The two do not depend on
each other: with both, tcpm_rp_value_changed() replaces the call of
tcpm_set_current_limit(), and the new "else if" of [1] stays as it is. That
builds. I can rebase if [1] is applied first.

[1] https://lore.kernel.org/linux-usb/20261219094902.2250467-1-gabin278@gmail.com/
---
 drivers/usb/typec/tcpm/tcpm.c | 65 +++++++++++++++++++++++++++++++++++++++++--
 include/linux/usb/pd.h        |  1 +
 2 files changed, 63 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index d839695f6..6d159493f 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -542,6 +542,8 @@ struct tcpm_port {
 	struct kthread_work vdm_state_machine;
 	struct hrtimer enable_frs_timer;
 	struct kthread_work enable_frs;
+	struct hrtimer rp_value_timer;
+	struct kthread_work rp_value_work;
 	struct hrtimer vdm_discovery_timer;
 	struct kthread_work vdm_discovery_work;
 	bool vdm_discovery_armed;
@@ -6626,6 +6628,29 @@ static void tcpm_state_machine_work(struct kthread_work *work)
 	mutex_unlock(&port->lock);
 }
 
+/*
+ * Wait for tRpValueChange before following the source: one that supports PD 3.x
+ * switches to 1.5 A for each message it sends. For a lower value, the time runs
+ * from when the source left the value in use, so that changes between lower
+ * values do not put it off. A higher one has to last that long itself.
+ */
+static void tcpm_rp_value_changed(struct tcpm_port *port)
+{
+	u32 limit = tcpm_get_current_limit(port);
+
+	if (limit == port->current_limit) {
+		hrtimer_cancel(&port->rp_value_timer);
+	} else if (tcpm_port_is_disconnected(port)) {
+		hrtimer_cancel(&port->rp_value_timer);
+		tcpm_set_current_limit(port, limit, 5000);
+	} else if (limit > port->current_limit ||
+		   !hrtimer_is_queued(&port->rp_value_timer)) {
+		hrtimer_start(&port->rp_value_timer,
+			      ms_to_ktime(PD_T_RP_VALUE_CHANGE),
+			      HRTIMER_MODE_REL);
+	}
+}
+
 static void _tcpm_cc_change(struct tcpm_port *port, enum typec_cc_status cc1,
 			    enum typec_cc_status cc2)
 {
@@ -6739,9 +6764,7 @@ static void _tcpm_cc_change(struct tcpm_port *port, enum typec_cc_status cc1,
 			tcpm_set_state(port, unattached_state(port), 0);
 		else if (!port->pd_capable &&
 			 (cc1 != old_cc1 || cc2 != old_cc2))
-			tcpm_set_current_limit(port,
-					       tcpm_get_current_limit(port),
-					       5000);
+			tcpm_rp_value_changed(port);
 		break;
 
 	case AUDIO_ACC_ATTACHED:
@@ -7330,6 +7353,28 @@ static void tcpm_enable_frs_work(struct kthread_work *work)
 	mutex_unlock(&port->lock);
 }
 
+static void tcpm_rp_value_work(struct kthread_work *work)
+{
+	struct tcpm_port *port = container_of(work, struct tcpm_port,
+					      rp_value_work);
+	u32 limit;
+
+	mutex_lock(&port->lock);
+	if (port->state != SNK_READY || port->pd_capable ||
+	    tcpm_port_is_disconnected(port))
+		goto unlock;
+
+	/* The source changed its Rp again since this work was queued */
+	if (hrtimer_is_queued(&port->rp_value_timer))
+		goto unlock;
+
+	limit = tcpm_get_current_limit(port);
+	if (limit != port->current_limit)
+		tcpm_set_current_limit(port, limit, 5000);
+unlock:
+	mutex_unlock(&port->lock);
+}
+
 static void tcpm_vdm_discovery_work(struct kthread_work *work)
 {
 	struct tcpm_port *port = container_of(work, struct tcpm_port, vdm_discovery_work);
@@ -8916,6 +8961,16 @@ static enum hrtimer_restart enable_frs_timer_handler(struct hrtimer *timer)
 	return HRTIMER_NORESTART;
 }
 
+static enum hrtimer_restart rp_value_timer_handler(struct hrtimer *timer)
+{
+	struct tcpm_port *port = container_of(timer, struct tcpm_port,
+					      rp_value_timer);
+
+	if (port->registered)
+		kthread_queue_work(port->wq, &port->rp_value_work);
+	return HRTIMER_NORESTART;
+}
+
 static enum hrtimer_restart vdm_discovery_timer_handler(struct hrtimer *timer)
 {
 	struct tcpm_port *port = container_of(timer, struct tcpm_port, vdm_discovery_timer);
@@ -8956,12 +9011,15 @@ struct tcpm_port *tcpm_register_port(struct device *dev, struct tcpc_dev *tcpc)
 	kthread_init_work(&port->event_work, tcpm_pd_event_handler);
 	kthread_init_work(&port->enable_frs, tcpm_enable_frs_work);
 	kthread_init_work(&port->vdm_discovery_work, tcpm_vdm_discovery_work);
+	kthread_init_work(&port->rp_value_work, tcpm_rp_value_work);
 	hrtimer_setup(&port->state_machine_timer, state_machine_timer_handler, CLOCK_MONOTONIC,
 		      HRTIMER_MODE_REL);
 	hrtimer_setup(&port->vdm_state_machine_timer, vdm_state_machine_timer_handler,
 		      CLOCK_MONOTONIC, HRTIMER_MODE_REL);
 	hrtimer_setup(&port->enable_frs_timer, enable_frs_timer_handler, CLOCK_MONOTONIC,
 		      HRTIMER_MODE_REL);
+	hrtimer_setup(&port->rp_value_timer, rp_value_timer_handler, CLOCK_MONOTONIC,
+		      HRTIMER_MODE_REL);
 	hrtimer_setup(&port->vdm_discovery_timer, vdm_discovery_timer_handler, CLOCK_MONOTONIC,
 		      HRTIMER_MODE_REL);
 
@@ -9053,6 +9111,7 @@ EXPORT_SYMBOL_GPL(tcpm_register_port);
 static void tcpm_cancel_timers(struct tcpm_port *port)
 {
 	hrtimer_cancel(&port->vdm_discovery_timer);
+	hrtimer_cancel(&port->rp_value_timer);
 	hrtimer_cancel(&port->enable_frs_timer);
 	hrtimer_cancel(&port->vdm_state_machine_timer);
 	hrtimer_cancel(&port->state_machine_timer);
diff --git a/include/linux/usb/pd.h b/include/linux/usb/pd.h
index 914e78f8a..ddc04f866 100644
--- a/include/linux/usb/pd.h
+++ b/include/linux/usb/pd.h
@@ -696,6 +696,7 @@ static inline unsigned int rdo_max_power(u32 rdo)
 
 #define PD_T_CC_DEBOUNCE	200	/* 100 - 200 ms */
 #define PD_T_PD_DEBOUNCE	20	/* 10 - 20 ms */
+#define PD_T_RP_VALUE_CHANGE	15	/* 10 - 20 ms */
 #define PD_T_TRY_CC_DEBOUNCE	15	/* 10 - 20 ms */
 
 #define PD_N_CAPS_COUNT		(PD_T_NO_RESPONSE / PD_T_SEND_SOURCE_CAP)

---
base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
change-id: 20261227-usb-tcpm-stable-rp-dbee627b82ce

Best regards,
--  
Matt Cabrices <mattcabrices@gmail.com>


