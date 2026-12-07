Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681563;
	b=ZZt5P0AwW1QeG3hpfMblx8KrrqXEFk9U+Pyr5zm89JJb8k5o3TsNQbY0uO+c1o14whFG
	 UNbV98NavhkWGzsumiHhUy7XQ2b6FTf2/zyS8Hi0tmrl2X06OU028yNARI5b2pExvrJux
	 jsKRlx25mYeVU69Cas73fb7KCZwwI/YDyrova0cUSV9owSjazv8e2P+krRuJFhVBEcAOg
	 R53DwDn4cmrKkJxtAAYE8JasSRQAhDm1BsbEvd14bhu1kF0FLqEjT0Ey+IvarVQVzDbVC
	 GcCE5EEFFdu8PXS6uQPfWL3mbDPILzd3ZRQ3cC9H+FoQKZuE+Ayx65KPe3dc3Bhjv0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681563;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=48c5LRqWbkHJ2lOldYdDRBZFWHrYa1va9+yuTDj8XwU=;
	b=XNWA698rZ8TIbfAzetYuWtcv9cN37usafeCk6ywgvds7KfeTnlFMaDbzCOiCpEF6fqoD
	 XojXAP+/qsiZCN/thi/vrF6+TIlea9ruj9pm3TUo6NOunb14vaU3m9XNRppbx2qzviX3i
	 sl24eT09jQOGcqrPpU38FA446SKrR1PwsAoPyADnNAhHZ5YFsj/VlxOPl8NtaVYxh4xVp
	 0YLg1zBoYTopEpDnAkdYzpEcX2sb6oohYIcA2XaYXRv088wlikfWLiq1bY6OvZJrUStrQ
	 tNQZw6G4BhuHsIV3u15ksIUjB6KfgxSBglQvrXVrvcP//16SYgh8tNb/cddIrHrAagA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqLQwUJ5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DB75606A31D;
	Mon,  7 Dec 2026 22:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqLQwUJ5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796681562;
	b=W6uO8K1MJdownBxnXdlHZLTJuKOeKvgXeCjsydl+sWFOXpi3NzcLzGT3Eo07Fqldcw2W
	 xL2AQFSHu8Fb3Tz3qVT9kY6WwTSqbnKBgi3Er8SAVACcVva1A1MGyrwYWEPy+5YW7saGS
	 BpsffXxLNn7HO8w6NK6bq0InfNUss6a/glIHQaDX/ztqXNiVLmS3QryiPbcEVboua3yct
	 Tk4c+zMK5Dopftc88lfjwHSffoB9w1ctwdYNXZw810Xanlc/1e15ru35XQasB7QDsuP+9
	 a1VOPBCwIUdf02d92PRvX4tFnmf83Wq+KArl+RH1rWT0pBtvvJHVkF93FYCvVCf+a2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796681562;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=48c5LRqWbkHJ2lOldYdDRBZFWHrYa1va9+yuTDj8XwU=;
	b=Q2Vcbe0Dd97Z80Xq6V3z0KqUvFZLjSpuyUZY+RSrIFFz4rX2TOrwLACL+3IxIBgSyRq1
	 5g9zlyoFrwtNTzVBNEVJv/Km6E981211a3FQLrArrndrMhQurm5gehcejsGNxnnlIBr3z
	 YYQgsgDewy3dPpc/gLAfdmFgEtJZz3cRWwLGiA+FZJLtzQRsPUmcQ2GGa/xWtNlga/o2q
	 T8H+CTstxsH8F0CbNeLFJptAkSMArUk+mxo8QXMj2L/CdGBYVirl7oquOwrNudYZUM6hm
	 Sa3Z0vn3RXF8xNYm1RLWVnHurEvgjGEfJO7Wa8hlKzZMx7Oj5izeZRB2IMVpG/3vfQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F9711F00936;
	Mon,  7 Dec 2026 22:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681562;
	bh=48c5LRqWbkHJ2lOldYdDRBZFWHrYa1va9+yuTDj8XwU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XqLQwUJ5ullV71LJdXzYaX61izvCdGnBODwwN+mBzBIaomxV0YdlAjkCgrwP9kcto
	 NtfyUkBgSzU7jDUmZD0vJ4ITd5gtaBdcxxFHg75ha+mkN/J5R669YUspIL8qCr5eqi
	 cNx7w3HGWP57Sz8j1XMiRPqbPyIQNzO1WSAIo4gN0QIVKsZgfrwI6gWuqNgc7zyyBz
	 gkLJBWLZZYqSB9aHQ502y6fXdVbPDLVaJIVrhoTXzcfpBAIZQDHxVKidxROluIHhC6
	 YpHaaza4rnQ+iQbH6WrmjOdGStSkNJtPdzKcYQFUYHY4atZR+oV8lwbmw6wDov+vVZ
	 9635tFltTznVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 90BE941335;
	Mon,  7 Dec 2026 22:12:41 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 16:12:39 -0600
Subject: [PATCH net] net: usb: smsc95xx: check for a full RX header in each
 loop iteration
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
Message-Id: <20261207-kbug-l1971-v1-1-3881e192f2a2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFcvF2sC/yWMQQqDMBQFryJvbeAngqFeRVwk6df+KqkkWgri3
 Zva5QzMHMichDO66kDit2R5xQK6rhAeLk6s5F4YhkyrDVk1+31Si75ZrZzzZEPjqSGHEqyJR/l
 csx6RNwx/mXf/5LD9NjjPL/2+3qdzAAAA
X-Change-ID: 20261207-kbug-l1971-aab07c3b030a
To: Steve Glendinning <steve.glendinning@shawell.net>, 
 UNGLinuxDriver@microchip.com
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
 Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796681560; l=1600;
 i=zzjas98@gmail.com; s=20261126; h=from:subject:message-id;
 bh=QkYEdlDGbC4YA/Fj2pxg5alGztFk14QplPg9iPQgn1w=;
 b=RcKrgWcmDxH0WAVjBYb+hhuqd9EadJNhKvndEGbvhjm1njVJMtG7VJzqR1i5FfNR15h2Sd3eh
 EvhXrKhGsykAchdlufDD8yoVkoYlAFY14bjlPiwdzZmUI88ijHrNZml
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=JH1SXIjc6vLfCjl6NzH9q8FTNJnOj4FyHWYhz1uELOE=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261126 with
 auth_id=1645
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

A short trailing fragment in the URB buffer makes smsc95xx_rx_fixup()
read the next status word past the received data. If the length
decoded from it is zero, no bytes are consumed and the loop spins
forever in usbnet's softirq receive path.

Check the remaining length before each header read.

Found by a static analysis tool.

Fixes: 2f7ca802bdae ("net: Add SMSC LAN9500 USB2.0 10/100 ethernet adapter driver")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/usb/smsc95xx.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/usb/smsc95xx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/usb/smsc95xx.c b/drivers/net/usb/smsc95xx.c
index 130a460c1f54..0e0d778095d5 100644
--- a/drivers/net/usb/smsc95xx.c
+++ b/drivers/net/usb/smsc95xx.c
@@ -1888,6 +1888,12 @@ static int smsc95xx_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
 		unsigned char *packet;
 		u16 size;
 
+		if (unlikely(skb->len < 4 + NET_IP_ALIGN)) {
+			netif_dbg(dev, rx_err, dev->net,
+				  "short header len=%u\n", skb->len);
+			return 0;
+		}
+
 		header = get_unaligned_le32(skb->data);
 		skb_pull(skb, 4 + NET_IP_ALIGN);
 		packet = skb->data;

---
base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
change-id: 20261207-kbug-l1971-aab07c3b030a

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


