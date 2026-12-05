Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796468112;
	b=U9ajrZE7w8FHCqSzAZ0beSST6jXmZak2jxW0YFTnFl+jEXhCjUtMnPCPjjLYUbrNXFXz
	 T/zGn/dZBOO6MMzzTIvLHJFLtmBQTZ8h6W/LZ113GnaBxQdfYuCZdZrBH3i4oUDS3OcxS
	 EIAnZmpJrpuV0F7jmgxkC3r/DAVRBVW9QcgHZQrYXt0WlOZuc3QTERGTGdfO8udaY5+iM
	 NaS331bBk7EF8lh/fOzBSgEBKY6PaD7UZ789ReDHwf25odQljer7lDIHgfno1bi6aJ6jz
	 hWrdG1YKrpfbmdfx6Ub4fEthPOXRO6peQuYV3y/hfd7ySf4Baox8iQ+YPZ8t1s/1zfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468112;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=neLSR/618FHPfi8hf+ivFzOUEkdljzOewoqRkTr9ipc=;
	b=SqsyyGfCofGvZLSVCD913hzj8XHdjmoWkd9FqFPdi9iyFErMg4hn55YLfGQovyrKjcB5
	 tWwh6SpWWkxbhOEgnd8faL5Boi2+wc6T8LYO/pv9b9QYTd+JASy2MmrXF9Hbilv7hq4OG
	 KGsdruDP4QQxmYZVVoBiYWSoFFhslbC6D2G9ewGqRVUdYIPkZruwVE8vpdWA87Dn7aQuN
	 TevUdWEVea4PNhP/qT3ZJvAfHlKPmCigo/zLalUb0gVFw2gwg72DLGk/eAaJVZ8Rn4msK
	 4WnPOUR2WVBZSGFkpXDT9AOXTw5N7k3baQKBu0/DnpzmVGybInjiip64WTAwaBZVzPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItVOOhk9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A293E606A322;
	Sat,  5 Dec 2026 10:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItVOOhk9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796468112;
	b=OXE/YGb9MujCE/C+7rYvfjumyvSCOPZgDQe+g0fod6Cwu3/Gx17pRXPPnWf85/VqO0Ta
	 dNylZeeZNLcUoYWGe3LJ/GEG2YWv+hqeLgYL8zd90Eqzl4eBOoLsXj8eTt+Hc07p8e1zd
	 QXqQxImDbM+xDG2TLlXq4PTNoGtI2wuwlqJdvbJydJp6FoT56UER0hm/+FbaOaGnm9e35
	 8/sOmUugpsiUM4c/kftkML9JQagMzN09hGbCLs3cmEWgdUq8HieJ4+ZBuWLHc39+ZWBKQ
	 7hV3uch5do0SjIOwUeD0abqnuMNDHbIZ2Yvyeytyqj+kj0xLhamF1eOJ044C3W3aUdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796468112;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=neLSR/618FHPfi8hf+ivFzOUEkdljzOewoqRkTr9ipc=;
	b=hOT/VH1OWFj4E6EIrUew3Q3sZQKoRdSY5PJZQEuqMgckSqFrRZjPE1jNJkNVcJSY/dg9
	 ToCJVltx5berMSlZWeg1Se2LyV+6//wTJY+ld4sEO5rFnnk8xbjy+X5E835hi4t4tTxdG
	 xK2DaasMIK4pUn9Rk2RzKCvFm0QydLvUfIiD3z1V8ocrvlEpReRXsP+PmvvIH9nFWk3PI
	 O/OnxNJLQg87eqNlmFny5Vx4Q8XUFNlpGMPDaXhWcdwN5afXeOwlXxJGP17em30a9u4Y9
	 7kSPT58pql0BHlgFd4sxjKcfsSAl7KsbLtCvt301p79hhAY3jPBnlo25Q4bmVIn46Aw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C5431F0092B;
	Sat,  5 Dec 2026 10:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796468112;
	bh=neLSR/618FHPfi8hf+ivFzOUEkdljzOewoqRkTr9ipc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ItVOOhk9bI6XfvybpaHP6CE9lZ9aWmktys53ioTYzyKYtKUIcQ8cfnzCbJA3w9gTO
	 0Xo9Dmnw6IiAPewZPj2DWJD+n97GWZ9VXv2ZYwWAzn1+AUfVHUelztGphBqgQXrFt7
	 O3kRLcA8WscBsQi5ITFqyEjaPwRn2wB/cTuvh/XMG96F0NQe7GXdWMpy6mkuq109FL
	 7YBmmclL15wR2tQEwuY4OMuLROHpIn2R9GP7x9H310vsBXvLCE1th7u3tHOhRxeDVy
	 +BlSntv2aUN3pUEcWZ4cDW/NorLENlTP+OCU48M87OOqEhTmnhdghx8qnc/OetwMkY
	 kNoJ45FyJCoTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2FD62502C2;
	Sat,  5 Dec 2026 10:55:11 +0000 (UTC)
From: Zhendong Liu via B4 Relay <devnull+yzddmr6.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 18:55:06 +0800
Subject: [PATCH] usb: typec: ucsi: Reset connector state in
 ucsi_unregister()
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
Message-Id: <20261205-upstream3-ucsi-unregister-reset-v1-1-201f7b2f4107@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIntE2sC/z2NwQ6CMBBEf4Xs2Y1QAY2/Yjy0dQtrtJLd1pgQ/
 t2Cicc3M3kzg5IwKZyrGYTerPyKBZpdBX60cSDkW2EwtekbU3eYJ01C9nnA7JUxR6GBNZGgkFL
 CY3MKreld1wYDxTIJBf5sD5frjzW7O/m0ateFs0roxEY/rtH/YL8VWR0+OGaFZfkCFIIYfK4AA
 AA=
X-Change-ID: 20261205-upstream3-ucsi-unregister-reset-718f426b54f2
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: Jameson Thies <jthies@google.com>, 
 Vladyslav Tymoshchuk <tvlad744@gmail.com>, 
 Bertrand Jacquin <bertrand@jacquin.bzh>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable <stable@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>, Zhendong Liu <yzddmr6@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796468110; l=4491;
 i=yzddmr6@gmail.com; s=20261028; h=from:subject:message-id;
 bh=IsQUwGHT7213I90VKmugOuDK4U/IrRPUywDD6pLMA18=;
 b=OTzBdzfEBxB+lRzMm/7GsYoAHYR71DljVr/LT1WJHutYOaab+VxSo+vVsF/2OTnmNaXRlGr0a
 8DXTAU1WQddAQ5xrguwpPaIG/rvH71o15fJrYaQhN+APKigaDUjypp7
X-Developer-Key: i=yzddmr6@gmail.com; a=ed25519;
 pk=QLT2mwairk4R38oU379hkHynqjoLrlqd0Cl1ERUqIqY=
X-Endpoint-Received: by B4 Relay for yzddmr6@gmail.com/20261028 with
 auth_id=1489
X-Original-From: Zhendong Liu <yzddmr6@gmail.com>
Reply-To: yzddmr6@gmail.com
Content-Transfer-Encoding: 7bit

From: Zhendong Liu <yzddmr6@gmail.com>

ucsi_unregister() frees the connector array but leaves ucsi->connector
pointing at it and ucsi->ntfy as ucsi_init() set it. When it cancels a
connector change work that has not run yet, it also leaves EVENT_PENDING
set, as only the work acknowledges the change and clears it.

That state outlives the registration. Three drivers unregister and then
register the same struct ucsi again: ucsi_glink when the remote
processor restarts, ucsi_ccg after flashing new firmware, and
ucsi_stm32g0 after a firmware update. The new registration then starts
with:

- A dangling ucsi->connector. If ucsi_init() fails before it publishes
  a new array, for example because the PPM does not come back from the
  reset, the next ucsi_unregister() walks the freed array and frees it
  again. ucsi_resume() and the power debugfs files also dereference it.
- Connector change notifications that look enabled. A connector change
  reported before ucsi_init() has registered the new connectors passes
  the check in ucsi_connector_change() and indexes the freed array.
- EVENT_PENDING possibly still set, so ucsi_connector_change() drops
  every later connector change, including the one that ucsi_init() reads
  from the CCI after it enables the notifications.

Clear ucsi->ntfy before tearing down the connectors, clear EVENT_PENDING
when a connector work is cancelled before it ran, and set
ucsi->connector to NULL once the array is freed, so that a new
registration starts from the same state as the first one.

Notifications that race with ucsi_unregister() itself are not covered.
As before, the glue driver has to stop delivering them before it
unregisters.

This patch was prepared with the help of an AI coding assistant.

Fixes: e32fd989ac1c ("usb: typec: ucsi: ccg: Move to the new API")
Cc: stable <stable@kernel.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-239672@kernel.org/
Closes: https://lore.kernel.org/all/sashiko-outbox-248918@kernel.org/
Signed-off-by: Zhendong Liu <yzddmr6@gmail.com>
---
Found by reading the code, and reported by the Sashiko AI review on two
other UCSI patches (the Closes: links). I have not reproduced the
use-after-free and have no reproducer. Build-tested only:
drivers/usb/typec/ucsi/ with W=1 (arm64, all UCSI glue drivers as
modules) on the base commit below, no new warnings.

This neither depends on nor conflicts with Jameson's "usb: typec: ucsi:
Enable notifications before registering connectors" v2 [1]. With that
patch ucsi_connector_change() checks ucsi->connector, so the NULL store
here is what keeps an early notification out, and clearing ucsi->ntfy
becomes redundant but harmless.

After this patch, a read of the power debugfs files between a new
ucsi_register() and the end of ucsi_init() finds a NULL ucsi->connector
instead of the freed array. Bertrand's pending NULL check [2] covers
that case.

I used an AI coding assistant for this work. It traced the leftover
state through the glue drivers and drafted this patch and changelog. I
have reviewed the change.

[1] https://lore.kernel.org/all/20261204012637.2469388-1-jthies@google.com/
[2] https://lore.kernel.org/all/20261010120357.4937-1-bertrand@jacquin.bzh/
---
 drivers/usb/typec/ucsi/ucsi.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index c605501aac5a..899708dccb62 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2436,16 +2436,22 @@ void ucsi_unregister(struct ucsi *ucsi)
 	/* Disable notifications */
 	ucsi->ops->async_control(ucsi, cmd);
 
+	/* Ignore connector changes until ucsi_init() runs again */
+	ucsi->ntfy = 0;
+
 	if (!ucsi->connector)
 		return;
 
 	for (i = 0; i < ucsi->cap.num_connectors; i++) {
-		cancel_work_sync(&ucsi->connector[i].work);
+		/* A cancelled connector change was never acknowledged */
+		if (cancel_work_sync(&ucsi->connector[i].work))
+			clear_bit(EVENT_PENDING, &ucsi->flags);
 		ucsi_unregister_port(&ucsi->connector[i]);
 		lockdep_unregister_key(&ucsi->connector[i].lock_key);
 	}
 
 	kfree(ucsi->connector);
+	ucsi->connector = NULL;
 }
 EXPORT_SYMBOL_GPL(ucsi_unregister);
 

---
base-commit: 8e6abce7f32e9ef6b4300f461cdc004a8997d93e
change-id: 20261205-upstream3-ucsi-unregister-reset-718f426b54f2

Best regards,
--  
Zhendong Liu <yzddmr6@gmail.com>


