Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927138;
	b=cIFl0NMZoN07stNzfiJwHtbBA5rtwNbh2M7maaQdL/Mrc3+16rstHi2ek98GuM/yWeWY
	 CYMed4jLV4lSdzn7M5df+I2dMJOQxwxuGGXiooE3LU3fif0Ror1eE074P5jruk7gHQucE
	 cCXqWLHOtqW7jCKfeG5joy5i7/eA77p4xWHjZ3X/+Z1Mia7/2W8FZMD3+z/IRc61PeWgV
	 g9argFpc3sk3NjVXRUhl0Q7j0xT17DFROdTdGKelGam2v1r+D6NF/YgqJYrQNBZ9fj/Be
	 oeMMe9pSYgQ6Z7yiSyyzPKLes0Atu6HLsALLucBcqEIiz1iKN8zTXWZGaNTosRD6i+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927138;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fZ+ceda8tCO2GpEuv3yLhBPabneFZRRs4N3xT148bDI=;
	b=lYWtHxKbmVBfnIo/YwKm6gvdSQ9n93Y/rdix+Ik4vx93eng4VqUmTFhFGCpbQUiicuqq
	 R7c2EUUc+x+ixrbdL9LIftlCPIEsF4+pydxVVMV1lc1MK2I5tLDICRhA2qDbmoIP+aD2E
	 2YToMcT2f4xZZCD4B2NQfZAesaYLuLb34ubLGFcj/ElZFzhIXc9al7PBD/dEFAr+qv1bH
	 Ug+iVEXiyNSnnbHlDIeeCwqAMjnYckgJzdPMVPAug2Y3N0jmsHuy2rxIIqG8Zf3tS4a/Z
	 lqCi5Xcuk5iOFp7OoCsnBgb7TrWdd3LGSUKHGUjpNxpq9qb0XVIua210t1n5FdVlKCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfb7HV0X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8928A606A336;
	Tue, 22 Dec 2026 08:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfb7HV0X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797927138;
	b=0YTKTwKHW9NpJaY5dZsP+0YhcDavNoASEOpjm4gTb1Y3e2A2mtT/KQYh1fckaNLk46uB
	 sS85b4XxiLftq0U+264+8eJ+kgURFCPyC7g92mLgXrhB7BTIpIB6xcLKAUzXwZqSNjTYs
	 NW6PrL7poIvxI+ne9VZBLSdYATJkg6FZKbJ3bDZY+DpW+wZroJetRSOiXr/qiPDofNpzk
	 w2bGKHsagHBlUaWc6cIdyCds/Yuj8dSbkPVm4g0VyiPh65B6/ogQQiUQbkFEMZlZZYSsU
	 vadniFLzEB6VuswjM5lGMa6FRSUd5YtXrRzG3hUWQpfgot65TC+azdIwkMubkZRGsCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797927138;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fZ+ceda8tCO2GpEuv3yLhBPabneFZRRs4N3xT148bDI=;
	b=zDqeMmRb8/7FHCn22iWuMKeFNE75s0k9qktUwZj+AdogJ7IbBgZcUEWjaFAzidYrqizc
	 IhFI6MhyaaIHXHNNzEZ/NyDCLqT9MzWPRcGvCJfILRJtSM1Pk1PKYuy/crE5I1bnGQ/fo
	 alDE9CXICuvSpre/scdHZ2Iq9gKNdiuSYG2NSejMcqmhB+TpE9lFIN3UlOVzyjs4vEy+x
	 Edc62UZCUTcDst3G4x4m/Grn/a8WzYcXJVMBNtQx53RI4d6qJb1gyDPM/G0TCJjQGg88n
	 ymsr2Ik0Dea8ibPXu3D7J0OtRn+cWzxzOR7y7JmwM7rnSegBQEPg+KYs6bAJc9uhpLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 944CD1F000DA;
	Tue, 22 Dec 2026 08:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927138;
	bh=fZ+ceda8tCO2GpEuv3yLhBPabneFZRRs4N3xT148bDI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gfb7HV0X8XDTFsvt3H+6CEwxjocAp6ByyWgBx605UnoTPGgXmyNJr+cJyzCCJaXy8
	 Apn0e5a8Zwq8E/7HfbmHqtFDJBhqb+oHj2PU/YUDbcvXeeBMp2X96CGhG4hANjGDyO
	 nkXwAX4mYgDeJLodaD+sK16dd1SRk+Wz7yqdOmEe75NWHSi6anXIc7enyTAD9dFM8J
	 z8H5u2LkfDt5q1xnbjcgDbEJ6BD7wuAVc6+UAQSlbt8sBUHt7u+I+7g3ISFowIvDyb
	 4MBFBQvmxVNcoCyu6fsoRkf9OjZ3jRyBf2PpF8DLLvgNG7vHJHmJ6c5RF/BMJeiMro
	 JIJrCXZhKUMag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC95556695;
	Tue, 22 Dec 2026 08:12:16 +0000 (UTC)
From: =?utf-8?q?Andr=C3=A9_Jerleke_via_B4_Relay?= <devnull+andre.nadox.se@kernel.org>
Date: Tue, 22 Dec 2026 09:12:17 +0100
Subject: [PATCH v2] thunderbolt: icm: Keep the domain powered while an
 event is handled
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
Message-Id: <20261222-icm-rpm-v2-1-d747f6617ece@nadox.se>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQrDIBRErxL+upYoVKWr3qNkYfWn+YVo0FRSg
 nevpssyqwdvZnZIGAkTXLsdImZKFHwFcerATsY/kZGrDKIXkgt+YWRnFpeZcaNQWCX1qCVUe4k
 40nYs3Ycfp/fjhXZt9WZMlNYQP8dV5s37X82c1Tht0XCFrtc3b1zYzglhKKV8AR6mjlyvAAAA
X-Change-ID: 20261215-icm-rpm-1a7e2c768f86
To: Andreas Noever <andreas.noever@gmail.com>, 
 Mika Westerberg <westeri@kernel.org>, 
 Yehezkel Bernat <YehezkelShB@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Jerleke?= <andre@nadox.se>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797927136; l=4410;
 i=andre@nadox.se; s=20261214; h=from:subject:message-id;
 bh=+x26ozn3ZjdnquwP097jiy7L1uTrC0DB6O0/tRwl5UM=;
 b=Yzs3N2FebCz9zVRcJcQXSJy5s4j++wjOYa7ijjrDZ2knLuVUhpO1VL/zDUWCboa8RM78688Ev
 XHuYuHzaAM8CHfr8jfTukYcuGxuVn/5G3/7Srf6aApGq9OJBchy39jN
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

Take a runtime PM reference on the domain in icm_handle_event(), when
the event is queued, and drop it at the end of
icm_handle_notification(). The software connection manager holds the
domain in tb_handle_hotplug() for the same reason. Taking the
reference when the event is queued also means that the domain can't
runtime suspend before the event is handled. Otherwise an event from
before the suspend could be handled after icm_runtime_resume() has
called icm_complete().

Seen once on a ThinkPad X1 Carbon Gen 6 (Alpine Ridge) with a ThinkPad
Thunderbolt 3 Dock, when the dock was plugged in right after resume
from S3.

To reproduce it, I added a test-only 3 s delay after the first request
of each ICM event was queued, set the NHI autosuspend delay to 100 ms,
and plugged the dock in after everything had runtime suspended. The
NHI resume takes about 1.4 s, so the delay keeps the request queued
after the resume is done. Without this patch I got the warning and the
list corruption in 3 of 5 tries. With it, the control channel stayed
running in all 5 tries, with no warnings.

I worked this out together with an AI assistant, Claude Code. It was
used for debugging, for reading the logs, and for writing the patch and
this text. I made the decisions, reviewed the code myself, and tested it
on my laptop.

Fixes: 2d8ff0b586fb ("thunderbolt: Add support for runtime PM")
Signed-off-by: André Jerleke <andre@nadox.se>
---
Changes in v2:
- Take the runtime PM reference in icm_handle_event(), when the event
  is queued, instead of in icm_handle_notification(), so that an event
  from before a runtime suspend isn't handled after the resume (Sashiko)
- Add a Fixes tag (Sashiko)
- Link to v1: https://patch.msgid.link/20261215-icm-rpm-v1-1-1d8cea17ed08@nadox.se
---
 drivers/thunderbolt/icm.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/thunderbolt/icm.c b/drivers/thunderbolt/icm.c
index 3237ac54b..a08fdf73a 100644
--- a/drivers/thunderbolt/icm.c
+++ b/drivers/thunderbolt/icm.c
@@ -1755,6 +1755,9 @@ static void icm_handle_notification(struct work_struct *work)
 	struct tb *tb = n->tb;
 	struct icm *icm = tb_priv(tb);
 
+	/* icm_handle_event() took the runtime PM reference */
+	pm_runtime_resume(&tb->dev);
+
 	mutex_lock(&tb->lock);
 
 	/*
@@ -1793,6 +1796,9 @@ static void icm_handle_notification(struct work_struct *work)
 	kfree(n);
 
 	tb_domain_unregister_unplugged_xdomains(tb);
+
+	pm_runtime_mark_last_busy(&tb->dev);
+	pm_runtime_put_autosuspend(&tb->dev);
 }
 
 static void icm_handle_event(struct tb *tb, enum tb_cfg_pkg_type type,
@@ -1813,6 +1819,14 @@ static void icm_handle_event(struct tb *tb, enum tb_cfg_pkg_type type,
 	INIT_WORK(&n->work, icm_handle_notification);
 	n->tb = tb;
 
+	/*
+	 * Keep the domain powered until the event is handled. The
+	 * handlers send requests to the ICM, and runtime suspend stops
+	 * the control channel under them. Taking the reference here,
+	 * not in the work, also keeps an event from before a runtime
+	 * suspend from being handled after icm_runtime_resume().
+	 */
+	pm_runtime_get_noresume(&tb->dev);
 	queue_work(tb->wq, &n->work);
 }
 

---
base-commit: e0bc59811c86cfeacf85c25f794c5893504d4658
change-id: 20261215-icm-rpm-1a7e2c768f86

Best regards,
--  
André Jerleke <andre@nadox.se>


