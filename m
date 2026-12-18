Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622519;
	b=obC+R+pHfeiU3RWQ+YZgO3QNK5b9qMtVfpEFFv/eihyT3Vbi70eQ/V7n/FV9s9GtaHPm
	 BWHE23acLzpqgAmr0EO+izzPE0W/o6wtidBPbJXjQk72KzQIkB3rwazYZInnb9yswDw/u
	 C2JzHt5Hn9nInvmvzXhV00b/XerHZjIpt7OIgY4KFPgtQWP09ZbypM03i1lg5+l6tITIp
	 xdL+iKRb6WPbno5FWn9zWyCE2uR9yjrRCtbHb9dxcaRQZbrVzffaIqaDf3MFtr9cL74oT
	 v3+uxCM31mVVbUrY1JnLrJ33cWtlCfFrB91De3z2In9NqloqhTJy+fvT7nklmIBg/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jSMpC4nT1771QLd5jQ2XYCb+g1HACFOCHu1jVbAOGRQ=;
	b=CLGyLFkbt9UXppvlEf/oTMLAKB/xHSoWvNuaTwmqm2fYk772fwJOYoO0Foqe0Yo6DDFn
	 LTPuuySIr1JxtJD74TWH3HCVr5Jxniap61fBFZwX+QxsBiHLoCTWe7JqjpIIcNZVWmcY7
	 OHZMiqnkL7ntVtM48r0e7F1rDlpTD4LudTtydsilBe4wy0iQ+vfhV0q7yzJpCVe9G6/HO
	 uLk5N8UvjJsqUCT/axmePm/vceqEfuK6pHsBe2VMsdj0u7j7Ic36N+b/BLUFlYLmN8OIy
	 b8sdC3+6BSEvLurQwxzifxUDBVQicCPj5uveUisV1jPQOR9oQ9mor8ifLHx98/mL1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=eF5VB7nl;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241C0606A333
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 19:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 241C0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=eF5VB7nl
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso3316020eec.1
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 11:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797622518; x=1798227318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jSMpC4nT1771QLd5jQ2XYCb+g1HACFOCHu1jVbAOGRQ=;
        b=eF5VB7nlqNMFctRg4+Kj95EFRWuPZnS5GHl8OK9DaU0ALrcpkWtQ91CaUKGVjJw/4U
         Nx+6vg9z4BpSW2lG3B6Rop9FK1VISz+VluSNV9w7ZXqdPBd0E/7spcRcEhvahqqEmB7+
         Q+rrtabVFso7Vzl1Fq2QI9YYTlxtSt9Hm9MNbf8VfWkUdJgXARbzG+/c/tvEo5ZSkZCE
         h4OSeKMl4WhwApAloAQdHsuGGjuF+YM9M0wIy0tU5eQ6rS+6XESUdZnHyLrazeMFuTLj
         dq7SJ86YiT3cCGdgtRJwWQHGHnM7bR8OvnvX21fF93xWaVL3FxfE573L1rcbDZeGcs3e
         0Uug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622518; x=1798227318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jSMpC4nT1771QLd5jQ2XYCb+g1HACFOCHu1jVbAOGRQ=;
        b=yHcjogBn/5VmYg1B5UVOo5eJjcxCu5nhZxyOzlvVjK0o2mRMrsrzebzXKSbJKa4dVr
         6JUynKvyfcgO2SwbWZG42HYF4KpGlK4i0C9ZBhan/PlOV+C9Dx1FJGvYBgX4xZwZvNWk
         OLlFpSplALF5ZyS1fjPbuPaY9h7e/8BGhlL6TEsXO9sA+sV5Q02ULLt1KRboqR1jjD7h
         VOXFWBE0Nv0E/6/MC8vyhJVbaAUoMoHNDUVvk1l3e5c82bwLAtrF+TMu6+AWj2xO7yfN
         YZlckGcSNUTmDREmdpAnytTb19lU8EZVbx3Mhdf8YSJZysYS3NRADBp6RrqZjrYr/MbG
         emcg==
X-Forwarded-Encrypted: i=1; AL+hErGlLAf9dym3g5KuNDsahei+zK8S2/LVDXBPI7nFfBSEmY8sJBkkbYZGZv6pQgh7YQI1jKY9/6l9HBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHag2W7OdqJRpEnuX/jiS92FXLLwEs3DScKrhs9X/NuLlcO1xUx
	bhAvCl1Wc0ECvGYQ1egsAL/+o26cJZ8V8U6WfU2hxZdeozC5a7yUvhJkHP9/AFV9dg==
X-Gm-Gg: AZFdTZdgcznfcFdaSqa96kJ0FqaicEfS2wE4AFIDzjw+TAvlAQsVIf1tcoVFSqdFMlb
	Hn7GfMr7q8XAafm4RIB91ULZtNti+ijoWxSaPN7XGU42eTRIWOTzS+xFvpE03dZW1ytXbk0MPYk
	wReB80zZuBxunUqpR+jyre/5uIoaa69eqtpG2TXuHui46mV0YSaLxZHDHFeRDp2uyo2ZlRNabVX
	5HgqFNWbEAXgkOuZsVC7pLXte6KjlVAYVeCMRzqW4RvxypqU5S+gT/wQm9GpQpBxxTeoUZjdDow
	GxFhUplxPHaQ5Mb5C97HV9x4CiYe1hTI7HIg3Zhmclq8e7f1YaXfl3fRVWbl+4PwusMkyVW9FOk
	PFc1C4KKd7nKhVOAbpl4KXPY480G34DSX/zFaZHlCNqKQuZnKaegYAnU3t3UfzHkWAvh8I+LOEb
	aWYlQp+8/doaJITe7r/8LLoCE4ckZC7qp0WZGQWCcGBxkk6gMoMYev37L3WjFPCIJWRh1nSXxbB
	WzyiM8qCqkNzJvoZ47WLc1H7+ON7djOPsDOT0vpyjtVaHqgTvn7Mwy9sdPQrEdVDePV+HdCM1Dr
	0ZfY9vR0hDYRj6kTQrdLKpd6wvwKLl9lfG4u+n2+6b4Ed1JeCJaIzneXC3IMc5t3kL9gETc2OSC
	DaSNeYZ4tX14=
X-Received: by 2002:a05:693c:2d97:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38a7221518emr8253068eec.1.1797622518010;
        Fri, 18 Dec 2026 11:35:18 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm28542986c88.1.2026.12.18.11.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:35:17 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Thangaraj Samynathan <Thangaraj.S@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+aeef9ea503bbb0ee@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: usb: lan78xx: reject RX frames shorter than an ethernet header
Date: Fri, 18 Dec 2026 12:35:14 -0700
Message-ID: <20261218193514.1371508-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

lan78xx_rx() splits one URB into frames and rejects a frame shorter than
the FCS, but never checks that it can also hold an ethernet header.  A
device reporting ETH_FCS_LEN <= size < ETH_HLEN + ETH_FCS_LEN yields
frame_len = 0..13, and eth_type_trans() then reads a full 14-byte header
out of that skb: eth_skb_pull_mac() takes its ethhdr pointer before the
pull, which skb_pull_inline() refuses.  The head comes from
net_hotdata.skb_small_head_cache, so the bytes past the frame are
uninitialised slab memory inside the object - an in-bounds read KASAN
cannot see.  They reach userspace as sockaddr_ll.sll_addr and
sll_protocol, eight bytes per frame to any AF_PACKET listener, and the USB
core probes VID 0x0424/PID 0x7801 with no capability check.

Reject the frame, as usbnet's own rx_process() does for the drivers that
use it; no conforming device emits one this short.

A 420 s run with a crafted gadget leaked 66266 distinct kernel addresses,
including kallsyms-resolvable pointers:

  [!] KERNEL ADDRESS LEAKED to userspace: 0xffffffff8bf0c340
  [!] KERNEL ADDRESS LEAKED to userspace: 0xffff888020b63200
        kallsyms: shmem_file_operations+0
        kallsyms: ext4_file_vm_ops+0

With the patch the same reproducer leaks nothing.

Cc: stable@vger.kernel.org
Fixes: ec4c7e12396b ("lan78xx: Introduce NAPI polling support")
Reported-by: co+aeef9ea503bbb0ee@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
v2: Correct the Fixes tag; no code change 

 drivers/net/usb/lan78xx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
index f7126d802b4b..18284d487006 100644
--- a/drivers/net/usb/lan78xx.c
+++ b/drivers/net/usb/lan78xx.c
@@ -3962,7 +3962,7 @@ static int lan78xx_rx(struct lan78xx_net *dev, struct sk_buff *skb,
 			u32 frame_len;
 			struct sk_buff *skb2;
 
-			if (unlikely(size < ETH_FCS_LEN)) {
+			if (unlikely(size < ETH_HLEN + ETH_FCS_LEN)) {
 				netif_dbg(dev, rx_err, dev->net,
 					  "size err rx_cmd_a=0x%08x\n",
 					  rx_cmd_a);
-- 
2.43.0

