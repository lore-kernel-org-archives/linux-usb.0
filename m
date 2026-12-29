Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563718;
	b=qPh5sV0AuLiprUYjAvEUIWTRp2zHmz/oDcEJ+7JUFu+sV1KY3HWErckOefqmG30CSp/n
	 /aP8Mmr5gZ81yXGSWiUgAEYceRDszS27uUE5H1CeY3xl3tJyV8VjDhfMstFs+bB7433wY
	 968+kglLNSybn8UBT4FTOAa21+2dk24TATHeZWupdyzLfKRIR2x0451+rYJUjofKBCnKP
	 qfq6wpUHxdHjiwirfLGnleG5GqcQWAEGGe+OkxuWvH6EsQJIOIgUXjvHM5oVzry0tWPEZ
	 9YOmFu9/hzX8Q1NLbCiD/gXMBkjvoQ9gpvUThVvAsVDA9lYv684JLiesmRJucuwJgUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=egk6T8ZN1teI2amISOUi80QQatMFgxXrskvIEq6Ah5E=;
	b=eLhDURmiFLc//RD/6Vub236qcdgniIpydRBP82NXzTvv66oQRoYuLgwuMegM1/H2y0hW
	 rNp0f4tPRUY6hcTn9DranFgbgbY2CUNTfGK8dGHgdqZWKL6hhFya1I7DuViJePxzr24n/
	 1H5/G2grckRupm6Y8/kyoPunXw3Ag/aiAjhPiOpCrRtk/OrPyiayljS9WXcG2q2l/7p37
	 ZBhK7XU8m8JaLaNRkJOZ9/6keQC7LZ0zCgC3fejTl9YZB2f0wCgftw8yzsvT6BGLGlmgg
	 nw3KddmHXVF6xK0I2dj3u3rzuUkXv1pyXU4JxEBLrCQ6hRJol8t4ylwsfFdI3Y/giug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovWRgsVq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B621C606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 17:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovWRgsVq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38EA61F000DA;
	Tue, 29 Dec 2026 17:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563718;
	bh=egk6T8ZN1teI2amISOUi80QQatMFgxXrskvIEq6Ah5E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ovWRgsVqErRcHyDn53JRNKPHSBgG9U5R+UWuSK9azqyUXp6QikwIWxZrd+eilWsPS
	 irZ80QD7GtmhdQUh38vVAyjoGjPbmB5Lezj9441pQFgsDPw7sGMGdeRHsi/phBzlob
	 +vyi7CyGlcyJmzbWjSNHzq265+zEitCo0xMOcnwCpWrS0Sv3SMjzrlNT6VLQnpS3YE
	 dpSHuBSkT1fcoO3kgBKC+I7JNd7yEbUrRIgplbNNnZGg0QTx2cyGUpNCuR0ECwMmre
	 ZD5FjlM33jQ2CqSbNdJsotT/YnoRVAEZ0Pb/4dXfLVgeamXfFAVxDOBxt422DkOrMj
	 H4fQ7ZjHXeqMg==
Message-ID: <sashiko-outbox-291865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y] net: usb: ipheth: fix carrier_work UAF on
 disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: liu1298662399@gmail.com
Cc: linux-usb@vger.kernel.org
In-Reply-To: <nh-34c4c517-9b38-4700-b8a7-8d6c1a65c5d9@google.com>
References: <nh-34c4c517-9b38-4700-b8a7-8d6c1a65c5d9@google.com>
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
Date: Tue, 29 Dec 2026 17:01:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: usb: ipheth: Fixes trailer wrapped across two lines
--

commit 8c69b45421c683c837a96f04819119cccef19acc
Author: Doruk Tan Ozturk <doruk@0sec.ai>

> net: usb: ipheth: fix carrier_work UAF on disconnect
>
> [ Upstream commit fde39b8a521780391fb4e5bda2c0aa4928947f12 ]
>
> ipheth_sndbulk_callback() re-arms the carrier-check work on any
> non-zero URB status:
>
>         else
>                 schedule_delayed_work(&dev->carrier_work, 0);
>
> Nothing ties that to the interface being up, so the work can be armed
> again after ipheth_close() has already drained it, and stay armed
> until the netdev whose private area embeds it is freed.
>
> On unplug with a TX URB in flight, ipheth_disconnect() drains the work
> through unregister_netdev() -> ipheth_close() ->
> cancel_delayed_work_sync() and only then calls ipheth_kill_urbs().
> usb_kill_urb() completes the in-flight TX URB with -ENOENT, so
> ipheth_sndbulk_callback() runs after the drain and re-arms
> carrier_work.
>
> The same completion also re-arms the work if the interface is only
> brought down while a TX URB is in flight, and
> ipheth_carrier_check_work() then keeps re-queueing itself once a
> second. unregister_netdev() does not call ipheth_close() for an
> already-down interface, so nothing drains it on the later unplug
> either.
>
> In both cases free_netdev() frees the netdev while carrier_work is
> still pending, and ipheth_carrier_check_work() dereferences freed
> memory.
>
> Tie the work to the interface state instead of chasing the completion:
> disable it in ipheth_close() and enable it in ipheth_open(), so a
> schedule_delayed_work() from the URB completion is a no-op whenever
> the interface is not up. disable_delayed_work_sync() also waits for a
> running instance, so it fully replaces the cancel_delayed_work_sync()
> it takes the place of. The work starts out disabled in ipheth_probe()
> so the enable/disable counts balance from the first open.
>
> Reproduced under KASAN on linux-next (next-20260731) with dummy_hcd and
> raw-gadget standing in for the device, driving the second path above (the
> interface is already down, so unregister_netdev() does not call
> ipheth_close()): 15 of 15 unpatched boots report a slab-use-after-free in
> __run_timers(), freed by ipheth_disconnect() and re-armed from
> ipheth_sndbulk_callback() via queue_delayed_work_on(). The
> same trigger on a kernel differing only by this patch reports 0 of 15,
> and the carrier check still functions across open/close cycles.
>
> The reproducer needs an attached USB device that stops draining bulk OUT,
> plus a link down and unplug, driven as root. It is not a privilege
> boundary crossing and no exploit primitive was developed.
>
> Found by 0sec (https://0sec.ai).
>
> Fixes: bb1b40c7cb86 ("usbnet: ipheth: prevent TX queue timeouts when
> device not ready")
> Cc: stable@vger.kernel.org
> Signed-off-by: Doruk Tan Ozturk <doruk@0sec.ai>
> Link: https://patch.msgid.link/20260802120602.42595-1-doruk@0sec.ai
> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
> [ adapted to 6.6.y: serialize TX rearming with close on old workqueues ]
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> [ jiawen: Apply 6.6.y commit 4a3f0b22d947 to 6.1. Its lock and
>   state flag replace disable_delayed_work_sync() on this branch. ]
> Assisted-by: Codex:GPT-6
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

[Severity: Low]
The Fixes: trailer is wrapped across two lines, which breaks line-based
trailer parsers and stable-tree tracking scripts.  Should it be joined onto
a single line?

  Fixes: bb1b40c7cb86 ("usbnet: ipheth: prevent TX queue timeouts when devi=
ce not ready")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/nh-34c4c517-9b38-47=
00-b8a7-8d6c1a65c5d9@google.com?part=3D1
