Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797355859;
	b=ondR5S31cWK6GqBLo90tqrLrbDo9loq5bW1gKMbIreyAanNDOT7+sEdDIdVWoGSzvkB3
	 13vQR0+Yy0Qi7kNSdTsidiQgEWa40DixtfOz6TXszp3eS8DVyGkHQXQ1GXaZig66vuvz5
	 Yugg7lo/9669A7Bt0DpdudNiaSdNp7HHUHPnlu6vSolQE4zj9xcYdcxcY2+fUtprvlj/3
	 raNbjxa4Xv/lJIxNKO1hZFTRe9m7jGIWZQ3Til4zsjrRn42iaIXMxyProNNJ13vdLchWF
	 uSMn0N06ZmD9y4jAYlIrxP3q2lGu5mdCY6D5nMoSui0SrAt1uJYCi2PuoKcP3UTBnKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355859;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EoAEdz3Jqsh9MXUAhqjm7Syf7wCYLsMe3KVjlmJzrk8=;
	b=GuCR0YbpXB/0Ck4yp0cWxvjJwDGp+A/mgbCyZ23MvQUxWP8y08t34QsOk42QycKbbtYg
	 2Spfxe7GzZEAJuJKmVjt2MQpuAXquGHin19lPiTjiXr+WUZYB6hsaBYY94j1Ed9/MnCmZ
	 rNWPwukRsmTJ6CYfS1FjNqTzkT8KFGisIHTfpKzZSNpt9GV2OyFbnQuS06Rx61IEBYjcW
	 tFyExGcWbz068AKHfxf7kEPMBQNdkE9aAhZMY5B2ayH3B9KOODPyIHCc5o0eYaSO+TUVQ
	 a56nlseFTCSjFplFHbks8Pon7GSjxJT7BMxJTfSWqvUL2WwkaG4d4eRncsQKpeMRA2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLOFNTK3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC80606A31D;
	Tue, 15 Dec 2026 17:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLOFNTK3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797355858;
	b=1XY+z1pf1NtHg6MJ+xZDnB9ajA8zah4PDUnpKNkPchZZmgZIBSaCILaOmjGP57oF3MG8
	 SzGloLlTeZ37PprbsY14d6rWEWmGlz/VSWDV5XITewYUEpeJlPDZEQqHGytRyzkeok4g1
	 bkUMivQ8XbMpRYuVqDEXJ/IfIUBg3Xra7ucwqoUvGRIryIFOiBn+MC/G5F+hK8e8rOXLB
	 DcrCu+ICAfMxcZdtvm8wTwUPeqgLJKN7DT6/1L+MCZkkhagkF5WiUVITTnigjKC5TnVwS
	 D8fBk9/AFfOrmWK52FDvxyyFx5rWTd6BK7rfloZMmupTSXQG5THegVC072sbfsX8R0Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797355858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EoAEdz3Jqsh9MXUAhqjm7Syf7wCYLsMe3KVjlmJzrk8=;
	b=kRRwNc5q/s4vFNpfpY5nThwXv6JcbCrjv8ODokSewPMKx74ZklBaBLY6JzqXntO4dCCc
	 77wbbLOf3p8nq4cJtQUvlTuvElY7venhqttRdmS4eRfrzv/9NAnKqhm4IbPBkiMEJx2gp
	 +ZgHrfvW5+vannUZePOtvlvFwwEind27/cCLCwYJr9Oq/lA7LF83NkKv6FklmTrIX47A0
	 yU7MVKur+QWx4dVW4DtR8gmvvR6Mr5yx/OqpWcEIlSVhWFEdqt0kN8ksPmhmvWvIQmRNo
	 4wzKiNkoMNzLRUcj9dHgMeOXr3vbz8hjlZxi5AocwbL510YR0Z3ng/4VnV3Q2PAR29Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E5951F00936;
	Tue, 15 Dec 2026 17:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355858;
	bh=EoAEdz3Jqsh9MXUAhqjm7Syf7wCYLsMe3KVjlmJzrk8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aLOFNTK3sFPpKDRnW0akhEqBIvrHb1IJBwD4cXBxytoFcELAWfWgWpcn3tovTnT0o
	 2+gDouA/MCVR8myt7X7Ld1aZqIgVsmBkGfmx+Rd0VUPPzTob14uf0vg7A9UONkDzn6
	 U14DQXr7cJiAAVGXz3SBFk9IXjZ/Qf84jnFFlJBh48T/7b4jpHp3LVDXBicUzsVbiQ
	 vJrGGj7yivg9mEbnNsggJDII9AoSEgbOsnxY6UwU2zqz/AMlthYW+xwk86qofRQ7yK
	 tBGD5o4CP9vti0d0b4VNbYM9I+C6InZmg/kRSm5LpgxDyNYMfU1FlgtBaFpB4fkiRl
	 S38/sCYRwE60Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89E4E5428E;
	Tue, 15 Dec 2026 17:30:57 +0000 (UTC)
From: =?utf-8?q?Andr=C3=A9_Jerleke_via_B4_Relay?= <devnull+andre.nadox.se@kernel.org>
Date: Tue, 15 Dec 2026 18:30:56 +0100
Subject: [PATCH] thunderbolt: icm: Keep the domain powered while an event
 is handled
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
Message-Id: <20261215-icm-rpm-v1-1-1d8cea17ed08@nadox.se>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqAIBCF4VeJWSekkEqvEi3MxpqgC1oRiO+e1
 fKD/5wIAT1hgKaI4PGiQNuawcsC7GTWERkN2SAqIbngNSO7ML8vjBuFwiqpnZaQ692jo/t7arv
 f4exntMc7h5QeXoSohmsAAAA=
X-Change-ID: 20261215-icm-rpm-1a7e2c768f86
To: Andreas Noever <andreas.noever@gmail.com>, 
 Mika Westerberg <westeri@kernel.org>, 
 Yehezkel Bernat <YehezkelShB@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Jerleke?= <andre@nadox.se>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797355857; l=3246;
 i=andre@nadox.se; s=20261214; h=from:subject:message-id;
 bh=HGcYPBW8d0240gbE7n1bTRkAqdpLkHgyexOJBGDWlHU=;
 b=xL4HLE5HQqqzhj96XCYsvhWKTSbJogwN+k4DBescw0m7rE8pthTTiORcx67Z1880R5q2GvHTw
 5Wi/8+Bg71tB0M81X0vh3ceetPVcyJUPvCHA+dcc9ez7sktwI2wwITS
X-Developer-Key: i=andre@nadox.se; a=ed25519;
 pk=zdBmHvbvz6IHNfuYxvu6VS/9FTpJ+Am188Habh4YLsQ=
X-Endpoint-Received: by B4 Relay for andre@nadox.se/20261214 with
 auth_id=1879
X-Original-From: =?utf-8?q?Andr=C3=A9_Jerleke?= <andre@nadox.se>
Reply-To: andre@nadox.se
Content-Transfer-Encoding: 8bit

From: André Jerleke <andre@nadox.se>

icm_handle_notification() runs from the domain workqueue and sends
requests to the ICM, for example icm_ar_get_route() when a device is
connected. It doesn't hold a runtime PM reference, and
icm_fr_device_connected() only takes one for the parent switch after
get_route() has returned. So the NHI can runtime suspend while that
request is still queued. tb_domain_runtime_suspend() then calls
tb_ctl_stop() with the request in the queue:

  thunderbolt 0000:07:00.0: dangling request in request_queue
  WARNING: drivers/thunderbolt/ctl.c:760 at tb_ctl_stop+0x64/0xe0
  Workqueue: pm pm_runtime_work
   tb_domain_runtime_suspend
   nhi_runtime_suspend

and when the request times out:

  list_del corruption. prev->next should be ffff88c0843f1468, but was ffff88c08c1b95c8. (prev=ffff88c08c1b95c8)
  Workqueue: thunderbolt0 icm_handle_notification [thunderbolt]
   tb_cfg_request_dequeue
   tb_cfg_request_sync
   icm_request
   icm_ar_get_route
   icm_fr_device_connected
   icm_handle_notification

The software connection manager already holds the domain in
tb_handle_hotplug(). Do the same in icm_handle_notification().

Seen once on a ThinkPad X1 Carbon Gen 6 (Alpine Ridge) with a ThinkPad
Thunderbolt 3 Dock, when the dock was plugged in right after resume
from S3.

To reproduce it, I added a test-only 3 s delay after the first request
of each ICM event was queued, set the NHI autosuspend delay to 100 ms,
and plugged the dock in after everything had runtime suspended. The
NHI resume takes about 1.4 s, so the delay keeps the request queued
after the resume is done. Without this patch I got the warning and the
list corruption in 3 of 5 tries. With it, the control channel stayed
running in both of my 2 tries. Two tries isn't much, so please take
that part as a hint, not as proof.

I worked this out together with an AI assistant, Claude Code. It was
used for debugging, for reading the logs, and for writing the patch and
this text. I made the decisions, reviewed the code myself, and tested it
on my laptop.

Signed-off-by: André Jerleke <andre@nadox.se>
---
 drivers/thunderbolt/icm.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/thunderbolt/icm.c b/drivers/thunderbolt/icm.c
index 3237ac54b..250dd5215 100644
--- a/drivers/thunderbolt/icm.c
+++ b/drivers/thunderbolt/icm.c
@@ -1755,6 +1755,13 @@ static void icm_handle_notification(struct work_struct *work)
 	struct tb *tb = n->tb;
 	struct icm *icm = tb_priv(tb);
 
+	/*
+	 * Keep the domain powered while the event is handled. The
+	 * handlers send requests to the ICM, and runtime suspend stops
+	 * the control channel under them.
+	 */
+	pm_runtime_get_sync(&tb->dev);
+
 	mutex_lock(&tb->lock);
 
 	/*
@@ -1793,6 +1800,9 @@ static void icm_handle_notification(struct work_struct *work)
 	kfree(n);
 
 	tb_domain_unregister_unplugged_xdomains(tb);
+
+	pm_runtime_mark_last_busy(&tb->dev);
+	pm_runtime_put_autosuspend(&tb->dev);
 }
 
 static void icm_handle_event(struct tb *tb, enum tb_cfg_pkg_type type,

---
base-commit: e0bc59811c86cfeacf85c25f794c5893504d4658
change-id: 20261215-icm-rpm-1a7e2c768f86

Best regards,
--  
André Jerleke <andre@nadox.se>


