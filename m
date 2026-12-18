Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622957;
	b=zsSvYM0Oj7lsnpk+wgvIEMkzjGCG7M1yhjt5oPk5gKbf17SHEG99V3BKZDeSLNPpcT2n
	 rUA+l70M0G0NaUjhs9amt2uHBq+lN231UzlejIdICa8Hw4RpHtopOHD65Xin1zY8CT9Jy
	 ddpq3aXzSurg7YwqRcBFoCrzi204v5vBfcFNZwGK+4qI0nl9GRK9FJYTm3rBNeYhp4urL
	 S4DvaAjbJw7urinIpBLAKLroiUC859yk6hsuK8UoJoV+OSwgVxkXxuhiszYuoG+7QV/P2
	 7dd+1bvVXgn/937N3zR23ZCg29KhmxBYPLYPII8qd4lN6sEz1WqxD0J/3chkR+7/gFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622957;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7M9bJQjIni9lMzk3LJ8uIdHkYomh2a+DScFRchKRFeQ=;
	b=ZNnt8Toxy0m1LyXh8O2pELwwF6HbJ/yoUnKesMLcvBqf/Bco8HQpzEP+A9OtFdzoBDM1
	 Zk5AalXo98xpeRgkROTvMWZMJERvoyD6atKX+0HB9XvkfaajGoteRBt8helettPK/PrPN
	 NfsS8a1diztz0uB7hIFQqbQBgRLTPqCHujw6tJWeb+kBu+4igKikzcR5AqPuNxfn2fgZK
	 Nkee8ybXAcm8sCkLUYpdFnMOz2k2Wvtt9sXaJDt5xjYXvPL7GPOByZDq4E7DYN+xhQCvL
	 tuIyEX44EhMmEGN1GvJiw+O7Xucw9PUf+zQxQnFZbTSjvgHNtDKfiLGuS0hnaebVUvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Im3RoE2q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC8E606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 19:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Im3RoE2q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20BE01F000D9;
	Fri, 18 Dec 2026 19:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622957;
	bh=7M9bJQjIni9lMzk3LJ8uIdHkYomh2a+DScFRchKRFeQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Im3RoE2q71vaTGCV2U9t8RAsZAwWqI0xqdTeY/VFDU/wFgNy68hUGxhl0005HBkVD
	 hNydQT3tTdyt8E3iOZAKGbUkiVD8ojCrX7jtLwkWvBQvfuQg0TwuZlT3M3kV8mXjc2
	 BQcThpGBbrBPtawTKMCYehZzE23kfrzF0grHJzgFthsTGj1PmMRc9HULew4TDdkwoV
	 e4Q9PJslfj7sM3XcMkfqoWvzwrpB6prW6v3yNynthMLc3oRiHO2uur56av/FMW37T4
	 066QygVquCjR9T883aBT3in9lNxws0zP6mw9GNW7+WmQH7Odrv2PEJeaJEiV/8jeBh
	 czZQjYPme9mlA==
Message-ID: <sashiko-outbox-278559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net: usb: lan78xx: reject RX frames shorter than
 an ethernet header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xiang Mei" <xmei5@asu.edu>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218193514.1371508-1-xmei5@asu.edu>
References: <20261218193514.1371508-1-xmei5@asu.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:42:36 +0000

> lan78xx_rx() splits one URB into frames and rejects a frame shorter than
> the FCS, but never checks that it can also hold an ethernet header.  A
> device reporting ETH_FCS_LEN <=3D size < ETH_HLEN + ETH_FCS_LEN yields
> frame_len =3D 0..13, and eth_type_trans() then reads a full 14-byte header
> out of that skb: eth_skb_pull_mac() takes its ethhdr pointer before the
> pull, which skb_pull_inline() refuses.  The head comes from
> net_hotdata.skb_small_head_cache, so the bytes past the frame are
> uninitialised slab memory inside the object - an in-bounds read KASAN
> cannot see.  They reach userspace as sockaddr_ll.sll_addr and
> sll_protocol, eight bytes per frame to any AF_PACKET listener, and the USB
> core probes VID 0x0424/PID 0x7801 with no capability check.
>=20
> Reject the frame, as usbnet's own rx_process() does for the drivers that
> use it; no conforming device emits one this short.
>=20
> A 420 s run with a crafted gadget leaked 66266 distinct kernel addresses,
> including kallsyms-resolvable pointers:
>=20
>   [!] KERNEL ADDRESS LEAKED to userspace: 0xffffffff8bf0c340
>   [!] KERNEL ADDRESS LEAKED to userspace: 0xffff888020b63200
>         kallsyms: shmem_file_operations+0
>         kallsyms: ext4_file_vm_ops+0
>=20
> With the patch the same reproducer leaks nothing.
>=20
> Cc: stable@vger.kernel.org
> Fixes: ec4c7e12396b ("lan78xx: Introduce NAPI polling support")
> Reported-by: co+aeef9ea503bbb0ee@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218193514.1371=
508-1-xmei5@asu.edu?part=3D1
