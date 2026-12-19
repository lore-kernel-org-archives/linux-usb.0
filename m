Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722413;
	b=GExccPYdC6A47N59lVbrMU/L1n5j/oBTl5fKBDgUpJ1VshOPDsguenAsJEOLpQdzOG+Z
	 OSpP8ze8LKMf6l1aHNSbaUGpCV7Kcp3x3uf/lVu/03ISlpM3ao5ksoRqyF/IDRfmVl9zS
	 8s0KbwY4ushx6GTWpa0eFxX+694oUHovdozhUUxNB1Y4d2Fzeyxcg7nGdBU9Xc+lUzToS
	 /0fT7+fFUvNZDGuvO0pXEm/2JElKXbFUF2aRqiYO3LId7ZVejYL+PDUhobC/Rbb2qde3g
	 hQb4lpLbCItPUqyoThny2yFhyK6bcR2CJIr5OS6hUZpSEM1rlvXhqbgg81zTz21IAAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j/6fRolqtlnfOVLna+0H3HOXOaeHr99QxMV1pjZAMpk=;
	b=uGNPnCumLwiow2Hb0JET1ETdJFiwcrdX31O246fRh3KacN0MgQeNxSaj0SCxnIGO5SIC
	 O/hPegjiy6ouryQVBluOi3zkhuTka8TMkIAX60iQtOIf2AnATBT3n2u0j/06WfEfNR7RX
	 pQhxDaX3RNdp8telFuT9LiylTYht6Kug2PEtgrSAducuNl3495H8Om1XNWRsudH1pU/7A
	 24USD19ceVF4oZzN81ep9hyY7+vOv64aDEdrcThZ7w0mvAPpxMl9dy2a7HNhRjFpa1LH4
	 1oZafhIjNdqQiOTv3pp+UZ5KJXso4+w/m//5GxzGaBCJ+V6zMBadI8xCNKOy5mcyNYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=iUOxfItT;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12F6606A6A0
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 23:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F12F6606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=iUOxfItT
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f5a2299cb5so1333925ad.1
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 15:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797722408; x=1798327208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j/6fRolqtlnfOVLna+0H3HOXOaeHr99QxMV1pjZAMpk=;
        b=iUOxfItTJxyJwJPRG4ylcaYhBjYQIZPIBi8EfKtxNYM8b9cMSAXFg5pEfaFhCD0UsX
         ubSzl/ffABcIZJmujBQ8e5DwaZ1T0oQIL7g0rd5cDKzBgv4aojtKRbkiYlj7GeSzVbRf
         GwJF1/DSr5ryLObemJnxW9XhTIz6CIlevLWRSynHxZPXKTth+8zrSR/HpPAFZS5rYkNF
         OuF/p7mCCuHu5FnCNsnmZ9V4RDZd9qphzCYExCqYsd8WyUx5mLg3XKUg8Rh6Xs/80ako
         sUefNRkI3BFkVwTnzfkhkWBXWoWRtUomIW+A2xqOPX+M9b6pg0WGLw2/9SwLuzfboto8
         3x8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797722408; x=1798327208;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j/6fRolqtlnfOVLna+0H3HOXOaeHr99QxMV1pjZAMpk=;
        b=vav5H84mci8ivUc9cvCPCbIthJz6bmsCd3Vlburq7C8TMPHkipZltfhjlrdtkOp8Zu
         RG4AKVu3d+rh4Q20dL75BK/Y6Kn62zQl+PPWKMKvvqEEeLjGTiaiPVS1rt+B2nikVgU0
         LZ5GKtOzX20quOOrzWEG9ZJHOwRXuumjyRWEpiM0lKd6V2kLJCxKTFgYZui2Lw1mqkKC
         a5y4qoghcv1vsYD7zuBmASmPWRHVDASp3lwfljcst0TcYYaBG+8KqfaosNn617iB5GGz
         QqNGM98kO7zckkXCINpXmnizTM+HwEucaq3IwLhx6eUKNHeKgkOTjEUE9vi2aQdtLKA5
         8e2Q==
X-Forwarded-Encrypted: i=1; AL+hErG527NoYsE9JF8+KEeNcDtEcMM2bPdxVLWvU0/OPrkYiAJbrA3J7gCBmVCGOlKCUeFWDDbBKfpIK5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1wQTt+ggm+QKcoe7Uag8MpJFTTonjBGgV/C+CNz4tox5m/tJu
	KpBp0x6d3yTXvugf0nAFlFTOh5vRcYaR/FaYhyUJcP7BmnGgktlM3sCaJDT1ySwBxdA=
X-Gm-Gg: AZFdTZfkUIIt2E4p15snMlwVgn8b3q7v345CPqlnjwOJ/diZDgJ+yhnKuKMy1dIQRoG
	dp24BSLvdMDE3mkappIxJtlYxpWMhrGH75edjoDM2mCC3ITER/4Q9pFRpJqUspbexsfCuLdzmbq
	OdCnw1sisARkhieSsbGuJOxHK7Aw+VA4eEz44M8OsGV6Hqqp1khrfWcoBTWmPiH0/bztgZP3a9y
	3WO73S+cf6vSqX0K0oAcXcEiaX5KOt0940LwXESyNAsP1w0OLOnYtdPFnHTEi7XszRYTq6/QpMJ
	wMnCShK5WTdBU4LZIRS4ynOOOoNV76QmgU3cA6QtZwOzwRqFcJe/x0ta0FGO5ziZdDeUxwDR+rE
	drUxTtqjU/aJ5t/j74IA4IJmk9KzcQznZtiNLbdii5G1FOnmvctwZunxJ32IpAUosiwflStAXrX
	T+daL0/IVP7VGHIK5NyKopOVxYxlTfW24CCRq6zByXQAZwj6b48eV2iActFoXAmrl9KzqB4EaGR
	7Akq5hsOxXsRxIfXEx+s073p8Z673e51og0Hq/MjWnLZ1hKOcEDJKIeyOwfi4/jC+cuo4cH+5cn
	if9Y6iyN8TWpXwjmHyPT/uJ6aN+9eDVMfgek00UlaIqRofjQJTZ1gfDNBYGxWhsU/qGMxS8nLxH
	S+bFup5MQixy9IqMVBPYdZcWLJ4MCVonGCHL8X1QlBrl30HQBswsKJ3GF
X-Received: by 2002:a17:903:22c6:b0:2e9:5ed2:c3a3 with SMTP id d9443c01a7336-2f58ccbced6mr22827165ad.37.1797722408090;
        Sat, 19 Dec 2026 15:20:08 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm12940615ad.46.2026.12.19.15.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:20:07 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Oliver Neukum <oliver@neukum.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: =?UTF-8?q?Bj=C3=B8rn=20Mork?= <bjorn@mork.no>,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net v2] net: usb: cdc_ncm: ensure low-mem NTB size forces a short packet
Date: Sat, 19 Dec 2026 23:20:05 +0000
Message-ID: <20261219232005.94467-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

cdc_ncm_update_rxtx_max() increments ctx->tx_max by one byte whenever it is
smaller than dwNtbOutMaxSize and divisible by the bulk OUT maxpacket size,
so cdc_ncm_fill_tx_frame() always has room to append a trailing zero byte
and end shorter NTBs with a short USB packet.

The low-memory fallback in cdc_ncm_fill_tx_frame() skips that adjustment
and sets ctx->tx_curr_size directly to USB_CDC_NCM_NTB_MIN_OUT_SIZE (2048
bytes), or skb->len when larger. When a fallback NTB fills to an exact
multiple of dev->maxpacket equal to ctx->tx_curr_size (for example 2048
bytes on a high-speed link with a 16384-byte dwNtbOutMaxSize),
skb_out->len < ctx->tx_curr_size is false and no pad byte is appended.
Because cdc_ncm_info sets FLAG_MULTI_PACKET without FLAG_SEND_ZLP,
usbnet_start_xmit() neither appends a pad byte nor sets URB_ZERO_PACKET.

The gadget keeps the bulk OUT transfer open and merges the start of the
next NTB into it, desynchronizing framing and dropping subsequent NTBs
(such as "Wrong NTH SIGN" in f_ncm) until a later short NTB restores
boundaries.

In addition, tx_max_store() allows setting ctx->tx_max below
USB_CDC_NCM_NTB_MIN_OUT_SIZE, and an oversized skb->len can exceed
ctx->tx_max, which would let the fallback exceed ctx->tx_max and skip the
short-packet adjustment.

Abort the full-size allocation failure when ctx->tx_curr_size <=
USB_CDC_NCM_NTB_MIN_OUT_SIZE, clamp the fallback ctx->tx_curr_size to
ctx->tx_max, and increment it by one byte when it is strictly smaller than
ctx->tx_max and divisible by dev->maxpacket. Snapshot ctx->tx_max once with
READ_ONCE() paired with WRITE_ONCE() in cdc_ncm_update_rxtx_max(), which
updates ctx->tx_max without netif_tx_lock_bh() when shrinking, so the clamp
and short-packet check observe a consistent bound.

Fixes: e1069bbfcf3b ("net: cdc_ncm: Reduce memory use when kernel memory low")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Changes in v2:
- Wrap the ctx->tx_curr_size <= USB_CDC_NCM_NTB_MIN_OUT_SIZE check in
  cdc_ncm_fill_tx_frame() to 80 columns for netdev checkpatch.
- Add Bjørn Mork <bjorn@mork.no> to Cc per netdev cc_maintainers.
- Rebase onto current net/main (no code conflicts).
- Link to v1: https://lore.kernel.org/r/20261218072728.3477353-1-william@wkennington.com

Notes:
- Target tree: netdev/net.git main (base-commit below; drivers/net/usb/cdc_ncm.c
  is identical between v7.4-rc7 and net/main).
- Runtime testing (v7.4-rc7, fault injection): tested the earlier 6-line
  diff (without the READ_ONCE()/WRITE_ONCE() accessors on ctx->tx_max) on
  an NPCM7xx (ARMv7) board running v7.4-rc7 over a high-speed USB link
  (maxpacket=512, tx_max=16384) to a 64-bit USB f_ncm gadget peer, with
  CONFIG_FAIL_PAGE_ALLOC enabled (min-order=3, ignore-gfp-wait=Y,
  probability=100, times=30, stacktrace-filtered to
  cdc_ncm_fill_tx_frame()):
  * With min_tx_pkt=1024, sending 40 1450-byte raw Ethernet frames hit the
    low-memory fallback 40 times with ctx->tx_curr_size=2049, emitting 40
    2049-byte NTBs and 40 usb_submit_urb() calls with
    transfer_buffer_length=2049 (verified via kprobes).
  * With default min_tx_pkt=14848, 20-frame bursts at 927 and 928 bytes
    also used ctx->tx_curr_size=2049 and emitted 18 2049-byte URBs (9
    each).
  * Post-fault IPv6 ping passed 5/5 (0% loss), followed by iperf3 TCP,
    bidirectional TCP, UDP 1200-byte, UDP 64-byte, and 20/20 IPv6 pings
    under load, with 0 "Wrong NTH SIGN" logs on the peer and no kernel
    warnings on either side.
- Runtime testing (full patch including READ_ONCE()/WRITE_ONCE()):
  backported and exercised on downstream Linux 5.15 ARMv7 hosts (NPCM7xx
  and AST2600) across four high-speed USB links to f_ncm gadgets under
  TCP, bidirectional TCP, and UDP iperf3 stress, with 0 TX drops/errors,
  0 "Wrong NTH SIGN" logs on peers, and no kernel warnings. The framing
  desync reproduced on downstream Linux 5.15 prior to the fix.
- Not exercised: the fault-injection run was not re-run after adding
  READ_ONCE()/WRITE_ONCE(); the single-byte skb_put_u8(skb_out, 0) branch
  at skb_out->len == 2048 had 0 kprobe hits; and cases where
  ctx->tx_curr_size >= ctx->tx_max, skb->len > ctx->tx_max, or concurrent
  tx_max_store() shrinking were not explicitly injected.
- Build testing: compiled drivers/net/usb/cdc_ncm.o on net/main with
  ARCH=i386 W=1 KCFLAGS="-Werror" under both CONFIG_PM=y and CONFIG_PM=n
  (0 warnings). Not compiled for ARCH=x86_64 or ARCH=arm64 upstream (the
  backport compiled for ARMv7 on Linux 5.15).
- Tool-assisted preparation: Gemini assisted in porting the downstream fix
  upstream, adding the READ_ONCE()/WRITE_ONCE() accessors on ctx->tx_max,
  drafting the commit message, and running checkpatch.pl, compile checks,
  and the v7.4-rc7 fault-injection verification scripts.

 drivers/net/usb/cdc_ncm.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/usb/cdc_ncm.c b/drivers/net/usb/cdc_ncm.c
index e92dc7f011ea..fd17e3ef4221 100644
--- a/drivers/net/usb/cdc_ncm.c
+++ b/drivers/net/usb/cdc_ncm.c
@@ -457,10 +457,10 @@ static void cdc_ncm_update_rxtx_max(struct usbnet *dev, u32 new_rx, u32 new_tx)
 			dev_kfree_skb_any(ctx->tx_curr_skb);
 			ctx->tx_curr_skb = NULL;
 		}
-		ctx->tx_max = val;
+		WRITE_ONCE(ctx->tx_max, val);
 		netif_tx_unlock_bh(dev->net);
 	} else {
-		ctx->tx_max = val;
+		WRITE_ONCE(ctx->tx_max, val);
 	}
 
 	dev->hard_mtu = ctx->tx_max;
@@ -1242,8 +1242,10 @@ cdc_ncm_fill_tx_frame(struct usbnet *dev, struct sk_buff *skb, __le32 sign)
 
 	/* allocate a new OUT skb */
 	if (!skb_out) {
+		u32 tx_max = READ_ONCE(ctx->tx_max);
+
 		if (ctx->tx_low_mem_val == 0) {
-			ctx->tx_curr_size = ctx->tx_max;
+			ctx->tx_curr_size = tx_max;
 			skb_out = alloc_skb(ctx->tx_curr_size, GFP_ATOMIC);
 			/* If the memory allocation fails we will wait longer
 			 * each time before attempting another full size
@@ -1252,7 +1254,8 @@ cdc_ncm_fill_tx_frame(struct usbnet *dev, struct sk_buff *skb, __le32 sign)
 			 */
 			if (skb_out == NULL) {
 				/* If even the smallest allocation fails, abort. */
-				if (ctx->tx_curr_size == USB_CDC_NCM_NTB_MIN_OUT_SIZE)
+				if (ctx->tx_curr_size <=
+				    USB_CDC_NCM_NTB_MIN_OUT_SIZE)
 					goto alloc_failed;
 				ctx->tx_low_mem_max_cnt = min(ctx->tx_low_mem_max_cnt + 1,
 							      (unsigned)CDC_NCM_LOW_MEM_MAX_CNT);
@@ -1269,6 +1272,10 @@ cdc_ncm_fill_tx_frame(struct usbnet *dev, struct sk_buff *skb, __le32 sign)
 					(u32)USB_CDC_NCM_NTB_MIN_OUT_SIZE);
 			else
 				ctx->tx_curr_size = USB_CDC_NCM_NTB_MIN_OUT_SIZE;
+			ctx->tx_curr_size = min(ctx->tx_curr_size, tx_max);
+			if (ctx->tx_curr_size < tx_max &&
+			    ctx->tx_curr_size % dev->maxpacket == 0)
+				ctx->tx_curr_size++;
 			skb_out = alloc_skb(ctx->tx_curr_size, GFP_ATOMIC);
 
 			/* No allocation possible so we will abort */

base-commit: f9586e5537ad77b981cc3d4647fe3de68c49c69c
-- 
2.98.0.rc2.307.g244b56dba8-goog

