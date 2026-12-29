Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798534463;
	b=Vpnr+BjGABMnLS95TKVQWYROV8BY/xLBWGodKjUIefAQWVgViT1IIcNGoWnMUcplbH9U
	 ufWiHGHktUd/AcplEPIqPshdjs9xuXyP5HQ4+doV6lf4dbFSAZqUvylJ2c70oGyj185y8
	 8655y/cWCoWuoKTHCgVIMLNvLyUkIxkeE6XP0HVpYQ0wkyhRONI/VXV7jxuMUe+iRW4U2
	 0Xandc+4Z2DN5Xh11wXn0VNPNiqdnib4OWGZWPgWrOxWbjV+yzC1TDkL1ixo8ZW32owAw
	 GAqzRt3iDC3IGDjW2s0SMmJjT7xB7x2VPY+s7vVnKZ13+to+5UGlnA5TrlFD9sZlhqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534463;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2THeJ90pcasB63HxizYl09W1mEjrINsg2SNu9Oc3zBg=;
	b=Ys4kj8Jj3chnk4mVO6qGNVsXZLxkv72Mk7c1GbavbgFBVZ3IhTERWXO7zEQzJcr8ufD0
	 u5zXNkB80Ko0+gnLcE7Y9k49xAgdSDY4f2444pTayt8xbH6ThxignHJCmwvPz7E52EhBe
	 jm4Rdfmku1WuAH4/Tpej1D7UsUprlqyMDx3v36oNqr47riWnSsro5dNGTrhLNPHgDOnV5
	 Jf7RKiplXVilouYFoM+Us3qseheqUVcn7q1UCY6vtn2owycT04MjFnjRxEdPSbLiAJXk1
	 Feqq+M1x+9xW9C8dyhzNO9/baskxHhS/4G5bFk3rW1vMQq8ZT1P+kAwM7xB2U/a69Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lo8PpO+C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171F9606A696;
	Tue, 29 Dec 2026 08:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lo8PpO+C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798534462;
	b=tLvcKI3RLbfsee/d7p4X6q2y0b+pPkSdY2G9NsYkdNoirYaj3/9wkUVbl2Ti+72zYeXp
	 zgO+b60mCo5fmANyaKYz+kbg1gT0rDE8ko0woNbhCwQ8CZ+DuSJq+wrFO9YgRgTDru4TG
	 lpAmWT5QFbxdAMKhhorp+uSAnMl/GY0DhMkExQTvfybOzUalPcJfKWiFItphFVZmlpGK3
	 RY8Qhgc/8gg+41YgGcuRjpKO4s6DXESkVroA3FbMB9prnr/g2zNPmNCWAdBCNYrwD0gl2
	 3qwZLKtlWKf286Y8hBg+vD8LJnwUDsGoI5pWFnEk3kFccY0MY+1Irt6mlu3oEMvOMTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798534462;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2THeJ90pcasB63HxizYl09W1mEjrINsg2SNu9Oc3zBg=;
	b=Jst0yBuu16XFJ9kgfMOilV0/susfDIHVBs5XAgH8YEysjJnXJYnw6pXK4Jc6imy1eAef
	 gzQBVgfohxaS4jptZvhi1CjQVHEalYls+Ch3fAqs/apgSfi5/I8kc/IzUwkRKupLZjH+h
	 Wrlsgx0aW1uPt7PIGUvHHsuaOZ+VP+p812i9AiuO32cX3etqJqKaWfOIjCCJ8TTm37UwK
	 2fztPLW5iMuB17T76iNFtKBCtFzpsmrQ+1TjcnzXgJmlYWgQ6S1fDTXfjfu7ZjeyeWJ7s
	 qw7M1jTbUMMXf3pOhz2CNL279d/DRTNcMVz31nzbmhxsoPsuwzIDKaFzvP3zmJKv8gg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 667BF1F008B0;
	Tue, 29 Dec 2026 08:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798534462;
	bh=2THeJ90pcasB63HxizYl09W1mEjrINsg2SNu9Oc3zBg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lo8PpO+CNYthR1Z8b94sRoFe1JkeY505evK9lauXjZM1ate9B53xxLg2UVyRjFe3e
	 kFzap/BJ0qh6SOzgEWJriwxMEIL97/z7Pql/PJJlv7OCReQsIVza/tCHfX9nG7YWnn
	 wxIOKXWlyv/1GmC8bWD5bv6ve3Ja3GqYHMyTOJ35JtLJ/yYAaBLzxjiHcdaODt9pKp
	 BYKqp952H+b9K6CtRpzZ78G9KWBMTspKDVbr9VzWn++ksYQ/Za3GyUTVrysQnF/7VV
	 7T6LOoVS37GzfsE/PyItZW00FUJfFLpRh9e8z1ItahdnJkHJij42TySBgtrk+mKXqA
	 V7Qzk/WLXAIKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB24B585AC;
	Tue, 29 Dec 2026 08:54:21 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Date: Tue, 29 Dec 2026 12:54:22 +0400
Subject: [PATCH net] net: usb: r8152: Avoid adding an empty RX fragment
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
Message-Id: <20261229-r8152-empty-rx-frag-v1-1-0a07934d8b4a@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQqDMBAFf0Xe2YVkwWL7K+LB2tVuoVE2sSjiv
 zetxxmY2RHFVCJuxQ6Tj0adQgZfFuifXRiF9JEZ7Pjima9kta+Y5D2njWylwbqRnHMeuZhNBl3
 /twZBEtpTxuX+kj79PjiOL3oSGRZ0AAAA
X-Change-ID: 20261229-r8152-empty-rx-frag-0001
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Hayes Wang <hayeswang@realtek.com>, linux-usb@vger.kernel.org, 
 netdev@vger.kernel.org, Maksim Kukuruza <cyeteam@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798534461; l=2187;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=6Xh1DNoZFeO0TW9JS2+L82vd/DwiwrJDcpiBrUYzcrs=;
 b=gRvMIhMyTYvO6Sc3BWHlDt0Nb3LG3B/XFETIYeeflG63h+smvJA+F5LKzDwaOxZ3NgWyRH3fA
 OkIX2dOZYDBCI65Z0YjHdC5yMrjS+2dWo9jnfjaXrGquFqTqsuKdulB
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me
Content-Transfer-Encoding: 7bit

From: Maksim Kukuruza <cyeteam@proton.me>

When an aggregate runs past the NAPI budget, rx_bottom() copies
tp->rx_copybreak bytes into a fresh skb so the driver can queue it in
tp->rx_queue. If a spare aggregate is available and the frame is exactly
tp->rx_copybreak bytes long after stripping FCS, that copy consumes the
whole frame and leaves len at zero.

Commit 788d30daa8f9 ("r8152: use napi_gro_frags") removed the remaining
length check before skb_add_rx_frag() and get_page(). As a result,
rx_bottom() attaches a zero-length fragment and holds an extra page
reference on agg->page until the skb is freed.

Only attach the fragment and take the page reference when len is non-zero.
Leave the strict tp->rx_copybreak > len check alone, since a frame of
rx_copybreak bytes still belongs on the napi_gro_frags() path when NAPI
budget is left.

I checked the extracted branch in a host C test built with GCC and Clang
for 255, 256, and 257 byte frames across budget and spare-buffer states,
including allocation failure, and build-tested r8152 with GCC and Clang at
W=1. This was not tested on USB hardware.

OpenAI Codex assisted with the patch, host test, and commit message.

Fixes: 788d30daa8f9 ("r8152: use napi_gro_frags")
Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
 drivers/net/usb/r8152.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
index 0cbcee527..6bf3b3bb4 100644
--- a/drivers/net/usb/r8152.c
+++ b/drivers/net/usb/r8152.c
@@ -3080,10 +3080,12 @@ static int rx_bottom(struct r8152 *tp, int budget)
 								       netdev);
 				}
 
-				skb_add_rx_frag(skb, 0, agg->page,
-						agg_offset(agg, rx_data),
-						len, SKB_DATA_ALIGN(len));
-				get_page(agg->page);
+				if (len) {
+					skb_add_rx_frag(skb, 0, agg->page,
+							agg_offset(agg, rx_data),
+							len, SKB_DATA_ALIGN(len));
+					get_page(agg->page);
+				}
 			} else {
 				memcpy(skb->data, rx_data, len);
 				skb_put(skb, len);

---
base-commit: a786e9f71866ac875e994e166e555e1da57042c4
change-id: 20261229-r8152-empty-rx-frag-0001

Best regards,
--  
Maksim Kukuruza <cyeteam@proton.me>


