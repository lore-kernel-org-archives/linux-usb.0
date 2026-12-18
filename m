Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578606;
	b=KogwTrWmpy+UBYvYzgvtDKm2KGh22XXOhMCj/kvZw9nOJgp9sTvogZMFQ4OGa6cLBuvY
	 fBKCNyktYW1Dy9hxI6HiYeN+IrSdLuIthEon17gvpg1oEXohFUtSfHet9x8y19OWmegow
	 MnDgF9M2pge0UuW+Hpx/OqlLgZZcq9FNKnxybcFOew+2QSfAAVCDvO6zEtwVcNrpYPFyH
	 clyxEgjvQKB9IL8F9eSMqptGIO8iKaTfvcVUSpJDhJxE+YYZACMorLydHs4dzRrEnsDrR
	 wwE0u8HlQngUBigF4sQTRDyJMZEEPo6+w6UpUelgaczjl4DRvL8PqCIPJA56NCL1QaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aEHUamPvdgH8bou5Hk2c2Crlv9yqymkiBzy4phiYNqk=;
	b=v9mazd/Rbm50Kwn24Ezri4oxI0f/W6JKGJyCxk3QRXpS5unk3wXXyuY5ZRF7kDg9pFel
	 Uuax7veCFGAghiUVo+ucl3JBeyXKROamPtSFmcR+cF7IezQpo5qku5whuzMRYL2JKU+kV
	 etg6HZWf+DMzJpbiS9pbSlNMgS34nmYtyefX2pTnCxFLERggBCiLADj+jIYjZm7tQ9zCF
	 8cpUH0Mpf9OCbwmyN/W+v8IukEWUE48WMLWER7q32KOoO2W18rxbD2gfKtim32++saxf5
	 ZZfh+5mt7Uo39GF6EJGs8E3ekOqcMP47WO8U2v9k/mUA9ngmzSxMP/uJzwpTvwi2fDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPOBs8Kf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C5A606A33F
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 07:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPOBs8Kf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 053421F000DB;
	Fri, 18 Dec 2026 07:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578606;
	bh=aEHUamPvdgH8bou5Hk2c2Crlv9yqymkiBzy4phiYNqk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OPOBs8KfbN5X0z7cguDccxfwhaWUwh4SVv73A1Ld3toFwL5vBr0cliJJbMtJju9ph
	 l8OGSbOE4iGXNodZgX6UauzsoJeb34FTUuWth6Jzd22ZrfxDf2b6MU15wxDqfdlrLO
	 j8ecrdqpDcPBkn6sOWBlpqs40Nmz6Yf7H/oiZOZI3jRQI3sm+Pxi4jPoW2OzPpCHhX
	 tdXZdQC77KtH7Lrj0oAk5drHZrfyyml4PDcrvYdGRdEh6Lf3EQU7dUovZIxVU3XIX8
	 NWQx14LdIL/BshN37JSFfrWMBdP5m/OwSk39U0dUWos75WdThA1O4LgRLp/Rd81E3t
	 Dt86cvWiVUN8w==
Message-ID: <sashiko-outbox-276899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: usb: lan78xx: reject RX frames shorter than an
 ethernet header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xiang Mei" <xmei5@asu.edu>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218071613.496639-1-xmei5@asu.edu>
References: <20261218071613.496639-1-xmei5@asu.edu>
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
Date: Fri, 18 Dec 2026 07:23:25 +0000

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
> Fixes: 55d7de9de6c3 ("Microchip's LAN7800 family USB 2/3 to 10/100/1000 E=
thernet device driver")
> Reported-by: co+aeef9ea503bbb0ee@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218071613.4966=
39-1-xmei5@asu.edu?part=3D1
