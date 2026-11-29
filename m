Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959383;
	b=f+YqnG9Uz6BeAb+K/Yz9Wzy56Xw8d7bfqpJeNPicMNggT0Eji46a7FlyrcxfwsCMzFgd
	 k9pSqJmAQAeTFaI62aiIm1lU9qE97lB/CJfglX7hp4PSNNZj61Z5dIK14GpvjlpvJWFwx
	 46nsGlTJbTEr1A8+mha5NSUb/shY8t43eLsjYfDI/atEHCDHbwLbPs5XNdy12G32NO8rs
	 8fVwGXxQ9TOOTfE59g9dn2pXIncH5JX4ZgZ2F3Vmv3LDrF85wUCkdIBTTUAIKr3j0d3JT
	 WOmuE4xQYQjyRAQwbS3UpfrArH2LjgWzHFdazdULU2esxiyRiAavFPvZ1csdJAtXluA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ntRju/A0mtG+CmTMkbEWLbvE1mRA1viJTCN+dex924I=;
	b=Gw485fZQw1buDmMhvdsnhd87Z27EaqSzWKWBhDPn/En6mnmbsHIsbR4UCGNLW0JTMdUh
	 hZU3guPe4M+/LgZbv4e5NuZeuUC8lDJX1UdHR4ikaLWLwII6v+FTRfV0U/FXKm6//Z0TV
	 ZmcxmTLXcWp26smZHWj+fwsBykYel4Uq36ngqVEUUSdZLA1AQl0xy3NKjGyxZJWQqOQn9
	 mZPLBSbNwq1pny29tKhASBELFG2TCQE7ljvHTqUCbmHVkl3R4yPzo4OE3fB6ikbEUbh9V
	 7fuw+U5osw0GTQOM9G7re6AwD/wzpkjv4gfAWIAU+NxMuv+rbupxIMQK/nLjFETCJpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZHT85tf;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD00606A325
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 13:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD00606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZHT85tf
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so1659207a12.2
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 05:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959382; x=1796564182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntRju/A0mtG+CmTMkbEWLbvE1mRA1viJTCN+dex924I=;
        b=CZHT85tfyzATb2D1z/hdheiEdUw6QezpmxwEWzQ4irHxChF9etK6x/QBKJVBL7OIbR
         29ypoGHN1FZINQX8ojOITT8O98wK7eH2+ioAZJTruk9R4DEoPmk3FicylH/j9VK544z3
         3nu9B/dDLDR7CGoMKkxntyMU+ef8DqE+TCJVfsEZtUbJZW0pBZr2460dXcaAb7QomKSJ
         oj/PEU7+XW++ZSsfYnQvm2BknzcDc/7C4kycEeu7+dXFhEIbvzNG+mL1UgpZMxIgTykS
         EJG9Tb6XOhf1182d2GueK5LJgE2PmejajHNrT9z6qhsIp7pNSRklL9U7TadnzVzcWJsU
         gPNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959382; x=1796564182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ntRju/A0mtG+CmTMkbEWLbvE1mRA1viJTCN+dex924I=;
        b=ehHU1vbxP3yG/uobi7a06Pl5fU9rakBp8Bif2XjTOfBIbDw7CBEftIb7UdNVkqjZih
         EYVVxiIgNMc6ceKt0Dokyht6nUQS6gz2XU2wZHPBiS9tRBCg9YpdwR/9nEIMJcx6RcXO
         IcaI9v6mOZ+K0Sd2ZdShI+IpBfkFAYlYs33gtddixBIpQ7aJx0/QO4Wb1TapYk8Q78Pf
         fZSZN+m+ax7hDn3gv7h1nGtM5v1DX3C+ZpSZ4Ma1c3qd6lVm82HNBKwvtDotd3hmeTt3
         yxH+BoXe7v8pfyUMqeaNCdAwDYMqQJ67vvmn4uQP4bBde81yb0nhAmZcvzk7mmWqIB5A
         8ZsA==
X-Forwarded-Encrypted: i=1; AL+hErEU7A9q6nT9rBdgP4UuaOzFXBzlFNimCdlY74l1chPMwXOMXPJtkfpw7WRJyUBWuJ2IKHt01rYahwY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9igatyjwP5R3hY0w6/T1vlWFWsz8unC7E79ym04BGQVfBs4fMU
	xL/sxWhwM1XiB/8XMz6zvgThskR9fgNDaARK1sgPC+SBeomjSsYthFtIFfk4UiIEpKc=
X-Gm-Gg: AZFdTZdv1wc80TQzW6+mTPDONPzFr6Jo0yJiobU4iIEO9txMun2H9phnDPz5I4RinFy
	8kW4rUtM7ZNar77UuKvrfiiRZlIB9x57T48FsNBa0bMrQKepTjxgs79zLDK59dohfMDORlsLlzd
	6/y0QiyDtAM8gSz8d7XxfMLYvagUXV0X74M/ynETNTXY2OzI6C00+v89/SiEHHbi2dVHVlYIElq
	gg+pm7lBDf9O69sIOw0W2f1j0mcC07gLaa17prISazUyWch7a9THZgI5yTOK/I2JwbjI4hMPEhI
	YS/V9a/vVT1AVQvEjHzGdQ8Kbs3Y3aAC1aXli0wfDZGH4r12+9ZU51dZdfgj7YbKhB0YGGgTElr
	/U2nmflFnobwFBelRUxX8/TMSXDrxR2qPLjcw0I1rePdsmRDGNZ8bsXxt0rsztnzfcq4YrIB3VD
	S9njO9w9nT5o3SGF6Ev2ODd3Y7mFbNcOlDRtNy3f6ZkiiT7h4++TaVLFfADFKybMWCiN5Crv4dP
	aifquy8TE5V7bwpEa23mf0qq+s3fHBfgF1NiIUSWEcAzashgWgGokh8OU2H3UFvtglgwmQ6P+WQ
	m3NYfjtrvNdk5Ba2Lc6AUrzJTfZPswj/+dKp327CrpkshfjURuF0OTYAmV9bXVy7ptykaQcbDRg
	JPE/nmjDZVtbUmo/K75HWuEl7P8JXXAWr2v7VTm0ptlJuI2Qrq3vc34a9aA==
X-Received: by 2002:a17:90a:e7d0:b0:3ab:5832:72af with SMTP id 98e67ed59e1d1-3b41c9cfc12mr26868565a91.32.1795959382357;
        Sun, 29 Nov 2026 05:36:22 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b53479b149sm13827947a91.6.2026.11.29.05.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:36:21 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] usb: gadget: f_ncm: check pending NTB tailroom before appending
Date: Sun, 29 Nov 2026 22:36:09 +0900
Message-Id: <20261129133609.403044-2-dreams200260@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129133609.403044-1-dreams200260@gmail.com>
References: <20261129133609.403044-1-dreams200260@gmail.com>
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

The host can send SET_NTB_INPUT_SIZE at any time; ncm_ep0out_complete()
only updates ncm->port.fixed_in_len. ncm_wrap_ntb() reads that value
for every datagram as max_size and uses it both to allocate a new NTB
(alloc_skb(max_size)) and to decide whether the next datagram still
fits in the pending one:

	if (ncm->skb_tx_data
	    && (ncm->ndp_dgram_count >= TX_MAX_NUM_DPE
	    || (ncm->skb_tx_data->len +
	    div + rem + skb->len +
	    ncm->skb_tx_ndp->len + ndp_align + (2 * dgram_idx_len))
	    > max_size)) {

If the host raises the input size while an NTB is pending, the pending
skb was allocated for the old, smaller size, but datagrams keep being
appended against the new limit until skb_put() runs past the end of
the buffer.

Reproduced (dummy_hcd): the host toggles
SET_NTB_INPUT_SIZE between 2048 and 16384 while two threads on the
gadget send 1514-byte frames on usb0:

[   33.988468][ T9607] skbuff: skb_over_panic: text:ffffffff87d15a83 len:4558 put:1514 head:ffff888021a38000 data:ffff888021a38000 tail:0x11ce end:0xec0 dev:usb0
[   33.989351][ T9607] ------------[ cut here ]------------
[   33.989358][ T9607] kernel BUG at net/core/skbuff.c:215!
[   33.989378][ T9607] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
[   33.996242][ T9607] CPU: 1 UID: 0 PID: 9607 Comm: r Not tainted 7.4.0-rc3-g666539eecdf4 #1 PREEMPT(full) 
[   33.998336][ T9607] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   34.000313][ T9607] RIP: 0010:skb_panic+0x157/0x1d0
[   34.001427][ T9607] Code: b6 04 01 84 c0 74 04 3c 03 7e 21 41 56 8b 4b 70 45 89 e8 48 c7 c7 e0 0f 43 8d 41 57 56 48 89 ee 52 4c 89 e2 e8 8a e5 07 f8 90 <0f> 0b 4c 89 4c 24 10 48 89 54 24 08 48 89 34 24 e8 74 f5 a1 f8 4c
[   34.005618][ T9607] RSP: 0018:ffffc900045f7510 EFLAGS: 00010086
[   34.006953][ T9607] RAX: 000000000000008a RBX: ffff88802460d680 RCX: 0000000000000202
[   34.008624][ T9607] RDX: 0000000000000000 RSI: ffffffff81a10b90 RDI: 0000000000000005
[   34.010153][ T9607] RBP: ffffffff8d433400 R08: ffffffff81a092f1 R09: 0000000000000000
[   34.011678][ T9607] R10: ffffc900045f72e7 R11: 0000000000000000 R12: ffffffff87d15a83
[   34.013211][ T9607] R13: 00000000000005ea R14: ffff8880489a4120 R15: 0000000000000ec0
[   34.014739][ T9607] FS:  00007f4ab88fe640(0000) GS:ffff8880e9493000(0000) knlGS:0000000000000000
[   34.016429][ T9607] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[   34.017699][ T9607] CR2: 00007f4ab88fdb98 CR3: 000000004818d000 CR4: 0000000000350ef0
[   34.019223][ T9607] Call Trace:
[   34.019869][ T9607]  <TASK>
[   34.020440][ T9607]  ? ncm_wrap_ntb+0x5d3/0x11a0
[   34.021374][ T9607]  skb_put+0x174/0x1b0
[   34.022189][ T9607]  ncm_wrap_ntb+0x5d3/0x11a0
[   34.023099][ T9607]  eth_start_xmit+0x3ac/0x1390
[   34.024049][ T9607]  dev_hard_start_xmit+0x17f/0x790
[   34.024807][ T9607]  sch_direct_xmit+0x1c6/0xe60
[   34.025503][ T9607]  ? __pfx_sch_direct_xmit+0x10/0x10
[   34.026276][ T9607]  ? lock_acquire+0x1bf/0x370
[   34.026961][ T9607]  ? do_raw_spin_lock+0x12b/0x270
[   34.027703][ T9607]  ? __pfx_do_raw_spin_lock+0x10/0x10
[   34.028483][ T9607]  __dev_queue_xmit+0x3685/0x41d0
[   34.029219][ T9607]  ? __pfx___dev_queue_xmit+0x10/0x10
[   34.029999][ T9607]  ? __might_fault+0xe0/0x190
[   34.030684][ T9607]  ? _copy_from_iter+0x14b/0x1740
[   34.031417][ T9607]  ? __pfx__copy_from_iter+0x10/0x10
[   34.032200][ T9607]  ? __sanitizer_cov_trace_switch+0x54/0x90
[   34.033070][ T9607]  ? packet_parse_headers+0x278/0x840
[   34.033857][ T9607]  ? __pfx_packet_parse_headers+0x10/0x10
[   34.034689][ T9607]  packet_xmit+0x24f/0x370
[   34.035341][ T9607]  packet_sendmsg+0x3059/0x4d10
[   34.036058][ T9607]  ? aa_sk_perm+0x367/0xb90
[   34.036732][ T9607]  ? __sanitizer_cov_trace_switch+0x54/0x90
[   34.037587][ T9607]  ? __pfx_aa_sk_perm+0x10/0x10
[   34.038301][ T9607]  ? tomoyo_socket_sendmsg_permission+0x13b/0x3a0
[   34.039199][ T9607]  ? __pfx_packet_sendmsg+0x10/0x10
[   34.039711][ T9607]  ? aa_sock_msg_perm+0x122/0x200
[   34.040202][ T9607]  ? apparmor_socket_sendmsg+0x161/0x280
[   34.040753][ T9607]  ? __pfx_packet_sendmsg+0x10/0x10
[   34.041258][ T9607]  __sys_sendto+0x4cf/0x520
[   34.041705][ T9607]  ? __pfx___sys_sendto+0x10/0x10
[   34.042197][ T9607]  ? __fput+0x67c/0xb50
[   34.042607][ T9607]  ? fput_close_sync+0x114/0x210
[   34.043096][ T9607]  ? __pfx_fput_close_sync+0x10/0x10
[   34.043610][ T9607]  ? dnotify_flush+0x79/0x4c0
[   34.044074][ T9607]  __x64_sys_sendto+0xe0/0x1c0
[   34.044539][ T9607]  ? lockdep_hardirqs_on+0x7d/0x110
[   34.045051][ T9607]  do_syscall_64+0x132/0x7c0
[   34.045511][ T9607]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
[   34.046087][ T9607] RIP: 0033:0x450bf6
[   34.046468][ T9607] Code: 9c 02 00 44 8b 4c 24 2c 4c 8b 44 24 20 41 89 c4 44 8b 54 24 28 48 8b 54 24 18 b8 2c 00 00 00 48 8b 74 24 10 8b 7c 24 08 0f 05 <48> 3d 00 f0 ff ff 77 3a 44 89 e7 48 89 44 24 08 e8 75 9c 02 00 48
[   34.048328][ T9607] RSP: 002b:00007f4ab88fdb60 EFLAGS: 00000293 ORIG_RAX: 000000000000002c
[   34.049130][ T9607] RAX: ffffffffffffffda RBX: 0000000000000004 RCX: 0000000000450bf6
[   34.049900][ T9607] RDX: 00000000000005ea RSI: 00007f4ab88fdbc0 RDI: 0000000000000004
[   34.050656][ T9607] RBP: 00007f4ab88fdba0 R08: 00007f4ab88fdba0 R09: 0000000000000014
[   34.051420][ T9607] R10: 0000000000000000 R11: 0000000000000293 R12: 0000000000000000
[   34.052180][ T9607] R13: 0000000000000010 R14: 0000000000416740 R15: 00007f4ab80fe000
[   34.052942][ T9607]  </TASK>
[   34.053236][ T9607] Modules linked in:
[   34.053612][ T9607] ---[ end trace 0000000000000000 ]---

Send the pending NTB first when the datagram, its NDP entry and padding
do not fit in the tailroom left in the pending skb.

Fixes: 6d3865f9d41f ("usb: gadget: NCM: Add transmit multi-frame.")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/usb/gadget/function/f_ncm.c |   21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/gadget/function/f_ncm.c b/drivers/usb/gadget/function/f_ncm.c
--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -1039,15 +1039,18 @@ static struct sk_buff *ncm_wrap_ntb(stru
 		 * ready for new data.
 		 * NOTE: Assume maximum align for speed of calculation.
 		 */
-		if (ncm->skb_tx_data
-		    && (ncm->ndp_dgram_count >= TX_MAX_NUM_DPE
-		    || (ncm->skb_tx_data->len +
-		    div + rem + skb->len +
-		    ncm->skb_tx_ndp->len + ndp_align + (2 * dgram_idx_len))
-		    > max_size)) {
-			skb2 = package_for_tx(ncm);
-			if (!skb2)
-				goto err;
+		if (ncm->skb_tx_data) {
+			int needed = div + rem + skb->len +
+				     ncm->skb_tx_ndp->len + ndp_align +
+				     (2 * dgram_idx_len);
+
+			if (ncm->ndp_dgram_count >= TX_MAX_NUM_DPE ||
+			    ncm->skb_tx_data->len + needed > max_size ||
+			    skb_tailroom(ncm->skb_tx_data) < needed) {
+				skb2 = package_for_tx(ncm);
+				if (!skb2)
+					goto err;
+			}
 		}
 
 		if (!ncm->skb_tx_data) {
