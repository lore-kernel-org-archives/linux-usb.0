Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798143193;
	b=FU/9HxgkSlXNn/TPDauonrR53pwabpFMaNAXJ4g1yYFF40+vrlH870A/U0YOJykVK+fr
	 t5UBZZ/entb8b1I41I9Klav+lfxkxszdLUy5ADp+/R1F1hHOXNRepjt+2+TkKj1I1GAAs
	 Vl49dKBiZTH0vyrcJUTwmZcGkyIXwtrw6Al1BTT46ScFDqkX5TamgvmoRUr+U3bFnBqol
	 6vT86hhKxZKhxJggQcxR7jpHkUFE+PxpUhFhGsJ4Wc/QReT5X11QyWr5dkEHIIw303Qpq
	 Aq83T+KGWls9Iu9Orb0PeV2W8iv0D84tQUT/xP+qrWKI44YSOpKXcHIT2v1rh+CSdJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143193;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6vBuYEGhv0MpcnFFjRteiLSBfKfXSOyEFqPOj/xp0KA=;
	b=Wzzqpl0bAy8R044VkH9nkZlCcjXdAQS8ojdTJr2ceBOAFMtgOOYVhzx9HyWJxeXxHfLg
	 J0Tuo2SPnjnljRDMKIK2NYHew3aWVRrIQrcdl8gGsORyK7LK7CNpvwWWlNEtoMFZNgPlt
	 qtnespfxUxwFTWE2Nu001WkWxcEbJayj4Tc20k1K5sV+osAhxq+e4c0ouB/vtm8sFlWN9
	 SOrdQHInvLZdq8r/JoPuDlG9xOCB4uyJNIMVWt7rdZpPqckG9uzXWUxhfcSW69m31rkAF
	 2u7WC2da3fgRjVbMXVCJFi/tV0jwp0y6/98AFgqNzRTT09lJdM8VpQHAUitxFZP2RGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTLy++qr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BB4606A31A;
	Thu, 24 Dec 2026 20:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTLy++qr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798143193;
	b=tg7LUgVlmp0q8ugbilHyNgWnd1bMCT+bOEofc58u9EhyzjYag20EMpNfSCn0CBslbytn
	 yQwt22NFuoVgSVvskAsJnBRftJZW+RbIs7Q7gJwq2mQds+p2Sm2xYdt6Dkspn50Icw00H
	 TKJLunz522pgFQnHeguy0IULDuS9MJ8pKGi+XRZ0Quzya4M6ald4OyE7zPCB/tPoqD6Zj
	 VRpvzTca3AWl0l+IRdpis+UYAVDpzBCaVBkxjQALEiR2R0ZRBprx5xO4H+1qzlg7B8QYm
	 oXMUJaO/RjK+wT6W6sP7FXBBVPUpYpDLwbeqQDa7PvP0ksbHz9miw4kBFEQLMylluPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798143193;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6vBuYEGhv0MpcnFFjRteiLSBfKfXSOyEFqPOj/xp0KA=;
	b=qy3APZgVyoXxxgqNJeh9qdsR5dGKP4rzG3iWjXYIP7BC0rOrfDWSRJ657qcIbCk0Undn
	 L+8vevLvE45ism9PGTeSY2FCxwL10qYSFdJ6MbJXYgxRDaxGWMopDhHMaR+VRIyuLpWfU
	 j8ahvagqFxYZyWeWTxwIfzJ3WY6wnQluCA7Y/3lammEpmPqZFM/xJKNStc9oG50GVA0wf
	 urbkbiXQKfzMHc1AYZPBAG2tZFHQR5P+IZnQHwEbGSNUDUiiEzejq1FvKuKB0lntIxFpu
	 hvmypVQ9+LRarN8KbdgpsFBEwG20Yb8LvhzAHT4JqklszdKxl7GKxLkagy/X/LZ1t/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 768B01F000D9;
	Thu, 24 Dec 2026 20:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798143192;
	bh=6vBuYEGhv0MpcnFFjRteiLSBfKfXSOyEFqPOj/xp0KA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oTLy++qrXKqWf1MQ3xztTlR2Eiu7GGGoVu+mWHjtr82nIL6B90ihKCAg0ZvwpzklT
	 MZevwicrIk+yd0yXIuLZw5mBy/14NvuESwpfJVNwz1EMcJzBovcD1wVNI+y5AFDLSr
	 RrIpPajRRtI1fH6BrsF5BvkrLqdRhbchquTD8LrPlYaPU8g/Ce50S08+wggjnTghKC
	 2sMoyFfQTNY46l1Cc9P0bNBjtrgErG7gqpjiGh25Wt/IrYCLzZ5LvALCMv3N3Lo8SM
	 ZhNpS+oEczbAPlmBAEt+CCzSAZF9dHQ6hLBJsAaLatPnyf7KFFKryBPKEQB+pWvrRe
	 VZcgLA+gMkX1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C27EE5769E;
	Thu, 24 Dec 2026 20:13:11 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Thu, 24 Dec 2026 14:13:12 -0600
Subject: [PATCH net v3] r8152: Initialize the read buffer in
 generic_ocp_read()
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
Message-Id: <20261224-kbug-l2877-v3-1-6d078ed478bc@illinois.edu>
X-B4-Tracking: v=1; b=H4sIANd8LWsC/22NwQ6CMBBEf4X0bE13Qaie/A/jwZYFVkkxLRAN4
 d+FelHjcSbz3kwikGcK4pBMwtPIgTu3hHSTCNtcXE2SyyULVJgDQiZvZqhli7ooJKAy+S4vVQo
 gFuDuqeJHlJ2Eo16c32UYzJVsv2rWWcOh7/wzXo4Qx//sI0iQ2u6NTguoVAZHblt2HYctlUN0j
 /hBI3zRuNBkESpdasoq80PP8/wC60gOTfwAAAA=
X-Change-ID: 20261214-kbug-l2877-120b656d0311
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: hayeswang <hayeswang@realtek.com>, linux-usb@vger.kernel.org, 
 netdev@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798143191; l=2205;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=uNNu5vv0a+RA2mpXMOmi07xrsWvj/R2Ef3vrXWM3yxc=;
 b=J1KNT54dNbxgVw3dnRJeIwblISrB8lGVIEMAGyHLf9WdC4tj1NQCUp+6opf2cbj3mP/2YzVs1
 F6S/3UtenmuAIAiZ3FEUILV1vSxMVT/A/eE4TIKZH8psCAkVmUK9FJi
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

generic_ocp_read() returns without writing the caller's buffer when the
device is inaccessible, and get_registers() accepts a short transfer.
Most callers ignore the result, so stack or heap contents can reach user
space, for example via ethtool -S.

Zero the buffer before reading, and fail a short transfer with
-EREMOTEIO so that it gets the existing 0xff fill.

Found by a static analysis tool.

Fixes: ac718b69301c ("net/usb: new driver for RTL8152")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
Changes in v3:
- Go back to kmalloc() and fail a short transfer with -EREMOTEIO, so
  that it gets the 0xff fill (Vadim Fedorenko, Sashiko).
- v1: https://lore.kernel.org/all/20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu/
- v2: https://lore.kernel.org/all/20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu/

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): drivers/net/usb/r8152.o;
  no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/usb/r8152.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
index d3bb7ee9c9bf..631350c5bb85 100644
--- a/drivers/net/usb/r8152.c
+++ b/drivers/net/usb/r8152.c
@@ -1380,10 +1380,13 @@ int get_registers(struct r8152 *tp, u16 value, u16 index, u16 size, void *data)
 				RTL8152_REQ_GET_REGS, RTL8152_REQT_READ,
 				value, index, tmp, size, "read");
 
+	if (ret >= 0 && ret != size)
+		ret = -EREMOTEIO;
+
 	if (ret < 0)
 		memset(data, 0xff, size);
 	else
-		memcpy(data, tmp, size);
+		memcpy(data, tmp, ret);
 
 	kfree(tmp);
 
@@ -1421,6 +1424,9 @@ static int generic_ocp_read(struct r8152 *tp, u16 index, u16 size,
 	u16 limit = 64;
 	int ret = 0;
 
+	if (data)
+		memset(data, 0, size);
+
 	if (test_bit(RTL8152_INACCESSIBLE, &tp->flags))
 		return -ENODEV;
 

---
base-commit: d473c03dba772d3e88a4f522dea2e954adaace0a
change-id: 20261214-kbug-l2877-120b656d0311

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


