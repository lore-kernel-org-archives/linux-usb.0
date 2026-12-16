Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428688;
	b=zweu9PJzseeK6eSgEHDCyN7FumV8EUKQ8vn0usyraHzyuPMwcGonQuxkU0+Lb5OLrnts
	 HFn5qa01kLzuGWNzeDuCF1J1ATsWQ9hc/CjlaGZBZTS0ZHKkDxpKA3+x0b6o0ABuzxkrh
	 yDbswVb1xXoJGmHxcezUt3my3agAAy2OyzNxwqIwSplm73wKWprMnNgJkyfIZb1CjiyhG
	 ESBq3R3YlTOGRYogzPMEq8fOLCGK0byXNqdfRfbf9fm3Rm3Kd4pYWwPZiIiGL28HzOCdE
	 5eHNINWeIOBiv/VKliyen3SMbhCbwN1ZIZMD02r3ShZ8wc8ZcMc+qD+1f4Vpj+Onr7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KwQhLQajoGQE0MMcVRhOpIkbJpXOjEPVEuBZ+vJnwVY=;
	b=uPOttfGgAMAPAvaTmEv6lWginO6Fa8MGeCyC7rxbYniCjnjuKUj/k+E161pYwPRWln1a
	 xgIKudiTLOxRwWL2Pi7AvbkCix3QtfWzp5j607vMisSR7fLOQBYVbakxlSMkJbHdwyYjQ
	 UwGSuPbuaxrgHyyFK4tHEdYMQ9errukEiQfW4fP1NVViT0uuJr4YBuL4F7VgOLEYp/z+H
	 SJF1QY38KYuzsRuj4/EG1L4XqwvTNZSzQdjsqekkdGMtmlsK0OhqfxEZvFJtdgxTVscJC
	 43RAw9Uc/dKOrWqPBOJ1QZAzSNGeb5xduADv5kKVkOhinCFEEoX/V7jjyklsrwefSFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmUvekFe;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47D7606A320
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 13:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B47D7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmUvekFe
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1153385b3a.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 05:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797428687; x=1798033487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KwQhLQajoGQE0MMcVRhOpIkbJpXOjEPVEuBZ+vJnwVY=;
        b=GmUvekFeLSNI/cJ5CtUmO4yR+sZw0+YJEwSIdVcUcpzuP4IdRSDO4w5IlQRrBUvcHc
         mDThNc3O/XV7Ojwz7Ze+8r5KOSBTMu3NthkIc/0igUFb7QP0S5bLvVsrqnzDVSrH2c65
         l3pP912Rtpy0PZNXMmHZgcO9sj7nUEG76FyJGdNmPclLkgP6XhQ5Xr9iC7iNvX4psuN9
         6k1tMnkuOejTpg8IIO4qcsXGnZOCl6LE72C2js171uMOve4l8CbjwE3OSgujx37BZ0fF
         8M9Y3NFvtHEPDxyIwcAnCp7k7Fk0MwiCTtjhSonJcLZydTNg5uqyQySnOOffJjVYH2s4
         xXlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428687; x=1798033487;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KwQhLQajoGQE0MMcVRhOpIkbJpXOjEPVEuBZ+vJnwVY=;
        b=PUulVHah+DFBgl6EAwgLcpXZxnGB4wzr7VWjzJOYeuXNVKHxIglcrlugk2hV5oKVWm
         EJqXABCJuHh4ccxtWq2chap/eijFcjEXaKr6L9JaS2pLAUEut2T6SjmcLwlSPSDVZ0bE
         NJ3LvHyKbulm8hLps7HNkIaOVTnRBq/1ZJjjmVz93UIn8hNO1vy8Ubcba8Tib6IYLmbk
         MDY0APMk6ukJJbnAVWnZgD5Mo+NCO/J77DB/a1ZIuyQxnAoVjBsfV1fQFnxDA7DWL+dS
         0FtKiNf2Im2nulx5bRywldG22YdqaDz6gIL3gy6clUPZm6Ib98JCo/MNSj1MGzhDporh
         AluQ==
X-Forwarded-Encrypted: i=1; AL+hErF4ZRjpjsHo7kQotsKlDDArJijlrOS8ElMo4YzyMTn5b7JlesfMz5DDirNQNZYgSMpa+Z/Nwz7VW7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx470wPj6D9EUwpJWfVKKFan03qXTC9P3kjsyN3lKyBShVGT8+
	xg5E5bNz7mLJQj4AXYY2hkSjHIOe5RB3NHPySGZbBHtmd1WuOpZ0VthS
X-Gm-Gg: AZFdTZf4qVyrSAyc1SnyPFBSWjJRvCxUg0P4qK1ClyErhxV+5rBw14dmfAjKGNFOKac
	+hA4vdWv9Z8g+njv1V1Qt8kcuu9fkaGM1ZEZJ9a4eIhaJlKuzBLS+8HTST4oChrpxG71aAkL0v1
	4fBzLQkBYVIPPfsvM66/cATJPCixD4bCee1A3V12LEkRpV2GbmZCxfqAvfsZ4dHM6Ej9xif0cRa
	phNGG59ZbuoYpuDs4uiZVk0OaGmt4XQ95SLjVgMVaiHM4k60xpQZegGjbbQnNUqB3LM1BPGN3NV
	u48oG3ia52+txU7lZm8k/ubQdlonIiBIHmlpNRTjBguyKVkTfQbETufUsr85vBMk+vD1ivZtx5Y
	rUl4aadxmEgvOkeTe6k03RRTpldJDZKGw3O6+dEmvVH7EbfQDb2BakjcV+ySYwTR9oDGR/rOvP4
	pRM6exTXNo5nheD1vqln/5hzvvvvHzwPFpb9cFKUgpunDc2OENAo+dOoC0ZHLa0p7ZSt9FwFFDE
	3AYSQcMlvljoIh4dbvy3IGThTTNWsUNEhcPzX1NemZYraaDoui/oa15CLNj2vl6Dzl8pgcbhcHJ
	LDWhwvi6pQX4cczwA9xBns+ZPt/qj9HX
X-Received: by 2002:a05:6a00:400e:b0:8df:f053:7233 with SMTP id d2e1a72fcca58-8f0a2b66726mr1924933b3a.54.1797428686818;
        Wed, 16 Dec 2026 05:44:46 -0800 (PST)
Received: from localhost ([2001:67c:1562:8007::aac:4468])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab74110sm5178335b3a.57.2026.12.16.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:44:46 -0800 (PST)
From: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrei Kuchynski <akuchynski@chromium.org>
Cc: Benson Leung <bleung@chromium.org>,
	Hsin-Te Yuan <yuanhsinte@chromium.org>,
	Jacob Riff <jacob@riff.dk>,
	Johan Hovold <johan@kernel.org>,
	linux-usb@vger.kernel.org,
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH v5] usb: typec: ucsi: Fix deadlock between port unregistration and DP altmode work
Date: Wed, 16 Dec 2026 21:44:37 +0800
Message-ID: <20261216134437.2156407-1-acelan@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216045006.2076332-1-acelan@gmail.com>
References: <20261216045006.2076332-1-acelan@gmail.com>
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

From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>

Since commit 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and
ordering in port unregistration"), ucsi_unregister_port() holds
con->lock while it unregisters the partner and its alternate modes.
Unregistering the DisplayPort partner altmode ends in dp_altmode_remove(),
which does cancel_work_sync(&dp->work).

If dp->work is running at that point, it is waiting in
ucsi_displayport_enter() -> ucsi_con_mutex_lock(). That helper only gives
up when the connector reports disconnected. With a monitor still
attached the connector stays connected, so the work spins on
mutex_trylock()/msleep(20) forever and cancel_work_sync() never returns:

  INFO: task kworker/u98:3:351 blocked for more than 368 seconds.
  Workqueue: events_dfl_long ucsi_init_work [typec_ucsi]
   cancel_work_sync
   dp_altmode_remove
   device_release_driver
   device_del
   typec_unregister_altmode
   ucsi_unregister_altmodes
   ucsi_unregister_partner
   ucsi_unregister_port
   ucsi_init
   ucsi_init_work

The altmode work itself does not show up in the hung task report
because the trylock/msleep loop keeps scheduling.

This is hit when ucsi_init() fails after the ports were registered (for
example on a PPM command timeout) with a DP sink connected. The stuck
worker also holds the device lock, so a later poweroff hangs in
device_shutdown().

Clear the cached UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port()
before tearing down the partner, so ucsi_con_mutex_lock() sees the
connector as disconnected, the altmode work bails out and
cancel_work_sync() can complete. ucsi_con_mutex_lock() reads the bit
without holding con->lock, so use test_bit() there to pair with the
atomic clear_bit().

UCSI_DECLARE_BITFIELD() expands to an unparenthesized compound literal
whose initializer contains commas, so its .offset cannot be passed as
an argument to test_bit() or to clear_bit() on architectures where that
is a macro. Wrap the expansion in parentheses.

Fixes: 7aa7d4bf9d3f ("usb: typec: ucsi: Fix race condition and ordering in port unregistration")
Suggested-by: Andrei Kuchynski <akuchynski@chromium.org>
Cc: stable@vger.kernel.org
Reviewed-by: Andrei Kuchynski <akuchynski@chromium.org>
Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Chia-Lin Kao (AceLan) <acelan.kao@canonical.com>
---
v5: Parenthesize the UCSI_DECLARE_BITFIELD() expansion; v4 failed to
    build because the compound literal's commas split the test_bit()
    and clear_bit() macro arguments (reported by Sashiko AI review).
    Kept the Reviewed-by tags from Andrei (v3) and Heikki (v4); the
    only change is this mechanical build fix.
v4: Use test_bit() instead of UCSI_CONSTAT() in ucsi_con_mutex_lock()
    to pair with the atomic clear_bit() and avoid a KCSAN data race,
    as suggested by Heikki Krogerus.
    Carried Andrei's Reviewed-by from v3; the change is limited to
    the reader side of the same approach.
v3: Removed the comment from the code, since the commit message is detailed enough.
v2: Drop the new 'unregistering' flag; clear the cached
    UCSI_CONSTAT_CONNECTED bit in ucsi_unregister_port() instead,
    as suggested by Andrei Kuchynski.
---
 drivers/usb/typec/ucsi/ucsi.c | 3 ++-
 drivers/usb/typec/ucsi/ucsi.h | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index e117bd7a1e61..a5532ea87922 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2031,6 +2031,7 @@ static void ucsi_unregister_port(struct ucsi_connector *con)
 
 	if (con->wq) {
 		mutex_lock(&con->lock);
+		clear_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
 		ucsi_unregister_partner(con);
 		/*
 		 * queue delayed items immediately so they can execute
@@ -2358,7 +2359,7 @@ bool ucsi_con_mutex_lock(struct ucsi_connector *con)
 
 	while (connected && !mutex_locked) {
 		mutex_locked = mutex_trylock(&con->lock) != 0;
-		connected = UCSI_CONSTAT(con, CONNECTED);
+		connected = test_bit(UCSI_CONSTAT_CONNECTED.offset, con->status);
 		if (connected && !mutex_locked)
 			msleep(20);
 	}
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index 7dfebe17558b..15b5aea6edd3 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -414,11 +414,11 @@ struct ucsi_cable_property {
 	  UCSI_DECLARE_BITFIELD(UCSI_VERSION_3_0, (_offset_), (_size_))
 
 #define UCSI_DECLARE_BITFIELD(_ver_, _offset_, _size_)			\
-(struct ucsi_bitfield) {						\
+((struct ucsi_bitfield) {						\
 	.version = _ver_,						\
 	.offset = _offset_,						\
 	.size = _size_,							\
-}
+})
 
 struct ucsi_bitfield {
 	const u16 version;
-- 
2.53.0

